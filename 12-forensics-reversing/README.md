# 12 - Forensics & Reverse Engineering

Memory forensics, disk analysis, malware RE, and binary exploitation.

## Subcategories

```
12-forensics-reversing/
├── memory-forensics/    # Volatility, memory dumps
├── disk-forensics/      # Autopsy, file carving
├── reverse-engineering/ # Ghidra, radare2, disassembly
├── malware-analysis/    # Static + dynamic analysis
├── binary-exploitation/ # Buffer overflow, ROP, pwntools
└── ctf-challenges/      # RE/forensics CTF practice
```

## Key Tools (Priority Order)

### Tier 1
| Tool | Purpose | Time to Learn |
|------|---------|--------------|
| **Ghidra** | Free RE/disassembly (NSA) | 1 week |
| **Volatility3** | Memory forensics framework | 4 hours |
| **Autopsy** | Disk image forensics (GUI) | 3 hours |
| **strings / file / xxd** | Quick static analysis | 30 min |
| **Binwalk** | Firmware extraction | 1 hour |

### Tier 2 - Reverse Engineering
| Tool | Purpose | Time to Learn |
|------|---------|--------------|
| **radare2 / Cutter** | Free RE framework + GUI | 1 week |
| **GDB + pwndbg** | Linux debugging + exploit dev | 4 hours |
| **x64dbg** | Windows debugging | 4 hours |
| **pwntools** | Python CTF exploit framework | 4 hours |
| **IDA Free** | Disassembler (limited free version) | 4 hours |

### Tier 2 - Forensics
| Tool | Purpose | Time to Learn |
|------|---------|--------------|
| **Sleuth Kit** | CLI disk forensics (underlying Autopsy) | 3 hours |
| **foremost / scalpel** | File carving from disk images | 1 hour |
| **Wireshark** | Network forensics (PCAP analysis) | Already covered |
| **REMnux** | Linux distro for malware analysis | Setup + explore |

## Practice

- **PicoCTF** — Excellent RE and forensics challenges
- **CyberDefenders** — Blue team forensics labs
- **Malware Traffic Analysis** — PCAP analysis exercises
- TryHackMe: "Intro to Digital Forensics", "Ghidra" rooms
- CTFtime.org: Filter for RE/forensics challenges

## Time Investment

~4-6 weeks to build basic competence. This is a deep specialization — learn the basics (Ghidra navigation, Volatility workflows, Autopsy disk analysis) and go deeper based on career direction.
