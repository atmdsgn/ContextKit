# USER-FLOWS.md - Journeys, States & Permissions

> **Fill this file from:** `docs/PRD.md`, `docs/PRODUCT.md`, and `docs/REQUIREMENTS.md`.
> **Purpose:** Make the behavior of every important journey explicit before an agent builds screens or APIs.

## Fill This Document Prompt

```text
Read docs/PRD.md, docs/PRODUCT.md, and docs/REQUIREMENTS.md. Model the 1-3 highest-value user journeys as numbered steps. For each journey, include entry conditions, happy path, loading, empty, validation error, server/network failure, unauthorized/forbidden behavior, success confirmation, cancellation/back navigation, and recovery. Identify who can do each action and what data changes. Do not invent screens or roles; mark missing decisions Open. Link each flow step to requirement IDs and the route/service that will eventually own it.
```

## Flow inventory

| ID | Journey | User | Primary outcome | Requirement IDs | Status |
| :--- | :--- | :--- | :--- | :--- | :--- |
| FLOW-001 | [Name] | [Role] | [Outcome] | FR-001 | Confirmed / Proposed |

## FLOW-001 - [Primary journey name]

- **Entry condition:** [What must be true]
- **Exit condition:** [What success means]
- **Actors and permissions:** [Who can act; ownership rules]
- **Route / entry point:** [Path or `TBD`]

### Happy path

1. **User:** [Action]
2. **System:** [Validation, data read/write, and response]
3. **User:** [Next action]
4. **System:** [Success state and durable outcome]

### State matrix

| State | Trigger | What the user sees | Recovery / next action |
| :--- | :--- | :--- | :--- |
| Loading | [Request in flight] | [Geometry-preserving skeleton / pending label] | Wait; prevent duplicate submit |
| Empty | [No data] | [Explanation + actionable CTA] | [CTA] |
| Validation error | [Invalid input] | [Field-level, preserved input] | Correct and retry |
| Server/network error | [Request fails] | [Plain-language message] | Retry without duplicate mutation |
| Unauthorized / forbidden | [No session / insufficient access] | [Redirect or 401/403 state] | Sign in / request access |
| Success | [Mutation completes] | [Confirmation + updated data] | Continue workflow |
| Cancelled | [User backs out] | [No unexpected data loss] | Resume or discard explicitly |

### Data and permission effects

- **Reads:** [Data]
- **Writes:** [Data]
- **Authorization check:** [Server-side rule or `Open`]
- **Audit / notification / external effect:** [Effect or `None known`]

## Cross-flow rules

- [Rule shared by multiple journeys]

## Unresolved flow decisions

- [ ] [Question / owner / requirement or flow affected]
