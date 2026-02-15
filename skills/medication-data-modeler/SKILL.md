---
name: medication-data-modeler
description: Use when updating medication tracker entities, database schema, and repository mappings for medication, schedule, and dose logs.
---

# Medication Data Modeler

## When to use
- User asks to add or change fields in medication/schedule/log models.
- User requests schema migrations or repository mapping updates.

## Workflow
1. Update domain model types in `app/lib/domain/models/`.
2. Update table constants in `app/lib/data/db/tables/`.
3. Update DB creation/migration in `app/lib/data/db/app_database.dart`.
4. Update repository mappings in `app/lib/data/repositories/`.
5. Update tests touching serialization and CRUD.

## Safety checks
- Keep model names and table column constants aligned.
- Store all timestamps as ISO-8601 strings.
- Prefer additive migrations for existing installs.

## References
- Schema details: `references/schema.md`

