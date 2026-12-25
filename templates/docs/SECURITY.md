# SECURITY.md - Threat Model & Security Contract

> **Applies to:** Any project handling accounts, user data, uploads, payments, AI providers, or private content. Use it for simpler projects too, marking sections `Not applicable` with a reason.
> **Fill this file from:** `docs/PRD.md`, `docs/CONTEXT.md`, `docs/ARCHITECTURE.md`, `docs/API.md`, `docs/DATABASE.md`, and actual integrations.

## Fill This Document Prompt

```text
Read the PRD and inspect the repository and integrations. Identify assets, actors, trust boundaries, sensitive data, abuse cases, and the impact of compromise. Document concrete controls for authentication, authorization, input validation, file uploads, secrets, logging, rate limits, AI prompt/data handling, payments, webhooks, and deletion/retention. Distinguish Confirmed controls from Proposed controls and Open decisions. For every protected action, define an allow test and a deny test. Do not claim compliance or invent a regulation unless the PRD explicitly names it.
```

## Security summary

- **Risk owner:** [Person / team]
- **Highest-impact asset:** [Asset]
- **Highest-risk action:** [Action]
- **Authentication:** [Mechanism / status]
- **Authorization model:** [User / workspace / role / public]
- **Data sensitivity:** [Public / internal / confidential / regulated; explain]
- **Compliance commitments:** [Named requirement or `None stated`]

## Trust boundaries and assets

| Boundary / asset | Threat | Control | Verification |
| :--- | :--- | :--- | :--- |
| [Browser -> server] | [Threat] | [Server-side control] | [Test / check] |

## Required controls

- **Identity and sessions:** [Session expiry, CSRF, password/OAuth rules]
- **Authorization:** [Server-side ownership / role checks; never trust client IDs]
- **Input and output:** [Zod, length limits, encoding, safe rendering]
- **Uploads:** [MIME/size validation, malware scanning, storage isolation, signed URL expiry]
- **Secrets:** [Env validation, no client exposure, rotation owner]
- **Abuse controls:** [Rate limits, quotas, lockouts, AI spend limits]
- **AI data handling:** [Provider retention, prompt injection boundaries, redaction, human review]
- **Payments / webhooks:** [Signature verification, idempotency, replay handling]
- **Logging:** [Security events, redaction, retention]
- **Deletion / retention:** [User-visible deletion, cascade/soft delete, backups]

## Security test matrix

| Scenario | Expected result | Automated test / evidence |
| :--- | :--- | :--- |
| Unauthenticated request | 401 / redirect; no data leak | [Test] |
| Authenticated user reads another owner's data | 403 or indistinguishable 404 | [Test] |
| Invalid or oversized input | Validation error; no partial write | [Test] |
| Duplicate webhook / mutation | One durable effect | [Test] |

## Open security decisions

- [ ] [Decision, owner, deadline]
