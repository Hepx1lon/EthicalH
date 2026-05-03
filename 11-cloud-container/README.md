# 11 - Cloud & Container Security

AWS, Azure, GCP, and Kubernetes security testing. Fastest-growing area in pentesting.

## Subcategories

```
11-cloud-container/
├── aws/                 # IAM, S3, Lambda, metadata attacks
├── azure/               # Entra ID, managed identities
├── gcp/                 # Service accounts, GCS
├── kubernetes/          # RBAC, container escape, misconfig
├── docker/              # Container security, escape
└── scripts/             # Cloud enumeration scripts
```

## Key Tools (Priority Order)

### Tier 1
| Tool | Purpose | Time to Learn |
|------|---------|--------------|
| **ScoutSuite** | Multi-cloud security audit (AWS/Azure/GCP) | 3 hours |
| **Pacu** | AWS exploitation framework | 4 hours |
| **Prowler** | AWS/Azure/GCP CIS benchmarking | 2 hours |
| **Trivy** | Container/K8s/IaC vulnerability scanning | 2 hours |

### Tier 2 - AWS Specific
| Tool | Purpose | Time to Learn |
|------|---------|--------------|
| **enumerate-iam** | IAM permission enumeration | 1 hour |
| **pMapper** | IAM privilege escalation paths | 2 hours |
| **CloudSploit** | Cloud misconfiguration scanner | 2 hours |

### Tier 2 - Azure Specific
| Tool | Purpose | Time to Learn |
|------|---------|--------------|
| **ROADtools** | Entra ID enumeration + token manipulation | 3 hours |
| **AzureHound** | BloodHound collector for Azure | 2 hours |
| **MicroBurst** | PowerShell Azure attack scripts | 2 hours |

### Tier 2 - Kubernetes
| Tool | Purpose | Time to Learn |
|------|---------|--------------|
| **kube-bench** | K8s CIS benchmark compliance | 1 hour |
| **Kubescape** | K8s posture management | 2 hours |
| **Deepce** | Docker/container escape enumeration | 1 hour |

## Practice

- **CloudGoat** (Rhino Security Labs) — Vulnerable AWS environment (free)
- **flAWS.cloud** and **flAWS2.cloud** — AWS CTF challenges
- **AzureGoat** and **GCPGoat** — Vulnerable cloud environments
- **Kubernetes Goat** — K8s security learning
- HackTheBox: Cloud challenges section

## Time Investment

~4-6 weeks for one cloud provider + Kubernetes basics. Choose AWS first (largest market share and most learning resources). Add Azure if your target environment uses it.
