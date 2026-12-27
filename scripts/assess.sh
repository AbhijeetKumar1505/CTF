#!/bin/bash
#
# Main Assessment Automation Script
# Orchestrates the full assessment workflow
#

set -e

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LAB_DIR="/home/dexter/security-lab"

# Banner
echo -e "${BLUE}"
cat << "EOF"
╔═══════════════════════════════════════════════════════════════╗
║           Security Assessment Automation Suite                 ║
║                   HackTheBox Workflow                          ║
╚═══════════════════════════════════════════════════════════════╝
EOF
echo -e "${NC}"

# Usage
if [ $# -lt 1 ]; then
    echo -e "${RED}Error: No target specified${NC}"
    echo ""
    echo "Usage: $0 <target-ip> [machine-name] [scan-type]"
    echo ""
    echo "Arguments:"
    echo "  target-ip      Target IP address (required)"
    echo "  machine-name   Machine name (optional, default: Unknown)"
    echo "  scan-type      Scan type: quick|full|comprehensive (default: full)"
    echo ""
    echo "Examples:"
    echo "  $0 10.129.125.16 Meow full"
    echo "  $0 10.129.125.127 Fawn quick"
    echo ""
    exit 1
fi

TARGET="$1"
MACHINE_NAME="${2:-Unknown}"
SCAN_TYPE="${3:-full}"

echo -e "${GREEN}[*] Target: $TARGET${NC}"
echo -e "${GREEN}[*] Machine: $MACHINE_NAME${NC}"
echo -e "${GREEN}[*] Scan Type: $SCAN_TYPE${NC}"
echo ""

# Confirm before starting
read -p "$(echo -e ${YELLOW}Start assessment? [y/N]:${NC} )" -n 1 -r
echo
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo -e "${YELLOW}Assessment cancelled${NC}"
    exit 0
fi

# Phase 1: Reconnaissance
echo -e "\n${BLUE}════════════════════════════════════════════════════════════${NC}"
echo -e "${BLUE}PHASE 1: RECONNAISSANCE${NC}"
echo -e "${BLUE}════════════════════════════════════════════════════════════${NC}\n"

"$SCRIPT_DIR/auto_recon.sh" "$SCAN_TYPE" "$TARGET"

# Find the most recent recon directory
RECON_DIR=$(ls -dt "$LAB_DIR"/recon/${TARGET}_* 2>/dev/null | head -1)

if [ -z "$RECON_DIR" ]; then
    echo -e "${RED}Error: Recon directory not found${NC}"
    exit 1
fi

echo -e "\n${GREEN}[+] Recon complete: $RECON_DIR${NC}"

# Phase 2: Service Enumeration
echo -e "\n${BLUE}════════════════════════════════════════════════════════════${NC}"
echo -e "${BLUE}PHASE 2: SERVICE ENUMERATION${NC}"
echo -e "${BLUE}════════════════════════════════════════════════════════════${NC}\n"

"$SCRIPT_DIR/auto_enum.sh" "$TARGET" "$RECON_DIR"

# Phase 3: Generate Initial Report
echo -e "\n${BLUE}════════════════════════════════════════════════════════════${NC}"
echo -e "${BLUE}PHASE 3: REPORT GENERATION${NC}"
echo -e "${BLUE}════════════════════════════════════════════════════════════${NC}\n"

"$SCRIPT_DIR/generate_report.sh" "$TARGET" "$RECON_DIR" "$MACHINE_NAME"

# Summary
echo -e "\n${GREEN}════════════════════════════════════════════════════════════${NC}"
echo -e "${GREEN}ASSESSMENT AUTOMATION COMPLETE${NC}"
echo -e "${GREEN}════════════════════════════════════════════════════════════${NC}\n"

echo -e "${YELLOW}Next Steps:${NC}"
echo "1. Review reconnaissance results: $RECON_DIR"
echo "2. Perform manual service testing and exploitation"
echo "3. Capture flags and document findings"
echo "4. Update the generated report with findings"
echo "5. Commit results to Git repository"
echo ""

echo -e "${YELLOW}Generated Files:${NC}"
echo "- Recon data: $RECON_DIR"
echo "- Enumeration: $RECON_DIR/enumeration"
echo "- Report: $LAB_DIR/reports/"
echo ""

echo -e "${GREEN}[*] Happy hacking! 🎯${NC}"