# 13 - AI Security (Emerging)

LLM security testing, prompt injection, AI-assisted pentesting. Fastest-growing specialization.

## Subcategories

```
13-ai-security/
├── prompt-injection/    # LLM attack techniques
├── llm-testing/         # Testing AI systems
├── ai-assisted-pentest/ # Using AI as a pentest tool
├── mcp-security/        # MCP protocol attack surface
└── notes/               # Research notes
```

## Key Concepts

### OWASP LLM Top 10 (2025)
1. **LLM01: Prompt Injection** — #1 threat (73% prevalence in production)
2. **LLM02: Sensitive Information Disclosure** — Data leakage via LLM
3. **LLM03: Supply Chain Vulnerabilities** — Poisoned models/datasets
4. **LLM04: Data and Model Poisoning** — Training data manipulation
5. **LLM05: Improper Output Handling** — XSS/injection via LLM output
6. **LLM06: Excessive Agency** — Over-privileged AI agents
7. **LLM07: System Prompt Leakage** — Extracting system instructions
8. **LLM08: Vector and Embedding Weaknesses** — RAG manipulation
9. **LLM09: Misinformation** — Hallucination as attack vector
10. **LLM10: Unbounded Consumption** — Resource exhaustion

### MCP (Model Context Protocol) Attack Surface
- Tool poisoning via malicious MCP servers
- Cross-server privilege escalation
- Data exfiltration through tool calls
- Emerging area with minimal defenses

## AI-Assisted Pentesting Tools

| Tool | Purpose | Status |
|------|---------|--------|
| **PentestGPT** | LLM-powered pentest reasoning assistant | Open-source, actively developed |
| **HexStrike AI** | 150+ security tool integration via MCP | Open-source, emerging |
| **Claude/GPT-4** | PoC writing, CVE analysis, report drafting | Use as copilot |

## Practice

- OWASP LLM Top 10 study: https://genai.owasp.org/
- Gandalf (Lakera) — Prompt injection CTF
- HackAPrompt — Prompt injection challenges
- Build and test your own vulnerable LLM application
- Study real-world AI incidents (ATLAS MITRE)

## Time Investment

~2-3 weeks for fundamentals. This area is evolving rapidly — plan to revisit every few months. Highest skills gap in the market with lowest competition for practitioners.
