'use strict';

// Exercise the same in-place CLI as the editor task, using only temporary copies.
const assert = require('node:assert/strict');
const { spawnSync } = require('node:child_process');
const fs = require('node:fs');
const os = require('node:os');
const path = require('node:path');
const { after, test } = require('node:test');

const repository = path.resolve(__dirname, '../../../..');
const cli = path.resolve(__dirname, '../normalize.js');
const temporary = fs.mkdtempSync(path.join(os.tmpdir(), 'att-normalize-'));
after(() => fs.rmSync(temporary, { force: true, recursive: true }));

const locales = 'en de es mx fr it ko pt ru cn tw'.split(' ');

// Inspect the exit status even when the input is deliberately invalid.
function runCli(file) {
    const result = spawnSync(process.execPath, [cli, file], { encoding: 'utf8' });
    assert.ifError(result.error);
    return result;
}

// Keep the relative path so that WoW exports and their generated neighbors differ.
function runFixture(relative, source) {
    const file = path.join(temporary, relative);
    fs.mkdirSync(path.dirname(file), { recursive: true });
    fs.writeFileSync(file, source);
    const result = runCli(file);
    return { ...result, bytes: fs.readFileSync(file) };
}

// Valid input must give byte-identical output when normalized a second time.
function normalize(source, diagnostics) {
    const file = path.join(temporary, 'source.lua');
    fs.writeFileSync(file, source);
    const run = () => {
        const result = runCli(file);
        assert.equal(result.status, 0, result.stderr);
        if (diagnostics) assert.match(result.stderr, diagnostics, result.stdout);
    };
    run();
    const output = fs.readFileSync(file, 'utf8');
    run();
    assert.equal(fs.readFileSync(file, 'utf8'), output, 'second run must be byte-identical');
    return output;
}

// Project these synthetic fixtures using explicit tag choices; ATT's build/version
// comparisons are intentionally outside the source formatter's responsibilities.
function visibleSlots(source, ...tags) {
    const stack = [];
    const rows = [];
    for (const line of source.split(/\r?\n/)) {
        const directive = line.trim().match(/^-- #(if|else|elif|elseif|endif)\b\s*(.*)$/i);
        if (directive) {
            const [, keyword, condition] = directive;
            switch (keyword.toLowerCase()) {
                case 'if': {
                    const active = tags.includes(condition);
                    stack.push({ active, matched: active });
                    break;
                }
                case 'endif':
                    assert.ok(stack.pop());
                    break;
                default: {
                    const arm = stack.at(-1);
                    arm.active = !arm.matched && (keyword.toLowerCase() === 'else' || tags.includes(condition));
                    arm.matched ||= arm.active;
                }
            }
        } else if (stack.every(arm => arm.active)) {
            const match = line.trim().match(/^(-- TODO: )?(\w\w) = "([^"]*)",/);
            if (match) rows.push({ key: match[2], value: match[1] ? null : match[3] });
        }
    }
    assert.equal(stack.length, 0, 'unclosed conditional');
    const keys = rows.map(row => row.key);
    assert.equal(new Set(keys).size, keys.length, 'a selected locale has multiple entries');
    return rows;
}

function translated(rows) {
    return Object.fromEntries(rows.filter(row => row.value !== null).map(row => [row.key, row.value]));
}

test('leaves the active CSV and all WoW import paths byte-identical', () => {
    const exploration = '.contrib/.db/forever/.config/exploration/';
    const paths = [
        '.contrib/.raw/ItemDB/1.60.1 Forever - ItemDB.lua',
        exploration + 'ExplorationAreaPositionDB.lua',
        '.contrib/.db/standard/00 - DB/ExplorationDB/ExplorationDB - MID.lua',
        '.contrib/.db/season of discovery/00 - DB/ExplorationDB/ExplorationDB - VANILLA.lua',
        'UiMapAssignment.csv',
    ];
    for (const relative of paths) {
        // Even a sortable locale table must be left alone in an imported file.
        const source = Buffer.from(relative.endsWith('.csv') ? 'ID,AreaID\r\n46721,14\r\n'
            : '\uFEFFtext = {\r\n    tw = "TW",\r\n    en = "EN",\r\n}\r\n');
        const result = runFixture(relative, source);
        assert.equal(result.status, 0, result.stderr);
        assert.deepEqual(result.bytes, source, relative);
    }
    // The Python estimate next to the WoW export still follows the LF policy.
    const estimate = runFixture(exploration + 'ExplorationPositions.lua', 'return {}\r\n');
    assert.equal(estimate.status, 0, estimate.stderr);
    assert.equal(estimate.bytes.toString(), 'return {}\n');
});

