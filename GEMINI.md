# EthicalH - Ethical Hacking Learning Environment

This repository serves as a personal study environment and structured learning path for ethical hacking, penetration testing, and offensive security. It's designed to guide individuals with an IT/Linux background through various phases of ethical hacking, from foundational concepts to advanced specializations. All resources, including code, machines, targets, networks, data, and values, are intended to be self-owned property for safe practice.

## Directory Structure

The repository is organized into distinct directories, each corresponding to a specific phase or domain within ethical hacking, ensuring a clear and progressive learning journey.

| Dir | Domain | Phase |
|---|---|---|
| `00-foundations/` | Linux, networking, scripting refresher | Reference |
| `01-reconnaissance/` | OSINT, passive recon, footprinting | Phase 1 |
| `02-scanning-enumeration/` | Port scanning, service/host enumeration | Phase 1 |
| `03-vulnerability-analysis/` | Vuln scanning, CVE research | Phase 2 |
| `04-web-application/` | OWASP Top 10, API security, Burp Suite | Phase 2 |
| `05-exploitation/` | Metasploit, manual exploitation, payloads | Phase 2 |
| `06-post-exploitation/` | Privesc, lateral movement, persistence | Phase 3 |
| `07-active-directory/` | AD attacks, Kerberos, ADCS, BloodHound | Phase 3 |
| `08-password-attacks/` | Hashcat, John, spraying, cracking | Phase 2 |
| `09-wireless-network/` | WiFi attacks, MITM, packet analysis | Phase 4 |
| `10-social-engineering/` | Phishing, SE toolkit, pretexting | Phase 4 |
| `11-cloud-container/` | AWS/Azure/GCP, Kubernetes security | Phase 5 |
| `12-forensics-reversing/` | Memory forensics, RE, malware analysis | Phase 5 |
| `13-ai-security/` | LLM security, prompt injection, AI tools | Phase 5 |
| `14-reporting/` | Report writing, findings documentation | Ongoing |
| `resources/knowledge-base/` | Research summaries, platform rankings, tool deep-dives | Reference |
| `labs/` | Home lab configs, VM setups | Setup |
| `resources/` | Wordlists, cheatsheets, references | Reference |

## Learning Path

The `LEARNING_PATH.md` file provides a detailed, ordered curriculum designed to be followed sequentially. It emphasizes building foundational methodology first, then progressing through phases based on the usefulness and return on investment (ROI) of the skills.

**Key Principles:**
*   **Sequential Phases:** Each phase builds upon the previous one.
*   **ROI-Driven Order:** Items within each phase are ordered by highest ROI.
*   **Focused Practice:** Time estimates are provided, assuming dedicated practice.
*   **Reporting:** Encourages writing reports for every completed machine/lab to build reporting skills.
*   **No Skipping Phase 1:** Methodology is prioritized over tool memorization.

## Usage

To effectively use this repository:
1.  **Follow the `LEARNING_PATH.md`:** Adhere to the ordered curriculum, marking tasks as `[x]` upon completion.
2.  **Set up your Lab:** Utilize the `labs/` directory for guidance on setting up virtual environments like VirtualBox, Kali Linux VMs, and vulnerable machines (e.g., Metasploitable 2).
3.  **Utilize Resources:** Refer to the `resources/` directory for wordlists, cheatsheets, bookmarks, and other reference materials.
4.  **Practice Reporting:** Develop strong reporting skills by documenting findings and engagement notes in the `14-reporting/` directory.
5.  **Certification Roadmap:** The `LEARNING_PATH.md` also outlines a recommended certification roadmap (e.g., eJPT, PNPT, CPTS, OSCP+, CRTP) to validate acquired skills.

This environment is designed to be a comprehensive guide for aspiring and practicing ethical hackers to systematically develop their offensive security skills.
