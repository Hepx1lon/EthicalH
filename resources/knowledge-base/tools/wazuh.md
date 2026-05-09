# Wazuh: Open Source SIEM & XDR

Wazuh is an internal-facing security platform used to monitor and protect infrastructure from the inside.

## Core Capabilities

- **Endpoint Security (XDR):** Lightweight agents monitor for rootkits, malware, and suspicious processes.
- **Log Management (SIEM):** Aggregates and correlates logs from OS, apps, and network devices.
- **File Integrity Monitoring (FIM):** Alerts on unauthorized changes to sensitive system files.
- **Vulnerability Detection:** Scans for CVEs and missing security patches on endpoints.
- **Active Response:** Automatically blocks IPs or kills malicious processes upon detection.

---

## Architecture

1.  **Wazuh Agent:** Installed on endpoints (Linux, Windows, macOS).
2.  **Wazuh Server:** Analyzes data, decodes logs, and triggers alerts.
3.  **Wazuh Indexer:** Highly scalable search engine for storing and indexing alerts.
4.  **Wazuh Dashboard:** Web UI for visualization and incident response.

## Strategic Use Case

In a professional security workflow, Wazuh is the "Blue Team" counterpart to offensive tools. While you use Nmap/Metasploit to attack, Wazuh is what the defenders use to catch you. It provides deep visibility into cloud workloads (AWS/Azure/GCP) and containers (Docker/Kubernetes).
