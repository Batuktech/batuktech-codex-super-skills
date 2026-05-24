---
description: Security review guidance for code, APIs, auth, multi-tenant SaaS, dependency audit, secrets management, OWASP risks, cloud, Docker, Kubernetes, Linux hardening, and deployment configs.
name: super-security-review-skill
---
# Super Security Review Skill

Use this skill for security reviews, threat modeling, auth reviews, dependency audits, API security, cloud/container security, and SaaS tenant isolation checks.

## Workflow

1. Identify assets, trust boundaries, roles, permissions, data classes, and attacker capabilities.
2. Inspect auth, authorization, session handling, tenant filtering, input validation, output encoding, secrets, logging, and dependency usage.
3. Check common risks: broken access control, injection, XSS, CSRF, SSRF, insecure CORS, deserialization, path traversal, open redirects, and secret exposure.
4. Review deployment configs: TLS, headers, cookies, container privileges, exposed ports, environment variables, IAM, and backups.
5. Prioritize findings by exploitability and impact.
6. Provide concrete fixes and tests.

## Safety

- Never print secrets or private keys.
- Do not run destructive security tooling or invasive scans without explicit approval.
- Do not claim compliance certification; report technical evidence and gaps.
