require("dotenv").config();

const http = require("http");
const fs = require("fs");
const path = require("path");
const { handleUserData } = require("./data-api");

const port = Number(process.env.PORT || 3000);
const root = __dirname;
const types = {
  ".html": "text/html; charset=utf-8",
  ".css": "text/css; charset=utf-8",
  ".js": "text/javascript; charset=utf-8"
};
const publicFiles = new Set(["index.html", "styles.css"]);
const srcDir = path.resolve(root, "src");

function resolvePublicFile(pathname) {
  if (pathname === "/") return path.join(root, "index.html");
  const relative = pathname.replace(/^\/+/, "");
  if (publicFiles.has(relative)) return path.join(root, relative);
  if (relative.startsWith("src/") && relative.endsWith(".js") && !relative.includes("..")) {
    const resolved = path.resolve(root, relative);
    if (resolved.startsWith(srcDir + path.sep)) return resolved;
  }
  return null;
}

http.createServer((req, res) => {
  const url = new URL(req.url, `http://${req.headers.host || "localhost"}`);
  if (url.pathname === "/api/user-data") {
    if (req.method !== "POST") {
      res.writeHead(405, { Allow: "POST" }).end("Method not allowed");
      return;
    }
    handleUserData(req, res).catch(error => {
      console.error("User data API failed", error);
      if (!res.headersSent) {
        res.writeHead(500, { "Content-Type": "application/json" })
          .end(JSON.stringify({ error: "Internal server error" }));
      }
    });
    return;
  }

  const file = resolvePublicFile(url.pathname);
  if (!file) {
    res.writeHead(404).end("Not found");
    return;
  }
  fs.readFile(file, (error, data) => {
    if (error) {
      res.writeHead(404).end("Not found");
      return;
    }
    res.writeHead(200, {
      "Content-Type": types[path.extname(file)],
      "Cache-Control": "no-store, max-age=0",
      "X-Content-Type-Options": "nosniff"
    });
    res.end(data);
  });
}).listen(port, () => console.log(`LatCPNS running at http://localhost:${port}`));
