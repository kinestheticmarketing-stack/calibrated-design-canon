# SECURITY_PLAYBOOK

## Agent-era security rules (2026-11-30)
1. Any app with logins, payments or more than one customer's data gets a hunt-and-validate security audit before its first customer and before each release. Hunters search wide; a fresh verifier for each candidate tries to disprove it, and the checker is never the finder. Surviving findings are proven with a local test in a separate session, then fixed; the test stays.
2. Exploits are never run against anything live.
3. One audit run does not find everything. Security audits are a named, scheduled job, never part of an ordinary pass.
4. Installing a third-party skill, MCP server or tool is a harness change: Auditor first, its SKILL.md or README read before the first run, run on Opus. Haiku never runs third-party scripts.
5. Full computer access only for apps you wrote, and never in an app that reads outside content (scraped posts, emails, web pages).
6. Artifacts are hosted pages. No secret, key, token or server address goes into one.
7. Public repositories hold nothing that reveals infrastructure: no addresses, server layout or deploy paths beyond what is deliberately generic. Agents can read every line of public code.
8. Free trials of paid tools go on a capped virtual card that locks when the trial ends.
Source for rule 1's hunter/validator split: Cloudflare security-audit-skill (github.com/cloudflare/security-audit-skill, open source, MIT).
