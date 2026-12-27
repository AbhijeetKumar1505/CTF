#!/usr/bin/env python3
"""
Telnet client that properly handles negotiations
"""
import socket
import time
import sys

target = "10.129.125.16"
port = 23

def handle_telnet_negotiation(sock):
    """Respond to telnet negotiations"""
    try:
        sock.settimeout(1)
        data = sock.recv(1024)
        response = bytearray()
        i = 0
        while i < len(data):
            if data[i] == 0xFF:  # IAC
                if i + 2 < len(data):
                    cmd = data[i + 1]
                    if cmd == 0xFD:  # DO
                        option = data[i + 2]
                        # Respond with WILL for terminal type, won't for others
                        if option == 0x18:  # TERMINAL TYPE
                            response.extend([0xFF, 0xFB, option])  # IAC WILL TERMINAL TYPE
                        else:
                            response.extend([0xFF, 0xFC, option])  # IAC WONT
                        i += 3
                    elif cmd == 0xFE:  # DONT
                        option = data[i + 2]
                        response.extend([0xFF, 0xFC, option])  # IAC WONT
                        i += 3
                    else:
                        i += 1
                else:
                    i += 1
            else:
                i += 1
        
        if response:
            sock.sendall(bytes(response))
        
        return data
    except:
        return b""

try:
    sock = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
    sock.settimeout(5)
    sock.connect((target, port))
    
    print("Connected to telnet service")
    print("Handling negotiations...")
    
    # Handle initial negotiations
    for _ in range(3):
        data = handle_telnet_negotiation(sock)
        if data and not data.startswith(b'\xff'):
            print(f"Received: {data}")
        time.sleep(0.3)
    
    # Now try to login
    print("\nTrying login with root/root...")
    sock.sendall(b"root\n")
    time.sleep(0.5)
    data = handle_telnet_negotiation(sock)
    if data:
        print(f"Response: {data}")
    
    sock.sendall(b"root\n")
    time.sleep(0.5)
    data = handle_telnet_negotiation(sock)
    if data:
        print(f"Response: {data}")
    
    # Try a command
    print("\nTrying command 'id'...")
    sock.sendall(b"id\n")
    time.sleep(0.5)
    data = handle_telnet_negotiation(sock)
    if data:
        print(f"Output: {data}")
    
    sock.close()
    
except Exception as e:
    print(f"Error: {e}")
    import traceback
    traceback.print_exc()