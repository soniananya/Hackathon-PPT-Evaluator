# Design

Operate-mode product UI for a judging aid, shown live on projectors (1366×768 / 1920×1080).
Direction pinned by `docs/BUILD_PLAN.md`: indigo/violet primary, soft neutrals, rounded cards, subtle shadows.

## Tokens (`frontend/src/app/globals.css`, `tailwind.config.ts`)

| Token | Value | Use |
|---|---|---|
| `--canvas` | `#f5f6fa` | page ground (cool soft neutral) |
| `--panel` | `#ffffff` | panels, tables, dialogs |
| `--ink` / `--ink-2` / `--ink-3` | `#0f172a` / `#475569` / `#64748b` | text: primary / secondary (7:1) / tertiary (4.8:1) |
| `--line` | `#e2e8f0` | borders and dividers |
| `--brand` / `--brand-strong` / `--brand-soft` | `#4f46e5` / `#4338ca` / `#eef2ff` | primary actions, selection, active nav, evidence chips |
| Score bands | emerald `#059669` · teal `#0d9488` · indigo `#4f46e5` · amber `#d97706` · red `#dc2626` | Excellent ≥80 · Strong ≥65 · Promising ≥50 · Needs work ≥35 · Weak |
| Chart series | `#4f46e5 #0d9488 #d97706 #db2777 #7c3aed #0284c7` | compare overlays |

Shadows: `card` (1px + 12px soft) for panels, `lift` for dialogs and the login card. Radius: `rounded-xl` controls, `rounded-2xl` panels.

## Type
One family, Geist (self-hosted variable font) for everything; tabular numerals (`.num`) for every score, count and table figure. Scale: 12 / 14 / 16 / 24 (page titles) / 36 (login) / 60 (overall score).

## Components (`frontend/src/components`)
Button (primary, secondary, ghost, danger; loading state), Panel, Badge, StatusBadge, DemoBadge, Notice (info/warn/error/success with icon and action), ErrorNotice (API message + hint), Skeleton, EmptyState, ConfirmButton (two-step, no browser dialog), Tabs, Field, ScoreGauge, PipelineStepper, SlideImage, SlideViewer (`<dialog>`, arrow keys), SlideChip, Disclaimer, MockBanner, AppShell (sidebar + mobile drawer, role-aware nav).

## Rules
- The disclaimer, MOCK banner and DEMO DATA badges are always visible where they apply; never hidden behind a toggle.
- Accent colour only for actions, selection and state; inactive states stay neutral.
- Motion: 150–250 ms state transitions only (gauge fill, progress bars, accordions); `prefers-reduced-motion` respected.
- Browser surfaces themed: selection, caret, focus ring (2px brand), thin scrollbars.
