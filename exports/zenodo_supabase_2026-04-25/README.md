# Open Source CubeSat Library — Database Schema Archive

**For the Interface Anchored Knowledge Mapping System**

**Archive date:** 2026-04-25
**Author:** Elizabeth Osborn

## Contents

| File | Description |
|------|-------------|
| `schema.sql` | Full PostgreSQL schema dump (DDL only — no user data) |
| `migrations/` | Versioned migration files in chronological order |
| `consolidated_migrations_001_to_015.sql` | Squashed history of early migrations |
| `config.toml` | Supabase project configuration |
| `SUPABASE_README.md` | Original Supabase folder README |

## What This Is

This archive captures the complete database schema for an open source CubeSat library system — the Interface Anchored Knowledge Mapping System. The schema implements:

- **Coupling extraction** entities and relationships (interface-anchored)
- **Four epistemic dimensions** (Contact, Directionality, Temporality, Formalizability) as required metadata
- **Three-agent pipeline** state (Extractor → Validator → Storage)
- **Tenant isolation** (per-team workspaces with row-level security)
- **Human-in-the-loop review** workflow (staging → verification → promotion)

## What This Is Not

This archive does **not** contain:
- Actual extracted data (rows in tables)
- User accounts, sessions, or authentication tokens
- Database roles or credentials
- Application source code

Schema only — for reproducibility and citation of the data model itself.

## Restoring

```bash
# Apply schema to a fresh PostgreSQL instance
psql -U postgres -d new_database -f schema.sql

# Or apply migrations sequentially (preferred for evolution history)
for f in migrations/*.sql; do psql -U postgres -d new_database -f "$f"; done
```

## License

Licensed under the Apache License, Version 2.0. You are free to use, modify, and
distribute this schema design, including commercially, provided you retain the
copyright and license notices. See the LICENSE file at the repository root.

If you use this schema in your work, please cite it — see CITATION.cff at the
repository root.

For collaboration inquiries: lizocontactinfo@gmail.com
