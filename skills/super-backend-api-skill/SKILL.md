---
description: Backend/API engineering guidance for REST APIs, Node.js, Express, Fastify, NestJS, validation, auth, webhooks, workers, Redis, queues, object storage, and integrations.
name: super-backend-api-skill
---
# Super Backend API Skill

Use this skill for backend API design and implementation when no more specific skill applies.

## Workflow

1. Inspect framework, routing, dependency injection, configuration, validation, logging, tests, and database access patterns.
2. Define the contract first: endpoint, method, request schema, response schema, errors, auth, authorization, pagination, rate limits, and idempotency.
3. Validate all inputs at boundaries. Normalize data before service logic.
4. Keep controllers/resolvers thin; put business rules in services or domain modules.
5. Handle authorization and tenant isolation before reading or mutating data.
6. Use clear errors without leaking secrets or internals.
7. For integrations and webhooks, verify signatures, handle retries, deduplicate events, and make writes idempotent.
8. For workers and queues, define retry policy, dead-letter behavior, observability, and backpressure.
9. Add tests for success, validation failure, auth failure, and important edge cases.

## Safety

- Never log secrets, tokens, full payment payloads, or private user data.
- Do not run destructive database commands without explicit approval.
- Ask before changing public API contracts or auth behavior.
