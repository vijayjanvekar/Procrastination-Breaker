# FocusMate — Procrastination Breaker AI
BCS515B Semester V | React + FastAPI + SQLite + OpenAI Chat Completions API.

## Windows / VS Code setup
Install Python 3.10+ and Node.js 20+; extract ZIP and open this folder in VS Code.
Terminal 1 (PowerShell, from project root):
```powershell
cd backend
python -m venv .venv
.\.venv\Scripts\python.exe -m pip install -r requirements.txt
Copy-Item .env.example .env
```
Open backend/.env and replace your_key_here with your API key from https://platform.openai.com/api-keys. API billing is separate from ChatGPT subscriptions. Then run:
```powershell
.\.venv\Scripts\python.exe -m uvicorn main:app --reload
```
Terminal 2 (from project root):
```powershell
cd frontend
npm install
npm run dev
```
Open http://localhost:5173. API docs: http://127.0.0.1:8000/docs.
For a single-server build run npm run build in frontend, then restart backend and open http://127.0.0.1:8000.

## GitHub
From root: git init; git add .; git status (verify .env and chat.db are absent); git commit -m "Initial FocusMate project"; git branch -M main; git remote add origin YOUR_REPOSITORY_URL; git push -u origin main. GitHub repositories store code; GitHub Pages cannot run Python. For public hosting use a Python-capable host with environment secrets, authentication and persistent storage. This starter is intended for local demonstration, not public multi-user deployment.

## Agent model
PEAS: Performance = grounded answers, appropriate refusals, latency, token usage and privacy; Environment = student productivity conversations; Actuators = chat replies and suggested plans; Sensors = typed messages and session history. Environment is partially observable, sequential, dynamic, stochastic and primarily single-agent. The chatbot is a model-based, goal-directed assistant with bounded session memory, not an independently learning agent.
Architecture: React -> FastAPI -> prompt + knowledge.md + recent SQLite history -> OpenAI -> SQLite logs -> React. Knowledge can be edited without code changes. Timer runs locally. Feedback and token usage are recorded. No LangChain or LlamaIndex.

## Testing and limitations
Run `python -m pytest` from backend using the virtual environment. Use test_set.csv for manual live evaluation, recording actual replies, correctness and latency; do not fabricate results. The five-second latency target is not guaranteed. Prompt-based scope and privacy controls are imperfect; regex blocks some common identifiers but cannot reliably detect names or all personal data. Use only synthetic messages for the demo. Session UUIDs are bearer-like identifiers, not authentication. The database is local and unencrypted. New chat deletes local session logs, not provider-side records. History is limited to 12 recent messages for model context. No background reminders. Faculty approval and team review of the original starter knowledge are required. No external knowledge sources were copied.

## Version 2 — FocusMate Pro
New responsive productivity dashboard, persistent local action list, task progress, drift-resistant focus timer, saved theme, API configuration indicator, validated structured model replies, database indexes and feedback history, and a basic prompt-injection filter. The filter and model instructions are not a guarantee of domain compliance or detection of all personal information. Use anonymous task descriptions only. Task lists are saved in browser local storage; chat logs are stored in SQLite. New chat deletes the current session logs, not the task list.

### Single-server build / deployment
Run `npm install` and `npm run build` inside frontend, then start the backend as described above and visit http://localhost:8000. For a Docker-capable host, build from the repository root using `docker build -t focusmate .` and run `docker run --rm -p 8000:8000 --env-file backend/.env focusmate`. Set OPENAI_API_KEY and OPENAI_MODEL as private hosting environment variables. Use a persistent mounted SQLite volume (set FOCUS_DB to its database path) if logs must survive redeployment. GitHub Pages alone cannot run this backend. This is a classroom prototype, not a production multi-user service: session UUIDs act as bearer identifiers and there is no authentication or abuse rate limiting. Do not expose publicly without adding those controls and appropriate retention policies.
