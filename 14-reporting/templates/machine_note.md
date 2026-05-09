---
type: machine
ip: {{ip}}
os: {{os}}
status: {{status}}
tags: #target #machine
date: {{date}}
---

# Machine: {{name}}

## 🛠️ Quick Info
- **IP:** `{{ip}}`
- **Hostname:** `{{hostname}}`
- **OS:** {{os}}
- **Status:** #active

## 🔍 Enumeration Summary

### Port Scan Results
```text
{{nmap_summary}}
```

### Services
| Port | Service | Version | Notes |
|------|---------|---------|-------|
|      |         |         |       |

## 💀 Exploitation Path
- [ ] Initial Access: 
- [ ] Privilege Escalation: 

## 📝 Findings Link
- 

## 📷 Screenshots
![[screenshots/{{name}}_initial_scan.png]]
