#!/usr/bin/env node
// Serves the ClassicRig builder files to Roblox Studio over localhost, and prints the Luau loader to run there.
//
//   node rig_serve.mjs [modelDir] [port]
//
// - The compiler, templates, animation files and example models come from the vault: <vault>/Style/...
// - modelDir (optional): a folder with this project's own model files (<Name>.luau). A request for
//   ClassicRigs/<Name>.luau looks there first, then in the vault's examples.
// Run it in the background and stop it when the work is done. Default port 34911.

import fs from "node:fs";
import http from "node:http";
import path from "node:path";

// Where the vault is: ROBLOX_VAULT (the vault's root folder). CLASSIC_RIG_STYLE_DIR, if set, points straight at a
// Style folder instead.
const VAULT = process.env.ROBLOX_VAULT;
if (!process.env.CLASSIC_RIG_STYLE_DIR && !VAULT) {
	console.error("Set ROBLOX_VAULT to your copy of the Roblox-Game-Design vault (the folder holding AI Guide.md), or CLASSIC_RIG_STYLE_DIR to its Style folder.");
	process.exit(1);
}
const VAULT_STYLE = process.env.CLASSIC_RIG_STYLE_DIR || path.join(VAULT, "Style");
const args = process.argv.slice(2);
const port = Number(args.find((a) => /^\d+$/.test(a)) || 34911);
const modelDir = args.find((a) => !/^\d+$/.test(a));

if (!fs.existsSync(path.join(VAULT_STYLE, "ClassicRig.luau"))) {
	console.error(`ClassicRig.luau not found in ${VAULT_STYLE}`);
	process.exit(1);
}

function resolve(urlPath) {
	const rel = decodeURIComponent(urlPath.split("?")[0]).replace(/^\/+/, "");
	if (rel.includes("..")) return null;
	const candidates = [];
	if (modelDir && rel.startsWith("ClassicRigs/")) candidates.push(path.join(modelDir, rel.slice("ClassicRigs/".length)));
	candidates.push(path.join(VAULT_STYLE, rel));
	return candidates.find((c) => fs.existsSync(c) && fs.statSync(c).isFile()) || null;
}

http
	.createServer((req, res) => {
		const file = resolve(req.url || "/");
		if (!file) {
			res.statusCode = 404;
			res.end("not found");
			return;
		}
		res.setHeader("Content-Type", "text/plain; charset=utf-8");
		res.end(fs.readFileSync(file));
	})
	.listen(port, "127.0.0.1", () => {
		console.log(`serving ${VAULT_STYLE}${modelDir ? " + models from " + modelDir : ""} on http://127.0.0.1:${port}`);
		console.log("Luau loader (robloxstudio MCP execute_luau, Edit):");
		console.log(`local H = game:GetService("HttpService")`);
		console.log(`local function load(f) return loadstring(H:GetAsync("http://127.0.0.1:${port}/" .. f .. "?t=" .. os.clock(), true))() end`);
		console.log(`local R = load("ClassicRig.luau")`);
	});
