#!/usr/bin/env python3
"""Serve o app web (build/web) e repassa a API e o painel para o backend, no mesmo endereço.

Assim o navegador não precisa de CORS e o "Painel completo" abre logado no mesmo domínio.
Só para testes (sabor dev). Uso:

    flutter build web --dart-define-from-file=config/web.json
    python3 tool/serve_web.py --port 8095 --backend http://10.10.0.111:8765
"""
from __future__ import annotations

import argparse
import http.client
import mimetypes
import os
import posixpath
import urllib.parse
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer

PROXY_PREFIXES = ("/api/", "/admin", "/static/", "/termos", "/privacidade", "/docs", "/openapi.json")
HOP = {"connection", "keep-alive", "proxy-authenticate", "proxy-authorization", "te", "trailers",
       "transfer-encoding", "upgrade", "host", "content-length"}


def make_handler(root: str, backend: urllib.parse.SplitResult):
    class Handler(BaseHTTPRequestHandler):
        protocol_version = "HTTP/1.1"

        def log_message(self, fmt, *args):  # sem log de cabeçalhos (o token nunca aparece)
            pass

        def _proxy(self):
            length = int(self.headers.get("Content-Length") or 0)
            body = self.rfile.read(length) if length else None
            conn_cls = http.client.HTTPSConnection if backend.scheme == "https" else http.client.HTTPConnection
            conn = conn_cls(backend.hostname, backend.port, timeout=60)
            headers = {k: v for k, v in self.headers.items() if k.lower() not in HOP}
            headers["Host"] = backend.netloc
            headers["X-Forwarded-Host"] = self.headers.get("Host", "")
            headers["X-Forwarded-Proto"] = "http"
            try:
                conn.request(self.command, self.path, body=body, headers=headers)
                resp = conn.getresponse()
                data = resp.read()
            except OSError:
                self.send_error(502, "Backend fora do ar")
                return
            finally:
                conn.close()
            self.send_response(resp.status)
            for k, v in resp.getheaders():
                if k.lower() in HOP:
                    continue
                if k.lower() == "location":
                    # o backend pode mandar o endereço dele (ou o PUBLIC_BASE_URL): deixa relativo
                    loc = urllib.parse.urlsplit(v)
                    if loc.scheme:
                        v = urllib.parse.urlunsplit(("", "", loc.path, loc.query, loc.fragment))
                self.send_header(k, v)
            self.send_header("Content-Length", str(len(data)))
            self.end_headers()
            if self.command != "HEAD":
                self.wfile.write(data)

        def _static(self):
            path = urllib.parse.urlsplit(self.path).path
            rel = posixpath.normpath(urllib.parse.unquote(path)).lstrip("/")
            full = os.path.realpath(os.path.join(root, rel))
            if not full.startswith(os.path.realpath(root)) or not os.path.isfile(full):
                full = os.path.join(root, "index.html")  # rotas do app (SPA)
            with open(full, "rb") as f:
                data = f.read()
            ctype = mimetypes.guess_type(full)[0] or "application/octet-stream"
            self.send_response(200)
            self.send_header("Content-Type", ctype)
            self.send_header("Content-Length", str(len(data)))
            self.send_header("Cache-Control", "no-cache")
            self.end_headers()
            if self.command != "HEAD":
                self.wfile.write(data)

        def _route(self):
            path = urllib.parse.urlsplit(self.path).path
            if path.startswith(PROXY_PREFIXES):
                self._proxy()
            elif self.command in ("GET", "HEAD"):
                self._static()
            else:
                self.send_error(405)

        do_GET = do_HEAD = do_POST = do_PUT = do_PATCH = do_DELETE = do_OPTIONS = _route

    return Handler


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--port", type=int, default=8095)
    ap.add_argument("--host", default="0.0.0.0")
    ap.add_argument("--backend", default="http://10.10.0.111:8765")
    ap.add_argument("--root", default=os.path.join(os.path.dirname(__file__), "..", "build", "web"))
    a = ap.parse_args()
    mimetypes.add_type("application/wasm", ".wasm")
    mimetypes.add_type("text/javascript", ".mjs")
    mimetypes.add_type("application/vnd.android.package-archive", ".apk")
    server = ThreadingHTTPServer((a.host, a.port), make_handler(os.path.abspath(a.root), urllib.parse.urlsplit(a.backend)))
    print(f"Achadinho Pro (web): http://{a.host}:{a.port}  →  backend {a.backend}", flush=True)
    server.serve_forever()


if __name__ == "__main__":
    main()