test('rejects invalid UTF-8 before writing any normalized bytes', () => {
    const source = Buffer.from('return "Caf\xe9"\r\n', 'latin1');
    const result = runFixture('invalid.lua', source);
    assert.equal(result.status, 1);
    assert.match(result.stderr, /UTF-8/i);
    assert.deepEqual(result.bytes, source);
});

test('counts either paired newline as one break inside Lua 5.1 long strings', () => {
    // Adjacent identical newlines still represent separate breaks.
    assert.equal(normalize('return [=[A\n\rB\r\nC\rD\n\nE]=]\r\n'), 'return [=[A\nB\nC\nD\n\nE]=]\n');
});

test('writes Lua as UTF-8 without a BOM and adds the final LF only once', () => {
    const source = '\uFEFF-- 說明\r\nlocal name = "Icecrown  "\rreturn name';
    assert.equal(normalize(source), '-- 說明\nlocal name = "Icecrown  "\nreturn name\n');
});

test('orders multilingual fields with LF, preserving comments and compact English-only tables', () => {
    const source = [
        'local item = {', '    text = {', '        tw = "TW",', '        -- TODO: fr = "",',
        '        en = "English", -- keep this comment', '    },', '    lore = {', '        en = "Lore",', '    },', '}', '',
    ].join('\r\n');
    const output = normalize(source);
    assert.doesNotMatch(output, /\r/);
    assert.ok(output.includes('en = "English", -- keep this comment'));
    assert.ok(output.includes('    lore = {\n        en = "Lore",\n    },'));
    const rows = visibleSlots(output.slice(0, output.indexOf('    lore =')));
    assert.deepEqual(rows.map(row => row.key), locales);
    assert.deepEqual(translated(rows), { en: 'English', tw: 'TW' });
});

test('ignores long-bracket metadata and preserves directive-like text inside quoted locale values', () => {
    const metadata = `local item = {
    icon = [==[
text = {
    en = "not a field",
}
]==],
`;
    const english = '        en = "[[quoted]] } -- #if EXAMPLE", -- [[brackets in a comment]]';
    const source = metadata + `    text = {
        tw = "TW",
` + english + '\n    },\n}\n';
    const output = normalize(source);
    assert.ok(output.startsWith(metadata));
    assert.ok(output.includes(english + '\n'));
    const rows = visibleSlots(output.slice(metadata.length));
    assert.deepEqual(rows.map(row => row.key), locales);
    assert.deepEqual(translated(rows), { en: '[[quoted]] } -- #if EXAMPLE', tw: 'TW' });
});

test('moves a whole locale assignment with nested value branches and a shared trailing comma', () => {
    const french = `    fr =
        -- #if A
        -- #if B
        "FR-AB"
        -- #else
        "FR-A"
        -- #endif
        -- #elif C
        "FR-C"
        -- #else
        "FR-other"
        -- #endif
        ,
`;
    const english = '    en = "English",\n';
    const taiwanese = '    tw = "TW",\n';
    const source = 'description = {\n' + taiwanese + french + english + '}\n';
    const fields = { en: english, fr: french, tw: taiwanese };
    const expected = locales.map(key => fields[key] ?? `    -- TODO: ${key} = "",\n`);
    assert.equal(normalize(source), 'description = {\n' + expected.join('') + '}\n');
});

test('nested if, elseif and elif arms preserve each translation and complete multilingual paths', () => {
    const source = `text = {
    -- #IF FIRST
    -- #if SECOND
    tw = "TW-2",
    en = "English-2",
    -- #elseif THIRD
    fr = "FR-3",
    en = "English-3",
    -- #elif FOURTH
    en = "English-4",
    -- #else
    mx = "MX-other",
    en = "English-other",
    -- #endif
    -- #ELSE
    tw = "TW-1",
    en = "English-1",
    -- #ENDIF
}
`;
    const output = normalize(source);
    const cases = [
        [[], { en: 'English-1', tw: 'TW-1' }],
        [['FIRST', 'SECOND', 'THIRD'], { en: 'English-2', tw: 'TW-2' }],
        [['FIRST', 'THIRD'], { en: 'English-3', fr: 'FR-3' }],
        [['FIRST', 'FOURTH'], { en: 'English-4' }],
        [['FIRST'], { en: 'English-other', mx: 'MX-other' }],
    ];
    for (const [tags, expected] of cases) {
        const rows = visibleSlots(output, ...tags);
        assert.deepEqual(translated(rows), expected);
        assert.deepEqual(rows.map(row => row.key), Object.keys(expected).length === 1 ? ['en'] : locales);
    }
});

