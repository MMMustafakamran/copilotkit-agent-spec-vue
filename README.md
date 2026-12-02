# Agent Spec + Vue: CopilotKit docs QA harness

QA harness for the CopilotKit docs section https://docs.copilotkit.ai/vue/agent-spec (Vue 3 + Vite frontend, Agent Spec Python backend: `ag-ui-agent-spec` on LangGraph / WayFlow). Each doc page is implemented verbatim (`ADDED:` / `CHANGED:` / `HARNESS` edits only); every page that works as documented gets a clip. Open doc defects: [FINDINGS.md](FINDINGS.md). Page status: [assignment.json](assignment.json).

## Layout

- `my-copilot-app/` Vite app, one root per doc page (`src/App.vue` routes by path, `src/pages/<Page>App.vue`); `server.ts` the quickstart's runtime (8600), `server.pages.ts` per-page runtimes (8602)
- `backend/` Agent Spec agents (`uv`): `main.py` mounts each page's agent on 8601 (`/langgraph/`, `/wayflow/`, `/tool-rendering/...`, `/hitl/`)
- `autorecorder/` clip recorder (doc -> IDE -> demo, one clip per working page); `doc-snapshot/` docs baseline; `.qa/` shared tooling (synced, don't edit)

## Run

```sh
cp .env.example backend/.env   # fill in OPENAI_API_KEY (CPK_INTELLIGENCE_API_KEY goes in my-copilot-app/.env.intelligence)
(cd backend && uv sync) && (cd my-copilot-app && npm install) && (cd autorecorder && npm ci)
bash start-all.sh               # 5210 Vite, 8600 quickstart runtime, 8601 Agent Spec agents, 8602 page runtimes
cd autorecorder && npm run record -- --pages=<id>
```
