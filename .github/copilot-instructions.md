# Project Guidelines

## Overview

This is a **standalone Liquibase migration project** for the ShareCart PostgreSQL schema. It is NOT a REST API — it exists solely to manage database schema evolution. See [docs/liquibase-project-guide.md](../docs/liquibase-project-guide.md) for full design rationale.

## Architecture

- Maven project with `liquibase-core` and `postgresql` dependencies
- SQL-based migrations under `src/main/resources/db/changelog/migrations/`
- YAML master changelog at `src/main/resources/db/changelog/db.changelog-master.yaml`
- Target database: PostgreSQL (requires `pgcrypto` extension for `gen_random_uuid()`)

## Migration Rules

- **SQL only** — never use Liquibase XML changesets for DDL
- **Never edit** a migration file after it has been applied outside local throwaway development
- **Every schema change** gets a new file with the next sequential number
- **Never reuse** migration numbers or insert files in the middle of history
- **One logical change** per migration file
- Keep migrations small, readable, and reviewable

## File Naming Convention

Use incremental numeric prefixes with descriptive kebab-case names:

```
NNN-description.sql
```

Examples: `008-add-list-description.sql`, `009-add-item-priority.sql`

## SQL Style

- Uppercase SQL keywords (`CREATE TABLE`, `ALTER TABLE`, `NOT NULL`)
- Vertically aligned column definitions
- Explicit, named foreign keys
- Use `IF NOT EXISTS` only for extensions, not for tables
- Every SQL file must start with the Liquibase formatted SQL header:

```sql
--liquibase formatted sql

--changeset sharecart:NNN-description
--comment: Brief description of the change
```

## Adding a New Migration

1. Create `src/main/resources/db/changelog/migrations/NNN-description.sql`
2. Add the `--liquibase formatted sql` header with changeset and comment
3. Write the DDL statement(s)
4. Append an `include` entry to `db.changelog-master.yaml`
5. Never modify existing migration files

## Build & Run

```bash
mvn liquibase:update      # Apply pending migrations
mvn liquibase:updateSQL   # Dry run / preview SQL
mvn liquibase:status      # Check pending changesets
```

## Conventions

- This project does NOT use Spring Boot, JPA, or Hibernate
- No ORM-driven schema generation — Liquibase is the single source of truth for DDL
- Credentials live in `liquibase.properties` which is gitignored; use `liquibase.properties.template` as reference
- The `pgcrypto` extension must be enabled before any table using `gen_random_uuid()`
- Indexes for foreign key columns belong in dedicated migration files, separate from table creation
