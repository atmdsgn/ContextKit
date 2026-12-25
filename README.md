# deseng-starter

## The PRD-first starter kit for AI-built software

> Give an AI coding agent the product context it needs before asking it to write code.

`deseng-starter` turns a product requirements document into a complete, project-specific context pack for AI coding agents. It provides the prompts, documents, agent rules, design-system foundations, skills, and verification checklists needed to take a project from idea to a verified build.

The workflow is simple:

```text
PRD in → context pack generated → human review → vertical slices built → verified release
```

It works with coding agents such as Claude Code, Cursor, Codex, Windsurf, and other agents that can read files and follow repository instructions.

## What this kit does

For every new project, the agent uses the PRD to create and maintain the context it needs:

- Product definition, target users, MVP scope, and explicit non-goals
- Functional and non-functional requirements with stable IDs
- User journeys with loading, empty, error, success, unauthorized, and recovery states
- A milestone plan made of small vertical slices
- Design direction, semantic tokens, component contracts, and accessibility rules
- Architecture, API, database, security, testing, and operations contracts when needed
- A machine-readable `docs/context-pack.json` manifest
- A bundled skill for generating and maintaining the context pack

Every generated decision is labeled `Confirmed`, `Proposed`, or `Open`. The agent must not invent consequential product, permission, security, payment, data ownership, retention, or compliance decisions.

## What this kit is not

This is not an application builder UI or a hosted PRD-upload service. It is a repository starter kit. Users bring their PRD into a project repository, run the included prompt with their coding agent, review the generated documents, and then let the agent build against that agreed context.

## Quick start

### 1. Create your project repository

Create an empty repository or scaffold your application first. For example:

```powershell
cd C:\Dev
pnpm create next-app@latest my-product --ts --tailwind --eslint --app --src-dir
cd my-product
```

The kit is adaptable, but the templates use a Next.js + TypeScript + Tailwind-style project as the default reference. The agent must verify the actual stack from `package.json` before coding.

### 2. Copy the kit into the project

From a clone of `deseng-starter`, run:

```powershell
.\scripts\copy-to-project.ps1 `
  -Target "C:\Dev\my-product" `
  -Tier 3 `
  -IncludeClaude
```

The copy script preserves existing files by default. Use `-Force` only when you intentionally want to replace a file.

The target project receives:

- `AGENTS.md` with project rules and context routing
- `docs/PRD.md` as the PRD intake file
- The context-pack templates and manifest
- The PRD-to-context prompt
- The bundled `prd-context-pack` skill under `.agents/skills/`
- Tier-appropriate product, design, engineering, security, and operations documents
- Starter semantic tokens under `src/styles/tokens.css`

### 3. Add the PRD

Paste the complete PRD into:

```text
docs/PRD.md
```

If your coding agent supports file uploads, upload the PRD during the session and ask the agent to preserve the full brief in `docs/PRD.md` before generating anything else.

### 4. Generate the context pack

Open the target repository with your AI coding agent and send:

```text
Read AGENTS.md. Use the local prd-context-pack skill and prompts/00-prd-to-context-pack.md to turn docs/PRD.md into the complete project context pack. Inspect the repository first. Do not write application code yet.
```

The agent will inspect the PRD and current repository, recommend a complexity tier, fill the relevant documents, identify assumptions, and ask focused questions where human decisions are required.

### 5. Review the generated context

Before allowing the agent to build features, review:

- `docs/CONTEXT.md` — confirmed facts, assumptions, glossary, and open questions
- `docs/PRODUCT.md` — product scope, MVP, journeys, and non-goals
- `docs/REQUIREMENTS.md` — testable requirements and acceptance criteria
- `docs/USER-FLOWS.md` — user behavior and edge states
- `docs/PLAN.md` — implementation milestones and vertical-slice queue
- `docs/context-pack.json` — document and skill manifest

For a full-stack project, also review `docs/ARCHITECTURE.md`, `docs/API.md`, `docs/DATABASE.md`, `docs/SECURITY.md`, `docs/TESTING.md`, and `docs/OPERATIONS.md`.

### 6. Build with the remaining prompts

After the context pack is approved, use the prompts in order:

| Prompt | Use it for |
| :--- | :--- |
| [`00-prd-to-context-pack.md`](./prompts/00-prd-to-context-pack.md) | Generate the project context from the PRD before coding |
| [`01-project-discovery.md`](./prompts/01-project-discovery.md) | Resolve product scope, users, constraints, and unknowns |
| [`02-docs-generator.md`](./prompts/02-docs-generator.md) | Refine the generated project documents |
| [`03-design-system-builder.md`](./prompts/03-design-system-builder.md) | Build tokens, themes, and the design contract |
| [`04-component-playground-builder.md`](./prompts/04-component-playground-builder.md) | Build accessible UI primitives and a playground |
| [`05-feature-builder.md`](./prompts/05-feature-builder.md) | Build one vertical slice at a time |
| [`06-debug-and-explain.md`](./prompts/06-debug-and-explain.md) | Diagnose and fix problems without unrelated refactors |
| [`07-review-and-release.md`](./prompts/07-review-and-release.md) | Run the final engineering, accessibility, security, and release review |

Daily feature prompt:

```text
Read AGENTS.md, docs/CONTEXT.md, docs/REQUIREMENTS.md, and docs/PLAN.md. Use prompts/05-feature-builder.md to implement the next unchecked vertical slice. Reuse the documented contracts, run real verification commands, and report anything that remains unverified.
```

## Choose a complexity tier

Use the smallest tier that covers the product. The PRD-to-context prompt can recommend the tier for you.

| Tier | Best for | Additional context |
| :---: | :--- | :--- |
| **1** | Landing pages, portfolios, static sites | Product, context, requirements, flows, design, plan, tokens |
| **2** | Interactive tools and design-system projects | Tier 1 + tokens and component contracts |
| **3** | Accounts, APIs, or persistent data | Tier 2 + architecture, API, database, security, testing, operations, env |
| **4** | Payments, AI APIs, uploads, or multi-tenant products | Tier 3 + ADRs and explicit integration, webhook, idempotency, and RLS rules |

Tier selection controls what the copy script includes. It does not prevent you from adding a document later when the product grows.

## Skills

### Bundled skill

Every copied project includes:

```text
.agents/skills/prd-context-pack/SKILL.md
```

This skill tells the agent how to turn the PRD into a traceable context pack while preserving user decisions and leaving unresolved questions visible.

### Download another skill

When a project needs a capability that is not bundled, download a public GitHub skill:

```powershell
.\scripts\install-skill.ps1 `
  -Repository "owner/skill-repo" `
  -SkillPath "skills/example" `
  -Name "example"
```