test('sequential partial conditionals share the outer key without leaking translations or creating duplicate TODOs', () => {
    const source = `text = {
    en = "Shared",
    -- #if A
    fr = "FR-A",
    de = "DE-A",
    -- #else
    de = "DE-other",
    fr = "FR-other",
    -- #endif
    -- #if B
    tw = "TW-B",
    cn = "CN-B",
    -- #else
    cn = "CN-other",
    tw = "TW-other",
    -- #endif
}
`;
    const output = normalize(source);
    for (const tags of [[], ['A'], ['B'], ['A', 'B']]) {
        const left = tags.includes('A') ? 'A' : 'other';
        const right = tags.includes('B') ? 'B' : 'other';
        const rows = visibleSlots(output, ...tags);
        assert.deepEqual(translated(rows), {
            en: 'Shared', de: 'DE-' + left, fr: 'FR-' + left, cn: 'CN-' + right, tw: 'TW-' + right,
        });
        assert.deepEqual(rows.map(row => row.key), locales);
    }
});

test('fills different missing locales in sibling arms when English and another translation are shared', () => {
    const source = `text = {
    en = "Shared",
    tw = "Shared TW",
    -- #if A
    es = "ES",
    -- TODO: fr = "",
    -- #else
    fr = "FR",
    de = "DE",
    -- #endif
}
`;
    const output = normalize(source);
    for (const tags of [[], ['A']]) {
        const rows = visibleSlots(output, ...tags);
        const expected = tags.length ? { es: 'ES' } : { fr: 'FR', de: 'DE' };
        assert.deepEqual(translated(rows), { en: 'Shared', tw: 'Shared TW', ...expected });
        assert.deepEqual(rows.map(row => row.key).sort(), [...locales].sort());
    }
});

test('keeps both independently enabled definitions and unsupported Lua intact', () => {
    const source = `local example = [==[
text = {
    tw = "in a literal",
}
]==]
--[=[
description = {
    fr = "in a block comment",
}
]=]
local dynamic = {
    text = {
        en = [=[-- #if EXAMPLE]=],
        fr = "French",
    },
    description = {
        en = "English",
        [locale] = dynamicValue,
    },
    lore = {
        en = "English",
        -- #if A
        tw = "TW-A",
        -- #endif
        -- #if B
        tw = "TW-B",
        -- #endif
    },
}
`;
    assert.equal(normalize(source, /source\.lua:\d+[^\n]*\btw\b/i), source);
});

test('keeps unsupported directives and side-effecting values together with their original table', () => {
    for (const field of [
        '    --#if A\n    en = "English",\n    -- #endif',
        '    -- #if AFTER 1.0 -- note\n    en = "English",\n    -- #endif',
        '    en = bump(),',
        '    en = "English", -- #if A',
    ]) {
        const source = 'text = {\n    tw = "TW",\n' + field + '\n}\n';
        assert.equal(normalize(source, /source\.lua:\d+/), source);
    }
});

test('reports duplicate active locale fields in the same arm and retains both versions', () => {
    const source = `text = {
    en = "English",
    -- #if ANYCLASSIC
    tw = "First",
    tw = "Second",
    -- #else
    tw = "Retail",
    -- #endif
}
`;
    assert.equal(normalize(source, /source\.lua:4:.*duplicate active locale 'tw'.*active field at line 5/i), source);
});

test('distinguishes an archived translation from two simultaneously active assignments', () => {
    const source = `text = {
    en = "English",
    -- tw = "Archived",
    tw = "Current",
}
`;
    assert.equal(normalize(source, /source\.lua:3:.*duplicate locale slot 'tw'.*commented entry here, active field at line 4/i), source);
});

test('recognizes repeated and complementary conditions across separate blocks', () => {
    for (const [first, complement] of [['ANYCLASSIC', 'NOT ANYCLASSIC'], ['BEFORE 3.0.8', 'AFTER 3.0.8']]) {
        const source = `text = {
    en = "English",
    -- #if ${first}
    tw = "TW-first",
    -- #else
    fr = "FR-second",
    -- #endif
    -- #if ${first}
    fr = "FR-first",
    -- #endif
    -- #if ${complement}
    tw = "TW-second",
    -- #endif
}
`;
        const output = normalize(source, /^$/);
        for (const [tag, suffix] of [[first, 'first'], [complement, 'second']]) {
            const rows = visibleSlots(output, tag);
            assert.deepEqual(translated(rows), { en: 'English', fr: 'FR-' + suffix, tw: 'TW-' + suffix });
            assert.deepEqual(rows.map(row => row.key).sort(), [...locales].sort());
        }
    }
});

