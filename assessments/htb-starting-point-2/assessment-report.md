# Security Assessment Report
## HackTheBox Starting Point #2

**Date:** 2026-12-27  
**Target:** 10.129.125.127  
**Assessor:** OpenCode Security Agent  
**Authorization:** HackTheBox Platform (Lab Environment)

---

## Executive Summary

The target machine was assessed for security vulnerabilities. A critical misconfiguration was identified allowing anonymous FTP access, which exposed sensitive data. The assessment successfully captured the target flag through this vulnerability.

**Risk Rating:** HIGH  
**Flag Captured:** ✅ YES  
**Flag:** `035db21c8815200061c53e0536e44f815`

---

## Environment

### Tools Used
- **Nmap** 7.991 - Network discovery and security scanning
- **FTP client** - Service enumeration and data extraction
- **Netcat** - Service banner grabbing

### Target Environment
- **OS:** Linux (inferred from FTP server)
- **Services:** vsFTPd 3.0.3
- **Open Ports:** 21/tcp (FTP)

---

## Methodology

### Phase 1: Network Discovery
- **Action:** Full port scan (1-65535) using nmap
- **Result:** Single open port identified (21/tcp - FTP)
- **Scan Time:** 72.63 seconds
- **Command:** `nmap -Pn -p- --min-rate 1000 10.129.125.127`

### Phase 2: Service Enumeration
- **Action:** FTP service enumeration with anonymous credentials
- **Result:** Anonymous access permitted, file listing successful
- **Findings:** `flag.txt` (32 bytes) discovered in root directory

### Phase 3: Data Extraction
- **Action:** Retrieved flag.txt via anonymous FTP
- **Result:** Flag successfully extracted
- **Flag:** `035db21c881520061c53e0536e44f815`

---

## Findings

### Finding 1: Anonymous FTP Access (CRITICAL)

**Affected Asset:** 10.129.125.127:21/tcp (vsFTPd 3.0.3)  
**Vulnerability Category:** Security Misconfiguration  
**Severity:** HIGH  
**Confidence:** CONFIRMED

#### Description
The FTP service is configured to allow anonymous access without authentication. This permits any unauthenticated user to:
- List directory contents
- Download files
- Potentially upload files (depending on configuration)

#### Evidence
```
FTP Banner: 220 (vsFTPd 3.0.3)
Authentication: Anonymous access granted without credentials
Directory Listing:
  drwxr-xr-x    2 0        121          4096 Jun  4  2021 .
  drwxr-xr-x    2 0        121          4096 Jun  4  2021 ..
  -rw-r--r--    1 0        0              32 Jun  4  2021 flag.txt
```

#### Reproduction Procedure
```bash
# Connect to FTP service
ftp 10.129.125.127

# Login with anonymous credentials
Name: anonymous
Password: (any email or blank)

# List directory contents
ls -la

# Download sensitive file
get flag.txt
```

#### Impact
- **Confidentiality Loss:** Sensitive files accessible to unauthenticated users
- **Data Exposure:** Flag file (and potentially other sensitive data) exposed
- **Attack Surface:** Provides entry point for further attacks

#### Recommended Remediation

1. **Disable Anonymous Access:**
   ```bash
   # Edit /etc/vsftpd.conf
   anonymous_enable=NO
   
   # Restart service
   systemctl restart vsftpd
   ```

2. **Implement Strong Authentication:**
   - Use PAM authentication
   - Enforce strong password policies
   - Consider multi-factor authentication

3. **Restrict File Access:**
   - Implement proper file permissions
   - Use chroot restrictions
   - Enable logging and monitoring

4. **Network Segmentation:**
   - Restrict FTP access to specific IP ranges
   - Use firewall rules to limit exposure
   - Consider VPN-only access for administrative services

---

## Artifacts

### Assessment Directory
`/home/dexter/security-lab/assessments/htb-starting-point-2/`

### Files
- `nmap-full.txt` - Complete nmap scan results
- `flag.txt` - Captured flag (32 bytes)
- `assessment-report.md` - This report

### Evidence
- Nmap scan output showing port 21 open
- FTP banner and directory listing
- Flag content: `035db21c881520061c53e0536e44f815`

---

## Next Steps

### Immediate Actions
1. ✅ Assessment completed - flag captured
2. ✅ Evidence preserved in assessment directory
3. ✅ Report generated

### Recommended Follow-up
1. **For Lab Environment:**
   - Verify remediation steps if this were a production system
   - Test FTP configuration changes in isolated lab
   - Document secure FTP configuration baseline

2. **For Learning:**
   - Review vsFTPd security hardening guides
   - Study FTP protocol security considerations
   - Explore alternative secure file transfer protocols (SFTP, FTPS)

3. **For Future Assessments:**
   - Always test for anonymous access on file transfer services
   - Document all exposed data during initial enumeration
   - Consider running nuclei templates against FTP services

---

## Assessment Metadata

- **Start Time:** 2026-12-27 15:24 IST
- **End Time:** 2026-12-27 15:36 IST
- **Duration:** ~12 minutes
- **VPN:** HackTheBox OpenVPN (tun0: 10.10.15.129/23)
- **Network Latency:** ~308ms to target

---

## Disclaimer

This assessment was conducted in a controlled HackTheBox lab environment with explicit authorization. All findings are for educational and security improvement purposes only. The techniques demonstrated should only be used on systems you own or have explicit written permission to test.

---

**Report Generated:** 2026-12-27  
**Assessment Status:** ✅ COMPLETE  
**Flag Status:** ✅ CAPTURED