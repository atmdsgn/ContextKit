# API.md - API & Server Action Contracts

> **Applies to:** Projects with API routes, Server Actions, webhooks, background jobs, or external providers.
> **Fill this file from:** `docs/PRD.md`, `docs/REQUIREMENTS.md`, `docs/USER-FLOWS.md`, `docs/ARCHITECTURE.md`, and the actual code.

## Fill This Document Prompt

```text
Read the product and flow documents, then inspect the existing route handlers, Server Actions, validators, and services. Document only contracts that exist or are explicitly planned. For each endpoint/action record caller, authentication, authorization scope, input schema, success response, every expected error, side effects, idempotency, rate limits, and tests. Reuse the shared ApiResult shape from ARCHITECTURE.md. Never trust client-supplied identity or permissions. Mark planned contracts Proposed and unresolved security choices Open. Keep this document synchronized with code in the same task.
```

## Contract conventions

- **Authentication:** [Session mechanism and `requireAuth()` rule]
- **Authorization:** [Server-side ownership / workspace rule]
- **Validation:** [Zod schema location and unknown-field policy]
- **Response envelope:** `ApiResult<T>` from `docs/ARCHITECTURE.md`
- **Error messages:** Safe, actionable, and free of secrets or stack traces
- **Idempotency:** [Required for mutations, webhooks, payments, or `Not applicable`]

## Endpoint / action inventory

| ID | Method / action | Path | Caller | Authz scope | Status |
| :--- | :--- | :--- | :--- | :--- | :--- |
| API-001 | POST | `/[resource]` | [User role] | [Owner / workspace] | Planned |

## API-001 - [Name]

- **Requirement / flow:** [FR-001 / FLOW-001]
- **Input schema:** `[src/lib/validators/... ]`
- **Request example:**

```json
{}
```

- **Success response:**

```json
{ "ok": true, "data": {} }
```

- **Expected errors:** `VALIDATION_ERROR`, `UNAUTHENTICATED`, `FORBIDDEN`, `NOT_FOUND`, `[other]`
- **Side effects:** [DB writes, jobs, emails, credits, external calls]
- **Retry / idempotency:** [Rule]
- **Tests:** [Allow, deny, invalid input, failure, duplicate event]
