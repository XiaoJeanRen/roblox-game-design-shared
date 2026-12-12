#!/usr/bin/env node
// Moves Luau builder code between vault notes and files, and serves the files to Studio.
//
// A note marks a code block as a file with a line directly above the fence:
//     File: `classic_ui_kit.luau`
//     ```lua
//     ...
//     ```
//
//   node ui_files.mjs extract <outDir> <note.md> [<note.md> ...]   note blocks -> files
//   node ui_files.mjs inject  <srcDir> <note.md> [<note.md> ...]   files -> note blocks (after you changed a file)
//   node ui_files.mjs serve   <dir> [port]                         http://127.0.0.1:<port>/<file>  (default 34911)
//
// The vault note stays the single copy of the code; files made by `extract` are working copies.

import fs from "node:fs";
import http from "node:http";
import path from "node:path";

const MARK = /^File:\s*`([^`]+)`\s*$/;
const FENCE = /^```/;

// Returns [{name, markLine, start, end}] where start/end are the first/last line index of the code (fences excluded).
function findBlocks(lines) {
	const blocks = [];
	for (let i = 0; i < lines.length; i++) {
		const m = MARK.exec(lines[i]);
		if (!m) continue;
		let open = i + 1;
		while (open < lines.length && lines[open].trim() === "") open++;
		if (open >= lines.length || !FENCE.test(lines[open])) continue;
		let close = open + 1;
		while (close < lines.length && !FENCE.test(lines[close])) close++;
		if (close >= lines.length) throw new Error(`Unclosed code block for ${m[1]}`);
		blocks.push({ name: m[1], markLine: i, start: open + 1, end: close - 1 });
		i = close;
	}
	return blocks;
}

function readNote(file) {
	const text = fs.readFileSync(file, "utf8");
	const eol = text.includes("\r\n") ? "\r\n" : "\n";
	return { lines: text.split(/\r?\n/), eol };
}

function safeName(name) {
	if (name !== path.basename(name)) throw new Error(`File name must not contain a path: ${name}`);
	return name;
}

function extract(outDir, notes) {
	fs.mkdirSync(outDir, { recursive: true });
	let count = 0;
	for (const note of notes) {
		const { lines } = readNote(note);
		for (const b of findBlocks(lines)) {
			const target = path.join(outDir, safeName(b.name));
			fs.writeFileSync(target, lines.slice(b.start, b.end + 1).join("\n") + "\n");
			console.log(`extracted ${b.name} (${b.end - b.start + 1} lines) from ${path.basename(note)}`);
			count++;
		}
	}
	if (count === 0) throw new Error("No `File:` marked code blocks found.");
}

function inject(srcDir, notes) {
	let count = 0;
	for (const note of notes) {
		const { lines, eol } = readNote(note);
		const blocks = findBlocks(lines);
		// Replace from the bottom so earlier indexes stay valid.
		for (const b of blocks.slice().reverse()) {
			const source = path.join(srcDir, safeName(b.name));
			if (!fs.existsSync(source)) {
				console.log(`skipped  ${b.name} (no file in ${srcDir})`);
				continue;
			}
			const code = fs.readFileSync(source, "utf8").replace(/\r\n/g, "\n").replace(/\n+$/, "").split("\n");
			if (code.some((l) => FENCE.test(l))) throw new Error(`${b.name} contains a \`\`\` line; it would break the note.`);
			lines.splice(b.start, b.end - b.start + 1, ...code);
			console.log(`injected ${b.name} (${code.length} lines) into ${path.basename(note)}`);
			count++;
		}
		fs.writeFileSync(note, lines.join(eol));
	}
	if (count === 0) throw new Error("Nothing injected.");
}

function serve(dir, port) {
	const root = path.resolve(dir);
	http
		.createServer((req, res) => {
			try {
				const name = path.basename(decodeURIComponent((req.url || "").split("?")[0]));
				res.end(fs.readFileSync(path.join(root, name)));
			} catch {
				res.writeHead(404);
				res.end();
			}
		})
		.listen(port, "127.0.0.1", () => {
			console.log(`serving ${root} at http://127.0.0.1:${port}/`);
			console.log("Load in Studio (robloxstudio MCP execute_luau, Edit):");
			console.log(
				`  local function load(n) return assert(loadstring(game:GetService("HttpService"):GetAsync("http://127.0.0.1:${port}/" .. n, true), n))() end`,
			);
		});
}

const [cmd, first, ...rest] = process.argv.slice(2);
try {
	if (cmd === "extract" && first && rest.length) extract(first, rest);
	else if (cmd === "inject" && first && rest.length) inject(first, rest);
	else if (cmd === "serve" && first) serve(first, Number(rest[0]) || 34911);
	else {
		console.log("usage: ui_files.mjs extract <outDir> <note.md>... | inject <srcDir> <note.md>... | serve <dir> [port]");
		process.exit(1);
	}
} catch (e) {
	console.error(String(e.message || e));
	process.exit(1);
}
