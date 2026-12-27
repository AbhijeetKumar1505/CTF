# Security Lab - CTF & Penetration Testing

A comprehensive security research and penetration testing laboratory environment for learning, CTF challenges, and security assessments.

## 🎯 Purpose

This repository serves as:
- **CTF Challenge Workspace** - HackTheBox, TryHackMe, and other CTF platforms
- **Security Research** - Vulnerability analysis and exploitation techniques
- **Penetration Testing** - Authorized security assessments and methodology development
- **Learning Environment** - Hands-on security tool practice and skill development

## 📁 Repository Structure

```
security-lab/
├── assessments/       # Completed security assessments and reports
│   └── htb-starting-point-2/
│       ├── assessment-report.md
│       ├── flag.txt
│       └── nmap-full.txt
├── labs/             # Lab configurations and VPN configs
├── projects/         # Ongoing security projects
├── reports/          # Formal security reports
├── evidence/         # Evidence and screenshots (gitignored)
├── scripts/          # Custom security scripts and automation
├── research/         # Security research and notes
└── wordlists/        # Custom wordlists (gitignored by default)
```

## 🛠️ Tools & Environment

### Installed Tools
- **Nmap** - Network discovery and security scanning
- **Nuclei** - Vulnerability scanner with template-based detection
- **OWASP ZAP** - Web application security testing
- **Strix** - Application security testing framework

### Environment
- **Platform:** Kali Linux Rolling (WSL2)
- **Python:** 3.14.10
- **VPN:** OpenVPN for HackTheBox connectivity

## 🚀 Quick Start

### Connecting to HackTheBox
```bash
# Connect to HTB VPN
sudo openvpn --config labs/htb-us-starting-point-2.ovpn --daemon

# Verify connection
ping 10.129.125.127
```

### Running a Basic Assessment
```bash
# Port scan
nmap -Pn -p- --min-rate 1000 <target-ip>

# Service enumeration
nmap -Pn -sV -sC -p <ports> <target-ip>

# Vulnerability scan
nuclei -u <target-url> -t cves/
```

## 📊 Assessment Workflow

1. **Reconnaissance** - Port scanning, service discovery
2. **Enumeration** - Service-specific enumeration and fingerprinting
3. **Vulnerability Analysis** - Identify and validate security issues
4. **Exploitation** - Capture flags or demonstrate impact (authorized only)
5. **Reporting** - Document findings with evidence and remediation

## 🎯 Completed Challenges

| Challenge | Platform | Difficulty | Date | Flag |
|-----------|----------|------------|------|------|
| Fawn #2 | HackTheBox | Easy | 2026-12-27 | ✅ |
| Meow #1 | HackTheBox | Easy | 2026-12-27 | ✅ |

## 🔒 Security & Ethics

### Authorization Required
- Only test systems you own or have explicit written permission to test
- All assessments in this repo are conducted in authorized lab environments
- HackTheBox, TryHackMe, and similar platforms provide legal practice environments

### Responsible Disclosure
- Report vulnerabilities to vendors through responsible channels
- Never exploit systems without authorization
- Follow all applicable laws and terms of service

### Sensitive Data
- VPN configs, credentials, and keys are excluded via `.gitignore`
- Never commit secrets, passwords, or sensitive evidence
- Use environment variables for API keys and tokens

## 📝 Reporting Template

Each assessment includes:
- **Executive Summary** - High-level findings and risk assessment
- **Methodology** - Step-by-step approach and tools used
- **Findings** - Detailed vulnerability analysis with evidence
- **Remediation** - Specific fixes and security recommendations
- **Artifacts** - Scan results, screenshots, and proof-of-concept code

## 🔗 Resources

### Learning Platforms
- [HackTheBox](https://www.hackthebox.com/) - Starting Point and machines
- [TryHackMe](https://tryhackme.com/) - Guided learning paths
- [OverTheWire](https://overthewire.org/wargames/) - Wargames for beginners

### Security Tools Documentation
- [Nmap Reference Guide](https://nmap.org/book/man.html)
- [Nuclei Templates](https://docs.projectdiscovery.io/templates/overview)
- [OWASP ZAP Documentation](https://www.zaproxy.org/docs/)

### Vulnerability Databases
- [CVE](https://cve.mitre.org/) - Common Vulnerabilities and Exposures
- [Exploit-DB](https://www.exploit-db.com/) - Exploits and security papers
- [OWASP](https://owasp.org/) - Web security standards

## 🤝 Contributing

This is a personal learning repository, but suggestions and improvements are welcome:
1. Fork the repository
2. Create a feature branch
3. Submit a pull request

## 📄 License

This repository is for educational and authorized security testing purposes only. Use the techniques and tools demonstrated here responsibly and legally.

---

**Maintainer:** AbhijeetKumar1505  
**Last Updated:** 2026-12-27  
**Status:** Active Learning Environment