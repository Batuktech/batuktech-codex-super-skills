---
description: Architecture guidance for microservices, distributed systems, service boundaries, event-driven systems, queues, Kafka, RabbitMQ, NATS, gRPC, API gateways, DDD, idempotency, retries, and multi-tenant SaaS.
name: super-microservice-architect-skill
---
# Super Microservice Architect Skill

Use this skill for system design, service extraction, distributed architecture, event-driven design, API gateway design, and multi-tenant SaaS planning.

## Workflow

1. Start from business capabilities and data ownership, not infrastructure preferences.
2. Define service boundaries, owner teams, APIs, events, database ownership, and failure modes.
3. Prefer incremental extraction from monoliths with strangler patterns and compatibility layers.
4. Specify contracts: REST/OpenAPI, GraphQL schema, events, queues, gRPC, or shared libraries.
5. Design timeouts, retries, circuit breakers, idempotency keys, dead-letter queues, and backpressure.
6. Plan observability: logs, metrics, traces, correlation IDs, dashboards, and alerts.
7. Account for auth, authorization, tenant isolation, rate limits, data residency, and audit trails.
8. Include local development, deployment, rollback, and migration complexity in recommendations.

## Safety

- Do not recommend a big-bang rewrite unless the user explicitly asks and accepts the risk.
- Avoid shared database coupling unless required by the existing system.
- Call out operational cost and failure modes, not only ideal architecture.