The script validates that the downloaded folder contains `SKILL.md`, refuses to overwrite an existing skill unless `-Force` is supplied, and installs it into `.agents/skills/`. Review downloaded instructions before using them. Project `AGENTS.md` rules and the user's request always take priority over a downloaded skill.

## Repository map

| Path | Purpose |
| :--- | :--- |
| [`prompts/`](./prompts/) | Copy/paste workflows for discovery, context generation, design, feature work, debugging, and release |
| [`templates/PRD.md`](./templates/PRD.md) | Structured PRD intake template |
| [`templates/docs/`](./templates/docs/) | Project-document templates; each document contains its own fill prompt |
| [`templates/AGENTS.md`](./templates/AGENTS.md) | Agent operating rules and context router |
| [`templates/context-pack.json`](./templates/context-pack.json) | Machine-readable context-pack manifest |
| [`skills/`](./skills/) | Bundled project-local skills |
| [`design-system/`](./design-system/) | Semantic token, Figma, and component-system foundations |
| [`checklists/`](./checklists/) | Feature, accessibility, visual, security, and release gates |
| [`scripts/copy-to-project.ps1`](./scripts/copy-to-project.ps1) | Copies tier-appropriate files into a project |
| [`scripts/install-skill.ps1`](./scripts/install-skill.ps1) | Downloads a reviewed skill into `.agents/skills/` |
| [`scripts/validate-starter-kit.ps1`](./scripts/validate-starter-kit.ps1) | Validates required starter-kit files and constraints |

## Manual installation

If you do not want to use the copy script:

1. Copy `templates/AGENTS.md` to the project root.
2. Copy `templates/PRD.md` to `docs/PRD.md`.
3. Copy the required files from `templates/docs/` to `docs/`.
4. Copy `templates/context-pack.json` to `docs/context-pack.json`.
5. Copy `prompts/00-prd-to-context-pack.md` to `prompts/`.
6. Copy `skills/prd-context-pack/` to `.agents/skills/prd-context-pack/`.
7. Copy `design-system/tokens.starter.css` to `src/styles/tokens.css`.

## Verification expectations

The agent should never claim that a feature is complete because the documents look complete. A feature is done only when its acceptance criteria pass against real code.

Use:

- [`checklists/feature-acceptance.md`](./checklists/feature-acceptance.md) for vertical-slice completeness
- [`checklists/accessibility-qa.md`](./checklists/accessibility-qa.md) for keyboard, focus, contrast, and reduced motion
- [`checklists/visual-qa.md`](./checklists/visual-qa.md) for design fidelity
- [`checklists/security-and-git.md`](./checklists/security-and-git.md) for authz, validation, secrets, and Git safety
- [`checklists/release-readiness.md`](./checklists/release-readiness.md) before deployment

To validate this starter repository itself:

```powershell
.\scripts\validate-starter-kit.ps1
```

## Design principles

- Context before code.
- Confirmed decisions over invented assumptions.
- One source of truth per concern.
- Small vertical slices over giant implementation sessions.
- Real verification over optimistic agent reports.
- Project-local skills that are reviewable, portable, and safe to override.

## Contributing

Use this kit on a real project. Add or tighten a rule only when an AI agent makes the same costly mistake more than once. Keep project-specific product decisions out of the reusable templates, run the validator, and commit changes in focused commits.
