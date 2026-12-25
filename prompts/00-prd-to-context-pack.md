# 00 - PRD to Context Pack

## When to Use

Run this as the first coding-agent session after placing the product brief in `docs/PRD.md` (or supplying an equivalent PRD file). It turns product intent into a complete, project-specific context pack before application code is written.

## Inputs

- **PRD path:** `docs/PRD.md` or `[path to uploaded PRD]`
- **Existing repository:** current workspace, including `package.json`, source files, and current `git status`
- **Starter templates:** this `templates/` directory or the copied `docs/` files
- **Human decisions:** answers supplied after the agent identifies consequential unknowns

## Prompt

```markdown
Act as the context architect for an AI-built software project. The product brief is at `[PRD_PATH]`. Your job is to create the smallest complete set of project documents an implementation agent needs. Do not write product code, scaffold features, install dependencies, or make external mutations in this session.

## 1. Establish evidence before writing

1. Read the complete PRD, preserving its original intent and meaningful constraints.
2. Inspect the current repository, `package.json`, existing docs, source layout, configuration, and `git status`.
3. Separate every material statement into:
   - **Confirmed:** directly stated in the PRD, verified in the repo, or explicitly decided by a human.
   - **Proposed:** a reversible default that helps the project move forward.
   - **Open:** a decision the agent must not invent, especially money, permissions, ownership, retention, compliance, or safety.
4. Preserve unrelated user work. Do not overwrite a document that contains project-specific content without showing the conflict and asking for direction.

## 2. Choose the context pack

Recommend one tier based on real scope:

- **Tier 1:** static / landing / portfolio; product, context, flows, design, plan.
- **Tier 2:** interactive product; Tier 1 + requirements, tokens, components.
- **Tier 3:** accounts or persistence; Tier 2 + architecture, API, database, security, testing, env.
- **Tier 4:** payments, AI APIs, uploads, multi-tenancy, or high-impact data; Tier 3 + operations, decisions, integration contracts, webhook/idempotency rules.

Use the smallest tier that covers the PRD. If a conditional document is not needed, keep a one-line `Not applicable` decision in `CONTEXT.md` rather than generating speculative detail.

## 3. Generate / tailor documents

Fill each selected template from the PRD and repository facts. Every document must:

- start from the template's `Fill This Document Prompt`;
- contain project-specific content, not leftover generic examples;
- link requirements, flows, decisions, code locations, and PRD evidence where relevant;
- label Confirmed, Proposed, and Open decisions;
- avoid duplicate sources of truth by linking to the owning document;
- state concrete acceptance or verification criteria.

Required order:

1. `docs/PRD.md` - preserve or import the original brief.
2. `docs/CONTEXT.md` - evidence, glossary, constraints, and open questions.
3. `docs/PRODUCT.md` - users, journeys, MVP, and explicit non-goals.
4. `docs/REQUIREMENTS.md` - stable requirement IDs and Given/When/Then criteria.
5. `docs/USER-FLOWS.md` - happy paths plus loading, empty, error, unauthorized, and recovery states.
6. `docs/PLAN.md` - vertical slices mapped to requirement IDs.
7. `docs/DESIGN.md`, `docs/TOKENS.md`, and `docs/COMPONENTS.md` - only product-specific design decisions; use semantic tokens.
8. For Tier 3-4, `ARCHITECTURE.md`, `API.md`, `DATABASE.md`, `SECURITY.md`, `TESTING.md`, `.env.example`, `OPERATIONS.md`, and `DECISIONS.md` as applicable.
9. `AGENTS.md` - concise routing and hard rules; verify exact scripts and versions from the repo.
10. `context-pack.json` - set tier, document statuses, open questions, assumptions, and generation timestamp.

## 4. Stop for high-leverage questions

Before finalizing, ask at most 8 questions that materially affect scope, data ownership, authz, payments/credits, AI data handling, compliance, or irreversible architecture. If answers are unavailable, leave the decision Open and make the safe document explicit about the blocker.

## 5. Self-review

Check for:

- explicit v1 non-goals;
- no invented business, security, or compliance decisions;
- every Must requirement mapped to a flow or plan slice;
- every protected flow has an allow and deny case;
- every screen has loading, empty, error, success, and disabled states where applicable;
- no raw placeholders remain except intentional `[Open]` decisions;
- `AGENTS.md` remains concise and routes to the detailed docs;
- the context pack manifest agrees with the files that exist.

## 6. Report

Return:

1. recommended tier and why;
2. files created or updated;
3. confirmed facts, proposed defaults, and open decisions;
4. questions requiring human answers;
5. the first plan slice to implement after the context pack is approved.
```

## Output contract

The session is complete only when the generated project contains an updated `docs/context-pack.json`, a human-reviewable `docs/CONTEXT.md`, and a traceable set of docs appropriate to the selected tier. No implementation code should be changed by this prompt.
