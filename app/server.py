import json
import os
from http.server import BaseHTTPRequestHandler, HTTPServer


class AppHandler(BaseHTTPRequestHandler):
    def do_GET(self):
        if self.path == "/health":
            self._send_json(200, {"status": "healthy"})
            return

        payload = {
            "message": "Hello from ECS Fargate behind ALB!",
            "environment": os.getenv("APP_ENV", "unknown"),
            "app_version": os.getenv("APP_VERSION", "1.0.0"),
            "secret_configured": bool(os.getenv("APP_SECRET")),
        }
        self._send_json(200, payload)

    def _send_json(self, status_code, body):
        data = json.dumps(body, indent=2).encode("utf-8")
        self.send_response(status_code)
        self.send_header("Content-Type", "application/json")
        self.send_header("Content-Length", str(len(data)))
        self.end_headers()
        self.wfile.write(data)


if __name__ == "__main__":
    port = int(os.getenv("PORT", "8080"))
    server = HTTPServer(("0.0.0.0", port), AppHandler)
    print(f"Server listening on port {port}", flush=True)
    server.serve_forever()
