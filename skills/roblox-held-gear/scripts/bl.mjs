// Sends Python to a Blender MCP add-on socket: node bl.mjs <port> <python file>
import net from "node:net";
import fs from "node:fs";
const [port, file] = process.argv.slice(2);
const code = fs.readFileSync(file, "utf8");
const s = net.createConnection({ host: "127.0.0.1", port: Number(port) });
let buf = "";
s.on("connect", () => s.write(JSON.stringify({ type: "execute_code", params: { code } })));
s.on("data", (d) => {
  buf += d.toString("utf8");
  try { const r = JSON.parse(buf); console.log(r.status, typeof r.result === "object" ? (r.result.result ?? JSON.stringify(r.result)) : (r.result ?? r.message)); s.end(); } catch {}
});
s.on("error", (e) => { console.log("ERR", e.message); });
setTimeout(() => { console.log("TIMEOUT", buf.slice(0, 500)); process.exit(1); }, 60000).unref();
