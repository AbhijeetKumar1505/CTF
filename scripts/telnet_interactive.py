#!/usr/bin/env python3
import telnetlib
import sys
import time

target = sys.argv[1] if len(sys.argv) > 1 else "10.129.125.16"

try:
    tn = telnetlib.Telnet(target, 23, timeout=10)
    
    # Read initial banner
    time.sleep(2)
    banner = tn.read_very_eager()
    print("Banner:", banner.decode('utf-8', errors='ignore'))
    
    # Try to login
    print("\nTrying login...")
    tn.write(b"root\n")
    time.sleep(1)
    response = tn.read_very_eager()
    print("Response:", response.decode('utf-8', errors='ignore'))
    
    tn.write(b"root\n")
    time.sleep(1)
    response = tn.read_very_eager()
    print("Response:", response.decode('utf-8', errors='ignore'))
    
    # Try a command
    tn.write(b"id\n")
    time.sleep(1)
    response = tn.read_very_eager()
    print("Command output:", response.decode('utf-8', errors='ignore'))
    
    tn.close()
    
except Exception as e:
    print(f"Error: {e}")
    import traceback
    traceback.print_exc()