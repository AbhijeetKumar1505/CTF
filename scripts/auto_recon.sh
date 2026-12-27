#!/bin/bash
#
# Automated Reconnaissance Script
# Performs port scanning and service detection
#

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Configuration
SCAN_TYPE="${1:-quick}"  # quick, full, or comprehensive
TARGET="$2"

if [ -z "$TARGET" ]; then
    echo -e "${RED}Error: No target specified${NC}"
    echo "Usage: $0 [quick|full|comprehensive] <target-ip>"
    exit 1
fi

# Create output directory
TIMESTAMP=$(date +%Y%m%d_%H%M%S)
OUTPUT_DIR="/home/dexter/security-lab/recon/${TARGET}_${TIMESTAMP}"
mkdir -p "$OUTPUT_DIR"

echo -e "${GREEN}[*] Starting reconnaissance on $TARGET${NC}"
echo -e "${YELLOW}[*] Scan type: $SCAN_TYPE${NC}"
echo -e "${YELLOW}[*] Output directory: $OUTPUT_DIR${NC}"

# Phase 1: Host Discovery
echo -e "\n${GREEN}[+] Phase 1: Host Discovery${NC}"
ping -c 3 -W 2 "$TARGET" > "$OUTPUT_DIR/ping.txt" 2>&1 || true
if grep -q "0% packet loss" "$OUTPUT_DIR/ping.txt"; then
    echo -e "${GREEN}[+] Host is up (ICMP reachable)${NC}"
else
    echo -e "${YELLOW}[!] Host may be up but blocking ICMP${NC}"
fi

# Phase 2: Port Scanning
echo -e "\n${GREEN}[+] Phase 2: Port Scanning${NC}"
case $SCAN_TYPE in
    quick)
        echo "[*] Quick scan: Top 1000 ports"
        nmap -Pn --top-ports 1000 -oN "$OUTPUT_DIR/nmap_quick.txt" "$TARGET"
        ;;
    full)
        echo "[*] Full scan: All 65535 ports"
        nmap -Pn -p- --min-rate 1000 -oN "$OUTPUT_DIR/nmap_full.txt" "$TARGET"
        ;;
    comprehensive)
        echo "[*] Comprehensive scan: All ports + service detection + scripts"
        nmap -Pn -p- -sV -sC --min-rate 1000 -oN "$OUTPUT_DIR/nmap_comprehensive.txt" "$TARGET"
        ;;
    *)
        echo -e "${RED}Error: Invalid scan type. Use: quick, full, or comprehensive${NC}"
        exit 1
        ;;
esac

# Phase 3: Extract open ports
echo -e "\n${GREEN}[+] Phase 3: Extracting open ports${NC}"
OPEN_PORTS=$(grep -E "^[0-9]+/tcp.*open" "$OUTPUT_DIR"/nmap_*.txt | awk '{print $1}' | cut -d'/' -f1 | tr '\n' ',')
if [ -n "$OPEN_PORTS" ]; then
    echo -e "${GREEN}[+] Open ports found: $OPEN_PORTS${NC}"
    echo "$OPEN_PORTS" > "$OUTPUT_DIR/open_ports.txt"
else
    echo -e "${YELLOW}[!] No open ports found${NC}"
    echo "none" > "$OUTPUT_DIR/open_ports.txt"
fi

# Phase 4: Service Detection (if not already done)
if [[ ! "$SCAN_TYPE" == "comprehensive" ]]; then
    echo -e "\n${GREEN}[+] Phase 4: Service Detection${NC}"
    if [ -n "$OPEN_PORTS" ] && [ "$OPEN_PORTS" != "none" ]; then
        nmap -Pn -sV -p "$OPEN_PORTS" -oN "$OUTPUT_DIR/nmap_services.txt" "$TARGET"
    fi
fi

# Summary
echo -e "\n${GREEN}[*] Reconnaissance complete!${NC}"
echo -e "${GREEN}[*] Results saved to: $OUTPUT_DIR${NC}"
echo -e "\n${YELLOW}Files created:${NC}"
ls -lh "$OUTPUT_DIR"