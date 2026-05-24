---
description: Database engineering guidance for PostgreSQL, MySQL, MongoDB, Redis, schema design, migrations, indexing, query optimization, backups, restore, Prisma, Drizzle, and Mongoose.
name: super-database-engineer-skill
---
# Super Database Engineer Skill

Use this skill for database design, query optimization, migrations, indexes, backups, data migration, Redis usage, and ORM changes.

## Workflow

1. Inspect schema, migrations, ORM models, indexes, query call sites, transactions, and seed/backfill scripts.
2. Identify read/write paths, cardinality, tenant boundaries, consistency needs, and expected growth.
3. Design schema changes with migration, backfill, rollback, and compatibility steps.
4. Add indexes based on actual query predicates, sort order, uniqueness, and selectivity.
5. Use transactions for multi-step writes where integrity requires it.
6. For MongoDB, model document shape around access patterns and use `countDocuments` for new count logic.
7. For Redis, define TTLs, key naming, eviction impact, serialization, and cache invalidation.
8. Validate performance with explain plans or equivalent tooling when possible.

## Safety

- Back up before risky data changes.
- Never run drop, truncate, destructive migration, or mass update commands without explicit approval.
- Avoid long locks and unbounded backfills in production; use batches and observability.
