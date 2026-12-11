default: serve

# Serve the current directory over HTTP.
# Binds to 0.0.0.0 so it's reachable from other devices on the same network.
# Note: P2P sync requires a Secure Context (http://localhost or HTTPS). Use `just serve-https` for LAN devices.
serve port="8000":
    @echo "Serving on:"
    @echo "  Local:    http://localhost:{{port}}"
    @printf "  Network:  http://%s:%s   (open from other machines on the same Wi-Fi/LAN)\n" \
        "$(ipconfig getifaddr en0 2>/dev/null || ipconfig getifaddr en1 2>/dev/null || echo 'YOUR_LOCAL_IP')" \
        "{{port}}"
    python3 -m http.server {{port}} --bind 0.0.0.0

# Serve over HTTPS with a temporary self-signed cert (enables WebCrypto/P2P sync on LAN phones/devices).
serve-https port="8443":
    #!/usr/bin/env bash
    set -euo pipefail
    IP="$(ipconfig getifaddr en0 2>/dev/null || ipconfig getifaddr en1 2>/dev/null || echo '127.0.0.1')"
    CERT="/tmp/interval-breathing-dev.pem"
    KEY="/tmp/interval-breathing-dev-key.pem"
    openssl req -x509 -newkey rsa:2048 -nodes -days 1 \
        -keyout "$KEY" -out "$CERT" \
        -subj "/CN=localhost" \
        -addext "subjectAltName=DNS:localhost,IP:127.0.0.1,IP:${IP}" 2>/dev/null
    echo "Serving over HTTPS (accept the self-signed cert warning in your browser):"
    echo "  Local:    https://localhost:{{port}}"
    echo "  Network:  https://${IP}:{{port}}"
    python3 -c "
    import http.server, ssl
    httpd = http.server.ThreadingHTTPServer(('0.0.0.0', {{port}}), http.server.SimpleHTTPRequestHandler)
    ctx = ssl.SSLContext(ssl.PROTOCOL_TLS_SERVER)
    ctx.load_cert_chain('$CERT', '$KEY')
    httpd.socket = ctx.wrap_socket(httpd.socket, server_side=True)
    httpd.serve_forever()
    "

open:
    open http://localhost:8000
