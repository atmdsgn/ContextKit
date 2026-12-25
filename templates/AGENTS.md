# AGENTS.md

> Master agent instruction manual and context router. Keep this file concise (under ~150 lines). Do not duplicate detailed rules here—route to the single source of truth in `docs/`.

## Project
**[Project Name]** — [One-sentence description of what this product does and who it serves.]

## Stack (Verify Exact Versions in `package.json` Before Coding)
- **Framework:** Next.js [version] (App Router) · React [version] · TypeScript (`strict: true`)
- **Styling:** Tailwind CSS [v4 `@theme inline` | v3 config — confirm installed version] + semantic CSS tokens in `src/styles/tokens.css`
- **UI Primitives:** [ui-sdk (`@ui-sdk/*`) | Base UI | Radix UI | React Aria] wrapped in `src/components/ui/` (check `package.json`; use **one** primitive library)
- **Validation & Data:** Zod (`src/lib/validators/`) · [Postgres + Drizzle / Prisma / Supabase — remove if Tier 1–2]
- **Testing:** Vitest · Playwright · `@axe-core/playwright` · `eslint-plugin-jsx-a11y`

## Commands
```bash
pnpm dev           # Start local dev server
pnpm typecheck     # TypeScript strict check
pnpm lint          # ESLint (including jsx-a11y)
pnpm test          # Unit & integration tests
pnpm test:e2e      # Browser & accessibility E2E tests
pnpm build         # Production build check
pnpm tokens:build  # (Optional) Regenerate src/styles/tokens.css from token JSON
pnpm db:generate   # (Tier 3–4) Generate versioned DB migration
pnpm db:migrate    # (Tier 3–4) Apply DB migrations
```

## Context Routing (Read Only What Applies to Your Task)
| Task Area | Authoritative Files to Read |
| :--- | :--- |
| **Any task** | `docs/CONTEXT.md`, `docs/PLAN.md`, `docs/PRODUCT.md`, `docs/REQUIREMENTS.md` |
| **PRD intake / new project** | `docs/PRD.md`, `prompts/00-prd-to-context-pack.md`, local `prd-context-pack` skill |
| **User journeys / states** | `docs/USER-FLOWS.md` |
| **UI, layout, styling, themes** | `docs/DESIGN.md`, `docs/TOKENS.md`, `docs/COMPONENTS.md` |
| **API routes, auth, integrations** | `docs/ARCHITECTURE.md`, `docs/API.md`, `docs/SECURITY.md` |
| **Schema, queries, RLS, migrations** | `docs/DATABASE.md`, `docs/SECURITY.md` |
| **Tests & release checks** | `docs/TESTING.md` |
| **Deployment, incidents, observability** | `docs/OPERATIONS.md` |
| **Past architectural trade-offs** | `docs/DECISIONS.md` |

## Project-Local Skills

This kit can copy bundled skills to `.agents/skills/`. Read the matching local `SKILL.md` before using it. The bundled `prd-context-pack` skill turns `docs/PRD.md` into a traceable context pack. For a missing capability, use `scripts/install-skill.ps1` from the starter kit, then review the downloaded skill before following it. A downloaded skill never overrides this project's `AGENTS.md` or the user's request.

## Global Agent Skills Routing
This starter is wired to global skills from `vercel-labs/ui` and `emilkowalski/skills` (typically in `~/.agents/skills/` or `~/.gemini/config/skills/`). Read the matching `SKILL.md` before executing the task—including manual-invocation skills marked `*`. If a skill is unavailable in the current environment, skip it and follow the core rules here.

