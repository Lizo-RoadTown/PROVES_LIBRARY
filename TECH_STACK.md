# PROVES Library — Full Tech Stack Inventory

> Generated 2026-05-10. Sources: manifest files (`package.json`, `requirements*.txt`, `pyproject.toml`, `Dockerfile`, `docker-compose.yml`, `vercel.json`, `netlify.toml`, `.env.example`) across the repo.

---

## Frontend — Curation Dashboard (`curation_dashboard/`)

Separate GitHub repo, deployed on Vercel → `https://proves-curation-dashboard.vercel.app/`

- **Framework:** Vite 6.3.5 + React 18.3.1, TypeScript
- **UI primitives:** Radix UI (full suite — accordion, dialog, dropdown, popover, select, tabs, tooltip, etc.)
- **MUI:** `@mui/material` 7.3.5 + `@mui/icons-material` (alongside Radix)
- **Styling:** Tailwind CSS 4.1.12 (`@tailwindcss/vite` plugin), `tailwind-merge`, `class-variance-authority`, `tw-animate-css`, `next-themes`
- **Forms / interaction:** `react-hook-form`, `react-dnd` + `react-dnd-html5-backend`, `cmdk`, `input-otp`, `vaul`, `sonner`
- **Data viz / 3D:** `3d-force-graph` 1.73, `three` 0.170, `recharts` 2.15, `react-resizable-panels`, `embla-carousel-react`, `react-slick`, `react-responsive-masonry`
- **Animation:** `motion` 12.23
- **Backend client:** `@supabase/supabase-js` 2.90, `pg` (direct Postgres)
- **Surfaces:** `App.tsx` — Mission Control, Library, Admin
- **Deploy:** `vercel.json` — Vite framework, SPA rewrites

---

## Backend / APIs

### Extraction API (`extraction-api/`)

- **Framework:** FastAPI + uvicorn (Python 3.12)
- **Role:** Thin queueing layer — inserts URLs into `urls_to_process`; `worker.py` consumes
- **Deps:** psycopg 3, supabase-py, langchain, langchain-anthropic, langgraph, langgraph-checkpoint-postgres, beautifulsoup4
- **Container:** `Dockerfile` (port 8080) + `docker-compose.yml`
- **Modules:** `app.py`, `worker.py`, `task_builder.py`, `processors/` (base, web)

### PROVES_NOTION (`PROVES_NOTION/`)

- **Hybrid Vercel + Netlify deploy** — `vercel.json` crons (`/api/auto_promote` every 5 min) + `netlify.toml` function rewrites
- **API:** `auto_promote.py`, `notion_webhook.py`
- **Deps:** `psycopg[binary]`, `notion-client`

---

## Agentic Orchestration

- **Core stack:** LangChain 0.3 + LangGraph 0.2 + langchain-anthropic + `langgraph-checkpoint-postgres`
- **Deep Agents:** `deepagents>=0.1.0` middleware (TodoList, Filesystem, SubAgent)
- **Pipeline (per CLAUDE.md):** Extractor (Sonnet) → Validator (Haiku) → Storage (Haiku)
- **Agent definitions:** `.deepagents/agents/extraction_agent.yaml`, contracts in `.deepagents/AGENT_CONTRACTS.md`
- **Production code:** `production/core/` (domain, repositories, tests), `production/curator/`, `production/Version 3/`
- **Curator agent:** `curator-agent/TRACING_GUIDE.md` only — appears mostly docs, no manifest
- **Embeddings/ML:** sentence-transformers, openai (optional), pgvector
- **AST parsing:** tree-sitter (python, cpp) for risk scanner
- **Browser automation:** playwright
- **Observability:** LangSmith (`LANGCHAIN_TRACING_V2`)

---

## MCP Server (`mcp-server/`)

- **Framework:** fastmcp (Python 3.10+)
- **Module:** `proves_mcp.server:main` → entry `server.py`; also `config.py`, `db.py`, `external.py`, `registry.py`
- **Deps:** psycopg 3, pgvector, pyyaml, pydantic-settings, httpx
- **Container:** `Dockerfile` + `docker-compose.yml` (port 8000, prod + dev hot-reload profiles)
- **Source registry:** `source_registry.yaml`

---

## Database — Supabase (`supabase/`)

