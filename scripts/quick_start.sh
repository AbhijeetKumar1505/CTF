#!/bin/bash
#
# Quick Start Guide for Assessment Automation
#

cat << "EOF"
╔═══════════════════════════════════════════════════════════════╗
║        Security Assessment Automation - Quick Start            ║
╚═══════════════════════════════════════════════════════════════╝

🚀 GETTING STARTED
==================

1. CONNECT TO VPN
   ----------------
   sudo openvpn --config labs/htb-us-starting-point-2.ovpn --daemon
   
   Verify: ping 10.129.125.16

2. RUN AUTOMATED ASSESSMENT
   -------------------------
   ./scripts/assess.sh <target-ip> [machine-name] [scan-type]
   
   Examples:
   ./scripts/assess.sh 10.129.125.16 Meow full
   ./scripts/assess.sh 10.129.125.127 Fawn quick

3. REVIEW RESULTS
   ---------------
   # View recon data
   ls recon/
   cat recon/<target>_<timestamp>/nmap_full.txt
   
   # View enumeration results
   ls recon/<target>_<timestamp>/enumeration/
   
   # View generated report
   ls reports/
   nano reports/<target>_<date>/assessment_report.md

4. MANUAL TESTING
   ---------------
   - Perform service-specific exploitation
   - Capture flags
   - Document findings in report

5. COMMIT TO GIT
   --------------
   git add -A
   git commit -m "Add assessment for <machine-name>"
   git push origin main

📚 INDIVIDUAL SCRIPTS
=====================

# Quick scan (top 1000 ports)
./scripts/auto_recon.sh quick <target-ip>

# Full scan (all 65535 ports)
./scripts/auto_recon.sh full <target-ip>

# Comprehensive scan (all ports + services + scripts)
./scripts/auto_recon.sh comprehensive <target-ip>

# Service enumeration
./scripts/auto_enum.sh <target-ip> <recon-directory>

# Generate report
./scripts/generate_report.sh <target-ip> <recon-directory> [machine-name]

📖 DOCUMENTATION
================
- Full guide: scripts/README_AUTOMATION.md
- Main script: scripts/assess.sh
- Examples in README.md

🔒 SECURITY NOTES
=================
- Only test systems you own or have permission to test
- All assessments in authorized lab environments
- VPN must be connected before running
- Review results before committing

🎯 TIPS
=======
- Start with 'quick' scan for speed
- Use 'full' for thorough discovery
- Use 'comprehensive' when time permits
- Always review and document findings
- Commit work regularly

EOF