"""
Cloudflare Tunnel connector for the monitor.
Connects to the trycloudflare.com hostname over TLS (port 443),
which forwards to the controller's local monitor server on port 5555.
"""
import socket
import ssl

# Tunnel hostname - UPDATE when tunnel restarts!
TUNNEL_HOST = "soup-apparel-viewing-holidays.trycloudflare.com"
TUNNEL_PORT = 443

def connect_via_tunnel():
    """Connect to monitor server through Cloudflare tunnel"""
    context = ssl.create_default_context()
    raw_socket = socket.create_connection((TUNNEL_HOST, TUNNEL_PORT), timeout=15)
    tls_socket = context.wrap_socket(raw_socket, server_hostname=TUNNEL_HOST)
    tls_socket.settimeout(5)
    return tls_socket

if __name__ == "__main__":
    print(f"Connecting via {TUNNEL_HOST}:{TUNNEL_PORT}...")
    sock = connect_via_tunnel()
    print("Connected through tunnel!")
    sock.close()