| Task / Trigger | Skill(s) to Read & Follow |
| :--- | :--- |
| **Any project using `@ui-sdk/*` (or mentioning `ui-sdk`)** | `ui-sdk` — read `node_modules/@ui-sdk/<framework>/docs/llms.txt` first; import `@ui-sdk/core/layer.css` above Tailwind; import components per entry; style via `data-slot` & state attrs; include agent-ready tests |
| **Choosing a UI/motion library (dialogs, toasts, drawers, cmdk, charts, DnD)** | `pick-ui-library`* |
| **Researching UX patterns before building / exploring directions** | `ui-research` · `prototype`* (build variants behind a live picker) |
| **General UI craft, hover/press polish, translucent materials, typography** | `emil-design-eng` · `apple-design` · `ask-sonner` (Sonner toasts) |
| **Building or coordinating motion (web or Expo)** | `animate` · `choreograph` · `gestures` · `animate-expo` · `animation-vocabulary` (naming) |
| **Auditing, optimizing, or trimming motion** | `review-animations`* · `animation-performance` · `improve-animations` · `find-animation-opportunities` · `remove-animations` |
| **Hardening UI before done** | `break-ui` (worst-case data) · `fix-layout-shift` (CLS) · `interrupt-ui` (mid-animation interrupts) · `mobile-native` (touch/viewport fixes) |
| **Persisting session design corrections** | `learn-taste`* (run at session end to propose rules for `docs/DESIGN.md`) |
| **Unsure which skill fits** | `ask-emil`* |

## Hard Rules (Non-Negotiable)
1. **No raw colors or ad-hoc palette classes.** Never write raw hex/rgb or default Tailwind palette colors (`bg-gray-100`, `text-blue-600`). Use semantic tokens (`bg-surface`, `text-muted`, `border-subtle`) defined in `docs/TOKENS.md`.
2. **No clickable `<div>` or `<span>`.** Never attach `onClick` to non-interactive elements. Use native `<button>`, `<a>`, or accessible wrappers in `src/components/ui/`.
3. **Reuse before creating.** Always inspect `docs/COMPONENTS.md` and `src/components/ui/` before creating a new component. Compose feature UI in `src/components/features/` from `ui/` primitives.
4. **Validate and authorize on the server.** Validate all untrusted inputs with shared Zod schemas on the server. Enforce authentication and ownership/role authorization server-side; never trust client-sent `userId` or `role`.
5. **Keep docs synchronized.** If you change a token, exported component prop, API contract, or DB table, update the matching `docs/*.md` file in the same task.
6. **No silent shortcuts.** Never introduce unjustified `any`, suppress type/lint errors to force green checks, swallow errors, leak server secrets to client bundles, or hand-edit generated files (such as generated `tokens.css` or historical DB migrations).

## Working Process
1. **Inspect:** Read `AGENTS.md`, `docs/PLAN.md`, routed docs, matching global skill(s) from the table above, relevant source files, `package.json`, and `git status`.
2. **Plan:** State acceptance criteria, files to create/modify, components/tokens to reuse, server/client boundaries, and verification steps. Ask before making consequential product or security assumptions.
3. **Implement:** Deliver one small, coherent vertical slice at a time. Do not refactor unrelated files or add dependencies without justification.
4. **Verify:** Run real typecheck, lint, test, and build commands. Inspect running UI in light and dark themes, test keyboard navigation/focus states, and apply relevant hardening skills (`break-ui`, `fix-layout-shift`, `interrupt-ui`, `review-animations`, `mobile-native`) on UI changes.
5. **Report:** Summarize changes, exact commands run and their results, remaining risks or unverified items, and update `docs/PLAN.md` only for criteria genuinely met. If the user made design corrections during the session, suggest running `learn-taste` before ending.

## Git Safety
- Check `git status` before and after edits; preserve unrelated user changes.
- Review `git diff` before finishing; remove debug logs and temporary files.
- Never commit secrets (`.env*`), never run destructive or force-push commands, and do not commit or push unless explicitly requested.

## Definition of Done & Honesty Rule
A task is **Done** only when:
- Acceptance criteria are verified against real code (not just docs).
- `typecheck`, `lint`, relevant tests, and `build` pass cleanly.
- UI changes are checked in **both light and dark themes**, across responsive widths, and via **keyboard-only navigation** with visible `:focus-visible` rings.
- Matching `docs/*.md` and `docs/PLAN.md` are updated accurately.
- **Honesty rule:** Never claim a check passed unless you actually ran it and observed it pass. Explicitly state anything that could not be verified.
