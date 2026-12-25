# OPERATIONS.md - Environment, Observability & Recovery

> **Applies to:** Projects that will be deployed, call external services, process user data, or need reliable troubleshooting.
> **Fill this file from:** `docs/PRD.md`, `docs/ARCHITECTURE.md`, `.env.example`, deployment configuration, and actual provider behavior.

## Fill This Document Prompt

```text
Read the PRD and inspect deployment scripts, package.json, environment validation, external providers, and database configuration. Document how to run the project locally, which environment variables exist and who owns them, what health signals and structured logs are required, how failures are diagnosed, how migrations and rollbacks work, and what the recovery path is. Use exact commands from the repository. Mark unknown provider limits or deployment choices Open; never invent a production guarantee.
```

## Environments

| Environment | Purpose | URL / identifier | Data policy | Deploy trigger |
| :--- | :--- | :--- | :--- | :--- |
| Local | Development and tests | [URL] | [Seeded / isolated] | Manual |
| Preview | Review changes | [URL pattern] | [Synthetic / isolated] | [Trigger] |
| Production | Real users | [URL] | [Retention / backup rule] | [Trigger + approval] |

## Runbook commands

| Task | Exact command | Expected signal |
| :--- | :--- | :--- |
| Install | `[command]` | [Result] |
| Start local app | `[command]` | [URL / health check] |
| Typecheck / lint / tests | `[commands]` | [Pass criteria] |
| Migrate database | `[command]` | [Migration result] |
| Build production bundle | `[command]` | [Artifact / result] |

## Configuration and secrets

- **Source of truth:** `.env.example` and `src/lib/env.ts`
- **Required variables:** [List or link]
- **Secret owner / rotation:** [Owner and cadence]
- **Never log:** [Tokens, credentials, private content, full prompts, payment data]

## Observability

- **Health check:** [Endpoint / command]
- **Structured events:** [Sign-in failures, authorization denials, jobs, provider errors, billing, data deletion]
- **Correlation ID:** [How requests/jobs are linked]
- **Alerts:** [Threshold, channel, owner]
- **User-safe errors:** [What users see vs. what logs contain]

## Recovery and change safety

- **Database backup / restore:** [Verified process]
- **Migration rollback:** [Forward fix / rollback rule]
- **External provider outage:** [Degraded mode / retry / communication]
- **Data export / deletion:** [Process]
- **Incident owner and escalation:** [Owner / contact]

## Open operations decisions

- [ ] [Decision, owner, deadline]
