"""checkout: a tiny HTTP service whose failure rate is set at deploy time, to stage a bad release."""

import json
import os
import random
from http.server import BaseHTTPRequestHandler, HTTPServer

FAIL_RATE = float(os.environ.get("FAIL_RATE", "0"))
VERSION = os.environ.get("VERSION", "v1")


class Handler(BaseHTTPRequestHandler):
    def do_GET(self) -> None:
        if self.path != "/healthz" and random.random() < FAIL_RATE:
            # Logged at ERROR by Cloud Run: a 5xx request, the failure Orbee reads.
            print(json.dumps({"severity": "ERROR", "message": f"payment provider timeout ({VERSION})"}), flush=True)
            self._answer(503, {"error": "payment provider timeout", "version": VERSION})
            return
        self._answer(200, {"status": "ok", "version": VERSION})

    def _answer(self, status: int, body: dict) -> None:
        payload = json.dumps(body).encode()
        self.send_response(status)
        self.send_header("Content-Type", "application/json")
        self.send_header("Content-Length", str(len(payload)))
        self.end_headers()
        self.wfile.write(payload)

    def log_message(self, *_: object) -> None:  # Cloud Run logs every request already
        pass


if __name__ == "__main__":
    HTTPServer(("", int(os.environ.get("PORT", "8080"))), Handler).serve_forever()
