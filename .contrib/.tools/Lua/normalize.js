"use strict";

// Format editable Lua localization tables without rewriting direct WoW exports.
const { isUtf8 } = require("node:buffer");
const fs = require("node:fs");
const path = require("node:path");
const { parseLocalizationTables } = require("./localization-syntax");

const locales = "en de es mx fr it ko pt ru cn tw".split(" ");
const rank = key => locales.indexOf(key);

// A path records the conditions that must hold to reach a particular field.
// Unrelated tags can be enabled together. BEFORE and AFTER share a boundary
// in the ATT parser, so their tests at the same threshold are complementary.
function restrict(path, condition, selected) {
	if (!path) return null;
	while (condition.startsWith("NOT ")) {
		condition = condition.slice(4);
		selected = !selected;
	}
	if (condition.startsWith("BEFORE ")) {
		condition = "AFTER " + condition.slice(7);
		selected = !selected;
	}
	if (path.has(condition)) return path.get(condition) === selected ? path : null;
	return new Map(path).set(condition, selected);
}

function overlaps(a, b) {
	for (const [tag, value] of a) {
		if (b.has(tag) && b.get(tag) !== value) return false;
	}
	return true;
}

// Return one selection of conditions where the target still lacks the locale.
// A partial selection with no compatible path represents every extension of it.
function uncovered(target, paths) {
	const possible = paths.filter(path => overlaps(target, path));
	if (!possible.length) return target;
	let split;
	for (const path of possible) {
		const tag = [...path.keys()].find(tag => !target.has(tag));
		if (tag === undefined) return null;
		split = tag;
	}
	return uncovered(new Map(target).set(split, false), possible) ??
		uncovered(new Map(target).set(split, true), possible);
}

// Only one insertion may be visible per build. For a still-missing build,
// try each site that would fix it, backtracking when two sites would overlap.
function chooseSites(targets, existing, candidates) {
	const paths = [...existing, ...candidates.map(site => site.path)];
	if (targets.some(target => uncovered(target, paths))) return null;
	for (const target of targets) {
		const missing = uncovered(target, existing);
		if (!missing) continue;
		for (const site of candidates) {
			// Unspecified tags can all be false in this example build.
			if ([...site.path].some(([tag, value]) => (missing.get(tag) ?? false) !== value)) continue;
			const compatible = candidates.filter(other => !overlaps(other.path, site.path));
			const rest = chooseSites(targets, [...existing, site.path], compatible);
			if (rest) return [site, ...rest];
		}
		return null;
	}
	return [];
}

function collect(nodes, path, table, fields, sites) {
	// Directives and standalone comments are boundaries. A multiline assignment
	// (including a conditional on its right-hand side) moves as one field.
	for (let i = 0; i < nodes.length;) {
		const start = i;
		while (i < nodes.length && nodes[i].type === "field") i++;
		if (i > start) {
			const sorted = nodes.slice(start, i).sort((a, b) => rank(a.key) - rank(b.key));
			nodes.splice(start, sorted.length, ...sorted);
		} else {
			i++;
		}
	}
	const firstField = nodes.find(node => node.type === "field");
	const indent = firstField ? firstField.raw.match(/^[ \t]*/)[0] : table.indent;
	for (let i = 0; i <= nodes.length; i++) {
		const node = nodes[i];
		const previous = nodes[i - 1];
		// These bounds keep an insertion ordered within the adjacent run.
		sites.push({ path, position: sites.length * 2, nodes, index: i, indent,
			min: previous?.type === "field" ? rank(previous.key) : -1,
			max: node?.type === "field" ? rank(node.key) : locales.length,
			beforeComment: node?.type === "trivia" });
		if (node?.type === "field") {
			fields.push({ key: node.key, line: node.line, commented: node.commented, path, position: sites.length * 2 - 1 });
		} else if (node?.type === "conditional") {
			let remaining = path;
			for (const branch of node.branches) {
				const isElse = branch.directive === "else";
				const arm = isElse ? remaining : restrict(remaining, branch.condition, true);
				if (arm) collect(branch.nodes, arm, table, fields, sites);
				remaining = isElse ? null : restrict(remaining, branch.condition, false);
			}
		}
	}
}

function render(nodes, insertions) {
	const parts = [];
	const before = insertions.get(nodes);
	for (let i = 0; i <= nodes.length; i++) {
		if (before?.has(i)) parts.push(...before.get(i));
		const node = nodes[i];
		if (node?.type === "conditional") {
			for (const branch of node.branches) parts.push(branch.raw, render(branch.nodes, insertions));
			parts.push(node.endRaw);
		} else if (node) {
			parts.push(node.raw);
		}
	}
	return parts.join("");
}

