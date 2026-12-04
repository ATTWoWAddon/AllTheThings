"use strict";

// Mask Lua literals and comments before looking for braces, fields, or ATT directives.
// Each marker occupies the first character of its lexeme; all offsets and EOLs survive.
const STRING = "\x01";
const LONG_STRING = "\x02";
const MULTILINE = "\x03";

function scanLines(source) {
	const comments = new Map();
	const parts = [];
	const opener = /--|\[=*\[|["']/g;
	const longOpen = /\[(=*)\[/y;
	const quoted = /"(?:\\(?:\r\n|[\s\S])|[^"\\\r\n])*"|'(?:\\(?:\r\n|[\s\S])|[^'\\\r\n])*'/y;
	let previous = 0;
	let match;

	while ((match = opener.exec(source)) !== null) {
		const start = match.index;
		const isComment = match[0] === "--";
		longOpen.lastIndex = isComment ? start + 2 : start;
		const bracket = longOpen.exec(source);
		let end, marker;

		if (bracket) {
			const close = "]" + bracket[1] + "]";
			const index = source.indexOf(close, longOpen.lastIndex);
			if (index < 0) throw new Error("Unterminated Lua long bracket");
			end = index + close.length;
			marker = isComment ? MULTILINE : LONG_STRING;
		} else if (isComment) {
			const restOfLine = /[^\r\n]*/y;
			restOfLine.lastIndex = start;
			const text = restOfLine.exec(source)[0];
			end = start + text.length;
			comments.set(end, { start, text });
			marker = " ";
		} else {
			quoted.lastIndex = start;
			const literal = quoted.exec(source);
			if (!literal) throw new Error("Unterminated quoted Lua string");
			end = quoted.lastIndex;
			marker = /[\r\n]/.test(literal[0]) ? MULTILINE : STRING;
		}
		parts.push(source.slice(previous, start), marker,
			source.slice(start + 1, end).replace(/[^\r\n]/g, " "));
		opener.lastIndex = previous = end;
	}
	parts.push(source.slice(previous));
	const masked = parts.join("");
	const lines = [];
	for (const line of source.matchAll(/[^\r\n]*(\r\n|\n|\r|$)/g)) {
		const raw = line[0];
		if (!raw) continue;
		const start = line.index;
		const indent = raw.match(/^[ \t]*/)[0];
		const end = start + raw.length - line[1].length;
		const code = masked.slice(start, end).trim();
		const note = comments.get(end);
		const comment = note?.start === start + indent.length ? note.text : undefined;
		const inlineDirective = note?.text.includes("-- #") && !comment?.startsWith("-- #");
		lines.push({ start, raw, indent, code, comment, inlineDirective, eol: line[1] });
	}
	return lines;
}

// The formatter owns standalone fields only. Recognize common scalar expressions;
// leave tables containing unknown Lua syntax intact instead of guessing their extent.
const fieldName = /^([a-zA-Z_]\w*)\s*=\s*(.*)$/;
const commentedField = /^--\s*(?:TODO:\s*)?([a-zA-Z_]\w*)\s*=\s*(.*)$/;
// These DB helpers generate strings from numeric IDs; arbitrary calls may depend on order.
const lookup = String.raw`WOWAPI_Get(?:AchievementName|SpellName|CategoryName|ItemClassInfo|ItemSubClassInfo)\(\s*\d+(?:\s*,\s*\d+)?\s*\)`;
const atom = String.raw`(?:${STRING}|-?\d+(?:\.\d+)?|${lookup}|[A-Za-z_]\w*(?:\.[A-Za-z_]\w*)*)`;
const expression = new RegExp(String.raw`^(?:${atom})(?:\s*\.\.\s*${atom})*\s*([,;]?)$`);

function readBody(lines, first, limit, localeKeys, table) {
	let at = first;
	function fail(message) {
		throw new Error(`line ${at + 1}: ${message}`);
	}
	function directive() {
		const comment = at < limit && lines[at].comment;
		if (!comment || !/^--\s*#/.test(comment)) return;
		// Program.ProcessContent searches for the literal "-- #" marker and splits on an ASCII space.
		const match = comment.startsWith("-- #")
			&& /^(IF|ELSEIF|ELIF|ELSE|ENDIF)(?: (.+))?$/.exec(comment.slice(4).trim().toUpperCase());
		if (!match) fail("Unsupported preprocessor directive");
		const kind = match[1].toLowerCase();
		const condition = match[2] || null;
		if (kind === "else" || kind === "endif") {
			if (condition) fail("Unexpected arguments to #" + kind);
		} else if (!condition || !/^(?:NOT )*(?:(?:BEFORE|AFTER) (?:[A-Z_]\w*|\d+(?:\.\d+){0,3})|(?!(?:NOT|BEFORE|AFTER)$)[A-Z_]\w*)$/.test(condition)) {
			fail("Unsupported #" + kind + " condition");
		}
		return { kind, condition };
	}
	function conditional(header, readArm) {
		const line = at + 1;
		const branches = [];
		do {
			const raw = lines[at++].raw;
			branches.push({ directive: header.kind, condition: header.condition, raw, nodes: readArm() });
			const preceding = header.kind;
			header = directive();
			if (header?.kind === "endif") {
				return { type: "conditional", line, branches, endRaw: lines[at++].raw };
			}
			if (preceding === "else" || !["else", "elseif", "elif"].includes(header?.kind)) {
				fail("Unclosed or malformed conditional starting at line " + line);
			}
		} while (at < limit);
		fail("Unclosed conditional starting at line " + line);
	}
	function skipValueComments() {
		while (at < limit && !lines[at].code && !directive()) {
			if (lines[at].comment && commentedField.test(lines[at].comment)) fail("Expected a locale value");
			at++;
		}
	}
	function readValue() {
		skipValueComments();
		const header = directive();
		if (header?.kind === "if") {
			const endings = [];
			const block = conditional(header, () => {
				endings.push(readValue());
				skipValueComments();
				return [];
			});
			if (block.branches.at(-1).directive !== "else") fail("Conditional locale value has no #else");
			if (endings.some(ending => ending !== endings[0])) fail("Inconsistent locale value separators");
			return endings[0];
		}
		const match = at < limit && expression.exec(lines[at].code);
		if (!match) fail("Expected a complete locale value");
		at++;
		return Boolean(match[1]);
	}
	function sequence() {
		const nodes = [];
		while (at < limit) {
			const header = directive();
			if (header?.kind === "if") {
				nodes.push(conditional(header, sequence));
				continue;
			}
			if (header) break;

			const start = at;
			const line = lines[at];
			const commented = line.comment && commentedField.exec(line.comment);
			const field = commented || fieldName.exec(line.code);
			if (!field && !line.code) {
				nodes.push({ type: "trivia", raw: line.raw });
				at++;
				continue;
			}
			if (!field || !localeKeys.has(field[1])) fail("Unsupported localization table field");
			const key = field[1];
			table.indent ??= line.indent;
			at++;
			if (commented) {
				// Keep empty TODOs, archived translations, and their trailing comments verbatim.
				if (scanLines(field[2]).some(part => part.code.includes(LONG_STRING))) table.longString = true;
			} else {
				const match = field[2] && expression.exec(field[2]);
				if (field[2] && !match) fail("Unsupported value for " + key);
				const terminated = match ? Boolean(match[1]) : readValue();
				if (!terminated) {
					if (at >= limit || !/^[,;]$/.test(lines[at].code)) fail("Missing field separator for " + key);
					at++;
				}
			}
			nodes.push({ type: "field", key, line: start + 1, raw: lines.slice(start, at).map(l => l.raw).join(""),
				commented: Boolean(commented) });
		}
		return nodes;
	}
	const nodes = sequence();
	if (at !== limit) fail("Unexpected #" + directive().kind);
	return nodes;
}

function parseLocalizationTables(source, localeKeys) {
	const lines = scanLines(source);
	const tables = [];
	const keys = new Set(localeKeys);
	for (let i = 0; i < lines.length; i++) {
		const header = /^(text|description|lore)\s*=\s*\{$/.exec(lines[i].code);
		if (!header) continue;
		let depth = 1;
		let closing = i + 1;
		for (; closing < lines.length; closing++) {
			for (const brace of lines[closing].code.match(/[{}]/g) || []) depth += brace === "{" ? 1 : -1;
			if (depth <= 0) break;
		}
		if (closing === lines.length) throw new Error(`line ${i + 1}: Unclosed ${header[1]} table`);
		const table = {
			name: header[1], line: i + 1, start: lines[i].start + lines[i].raw.length,
			end: lines[closing].start, eol: lines[i].eol, nodes: [], longString: false,
		};
		const body = lines.slice(i + 1, closing);
		if (depth !== 0 || !/^\}[,;]?$/.test(lines[closing].code)) {
			table.error = "Unsupported closing line for " + table.name;
		} else if (lines[i].inlineDirective || body.some(line => line.inlineDirective) || lines[closing].inlineDirective) {
			table.error = "Preprocessor directive is not on its own line";
		} else if (body.some(line => line.code.includes(LONG_STRING))) {
			table.longString = true;
		} else if (body.some(line => line.code.includes(MULTILINE))) {
			table.error = "Table contains a block comment or multiline quoted string";
		} else {
			try {
				table.nodes = readBody(lines, i + 1, closing, keys, table);
			} catch (error) {
				table.error = error.message;
			}
		}
		table.indent ??= lines[i].indent + "\t";
		tables.push(table);
		i = closing;
	}
	return tables;
}

module.exports = { parseLocalizationTables };
