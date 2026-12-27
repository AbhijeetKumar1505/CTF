# Security Assessment Automation Suite

Automated scripts for streamlining HackTheBox and penetration testing workflows.

## 📋 Overview

This suite provides automated reconnaissance, enumeration, and reporting for security assessments.

## 🚀 Quick Start

### Full Automated Assessment
```bash
./scripts/assess.sh <target-ip> [machine-name] [scan-type]
```

**Example:**
```bash
./scripts/assess.sh 10.129.125.16 Meow full
```

### Individual Scripts

#### 1. Automated Reconnaissance
```bash
./scripts/auto_recon.sh [quick|full|comprehensive] <target-ip>
```

**Scan Types:**
- `quick` - Top 1000 ports (fastest)
- `full` - All 65535 ports (recommended)
- `comprehensive` - All ports + service detection + scripts (slowest)

**Output:** Creates timestamped directory in `recon/` with:
- Ping results
- Nmap scan results
- Extracted open ports list

#### 2. Service Enumeration
```bash
./scripts/auto_enum.sh <target-ip> <recon-directory>
```

Automatically enumerates services based on discovered ports:
- FTP (21) - Anonymous login test
- SSH (22) - Key scanning
- Telnet (23) - Banner grabbing
- HTTP/HTTPS (80, 443, 8080, 8443) - Web enumeration
- SMB (139, 445) - Share enumeration
- And more...

**Output:** Creates `enumeration/` subdirectory with service-specific results

#### 3. Report Generation
```bash
./scripts/generate_report.sh <target-ip> <recon-directory> [machine-name]
```

Generates a structured Markdown report with:
- Executive summary template
- Methodology documentation
- Scan results
- Finding templates
- Assessment metadata

**Output:** Creates report in `reports/` directory

## 📁 Directory Structure

```
security-lab/
├── recon/                    # Reconnaissance data (auto-created)
│   └── <target>_<timestamp>/
│       ├── ping.txt
│       ├── nmap_*.txt
│       ├── open_ports.txt
│       └── enumeration/
│           └── <service>_<port>.txt
├── reports/                  # Generated reports (auto-created)
│   └── <target>_<date>/
│       └── assessment_report.md
├── scripts/                  # Automation scripts
│   ├── assess.sh            # Main orchestrator
│   ├── auto_recon.sh        # Reconnaissance
│   ├── auto_enum.sh         # Enumeration
│   ├── generate_report.sh   # Reporting
│   └── README_AUTOMATION.md # This file
└── assessments/              # Manual assessment reports
    └── htb-*/
```

## 🔄 Typical Workflow

### 1. Start Assessment
```bash
./scripts/assess.sh 10.129.125.16 Meow
```

### 2. Review Results
```bash
# View recon results
cat recon/10.129.125.16_*/nmap_full.txt

# View enumeration results
ls recon/10.129.125.16_*/enumeration/
```

### 3. Manual Testing
- Perform service-specific exploitation
- Capture flags
- Document findings

### 4. Update Report
```bash
# Edit the generated report
nano reports/10.129.125.16_*/assessment_report.md
```

### 5. Commit to Git
```bash
git add -A
git commit -m "Add assessment for Meow machine"
git push origin main
```

## 🛠️ Customization

### Adding New Service Enumerators

Edit `auto_enum.sh` and add a new case:

```bash
27017)  # MongoDB
    echo "[*] MongoDB enumeration"
    mongo --eval "db.adminCommand('ismaster')" "$TARGET:27017" > "$ENUM_DIR/mongodb_${PORT}.txt" 2>&1 || true
    ;;
```

### Modifying Report Template

Edit `generate_report.sh` to customize the report structure.

### Adding New Scan Types

Edit `auto_recon.sh` to add custom nmap configurations.

## 📊 Best Practices

1. **Always start with `quick` scan** for initial reconnaissance
2. **Use `full` scan** for thorough port discovery
3. **Use `comprehensive`** when time permits for maximum detail
4. **Review all results** before manual testing
5. **Document everything** - even "failed" attempts
6. **Update reports** with findings and flags
7. **Commit regularly** to preserve work

## 🔒 Security Notes

- All scripts are designed for **authorized testing only**
- VPN must be connected before running assessments
- Scripts include timeouts to prevent hanging
- Output is timestamped to avoid overwrites
- Sensitive data should be reviewed before committing

## 🐛 Troubleshooting

### "No route to host"
- Check VPN connection: `ip addr show tun0`
- Verify target is active on HackTheBox
- Ping target to confirm connectivity

### "Permission denied"
- Ensure scripts are executable: `chmod +x scripts/*.sh`
- Check output directory permissions

### "Command not found"
- Install missing tools: `sudo apt install <tool>`
- Verify tool is in PATH

### Scan taking too long
- Use `quick` scan type for faster results
- Reduce `--min-rate` in nmap commands
- Stop and restart with different parameters

## 📚 Examples

### Example 1: Quick Assessment
```bash
./scripts/assess.sh 10.129.125.16 Meow quick
```

### Example 2: Full Assessment with Machine Name
```bash
./scripts/assess.sh 10.129.125.127 Fawn full
```

### Example 3: Manual Workflow
```bash
# Step 1: Recon
./scripts/auto_recon.sh full 10.129.125.16

# Step 2: Enumeration
./scripts/auto_enum.sh 10.129.125.16 recon/10.129.125.16_20261227_181500

# Step 3: Report
./scripts/generate_report.sh 10.129.125.16 recon/10.129.125.16_20261227_181500 Meow
```

## 🤝 Contributing

To add new automation:
1. Create script in `scripts/` directory
2. Make it executable: `chmod +x scripts/new_script.sh`
3. Document in this README
4. Test thoroughly
5. Commit to repository

---

**Version:** 1.0  
**Last Updated:** 2026-12-27  
**Maintainer:** Security Lab Team