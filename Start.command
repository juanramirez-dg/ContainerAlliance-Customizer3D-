#!/bin/zsh
cd "${0:A:h}/dist" || exit 1
export PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"
python3 - <<'PY'
from http.server import ThreadingHTTPServer, SimpleHTTPRequestHandler
from webbrowser import open as launch
with ThreadingHTTPServer(('127.0.0.1',0), SimpleHTTPRequestHandler) as server:
    url = 'http://127.0.0.1:%s/' % server.server_port
    print('Container Alliance |',url,'| Press Control+C to stop.')
    launch(url)
    try:
        server.serve_forever()
    except KeyboardInterrupt:
        pass
PY
