---
name: prd-context-pack
description: Turn a product requirements document into a traceable project context pack for AI coding agents before implementation begins.
metadata:
  short-description: Generate project context from a PRD
---

# PRD Context Pack

Use this skill when a project has a PRD or product brief and the next goal is to prepare the repository for an AI coding agent. It applies to new projects and to existing repositories that lack reliable product, requirements, flow, architecture, or security context.

## Outcome

Create or update the tier-appropriate documents in `docs/`, preserve the original PRD, and leave a machine-readable `docs/context-pack.json` manifest. Do not write application features during context generation.

## Operating rules

- Read the complete PRD and inspect the repository before drafting.
- Label decisions `Confirmed`, `Proposed`, or `Open`.
- Never invent consequential product, permission, data ownership, payment, retention, compliance, or safety rules.
- Use the smallest context pack that covers the product; mark irrelevant conditional docs `Not applicable`.
- Keep one source of truth per concern and link documents instead of copying rules.
- Preserve user changes and report conflicts before overwriting project-specific content.
- Use stable requirement IDs and map them to flows, plan slices, and verification.
- Every relevant flow must describe loading, empty, error, success, unauthorized, and recovery behavior.
- Every protected operation needs both an allow test and a deny test in the security/testing docs.

## Workflow

1. Read `docs/PRD.md` or the supplied PRD, then inspect `git status`, `package.json`, and the source tree.
2. Recommend Tier 1-4 and explain the evidence.
3. Fill `CONTEXT.md`, `PRODUCT.md`, `REQUIREMENTS.md`, `USER-FLOWS.md`, and `PLAN.md` first.
4. Fill design docs for every UI project and backend/security/operations docs for the selected tier.
5. Update `AGENTS.md` with concise routing, exact verified commands, and the local skills route.
6. Update `context-pack.json`, then audit links, placeholders, contradictions, and missing traceability.
7. Ask no more than eight high-leverage questions; leave unresolved decisions visibly Open.

## References

- Use `prompts/00-prd-to-context-pack.md` for the full copy/paste prompt and output contract.
- Use `templates/context-pack.json` for the manifest shape.
- Use each document's `Fill This Document Prompt` before writing that document.
