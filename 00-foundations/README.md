# 00 - Foundations (Quick Reference)

Since you already have IT/Linux background, this is a refresher and gap-filler, not a full course.

## What to Verify You Know

- [ ] Bash scripting: loops, conditionals, pipes, redirects, process substitution
- [ ] File permissions, SUID/SGID, sticky bit, `/etc/passwd` and `/etc/shadow` format
- [ ] Networking: TCP 3-way handshake, UDP, CIDR/subnetting, DNS resolution, ARP
- [ ] Common ports: 21(FTP), 22(SSH), 25(SMTP), 53(DNS), 80(HTTP), 88(Kerberos), 110(POP3), 135(MSRPC), 139/445(SMB), 389(LDAP), 443(HTTPS), 636(LDAPS), 1433(MSSQL), 3306(MySQL), 3389(RDP), 5985(WinRM)
- [ ] Python basics: requests, sockets, subprocess, argparse, file I/O
- [ ] HTTP methods, status codes, headers, cookies, sessions
- [ ] Basic cryptography: symmetric vs asymmetric, hashing, PKI, TLS handshake

## Tools to Be Fluent With

| Tool | Purpose | Quick Test |
|------|---------|-----------|
| `grep/awk/sed/cut` | Text processing | Parse nmap output for open ports |
| `curl/wget` | HTTP from CLI | Send POST with custom headers |
| `ss/netstat` | Socket statistics | List listening services |
| `ip/ifconfig` | Network config | Identify interfaces and IPs |
| `ssh/scp/rsync` | Remote access/transfer | Port forwarding with `-L` and `-D` |
| `tmux/screen` | Terminal multiplexing | Run long scans without losing session |
| `vim/nano` | Editing | Edit configs on remote machines |
| `git` | Version control | Track your notes and scripts |

## Gap-Fill Resources

- OverTheWire Bandit (if any Linux CLI gaps): https://overthewire.org/wargames/bandit/
- Professor Messer Network+ (free YouTube): specific networking gaps only
- Python for Pentesters: automate-the-boring-stuff level + sockets + requests

## Time Investment

~1-2 weeks if gaps exist, skip entirely if confident. Test yourself on the checklist above.
