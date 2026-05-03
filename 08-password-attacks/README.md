# 08 - Password Attacks

Offline cracking, online brute forcing, spraying, and wordlist management.

## Subcategories

```
08-password-attacks/
├── cracking/            # Hashcat, John the Ripper
├── online-brute/        # Hydra, Medusa, Kerbrute
├── spraying/            # Password spraying techniques
├── wordlists/           # Custom lists, rules, generation
└── scripts/             # Custom password tools
```

## Key Tools (Priority Order)

### Tier 1
| Tool | Purpose | Time to Learn |
|------|---------|--------------|
| **Hashcat** | GPU-accelerated hash cracking (300+ types) | 4 hours |
| **John the Ripper** | CPU-based cracking, diverse formats | 3 hours |
| **Hydra** | Online brute force (50+ protocols) | 2 hours |
| **hash-identifier / hashid** | Identify hash types | 30 min |

### Tier 2
| Tool | Purpose | Time to Learn |
|------|---------|--------------|
| **Kerbrute** | Kerberos user enum + spraying | 1 hour |
| **CeWL** | Custom wordlist from website content | 1 hour |
| **CUPP** | Target-aware wordlist generation | 1 hour |
| **Mentalist** | GUI wordlist rule builder | 1 hour |
| **CrackStation / hashes.com** | Online rainbow table lookup | Quick use |

## Hashcat Quick Reference

```bash
# Identify hash type
hashid 'HASH_HERE'
hash-identifier

# Common hash modes
# 0 = MD5, 100 = SHA1, 1000 = NTLM, 1800 = sha512crypt
# 3200 = bcrypt, 5600 = NTLMv2, 13100 = Kerberoast
# 18200 = AS-REP Roast

# Dictionary attack
hashcat -m 1000 hashes.txt /usr/share/wordlists/rockyou.txt

# With rules
hashcat -m 1000 hashes.txt rockyou.txt -r /usr/share/hashcat/rules/best64.rule

# Brute force (mask)
hashcat -m 1000 hashes.txt -a 3 ?u?l?l?l?d?d?d?s

# Show cracked
hashcat -m 1000 hashes.txt --show

# Mask charset: ?l=lower ?u=upper ?d=digit ?s=special ?a=all
```

## Essential Wordlists

| Wordlist | Location / Source | Use Case |
|----------|------------------|----------|
| **rockyou.txt** | `/usr/share/wordlists/rockyou.txt` (Kali) | General password cracking |
| **SecLists** | `apt install seclists` → `/usr/share/seclists/` | Everything: passwords, dirs, users, fuzzing |
| **RockYou2024** | Download separately (~100GB) | Large-scale cracking |
| **CeWL output** | Generate per target | Target-specific words |
| **Hashcat rules** | `/usr/share/hashcat/rules/` | `best64.rule`, `rockyou-30000.rule` |

## Practice

- TryHackMe: "Crack the Hash" room, "Hydra" room
- HackTheBox: Machines with hash cracking steps
- Create test hashes and crack them with different modes

## Time Investment

~1-2 weeks. Hashcat and John are straightforward once you understand hash types and modes. The skill is knowing which attack type to use and managing wordlists effectively.
