#!/usr/bin/env python3
"""
Debug telnet interaction - show all data
"""
import socket
import time
import sys

target = "10.129.125.16"
port = 23

try:
    sock = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
    sock.settimeout(10)
    sock.connect((target, port))
    
    print("Connected. Monitoring all traffic...\n")
    
    # Monitor for 5 seconds
    start = time.time()
    while time.time() - start < 5:
        sock.settimeout(1)
        try:
            data = sock.recv(4096)
            if data:
                print(f"[{time.time()-start:.2f}s] Received ({len(data)} bytes): {data}")
                print(f"  Hex: {data.hex()}")
        except socket.timeout:
            pass
    
    print("\nSending test data...")
    sock.sendall(b"root\nroot\n")
    
    # Monitor responses
    start = time.time()
    while time.time() - start < 5:
        sock.settimeout(1)
        try:
            data = sock.recv(4096)
            if data:
                print(f"[{time.time()-start:.2f}s] Received ({len(data)} bytes): {data}")
                print(f"  Hex: {data.hex()}")
        except socket.timeout:
            pass
    
    sock.close()
    
except Exception as e:
    print(f"Error: {e}")
    import traceback
    traceback.print_exc()