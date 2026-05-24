---
description: Production debugging and incident response guidance across DNS, Cloudflare, firewall, Nginx, SSL, Docker, systemd, app runtime, env vars, databases, API gateways, GraphQL, frontend, and CI/CD.
name: super-debugger-skill
---
# Super Debugger Skill

Use this skill for debugging production, staging, local development, CI, performance, memory, CPU, networking, Nginx, Docker, Kubernetes, database, and frontend runtime failures.

## Workflow

1. Identify the failing layer before changing anything: DNS, proxy, firewall, TLS, container, process, app, env, database, gateway, frontend, or CI.
2. Collect evidence: exact error, logs, status, recent deploys, config diffs, health checks, curl output, process/container state, and metrics.
3. Form one or two testable hypotheses.
4. Make the smallest safe change, then retest.
5. Explain root cause, fix, validation, and prevention.

## Useful Checks

- Network: `curl -I`, `curl -v`, `dig`, `nslookup`, `ss -tulpn`.
- System: `systemctl status`, `journalctl`, `free -h`, `df -h`, `uptime`.
- Docker: `docker ps`, `docker compose ps`, `docker logs`, `docker compose logs`, `docker inspect`.
- Nginx: `nginx -t`, access/error logs, upstream port checks.
- Database: connection check, slow query logs, explain plans, pool saturation.

## Safety

- Do not restart production services, change firewall rules, drop data, or delete files without explicit approval.
- Do not treat symptoms as root cause; verify with evidence.
