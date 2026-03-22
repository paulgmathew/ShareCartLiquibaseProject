# ShareCart Liquibase Project

Database migration project for the ShareCart PostgreSQL schema. This project is the **single source of truth** for all DDL changes — no ORM-driven schema generation.

## Prerequisites

- Java 21+
- Maven 3.9+
- PostgreSQL 15+ (with `pgcrypto` extension available)

## Project Structure

```
src/main/resources/
  liquibase.properties              # Connection config (do NOT commit credentials)
  db/changelog/
    db.changelog-master.yaml        # Master changelog — ordered entry point
    migrations/
      001-enable-pgcrypto.sql       # Enable pgcrypto extension
      002-create-users.sql          # Users table
      003-create-shopping-lists.sql # Shopping lists table
      004-create-list-members.sql   # List members with unique constraint
      005-create-items.sql          # Items table
      006-create-item-history.sql   # Item history table
      007-create-indexes.sql        # Performance indexes
```

## Configuration

Edit `src/main/resources/liquibase.properties` with your database connection details:

```properties
url=jdbc:postgresql://localhost:5432/sharecart
username=sharecart
password=your_password
```

## Running Migrations

### Apply all pending migrations

```bash
mvn liquibase:update
```

### Preview pending changes (dry run)

```bash
mvn liquibase:updateSQL
```

### Check migration status

```bash
mvn liquibase:status
```

### Rollback last changeset

```bash
mvn liquibase:rollbackCount -Dliquibase.rollbackCount=1
```

## Schema Overview

| Table            | Description                                      |
|------------------|--------------------------------------------------|
| `users`          | Application users with email/password            |
| `shopping_lists` | Shopping lists owned by users                    |
| `list_members`   | Many-to-many membership with roles               |
| `items`          | Items within shopping lists                      |
| `item_history`   | Historical record of items used per user         |

## Adding a New Migration

1. Create a new SQL file with the next sequential number:
   ```
   src/main/resources/db/changelog/migrations/008-your-change-description.sql
   ```

2. Use the Liquibase formatted SQL header:
   ```sql
   --liquibase formatted sql

   --changeset sharecart:008-your-change-description
   --comment: Description of the change
   ALTER TABLE ...;
   ```

3. Add the file to `db.changelog-master.yaml`:
   ```yaml
   - include:
       file: db/changelog/migrations/008-your-change-description.sql
   ```

4. **Never** edit a previously applied migration file.

5. Test on a clean database and on a database at the current version.

## Spring Boot Integration

If the ShareCart REST API consumes this schema, configure it as follows:

```properties
spring.liquibase.change-log=classpath:db/changelog/db.changelog-master.yaml
spring.liquibase.enabled=true
spring.jpa.hibernate.ddl-auto=none
```

Never use `ddl-auto=update` when Liquibase owns the schema.

## Migration Rules

- SQL-based migrations only — no Liquibase XML changesets for DDL
- One migration per logical change
- Incremental numeric prefixes (`001-`, `002-`, ...)
- Never reuse migration numbers
- Never modify applied migrations
- Never insert migrations in the middle of history
