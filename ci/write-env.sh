#!/usr/bin/env bash
# CI only: writes this repo's env files from the job's secrets (never logged). Called by the
# generated .github/workflows/daily.yml; this file is the repo-specific part of that workflow.
set -eu
[ -n "${OPENAI_API_KEY:-}" ] || echo "::warning::secret OPENAI_API_KEY is not set; the Agent Spec agents will fail"
printf 'OPENAI_API_KEY=%s\n' "${OPENAI_API_KEY:-}" > backend/.env
[ -n "${CPK_INTELLIGENCE_API_KEY:-}" ] || echo "::warning::secret CPK_INTELLIGENCE_API_KEY is not set; threads pages are blocked (QA-RULES §9a)"
printf 'CPK_INTELLIGENCE_API_KEY=%s\n' "${CPK_INTELLIGENCE_API_KEY:-}" > my-copilot-app/.env.intelligence
