# CONTEXT.md - Project Context Contract

> **Fill this file from:** `docs/PRD.md`, the current repository, confirmed answers, and verified tool output.
> **Purpose:** Give every coding agent the smallest complete context it needs without making it reread the entire PRD.
> **Evidence rule:** Label each statement `Confirmed`, `Proposed`, or `Open`. Never turn a guess into a product, security, or data decision.

## Fill This Document Prompt

```text
Read docs/PRD.md and inspect the repository before editing this file. Extract the product's purpose, users, constraints, stack facts, domain vocabulary, and decisions that affect implementation. Separate Confirmed facts from Proposed defaults and Open questions. Preserve meaningful PRD wording, resolve duplicates by pointing to the source of truth, and never invent pricing, permissions, retention, compliance, or success metrics. Record the exact source path or PRD section for material claims. Update context-pack.json status and lastGeneratedAt when this document is complete.
```

## Source of truth map

| Concern | Source of truth | Notes |
| :--- | :--- | :--- |
| Original product intent | `docs/PRD.md` | Preserve the uploaded brief |
| Product scope and non-goals | `docs/PRODUCT.md` | Confirmed after discovery |
| Requirement IDs and acceptance | `docs/REQUIREMENTS.md` | Trace each item to PRD evidence |
| User journeys and states | `docs/USER-FLOWS.md` | Include permission and failure paths |
| Build order | `docs/PLAN.md` | Vertical slices only |
| Visual and interaction rules | `docs/DESIGN.md` | Use semantic tokens |
| Runtime contracts | `docs/ARCHITECTURE.md`, `docs/API.md` | Conditional on app complexity |
| Data and access rules | `docs/DATABASE.md`, `docs/SECURITY.md` | Conditional; never assume ownership |

## Confirmed facts

- **Product:** [Confirmed name and one-sentence outcome]
- **Primary user:** [Confirmed user and context]
- **Core workflow:** [Confirmed workflow]
- **Stack facts:** [Only verified from package.json / repo]
- **External systems:** [Confirmed integrations or `None known`]
- **Data ownership:** [Confirmed user/workspace/public ownership or `Open`]
- **Success measures:** [Confirmed metrics or `Open`]

## Proposed defaults

| Default | Why it is reasonable | How to confirm or replace it |
| :--- | :--- | :--- |
| [Default] | [Evidence / convention] | [Owner and decision point] |

## Domain glossary

| Term | Meaning in this product | Avoid confusing it with |
| :--- | :--- | :--- |
| [Term] | [Definition] | [Related term] |

## Constraints and invariants

- [Constraint that must remain true]
- [Business rule that must be enforced]
- [Technical or design constraint]

## Open questions / blockers

- [ ] [Question, owner, and milestone required]

## Agent handoff summary

> Before coding, an agent should be able to answer: What are we building? For whom? What is explicitly out of scope? Which facts are verified? Which decisions are still blocked? Where should it look for the detailed contract?

[Write a short answer using links to the source documents above.]
