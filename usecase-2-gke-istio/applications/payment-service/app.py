import os
import json
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer

VERSION = os.getenv("APP_VERSION", "v1")

class Handler(BaseHTTPRequestHandler):

    def do_GET(self):

        if self.path in [
            "/health/startup",
            "/health/ready",
            "/health/live"
        ]:
            response = {"status": "UP"}
            status = 200

        elif self.path in ["/", "/payment"]:
            response = {
                "service": "payment-service",
                "version": VERSION,
                "payment_status": "SUCCESS",
                "message": "Demo payment processed"
            }
            status = 200

        else:
            response = {"error": "Not found"}
            status = 404

        body = json.dumps(response).encode("utf-8")

        self.send_response(status)
        self.send_header("Content-Type", "application/json")
        self.send_header("Content-Length", str(len(body)))
        self.end_headers()
        self.wfile.write(body)

print(f"Payment service {VERSION} started on port 8080", flush=True)

ThreadingHTTPServer(("0.0.0.0", 8080), Handler).serve_forever()
