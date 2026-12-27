#!/bin/bash
#
# Automated Assessment Report Generator
# Creates structured reports from assessment data
#

set -e

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

TARGET="$1"
RECON_DIR="$2"
MACHINE_NAME="${3:-Unknown}"

if [ -z "$TARGET" ] || [ -z "$RECON_DIR" ]; then
    echo -e "${RED}Error: Usage: $0 <target-ip> <recon-directory> [machine-name]${NC}"
    exit 1
fi

REPORT_DIR="/home/dexter/security-lab/reports/${TARGET}_$(date +%Y%m%d)"
mkdir -p "$REPORT_DIR"

REPORT_FILE="$REPORT_DIR/assessment_report.md"

echo -e "${GREEN}[*] Generating assessment report for $TARGET${NC}"

# Start building the report
cat > "$REPORT_FILE" <<EOF
# Security Assessment Report
## HackTheBox - $MACHINE_NAME

**Date:** $(date +%Y-%m-%d)  
**Target:** $TARGET  
**Machine Name:** $MACHINE_NAME  
**Assessor:** OpenCode Security Agent  
**Authorization:** HackTheBox Platform (Lab Environment)

---

## Executive Summary

This report documents the security assessment of the target machine $TARGET ($MACHINE_NAME).

**Assessment Status:** 🔄 IN PROGRESS  
**Flags Captured:** Pending

---

## Environment

### Tools Used
- **Nmap** $(nmap --version 2>&1 | head -1 | awk '{print $2}') - Network discovery and security scanning
- **Manual Testing** - Service enumeration and exploitation

### Target Environment
- **OS:** $(grep -i "linux\|ubuntu\|debian" "$RECON_DIR"/nmap_*.txt 2>/dev/null | head -1 || echo "Unknown")
- **Services:** $(cat "$RECON_DIR/open_ports.txt" 2>/dev/null || echo "Unknown")

---

## Methodology

### Phase 1: Network Discovery
EOF

# Add nmap results
if [ -f "$RECON_DIR/nmap_full.txt" ]; then
    echo '```' >> "$REPORT_FILE"
    cat "$RECON_DIR/nmap_full.txt" >> "$REPORT_FILE"
    echo '```' >> "$REPORT_FILE"
fi

cat >> "$REPORT_FILE" <<EOF

### Phase 2: Service Enumeration
EOF

# Add enumeration results
if [ -d "$RECON_DIR/enumeration" ]; then
    for file in "$RECON_DIR/enumeration"/*.txt; do
        if [ -f "$file" ]; then
            PORT=$(basename "$file" | grep -oE '[0-9]+' | head -1)
            echo -e "\n#### Port $PORT\n" >> "$REPORT_FILE"
            echo '```' >> "$REPORT_FILE"
            cat "$file" >> "$REPORT_FILE"
            echo '```' >> "$REPORT_FILE"
        fi
    done
fi

cat >> "$REPORT_FILE" <<EOF

---

## Findings

### Finding Template

**Affected Asset:** $TARGET  
**Vulnerability Category:** [Category]  
**Severity:** [Critical/High/Medium/Low]  
**Confidence:** [CONFIRMED/LIKELY/POSSIBLE]

#### Description
[Detailed description of the vulnerability]

#### Evidence
[Evidence from scans and testing]

#### Impact
[Potential impact]

#### Recommended Remediation
[Suggested fixes]

---

## Artifacts

### Assessment Directory
\`$RECON_DIR\`

### Files
- Reconnaissance data
- Service enumeration results
- This report

---

## Assessment Metadata

- **Start Time:** $(date +%Y-%m-%d\ %H:%M:%S)
- **VPN:** HackTheBox OpenVPN
- **Method:** Automated reconnaissance + manual testing

---

**Report Generated:** $(date +%Y-%m-%d)  
**Assessment Status:** 🔄 IN PROGRESS
EOF

echo -e "${GREEN}[*] Report generated: $REPORT_FILE${NC}"
echo -e "${YELLOW}[*] Edit the report to add findings and flags${NC}"