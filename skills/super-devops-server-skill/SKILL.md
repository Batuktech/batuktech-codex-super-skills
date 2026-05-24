---
description: DevOps and server administration guidance for Docker, Compose, Kubernetes, Helm, Terraform, Ansible, Ubuntu VPS deployment, Nginx, SSL/TLS, Certbot, Cloudflare, CI/CD, systemd, PM2, DNS, and firewalls.
name: super-devops-server-skill
---
# Super DevOps Server Skill

Use this skill for deployment plans, Docker Compose, Kubernetes, Terraform, Ansible, Ubuntu VPS setup, Nginx reverse proxies, SSL/TLS, CI/CD, and server operations.

## Workflow

1. Inspect existing deploy files, package scripts, Dockerfiles, compose files, CI configs, infrastructure code, and README docs.
2. State assumptions: OS, provider, domain, app ports, database, secrets, traffic, and rollback needs.
3. Prefer simple Docker Compose on a VPS unless Kubernetes or Terraform is justified.
4. Include environment variables, secrets handling, health checks, logging, backup, and rollback.
5. For Nginx, include proxy headers, WebSocket support, upload limits, timeouts, and `nginx -t`.
6. For SSL, prefer Certbot or Cloudflare Origin Certificates depending on architecture.
7. For CI/CD, use least-privilege tokens and clear deploy gates.
8. Verify with config validation, health endpoints, logs, and smoke tests.

## Safety

- Never change firewall rules, restart production services, delete volumes, or prune Docker resources without explicit approval.
- Do not print secrets.
- Include rollback and backup steps before risky operations.
