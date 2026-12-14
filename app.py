"""A small web app: it shows the text that build.py wrote, on port 8080."""
import http.server
import os
import socket

HERE = os.path.dirname(os.path.abspath(__file__))
with open(os.path.join(HERE, "version.txt")) as f:
    TEXT = f.read().strip()


class Page(http.server.BaseHTTPRequestHandler):
    def do_GET(self):
        body = f"Hello from {socket.gethostname()}: {TEXT}\n".encode()
        self.send_response(200)
        self.send_header("Content-Type", "text/plain")
        self.send_header("Content-Length", str(len(body)))
        self.end_headers()
        self.wfile.write(body)


http.server.ThreadingHTTPServer(("0.0.0.0", 8080), Page).serve_forever()
