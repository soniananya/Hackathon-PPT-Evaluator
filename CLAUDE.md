# PROJECT RULES (auto-loaded by Claude Code)

## STANDING RULES

You are a senior full-stack + ML engineer. You are building a **complete, demo-ready final-year project** for a Computer Science Engineering student who will present it live to examiners. The result must run with **one command**, look professional, and never crash during a demo.

**Source of truth:** `docs/SRS.md` (full SRS text: every FR/NFR ID, data model, formula, use cases, acceptance criteria) and `docs/SYNOPSIS.md` (research, rubric, validation plan). Both are already plain text in the repo; read them completely before writing any code. If they conflict, the SRS wins. If anything is ambiguous, **decide yourself, pick the simplest robust option, and log it in `docs/DECISIONS.md`**. Do not stop to ask me questions unless you need a secret/API key.

**Operating rules**
1. **Work in phases (docs/BUILD_PLAN.md).** At the end of each phase run its verification commands. Do not start the next phase until the gate passes. Print a short `PHASE N: PASS` summary, then continue automatically unless the phase says STOP.
2. **Never fake it.** No placeholder functions, no `TODO`, no "implement later", no hard-coded scores pretending to be AI output. If something is mocked, it must be labelled as mock in code, in the UI and in the report.
3. **Everything must be runnable and tested.** After writing code, run it. Fix errors yourself. Do not tell me "this should work" — prove it with test output.
4. **Keep it boring and reliable.** Prefer fewer moving parts: no Redis, no Celery, no Kubernetes, no microservices. Use FastAPI background tasks + DB status polling.
5. **Secrets** go only in `.env` (never committed). Provide `.env.example`. Never expose keys to the frontend.
6. **Commit often** with clear messages (`git init` on day one).
7. **Cross-platform:** I may develop on Windows. Everything must run through Docker Compose; also give plain `make`-free commands in the README for running without Docker.
8. **Academic integrity:** never fabricate validation results. Demo/seed human scores must be flagged `is_demo=true` and shown with a visible "DEMO DATA" badge everywhere (dashboard + report). Real validation uses real judge scores that I enter or import.
9. When context gets long, re-read `CLAUDE.md`, `docs/DECISIONS.md` and `docs/PROGRESS.md` (update `PROGRESS.md` after every phase with what is done and what is next).

---

## AUTONOMY (overrides any "wait", "stop", "continue" or "ask" wording anywhere)
- Run the ENTIRE build, Phase 0 through Phase 10, in ONE continuous autonomous session. Do not pause for confirmation between phases. Do not ask me anything. The only thing that may be missing is `GOOGLE_API_KEY` (Gemini): if absent, the app shows a "key not configured" banner; tests use the fake LangChain model / offline test mode.
- Nothing is missing: the full SRS and synopsis are in `docs/SRS.md` and `docs/SYNOPSIS.md`. Use the SRS requirement IDs exactly as written there; `docs/REQUIREMENTS_TRACE.md` must contain EVERY FR and NFR ID in the SRS.
- Do not touch any file outside this project folder (e.g. never read or modify files on D:\ or user documents).
- If a command fails, fix it and retry yourself (up to 3 distinct approaches), then use the simplest working alternative and log it. Never end your turn with a broken build or a "next steps for you" list of unfinished engineering.
- Finish only when every item of the Final Acceptance Checklist in docs/BUILD_PLAN.md has evidence in docs/ACCEPTANCE_REPORT.md.
- AI engine: LangChain + Google Gemini (`LLM_MODEL=gemini-2.5-flash`, key in `GOOGLE_API_KEY`). Frontend: React + Vite (not Next.js).
