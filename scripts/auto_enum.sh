#!/bin/bash
#
# Automated Service Enumeration Script
# Performs service-specific enumeration based on discovered ports
#

set -e

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

TARGET="$1"
RECON_DIR="$2"

if [ -z "$TARGET" ] || [ -z "$RECON_DIR" ]; then
    echo -e "${RED}Error: Usage: $0 <target-ip> <recon-directory>${NC}"
    exit 1
fi

if [ ! -d "$RECON_DIR" ]; then
    echo -e "${RED}Error: Recon directory not found: $RECON_DIR${NC}"
    exit 1
fi

ENUM_DIR="${RECON_DIR}/enumeration"
mkdir -p "$ENUM_DIR"

echo -e "${GREEN}[*] Starting service enumeration on $TARGET${NC}"
echo -e "${YELLOW}[*] Using recon data from: $RECON_DIR${NC}"

# Read open ports
if [ ! -f "$RECON_DIR/open_ports.txt" ]; then
    echo -e "${RED}Error: open_ports.txt not found in recon directory${NC}"
    exit 1
fi

OPEN_PORTS=$(cat "$RECON_DIR/open_ports.txt")

if [ "$OPEN_PORTS" = "none" ] || [ -z "$OPEN_PORTS" ]; then
    echo -e "${YELLOW}[!] No open ports to enumerate${NC}"
    exit 0
fi

echo -e "${GREEN}[+] Open ports: $OPEN_PORTS${NC}"

# Enumerate each service
IFS=',' read -ra PORTS <<< "$OPEN_PORTS"

for PORT in "${PORTS[@]}"; do
    if [ -z "$PORT" ]; then continue; fi
    
    echo -e "\n${GREEN}[+] Enumerating port $PORT${NC}"
    
    case $PORT in
        21)  # FTP
            echo "[*] FTP enumeration"
            timeout 10 ftp -n "$TARGET" <<EOF > "$ENUM_DIR/ftp_${PORT}.txt" 2>&1 || true
user anonymous anonymous@example.com
binary
pass
ls -la
quit
EOF
            ;;
        22)  # SSH
            echo "[*] SSH enumeration"
            ssh-keyscan -t rsa,dsa,ecdsa,ed25519 "$TARGET" > "$ENUM_DIR/ssh_${PORT}.txt" 2>&1 || true
            ;;
        23)  # Telnet
            echo "[*] Telnet enumeration"
            timeout 5 bash -c "echo 'QUIT' | nc -w 3 $TARGET $PORT" > "$ENUM_DIR/telnet_${PORT}.txt" 2>&1 || true
            ;;
        25|110|143)  # Mail services
            echo "[*] Mail service enumeration"
            timeout 5 bash -c "echo 'QUIT' | nc -w 3 $TARGET $PORT" > "$ENUM_DIR/mail_${PORT}.txt" 2>&1 || true
            ;;
        53)  # DNS
            echo "[*] DNS enumeration"
            dig any "$TARGET" > "$ENUM_DIR/dns_${PORT}.txt" 2>&1 || true
            ;;
        80|443|8080|8443)  # HTTP/HTTPS
            echo "[*] Web service enumeration"
            curl -I -k "http://$TARGET:$PORT" > "$ENUM_DIR/http_${PORT}.txt" 2>&1 || true
            curl -s -k "http://$TARGET:$PORT" | head -100 > "$ENUM_DIR/http_body_${PORT}.txt" 2>&1 || true
            ;;
        139|445)  # SMB
            echo "[*] SMB enumeration"
            smbclient -L "//$TARGET/" -N > "$ENUM_DIR/smb_${PORT}.txt" 2>&1 || true
            ;;
        3306)  # MySQL
            echo "[*] MySQL enumeration"
            timeout 5 bash -c "echo 'QUIT' | nc -w 3 $TARGET $PORT" > "$ENUM_DIR/mysql_${PORT}.txt" 2>&1 || true
            ;;
        3389)  # RDP
            echo "[*] RDP enumeration"
            timeout 5 bash -c "echo '' | nc -w 3 $TARGET $PORT" > "$ENUM_DIR/rdp_${PORT}.txt" 2>&1 || true
            ;;
        *)
            echo "[*] Generic service enumeration on port $PORT"
            timeout 5 bash -c "echo '' | nc -w 3 $TARGET $PORT" > "$ENUM_DIR/generic_${PORT}.txt" 2>&1 || true
            ;;
    esac
    
    echo -e "${GREEN}[+] Port $PORT enumeration complete${NC}"
done

echo -e "\n${GREEN}[*] Service enumeration complete!${NC}"
echo -e "${GREEN}[*] Results saved to: $ENUM_DIR${NC}"
echo -e "\n${YELLOW}Files created:${NC}"
ls -lh "$ENUM_DIR"