function normalizeTable(table, warn, report) {
	if (table.error) {
		warn(table.line, table.error);
		return;
	}
	if (table.longString) return;

	const fields = [], sites = [];
	collect(table.nodes, new Map(), table, fields, sites);
	const multilingual = fields.filter(field => field.key !== "en").map(field => field.path);
	const byKey = new Map(locales.map(key => [key, fields.filter(field => field.key === key)]));
	let duplicate = false;
	for (const [key, entries] of byKey) {
		for (const [i, field] of entries.entries()) {
			for (const other of entries.slice(i + 1)) {
				if (overlaps(field.path, other.path)) {
					const kind = field.commented || other.commented ? "locale slot" : "active locale";
					const origin = entry => entry.commented ? "commented entry" : "active field";
					warn(field.line, `Possible duplicate ${kind} '${key}' (${origin(field)} here, ${origin(other)} at line ${other.line}). Leaving ${table.name} unchanged.`);
					duplicate = true;
				}
			}
		}
	}
	if (!multilingual.length) return;
	const missing = locales.filter(key => {
		const paths = byKey.get(key).map(entry => entry.path);
		return multilingual.some(path => uncovered(path, paths));
	});
	if (duplicate) {
		if (missing.length) warn(table.line, "Missing locale slots on one or more paths: " + missing.join(", "));
		return;
	}

	const insertions = new Map();
	const added = [], unresolved = [];
	for (const key of missing) {
		const paths = byKey.get(key).map(entry => entry.path);
		const order = rank(key);
		const candidates = sites.filter(site => site.min <= order && order <= site.max &&
			!paths.some(path => overlaps(path, site.path)) && !uncovered(site.path, multilingual));
		// Prefer canonical order across visible fields, then a shared insertion
		// over repeating the same TODO in each arm. Keep original scope boundaries.
		const disorder = site => fields.filter(field => overlaps(field.path, site.path) &&
			(field.position < site.position && rank(field.key) > order ||
			field.position > site.position && rank(field.key) < order)).length;
		const ranked = candidates.map(site => ({ site, disorder: disorder(site) }));
		ranked.sort((a, b) => a.disorder - b.disorder || a.site.path.size - b.site.path.size ||
			Number(a.site.beforeComment) - Number(b.site.beforeComment));
		// Different offsets in the same branch offer identical coverage.
		const seen = new Set();
		const unique = ranked.map(entry => entry.site).filter(site => {
			const signature = JSON.stringify([...site.path].sort(([a], [b]) => a.localeCompare(b)));
			if (seen.has(signature)) return false;
			seen.add(signature);
			return true;
		});
		const chosen = chooseSites(multilingual, paths, unique);
		if (!chosen) {
			unresolved.push(key);
			continue;
		}
		for (const site of chosen) {
			if (!insertions.has(site.nodes)) insertions.set(site.nodes, new Map());
			const before = insertions.get(site.nodes);
			if (!before.has(site.index)) before.set(site.index, []);
			before.get(site.index).push(`${site.indent}-- TODO: ${key} = "",${table.eol}`);
			fields.push({ key, path: site.path, position: site.position });
		}
		added.push(key);
	}
	if (unresolved.length) warn(table.line, "Missing locale slots with no unambiguous insertion: " + unresolved.join(", "));
	if (added.length) report(table.line, "Added missing locale TODOs: " + added.join(", "));
	return render(table.nodes, insertions);
}

function normalize(source, warn, report) {
	const parts = [];
	let offset = 0;
	for (const table of parseLocalizationTables(source, locales)) {
		const body = normalizeTable(table, warn, report);
		if (body === undefined) continue;
		parts.push(source.slice(offset, table.start), body);
		offset = table.end;
	}
	parts.push(source.slice(offset));
	return parts.join("");
}

// Mirror the CRLF exceptions in .gitattributes even for copies outside a Git
// checkout. The neighboring Python estimate ExplorationPositions.lua uses LF.
const wowExports = [
	/\/\.contrib\/\.raw\/ItemDB\/[^/]+\.lua$/i,
	/\/\.contrib\/\.db\/forever\/\.config\/exploration\/ExplorationAreaPositionDB\.lua$/i,
	/\/\.contrib\/\.db\/(?:standard|season of discovery)\/00 - DB\/ExplorationDB\/ExplorationDB - [^/]*\.lua$/i,
];

// The VS Code task receives whatever file is active, including non-Lua inputs.
function isEditableLua(file) {
	if (path.extname(file).toLowerCase() !== ".lua") return false;
	const name = file.split(path.sep).join("/");
	return !wowExports.some(pattern => pattern.test(name));
}

const file = process.argv[2];
if (!file) {
	console.error("Please provide the path of the file to process");
	process.exitCode = 1;
} else {
	try {
		// Check both the selected path and the target of a possible symlink.
		if (!isEditableLua(path.resolve(file)) || !isEditableLua(fs.realpathSync(file))) {
			console.log("Skipping non-Lua file or WoW export.");
			return;
		}
		// A permissive decode would save replacement characters on any EOL change.
		const bytes = fs.readFileSync(file);
		if (!isUtf8(bytes)) throw new Error("Invalid UTF-8. File left unchanged.");
		const source = bytes.toString("utf8");
		// Lua 5.1 treats both CRLF and LFCR as one break, including in long strings.
		const lua = source.replace(/^\uFEFF/, "").replace(/\r\n|\n\r|\r/g, "\n");
		const output = normalize(lua,
			(line, message) => console.warn(`${file}:${line}: ${message}`),
			(line, message) => console.log(`${file}:${line}: ${message}`));
		const result = output && !output.endsWith("\n") ? output + "\n" : output;
		if (result !== source) fs.writeFileSync(file, result, "utf8");
		console.log(result === source ? "No changes." : "Normalized localization tables.");
	} catch (error) {
		console.error(`${file}: ${error.message}`);
		process.exitCode = 1;
	}
}
