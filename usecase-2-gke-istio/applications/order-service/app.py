import os
import json
import urllib.request
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer

PAYMENT_SERVICE_URL = os.getenv(
    "PAYMENT_SERVICE_URL",
    "http://payment-service.dev.svc.cluster.local"
)

LOG_LEVEL = os.getenv("LOG_LEVEL", "info")

class Handler(BaseHTTPRequestHandler):

    def do_GET(self):

        if self.path in [
            "/health/startup",
            "/health/ready",
            "/health/live"
        ]:
            response = {"status": "UP"}
            status = 200

        elif self.path in ["/", "/order"]:

            try:
                url = PAYMENT_SERVICE_URL.rstrip("/") + "/payment"

                with urllib.request.urlopen(url, timeout=5) as result:
                    payment = json.loads(result.read().decode("utf-8"))

                response = {
                    "service": "order-service",
                    "order_status": "CONFIRMED",
                    "payment": payment
                }
                status = 200

            except Exception as error:

                print(f"Payment service error: {error}", flush=True)

                response = {
                    "service": "order-service",
                    "order_status": "FAILED",
                    "message": "Payment service unavailable"
                }
                status = 503

        else:
            response = {"error": "Not found"}
            status = 404

        body = json.dumps(response).encode("utf-8")

        self.send_response(status)
        self.send_header("Content-Type", "application/json")
        self.send_header("Content-Length", str(len(body)))
        self.end_headers()
        self.wfile.write(body)

print("Order service started on port 8080", flush=True)
print(f"Payment URL: {PAYMENT_SERVICE_URL}", flush=True)
print(f"Configured log level: {LOG_LEVEL}", flush=True)

ThreadingHTTPServer(("0.0.0.0", 8080), Handler).serve_forever()