- **Project:** `guigtpwxlqwueylbbcpx` (Postgres + pgvector)
- **Migrations:** 42 files; latest `20260115191105_teams_and_batch_claims.sql` (teams, batch claims, tenant isolation, org auth, sandbox auto-admin, epistemics review view)
- **Tooling:** `migrate.ps1` (Python + psycopg2 direct executor — no clipboard/browser), `config.toml`, `setup_supabase.ps1`, `verify_setup.ps1`
- **Root devDeps:** `supabase` CLI 2.72, `pg` 8.17, `dotenv`

---

## DevOps / Deploy

| Surface | Host | Trigger |
|---|---|---|
| Curation dashboard | Vercel | Push to dashboard repo `main` |
| PROVES_NOTION promote API | Vercel cron (5 min) | `/api/auto_promote` |
| Notion webhook | Netlify function | `/webhook/notion` |
| Extraction API | Docker (self-hosted) | `docker-compose up` |
| MCP server | Docker (self-hosted) | `docker-compose up` |
| Supabase | Managed | `migrate.ps1` |
| GitHub Pages | `.github/workflows/pages.yml` | CI |

---

## External Integrations (per `.env.example`)

- **LLM:** Anthropic (Claude Sonnet 4.5 primary), OpenAI optional
- **Tracing:** LangSmith
- **Sources:** Notion API, Google Drive/Docs/Sheets, Discord bot, GitHub
- **Email:** Resend

---

## Scripts / Tooling

- **PowerShell:** `supabase/migrate.ps1`, `supabase/setup_supabase.ps1`, `supabase/verify_setup.ps1`, 11 mermaid/markdown fixers in `ps_scripts/`, `scripts/check_jobs.ps1`, `scripts/check_sources.ps1`, `scripts/apply-theme.ps1`
- **Python diagnostics in `scripts/`:** auth flow, epistemics, evidence, jobs, oauth, policies, sources, staging, rendering checks
- **Lint/quality:** black, ruff, mypy, pytest (+asyncio, +cov)

---

## Cross-Project Connection Map

```
   Sources (Notion / Drive / GitHub / Discord / web)
        │
        ▼
  PROVES_NOTION webhook ──► Vercel cron auto_promote ──┐
        │                                              │
        ▼                                              ▼
  Extraction API (FastAPI)  ──►  urls_to_process  ──►  Supabase Postgres + pgvector
        │                                              ▲
        ▼                                              │
  Worker (LangGraph: Extractor → Validator → Storage) ─┤
                                                       │
  MCP Server (fastmcp) ◄────── queries ────────────────┤
                                                       │
  Curation Dashboard (Vite/React) ◄──── reads/writes ──┘
        ▲
        └── Mission Control · Library · Admin surfaces
```

---

## What's Working (verified by manifests/configs)

- ✅ Curation dashboard — built, deployed to Vercel, current Supabase client
- ✅ Extraction API — Dockerized, healthcheck wired, queueing model documented in `app.py`
- ✅ MCP server — packaged via hatchling, dual prod/dev compose profiles, source registry present
- ✅ Supabase — 42 migrations applied through 2026-01-15, automated `migrate.ps1`
- ✅ Notion auto-promote — Vercel cron live every 5 min
- ✅ LangGraph + Deep Agents pipeline deps installed (langgraph 0.2.62, deepagents)
- ⚠️ `curator-agent/` — **only contains `TRACING_GUIDE.md`**, no code/manifest — likely consolidated into `production/`
- ⚠️ `PROVES_AI/` — **docs only**, no code

---

## Quick Reference — Key Versions

| Layer | Tech | Version |
|---|---|---|
| Frontend | React | 18.3.1 |
| Frontend | Vite | 6.3.5 |
| Frontend | Tailwind | 4.1.12 |
| Frontend | MUI | 7.3.5 |
| Frontend | Three.js | 0.170 |
| Backend | Python | 3.10 – 3.12 |
| Backend | FastAPI | ≥0.109 (extraction-api), 0.128 (root) |
| Agents | LangGraph | 0.2.62 |
| Agents | LangChain | 0.3.18 |
| Agents | langchain-anthropic | 0.3.5 |
| Agents | deepagents | ≥0.1.0 |
| MCP | fastmcp | ≥0.1.0 |
| DB | Supabase CLI | 2.72.8 |
| DB | psycopg | 3.2.4 / 3.2.12 |
| DB | pgvector | ≥0.2.0 |