test('preserves a branch without else and reports the locale that has no safe insertion site', () => {
    const source = `text = {
    en = "English",
    tw = "TW",
    -- #if A
    de = "DE",
    -- #endif
}
`;
    const output = normalize(source, /source\.lua:\d+[^\n]*\bde\b/i);
    assert.doesNotMatch(output, /-- #else/i);
    const on = visibleSlots(output, 'A');
    const off = visibleSlots(output);
    assert.deepEqual(translated(on), { en: 'English', tw: 'TW', de: 'DE' });
    assert.deepEqual(translated(off), { en: 'English', tw: 'TW' });
    assert.ok(!off.some(row => row.key === 'de'));
});

test('fills French on every path when the best ordered position exists only on Classic', () => {
    const source = `text = {
    en = "English",
    de = "DE",
    -- #if ANYCLASSIC
    mx = "MX",
    it = "IT",
    -- #endif
    ru = "RU",
}
`;
    const output = normalize(source, /source\.lua:\d+[^\n]*\bmx\b[\s\S]*\bit\b/);
    assert.doesNotMatch(output, /-- #else/i);
    for (const tags of [[], ['ANYCLASSIC']]) {
        const rows = visibleSlots(output, ...tags);
        assert.deepEqual(rows.filter(row => row.key === 'fr'), [{ key: 'fr', value: null }]);
        const conditional = tags.length ? { mx: 'MX', it: 'IT' } : {};
        assert.deepEqual(translated(rows), { en: 'English', de: 'DE', ru: 'RU', ...conditional });
        if (!tags.length) assert.ok(rows.every(row => row.key !== 'mx' && row.key !== 'it'));
    }
});

test('finds insertion sites that cover all missing paths when an earlier site overlaps them', () => {
    const source = `text = {
    en = "English",
    de = "DE",
    -- #if C
    fr = "FR",
    -- #endif
    -- #if B
    -- #if C
    -- #else
    mx = "MX",
    it = "IT",
    -- #endif
    -- #endif
    -- #if A
    -- #if C
    -- #else
    -- A without C
    -- #endif
    -- #else
    -- #if C
    -- #else
    -- Neither A nor C
    -- #endif
    -- #endif
    ru = "RU",
}
`;
    const output = normalize(source);
    for (const tags of [[], ['A'], ['B'], ['A', 'B'], ['C'], ['A', 'C'], ['B', 'C'], ['A', 'B', 'C']]) {
        const rows = visibleSlots(output, ...tags);
        const french = tags.includes('C') ? 'FR' : null;
        assert.deepEqual(rows.filter(row => row.key === 'fr'), [{ key: 'fr', value: french }]);
    }
});

test('reports a malformed block without preventing a following table from being sorted', () => {
    const broken = `text = {
    -- #else
    tw = "TW",
    en = "English",
}
`;
    const valid = `description = {
    tw = "TW",
    en = "English",
}
`;
    const output = normalize(broken + valid, /source\.lua:\d+/);
    assert.ok(output.startsWith(broken));
    assert.deepEqual(visibleSlots(output.slice(broken.length)).map(row => row.key), locales);
});

const standard = path.join(repository, '.contrib/.db/standard');
function fixture(relative) {
    return fs.readFileSync(path.join(standard, relative), 'utf8').replace(/\r\n/g, '\n');
}

test('restores a missing TODO and a misplaced field in just the old Dragonriding Cup branch', () => {
    const input = fixture('21 - Holidays/Dragonriding Cup.lua');
    const end = input.indexOf('local BROKEN_ISLES_CUP_HEADER');
    assert.ok(end > 0);
    const header = input.slice(0, end);
    const changed = header.replace(/(\t\ten = [^\n]+\n)(\t\t(?:-- TODO: )?de = [^\n]+\n)(\t\t(?:-- TODO: )?es = [^\n]+\n)/,
        (_, english, german, spanish) => spanish + english + (german.includes('-- TODO:') ? '' : german));
    assert.notEqual(changed, header);
    const output = normalize(changed + input.slice(end));
    assert.equal(output.slice(0, output.indexOf('local BROKEN_ISLES_CUP_HEADER')), header);
});

test('moves full Blackrock Spire assignments, including both versions of each value', () => {
    const input = fixture('01 - Dungeons Raids/01 - Classic/Blackrock Spire.lua');
    const start = input.indexOf('local UPPER_BLACKROCK_SPIRE =');
    const end = input.indexOf('BLACKROCK_SPIRE_INSTANCE =', start);
    assert.ok(start >= 0 && end > start);
    const header = input.slice(start, end);
    const prefix = header.indexOf('\t\tcn =\n');
    const split = header.indexOf('\t\ttw =\n', prefix);
    const suffix = header.indexOf('\t},', split);
    assert.ok(prefix > 0 && split > prefix && suffix > split);
    const changed = header.slice(0, prefix).replace('\t\t-- TODO: de = "",\n', '') +
        header.slice(split, suffix) + header.slice(prefix, split) + header.slice(suffix);
    const output = normalize(input.slice(0, start) + changed + input.slice(end));
    assert.equal(output.slice(output.indexOf('local UPPER_BLACKROCK_SPIRE ='), output.indexOf('BLACKROCK_SPIRE_INSTANCE =')), header);
});
