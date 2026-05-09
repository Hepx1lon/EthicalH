# Internet Intelligence & Search Engines

A comparison of the core tools used to understand what is exposed on the public internet.

## Comparison Summary

| Feature | Shodan | Censys | FOFA | GreyNoise |
| :--- | :--- | :--- | :--- | :--- |
| **Primary Role** | Device Search | Infrastructure | Asset Mapping | Noise Filtering |
| **Method** | Active Scanning | Active Scanning | Active Scanning | Passive Listening |
| **Top Strength** | IoT & ICS/SCADA | Certificates/SSL | Fingerprinting | SOC Alert Triage |
| **Vibe** | "What's on this IP?" | "How's this built?" | "Where's this app?" | "Who's scanning?" |

---

## 1. Shodan
- **The "Google for IoT."**
- **Use Case:** Finding exposed hardware like webcams, routers, and industrial control systems (ICS).
- **Best For:** Identifying physical devices and grabbing basic service banners.

## 2. Censys
- **The Infrastructure Authority.**
- **Use Case:** Mapping an organization's entire attack surface.
- **Best For:** Finding hidden subdomains via SSL/TLS certificates and identifying "Shadow IT" (unauthorized cloud instances).

## 3. FOFA
- **The Fingerprint Specialist.**
- **Use Case:** Finding specific software versions and web frameworks globally.
- **Best For:** Rapidly locating vulnerable servers (e.g., all servers running a specific version of Apache or a CMS).

## 4. GreyNoise
- **The Anti-Scanner.**
- **Use Case:** Filtering out the "background noise" of the internet.
- **Best For:** SOC analysts who need to know if an IP is attacking *everyone* (mass scanner) or *just them* (targeted attack).
