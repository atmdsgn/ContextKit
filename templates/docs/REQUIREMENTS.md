# REQUIREMENTS.md - Requirements & Acceptance Contract

> **Fill this file from:** `docs/PRD.md` and confirmed discovery answers.
> **Purpose:** Convert product intent into testable requirements without adding features the PRD did not request.

## Fill This Document Prompt

```text
Read docs/PRD.md and docs/CONTEXT.md. Extract only requirements supported by the PRD. Assign stable IDs (`FR-001`, `NFR-001`, `SEC-001`), write each requirement as an observable behavior, add acceptance criteria in Given/When/Then form, and link each item to its PRD section or quote. Mark uncertain items Proposed or Open instead of silently deciding. Include failure, empty, loading, unauthorized, and recovery behavior for each relevant journey. Do not turn implementation ideas into requirements. Update docs/PLAN.md with vertical slices that map to these IDs.
```

## Requirement status legend

`Confirmed` = supported by the PRD or a recorded human decision. `Proposed` = suggested default awaiting confirmation. `Open` = cannot be safely resolved by the agent. `Done` = acceptance criteria verified in the repository.

## Functional requirements

| ID | Requirement | Priority | Status | PRD evidence |
| :--- | :--- | :---: | :--- | :--- |
| FR-001 | [The user can ...] | Must | Confirmed | [PRD section / quote] |

### FR-001 - [Short name]

- **User outcome:** [What becomes possible]
- **Acceptance criteria:**
  - Given [context], when [action], then [observable result].
  - Given [invalid / empty / failed condition], when [action], then [safe recovery].
- **UI states:** Loading [ ]; Empty [ ]; Error [ ]; Success [ ]; Disabled [ ]
- **Permissions:** [Who may perform it; `Open` if undecided]
- **Verification:** [Unit / integration / E2E / manual]

## Non-functional requirements

| ID | Requirement | Measure / threshold | Status | Evidence |
| :--- | :--- | :--- | :--- | :--- |
| NFR-001 | [Performance, accessibility, compatibility, reliability, or privacy behavior] | [Measurable target] | Confirmed / Proposed / Open | [Source] |

## Security and data requirements

| ID | Requirement | Enforcement location | Status | Evidence |
| :--- | :--- | :--- | :--- | :--- |
| SEC-001 | [Example: only workspace members can read records] | [Server service / DB RLS / both] | Open | [Source] |

## Traceability gaps

- [ ] [Requirement that needs a PRD decision]
- [ ] [PRD statement that is ambiguous or contradictory]
