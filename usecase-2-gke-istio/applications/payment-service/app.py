import os
import json
import base64
import urllib.request
import time

from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer

VERSION = os.getenv("APP_VERSION", "v1")

SECRET_MANAGER_ENABLED = (
    os.getenv("SECRET_MANAGER_ENABLED", "false").lower() == "true"
)

PROJECT_ID = os.getenv("GCP_PROJECT_ID", "")
SECRET_ID = os.getenv("SECRET_ID", "payment-api-key")
SECRET_VERSION = os.getenv("SECRET_VERSION", "latest")


def retrieve_secret():

    metadata_url = (
        "http://metadata.google.internal/computeMetadata/v1/"
        "instance/service-accounts/default/token"
    )

    request = urllib.request.Request(
        metadata_url,
        headers={"Metadata-Flavor": "Google"}
    )

    with urllib.request.urlopen(request, timeout=10) as response:
        token = json.load(response)["access_token"]

    secret_url = (
        f"https://secretmanager.googleapis.com/v1/"
        f"projects/{PROJECT_ID}/secrets/{SECRET_ID}/"
        f"versions/{SECRET_VERSION}:access"
    )

    request = urllib.request.Request(
        secret_url,
        headers={"Authorization": "Bearer " + token}
    )

    with urllib.request.urlopen(request, timeout=10) as response:
        result = json.load(response)

    secret = base64.b64decode(result["payload"]["data"])

    if not secret:
        raise RuntimeError("Empty secret received")

    return secret


PAYMENT_API_KEY = None

if SECRET_MANAGER_ENABLED:

    for attempt in range(1, 4):

        try:
            PAYMENT_API_KEY = retrieve_secret()

            print(
                "Secret Manager integration: SUCCESS",
                flush=True
            )

            break

        except Exception as error:

            print(
                f"Secret retrieval attempt {attempt} failed: "
                f"{type(error).__name__}",
                flush=True
            )

            if attempt < 3:
                time.sleep(5)

    if not PAYMENT_API_KEY:
        raise SystemExit("Unable to initialize Payment secret")

else:
    print("Secret Manager disabled: Demo mode", flush=True)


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


print(
    f"Payment service {VERSION} started on port 8080",
    flush=True
)

ThreadingHTTPServer(("0.0.0.0", 8080), Handler).serve_forever()
