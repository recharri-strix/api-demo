import http from "node:http";

export function createServer() {
  return http.createServer((req, res) => {
    res.setHeader("Content-Type", "application/json");
    if (req.method === "GET" && req.url === "/health") {
      res.end(JSON.stringify({ status: "ok" }));
    } else if (req.method === "GET" && req.url === "/") {
      res.end(JSON.stringify({ service: "api-demo", commit: process.env.GIT_SHA ?? "dev" }));
    } else {
      res.statusCode = 404;
      res.end(JSON.stringify({ error: "not found" }));
    }
  });
}
