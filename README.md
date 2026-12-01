# AI-Based Hackathon PPT Evaluation and Scoring System

Final-year project. A web platform that evaluates hackathon presentations (**PPTX or PDF**) against a configurable,
weighted judging rubric using **LangChain + Google Gemini 2.5 Flash**. Every criterion gets a score, a written
justification and the slides that support it; the overall score follows the SRS weighted formula; feedback lists
strengths, weaknesses, missing information and suggestions; judges record their own scores and the system measures
AI-vs-human agreement.

> **Preliminary evaluation only.** The system supports judges; human judges make all final decisions.

| Layer | Technology |
|---|---|
| Frontend | React 18 + Vite + React Router + Tailwind CSS + Recharts |
| Backend | Python FastAPI, SQLAlchemy (SQLite locally / PostgreSQL in Docker), Alembic |
| AI engine | LangChain (`langchain-core`, `langchain-google-genai`) with Google **Gemini 2.5 Flash** |
| Document processing | python-pptx, PyMuPDF, LibreOffice (PPTX → slide images) |
| Reports | ReportLab + Matplotlib (PDF), CSV export |

## Pipeline

```
Upload (PPTX/PDF) → validate → extract text/tables/notes/shapes → render slide images
   → section identification  (Gemini via LangChain)
   → visual metrics (rule-based: text density, font size, contrast, consistency)
     + visual assessment of slide images (Gemini multimodal via LangChain)
   → per-criterion scoring    (Gemini via LangChain, criteria in parallel with Runnable.batch)
   → weighted overall score   (Σ weight × score / scale)
   → feedback                 (Gemini via LangChain)
   → dashboard + PDF report → human-judge comparison (Pearson, Spearman, MAE, RMSE, kappa)
```

## Run it locally (Windows, no Docker)

Requirements: Python 3.11+ and Node.js 20+. LibreOffice is optional (needed only for PPTX slide images; PDF decks
render without it).

**1. Backend** (first terminal):

```powershell
cd backend
python -m venv .venv
.venv\Scripts\python -m pip install -r requirements.txt
.venv\Scripts\python -m uvicorn app.main:app --port 8000
```

**2. Gemini key**: open `backend/.env`, paste your key after `GOOGLE_API_KEY=` (free key:
https://aistudio.google.com/apikey), then restart the backend. Details: [AI_SETUP.md](AI_SETUP.md).

**3. Frontend** (second terminal):

```powershell
cd frontend
npm install
npm run dev
```

Open **http://localhost:3000**. The frontend proxies `/api` to the backend on port 8000.

Or simply double-click **`start.bat`** in the project folder: it installs anything missing on the first run,
opens the backend and frontend in two windows and opens the browser.

### Demo accounts (password `Demo@12345` for all)

| Role | Email |
|---|---|
| Participant | `participant@demo.com` |
| Judge | `judge1@demo.com`, `judge2@demo.com` |
| Organizer | `organizer@demo.com` |
| Administrator | `admin@demo.com` |

Demo flow: sign in → **Upload deck** → choose a file from `samples/` (e.g. `01_agrisense_strong.pdf`) → tick the
consent box → watch the stages progress → evaluation dashboard → **Download PDF report**. Sign in as a judge to
enter human scores, then open **Validation** to compare AI and human scores.

The admin **Load sample decks & run demo** button evaluates all 11 sample decks and adds simulated judge scores
(labelled DEMO DATA). On the free Gemini tier this takes roughly 10–15 minutes and ~100 requests of the daily quota.

## Docker (optional)

```bash
cp .env.example .env      # put GOOGLE_API_KEY in it
docker compose up --build
```

(Windows helpers: `scripts\start-docker.ps1`, `scripts\reset_demo-docker.ps1`.)

## Configuration

See `.env.example`. Main settings: `GOOGLE_API_KEY`, `LLM_MODEL` (`gemini-2.5-flash`), `LLM_REQUESTS_PER_MINUTE`,
`LLM_THINKING_BUDGET`, `LLM_VISION`, `JWT_SECRET`, `DATABASE_URL`, `MAX_UPLOAD_MB`, `SOFFICE_PATH`.

## Tests

```powershell
cd backend;  .venv\Scripts\python -m pytest -q     # API, pipeline, scoring, LangChain engine (fake Gemini), reports
cd frontend; npm test                               # vitest unit tests
```

The automated tests use a fake LangChain chat model or the offline test mode (`LLM_PROVIDER=mock`), so they need
no API key and no internet.

## Running the real validation study (Synopsis §13)

1. Collect 20–50 hackathon decks **with permission** from their teams.
2. Ask at least two judges to score every deck with the same rubric (0–10 per criterion), without seeing the AI scores.
3. Fill `docs/validation_template.csv` (`deck_file, judge, criterion, score, comment`).
4. Import it on the **Validation** page (untick "Include demo data") or run
   `python scripts/run_validation.py --scores judges.csv --decks <folder>` from `backend/`.
5. Review large disagreements and log rubric or prompt changes in `docs/DECISIONS.md`.

Never report the simulated DEMO judge scores as validation results.

## Troubleshooting

| Problem | Fix |
|---|---|
| Red banner "Gemini API key not configured" | Put `GOOGLE_API_KEY=...` in `backend/.env` and restart the backend. |
| Evaluation failed: "rejected the API key" | The key is wrong or disabled; create a new one in Google AI Studio. |
| Evaluation slow / "did not respond after 3 attempts (429 …)" | Free-tier rate or daily limit reached. Wait a minute (or until the next day for the daily limit), then **Re-run**. |
| "Slide images could not be generated" | LibreOffice is missing (PPTX only). Install it or upload the PDF version; scoring still completes. |
| Port 3000/8000 in use | Close the other program using it. |
| Reset local data | Stop the backend and delete `backend/data/`. |

## Documentation

`AI_SETUP.md` · `docs/ARCHITECTURE.md` · `docs/DECISIONS.md` · `docs/DEMO_SCRIPT.md` · `docs/VIVA_QA.md` ·
`docs/LIMITATIONS.md` · `docs/SECURITY.md` · `docs/SRS.md` · `docs/SYNOPSIS.md`
