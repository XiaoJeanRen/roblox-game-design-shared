// Serves an export folder (manifests) and this folder (assemble.luau) to Studio on localhost.
//   node <skill>/scripts/serve.mjs <exportDir> [port]      (default port 34912)
import http from "node:http";
import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";

const here = path.dirname(fileURLToPath(import.meta.url));
const dirs = [process.argv[2] || process.cwd(), here];
const port = Number(process.argv[3] || 34912);
http
	.createServer((req, res) => {
		const name = path.basename(decodeURIComponent(req.url.split("?")[0]));
		for (const d of dirs) {
			const f = path.join(d, name);
			if (fs.existsSync(f) && fs.statSync(f).isFile()) {
				res.writeHead(200, { "Content-Type": "text/plain; charset=utf-8" });
				return res.end(fs.readFileSync(f));
			}
		}
		res.writeHead(404);
		res.end("not found");
	})
	.listen(port, "127.0.0.1", () => console.log("serving on " + port));
