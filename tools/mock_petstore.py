#!/usr/bin/env python3
"""Mini-simulateur local de l'API Petstore (stdlib uniquement).

Objectif : disposer d'un ENVIRONNEMENT DE TEST MAÎTRISÉ (stable, hors ligne) pour
vérifier la logique des tests du Lab 2 sans dépendre de l'instance publique instable.

Deux modes :
  python tools/mock_petstore.py                 -> mode « public » : reproduit les écarts au contrat
                                                   que l'on observe souvent sur l'instance publique
                                                   (approximation, à confronter à la réalité) ;
  python tools/mock_petstore.py --strict        -> mode « contrat » : respecte strictement le Swagger.

Ensuite : robot -v PETSTORE_BASE_URL:http://127.0.0.1:8099/v2 ...
ATTENTION : ce n'est PAS l'API réelle ; les rapports finaux doivent venir de petstore.swagger.io.
"""
import argparse
import json
import re
from http.server import BaseHTTPRequestHandler, HTTPServer

PETS = {}
STRICT = False
STATUSES = {"available", "pending", "sold"}


class Handler(BaseHTTPRequestHandler):
    def log_message(self, *args):
        pass

    def _send(self, code, body=None):
        raw = b"" if body is None else json.dumps(body).encode()
        self.send_response(code)
        self.send_header("Content-Type", "application/json")
        self.send_header("Content-Length", str(len(raw)))
        self.end_headers()
        self.wfile.write(raw)

    def _body(self):
        n = int(self.headers.get("Content-Length") or 0)
        return self.rfile.read(n)

    def do_POST(self):
        if self.path.split("?")[0] != "/v2/pet":
            return self._send(404, {"code": 404, "type": "unknown", "message": "not found"})
        try:
            pet = json.loads(self._body())
            PETS[int(pet["id"])] = pet
            self._send(200, pet)
        except Exception:
            if STRICT:
                self._send(405, {"code": 405, "type": "unknown", "message": "Invalid input"})
            else:
                self._send(400, {"code": 3, "type": "unknown", "message": "bad input"})

    def do_PUT(self):
        try:
            pet = json.loads(self._body())
            pid = int(pet["id"])
        except Exception:
            return self._send(405, {"code": 405, "type": "unknown", "message": "Validation exception"})
        if STRICT and pid not in PETS:
            return self._send(404, {"code": 1, "type": "error", "message": "Pet not found"})
        PETS[pid] = pet
        self._send(200, pet)

    def do_GET(self):
        path, _, query = self.path.partition("?")
        if path == "/v2/pet/findByStatus":
            status = re.sub(r"^status=", "", query)
            if status not in STATUSES:
                return self._send(400 if STRICT else 200, {"message": "Invalid status value"} if STRICT else [])
            return self._send(200, [p for p in PETS.values() if p.get("status") == status])
        m = re.fullmatch(r"/v2/pet/([^/]+)", path)
        if not m:
            return self._send(404, {"code": 404, "type": "unknown", "message": "not found"})
        raw = m.group(1)
        if not raw.lstrip("-").isdigit():
            if STRICT:
                return self._send(400, {"code": 400, "type": "unknown", "message": "Invalid ID supplied"})
            return self._send(404, {"code": 404, "type": "unknown",
                                    "message": f'java.lang.NumberFormatException: For input string: "{raw}"'})
        pet = PETS.get(int(raw))
        if pet is None:
            return self._send(404, {"code": 1, "type": "error", "message": "Pet not found"})
        self._send(200, pet)

    def do_DELETE(self):
        m = re.fullmatch(r"/v2/pet/([^/]+)", self.path.split("?")[0])
        if not m:
            return self._send(404)
        raw = m.group(1)
        if not raw.lstrip("-").isdigit():
            return self._send(400 if STRICT else 404, {"message": "Invalid ID supplied"} if STRICT else None)
        if int(raw) in PETS:
            del PETS[int(raw)]
            return self._send(200, {"code": 200, "type": "unknown", "message": raw})
        self._send(404, {"code": 404, "type": "unknown", "message": "Pet not found"} if STRICT else None)


if __name__ == "__main__":
    ap = argparse.ArgumentParser()
    ap.add_argument("--port", type=int, default=8099)
    ap.add_argument("--strict", action="store_true", help="respecter strictement le contrat Swagger")
    args = ap.parse_args()
    STRICT = args.strict
    print(f"Mock Petstore ({'strict' if STRICT else 'public-like'}) sur http://127.0.0.1:{args.port}/v2")
    HTTPServer(("127.0.0.1", args.port), Handler).serve_forever()
