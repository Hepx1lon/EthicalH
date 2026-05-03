# 04 - Web Application Testing

The highest-ROI skill area. Web vulnerabilities are found in virtually every engagement.

## Subcategories

```
04-web-application/
├── owasp-top10/         # One subdir per vulnerability class
├── api-security/        # REST, GraphQL, OAuth
├── burp-suite/          # Configs, extensions, techniques
├── sqli/                # SQL injection practice & notes
├── xss/                 # Cross-site scripting
├── ssrf/                # Server-side request forgery
├── ssti/                # Server-side template injection
├── auth-bypass/         # Authentication/authorization flaws
└── scripts/             # Custom web testing scripts
```

## Key Tools (Priority Order)

### Tier 1 - Non-Negotiable
| Tool | Purpose | Time to Learn |
|------|---------|--------------|
| **Burp Suite** | Web proxy, repeater, intruder, scanner | 2 weeks (ongoing) |
| **ffuf** | Fuzzing (dirs, params, vhosts) | 3 hours |
| **SQLMap** | Automated SQL injection | 4 hours |
| **feroxbuster** | Recursive directory enumeration | 2 hours |

### Tier 2 - Build Arsenal
| Tool | Purpose | Time to Learn |
|------|---------|--------------|
| **Caido** | Modern Burp alternative (lighter, faster) | 3 hours |
| **OWASP ZAP** | Free web scanner + proxy | 3 hours |
| **Arjun** | Hidden HTTP parameter discovery | 1 hour |
| **Postman** | API testing (import OpenAPI specs) | 2 hours |
| **wfuzz** | Advanced web fuzzing | 2 hours |
| **XSSer** | XSS automation | 1 hour |
| **jwt_tool** | JWT token testing | 2 hours |

## OWASP Top 10 (2025) - Study Order

| # | Vulnerability | Priority | Why |
|---|--------------|----------|-----|
| 1 | Broken Access Control | Critical | Most common finding |
| 2 | Cryptographic Failures | High | Data exposure |
| 3 | Injection (SQLi, SSTI, LDAP, etc.) | Critical | Classic, still prevalent |
| 4 | Insecure Design | Medium | Logic flaws |
| 5 | Security Misconfiguration | High | Low-hanging fruit |
| 6 | Vulnerable Components | High | Supply chain, outdated libs |
| 7 | Auth Failures | Critical | Session, password, MFA flaws |
| 8 | Software/Data Integrity Failures | Medium | Deserialization, CI/CD |
| 9 | Logging/Monitoring Failures | Low | Blue team focus |
| 10 | SSRF | High | Cloud metadata pivots |

## PortSwigger Academy Path (FREE - Do All of These)

Start in this order (most impactful first):
1. SQL Injection (all labs)
2. Authentication vulnerabilities
3. Access Control
4. XSS (reflected, stored, DOM)
5. SSRF
6. OS Command Injection
7. File Upload Vulnerabilities
8. SSTI (Server-Side Template Injection)
9. Directory Traversal
10. Business Logic Vulnerabilities
11. Information Disclosure
12. JWT Attacks
13. OAuth Authentication
14. Insecure Deserialization
15. XXE Injection

## Practice

- **PortSwigger Web Security Academy** — Do every single lab. Best free resource that exists.
- **DVWA** — Local practice (install on lab VM)
- **bWAPP** — Another intentionally vulnerable web app
- **TryHackMe**: "OWASP Top 10" room, "Burp Suite" module
- **HackTheBox**: Web challenges section

## Time Investment

~6-8 weeks for solid web app testing skills. PortSwigger Academy alone takes 4-6 weeks if done thoroughly. This is an area you'll keep deepening throughout your career.
