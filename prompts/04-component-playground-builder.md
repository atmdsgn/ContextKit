# 04 — Component & Playground Builder Prompt

## When to Use
Run this in Milestone 2 after design tokens exist. Build a tight set of accessible `src/components/ui/` primitives, document their real exported APIs in `docs/COMPONENTS.md`, and render all of them in a live `/playground` route before composing full product screens.

## Inputs to Fill In
- Chosen headless primitive library (pick **one**: `ui-sdk`, Base UI, Radix UI, or React Aria)
- Target batch of components to build in this session (recommended: split into 2 small sessions—Core 5 first, then Remaining 5–7 + Playground)

---

## Prompt

```markdown
Act as my senior AI-native design engineer. Build accessible, on-system UI primitives in `src/components/ui/`, document their real exported APIs in `docs/COMPONENTS.md`, and wire them into a live `/playground` route.

## 1. Inspect First
- Read `AGENTS.md`, `docs/DESIGN.md`, `docs/TOKENS.md`, `docs/COMPONENTS.md`, `docs/PLAN.md`, and `package.json`.
- Check which primitives already exist in `src/components/ui/` so we do not duplicate or overwrite working components.
- Use only our single chosen headless library (`[ui-sdk | Base UI | Radix UI | React Aria]`)—do not mix multiple primitive libraries or install bloated pre-styled UI kits. Consult `pick-ui-library` before adding companion packages (e.g., Sonner, cmdk, drawers).
- If using `@ui-sdk/*`, follow the `ui-sdk` skill: read `node_modules/@ui-sdk/<framework>/docs/llms.txt` first, import components per entry, style via `data-slot` & state attributes, and include agent-ready tests.
- If the visual/interaction direction is undecided, use `prototype` to explore genuinely different variants behind a picker before locking the winner into `src/components/ui/`.

## 2. Build Scope (Keep It Focused)
Implement the requested components below with:
- Strict TypeScript prop types, native HTML attribute pass-through, and `ref` forwarding (`asChild` where appropriate).
- 100% semantic tokens from `docs/TOKENS.md`—zero raw hex/rgb or default Tailwind palette classes.
- Full interactive states: `default`, `hover`, `active`, `focus-visible` (using `.focus-ring`), `disabled`, and `loading` / `error` where applicable.
- Accessibility baked in:
  - Native `<button>` / `<a>` or headless ARIA primitive (never clickable `<div>`/`<span>`).
  - `aria-label` requirement on icon-only controls.
  - `aria-describedby` wiring for input helper text and error messages.
  - Required `DialogTitle` (or `sr-only`), focus trap, `Escape` dismissal, and trigger focus restoration on overlays.
  - Explicit `prefers-reduced-motion` handling on animated overlays.
  - Apply `emil-design-eng` craft standards (transform-origin from trigger, sub-300ms UI transitions, no `scale(0)` enters, press/hover polish).

## 3. Update `docs/COMPONENTS.md`
Document every created/updated component using the standard Component Contract Card format so the documented props, variants, tokens, and a11y rules match the **actual** exported TypeScript code 1:1.

## 4. Build / Update `/playground`
Ensure `/playground` (or `/design-system`) renders the real imported components from `src/components/ui/` and includes:
- Light / Dark theme toggle.
- Token inspector showing live semantic tokens (canvas, surface, elevated, text, border, action, status) and computed CSS values.
- Typography scale (including `tabular-nums` demo) and 4px spacing/radius swatches.
- Interactive variant & state matrix for every built component (normal, focus, disabled, loading, error, empty, skeleton).
- A visible keyboard-accessibility hint inviting reviewers to press `Tab`, `Shift+Tab`, arrow keys, and `Escape`.

## 5. Verify & Report
- Run `typecheck`, `lint`, unit/a11y tests (if configured), and `build`.
- Inspect `/playground` in both light and dark themes at mobile (`375px`) and desktop (`1280px`) viewports if a browser is available.
- Report:
  1. Files created/modified.
  2. Exact commands run and real results.
  3. Any limitations, unverified checks, or doc/code mismatches resolved.
  4. Update `docs/PLAN.md` checkboxes only for genuinely completed work.

---

## Session Component Scope
- **Headless library:** [ui-sdk | Base UI | Radix UI | React Aria]
- **Components for this session:** [e.g., Batch 1: Button, Input, Textarea, Badge, Card, Dialog | Batch 2: Select, DropdownMenu, Popover, Tabs, Switch, Checkbox, Tooltip, Toast, Skeleton, EmptyState + /playground]
```

---

## What Good Output Looks Like
- Every component in `src/components/ui/` uses semantic tokens only, passes strict TypeScript, and works keyboard-only.
- `docs/COMPONENTS.md` accurately reflects real props so future feature sessions never hallucinate invalid JSX.
- `/playground` proves every variant and state visually in both light and dark modes.
