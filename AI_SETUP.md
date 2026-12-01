# AI setup — LangChain + Google Gemini 2.5 Flash

The evaluation engine is built with **LangChain** and uses **Google Gemini 2.5 Flash** as the language model.
All four AI tasks of the pipeline go through the same LangChain chain:

| Pipeline stage | What Gemini does | Output (validated with Pydantic) |
|---|---|---|
| Section identification | Maps slides to problem / solution / technology / implementation / impact / future scope / team / demo | `SectionsOutput` |
| Visual assessment | Looks at rendered slide images (multimodal) and rates Content, Design, Coherence (PPTEval-style) | `VisionOutput` |
| Criterion scoring | One call per rubric criterion, run in parallel with `Runnable.batch` | `CriterionEvaluation` |
| Feedback | Strengths, weaknesses, missing information, suggestions | `FeedbackOutput` |

```
ChatPromptTemplate (system prompt + conversation)
  | ChatGoogleGenerativeAI(model="gemini-2.5-flash", temperature=0,
  |                        response_mime_type="application/json", response_json_schema=<task schema>)
  | reply text -> JSON -> Pydantic validation   (invalid reply => automatic repair turn)
```

Code: `backend/app/services/llm/gemini_langchain.py` (engine), `backend/app/prompts/v1/*.md` (prompts),
`backend/app/services/llm/schemas.py` (output contracts).

## 1. Get a Gemini API key (free)

1. Open https://aistudio.google.com/apikey and sign in with a Google account.
2. Click **Create API key** and copy it.

## 2. Put the key in `backend/.env`

```
GOOGLE_API_KEY=paste-your-key-here
LLM_MODEL=gemini-2.5-flash
```

(For Docker, put the same lines in `.env` in the project root instead.) Restart the backend. The red
"Gemini API key not configured" banner disappears and the dashboard shows
"AI engine: LangChain · Google Gemini 2.5 Flash".

## 3. Speed and quota

| Setting | Default | Meaning |
|---|---|---|
| `LLM_REQUESTS_PER_MINUTE` | `10` | Shared LangChain `InMemoryRateLimiter`. The free tier of gemini-2.5-flash allows ~10 requests/minute, so one evaluation (about 9 Gemini calls) takes about 1 minute. With a paid key set e.g. `300`. |
| `LLM_THINKING_BUDGET` | `1024` | Gemini 2.5 "thinking" tokens per call; `0` turns thinking off (faster, slightly less careful). |
| `LLM_MAX_TOKENS` | `8192` | Output limit per call (includes thinking tokens). |
| `LLM_TEMPERATURE` | `0` | Deterministic, repeatable judgements. |
| `LLM_VISION` | `true` | Send rendered slide images to Gemini. Needs LibreOffice for PPTX files (PDF slides render without it). |
| `LLM_MAX_CONCURRENCY` | `3` | Parallel criterion calls per evaluation. |

Rate-limit (HTTP 429), timeout and server errors are retried automatically with backoff; a wrong key or model
name fails immediately with a readable message on the evaluation page.

The free tier also has a daily request limit, so loading all 11 demo decks at once uses roughly 100 requests.
For a live demonstration, evaluating 2–3 decks is enough.

## Privacy

Slide text and slide images are sent to Google's Gemini API. The upload page asks for consent first (NFR-3.5),
team-member names are redacted before anything is sent (NFR-5.3), and the API key stays on the server.

## Offline test mode

`LLM_PROVIDER=mock` switches to a deterministic, rule-based stand-in that needs no internet. It exists for the
automated test-suite. It is never selected automatically, and every page and report shows an
"OFFLINE TEST MODE" label when it is on.
