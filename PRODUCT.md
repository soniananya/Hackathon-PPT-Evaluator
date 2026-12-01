# Product

<!-- impeccable:product-schema 1 -->

> Written without an interview: the project rules (CLAUDE.md) forbid questions during the build, so every
> fact below is taken from `docs/SRS.md`, `docs/SYNOPSIS.md` and `docs/BUILD_PLAN.md`. Items marked
> *(inferred)* are assumptions drawn from those documents.

## Platform

web

## Users
- **Participants** (hackathon team members) upload a deck and read scores and feedback, before or after judging.
- **Judges** use the AI evaluation as a preliminary aid and record their own scores and comments.
- **Organizers** manage rubrics and weights and review results for many teams.
- **Administrators** manage users, settings and demo data.
- **Examiners** watch a 10-minute live demo of the system on a projector *(inferred from the build plan's demo script and projector requirement)*.

## Product Purpose
Give a consistent, explainable, preliminary evaluation of a hackathon presentation (PPTX/PDF) against a configurable weighted rubric: criterion scores with justification and slide evidence, a weighted overall score, and specific feedback. It reduces judges' preliminary review time and gives participants actionable feedback. Final decisions always stay with human judges.

## Positioning
A hackathon-specific rubric that combines idea criteria with presentation quality, scored criterion by criterion with cited slide evidence, then validated against real human judges (correlation, MAE, RMSE, kappa). It is engineering integration and domain adaptation, not a new AI model.

## Operating Context
Used during hackathon judging rounds and in a college viva: a laptop on a projector at 1366×768 or 1920×1080, judges scoring several decks in sequence, and organizers comparing a ranking. MOCK mode runs fully offline when no API key is present.

## Capabilities and Constraints
Upload with validation; extraction; section and visual analysis; per-criterion AI scoring; feedback; a dashboard with charts and a slide viewer; PDF report; rubric editor (weights must total 100, versioned); history; compare/leaderboard; judge scoring with blind mode; validation statistics; admin. Stack fixed by the build plan: Next.js 14, Tailwind, Recharts, lucide-react.

## Evidence on Hand
Eleven generated sample decks in `samples/` (synthetic, labelled). No real judge scores exist yet: validation screens must show "DEMO DATA — simulated judges" whenever demo rows are included and must never present them as real results.

## Product Principles
1. Every number is explained: a score never appears without its justification and slide evidence.
2. Preliminary, not final: the disclaimer is visible on every result.
3. Honest about uncertainty: mock mode, demo data and limitations are always labelled.
4. Judges stay in control: blind scoring by default, and AI suggestions are never auto-applied.

## Accessibility & Inclusion
Readable contrast (WCAG AA), keyboard navigation, labelled inputs (NFR-4.3). Large score typography for projector readability.
