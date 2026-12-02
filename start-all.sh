#!/usr/bin/env bash
# HARNESS: starts every Agent Spec Vue server on its harness port (QA-RULES §4: never 3000/8000).
#   8601 Agent Spec agents (backend/main.py: the LangGraph / WayFlow pages' backend/app.py and the page
#        agents, one path per page; doc: uvicorn backend.app:app --reload --port 8000)
#   8600 the Vue quickstart's own server.ts (BuiltInAgent, doc: 8200 via its PORT override), quickstart route
#   8602 per-page Copilot Runtimes (my-copilot-app/server.pages.ts, /<page>/api/copilotkit, HttpAgents to 8601)
#   5210 Vite (doc: 5173)
# Keys: backend/.env (OPENAI_API_KEY), my-copilot-app/.env.intelligence (CPK key, threads pages). Names in .env.example.
cd "$(dirname "$0")"
mkdir -p logs

# ADDED: the LangGraph / WayFlow pages read agent.json but never give one (backend/make_agent_json.py writes it).
(cd backend && uv run python make_agent_json.py > ../logs/make-agent-json.log 2>&1)
(cd backend && uv run --env-file .env uvicorn main:app --port 8601 > ../logs/backend-8601.log 2>&1) &

cd my-copilot-app
# Doc: `export OPENAI_API_KEY=sk-...` then `npx tsx server.ts`; the key comes from backend/.env (gitignored).
(PORT=8600 npx tsx --env-file=../backend/.env server.ts > ../logs/runtime-8600.log 2>&1) &
(PORT=8602 npx tsx server.pages.ts > ../logs/runtimes-8602.log 2>&1) &
(npm run dev > ../logs/vite-5210.log 2>&1) &
wait
