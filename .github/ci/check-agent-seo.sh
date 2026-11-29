#!/usr/bin/env bash
#
# Guard the agent-SEO and commercial-surface files that are easy to lose in a
# refactor. This is a source-tree check — not a post-build check — so it runs
# without Hugo installed. It is cheap enough to run in every CI job.
#
# Checks:
#   1. The agent-SEO files exist under website/static/.
#   2. website/content/for-teams.md exists.
#   3. website/layouts/partials/footer.html links to for-teams/.
#   4. agents.json parses as JSON.
#
# Usage: check-agent-seo.sh [repo-root]

set -euo pipefail

ROOT=${1:-"$(cd "$(dirname "$0")/../.." && pwd)"}
cd "$ROOT"

fail() { echo "check-agent-seo: $*" >&2; exit 1; }

want() {
  [ -f "$1" ] || fail "missing: $1"
}

want website/static/llms.txt
want website/static/llms-full.txt
want website/static/.well-known/ai.txt
want website/static/.well-known/agents.json
want website/content/for-teams.md

grep -q 'for-teams/' website/layouts/partials/footer.html \
  || fail "footer.html does not link to for-teams/"

# agents.json must parse. Prefer python3; fall back to jq.
if command -v python3 >/dev/null 2>&1; then
  python3 -c 'import json,sys; json.load(open(sys.argv[1]))' website/static/.well-known/agents.json \
    || fail "agents.json is not valid JSON"
elif command -v jq >/dev/null 2>&1; then
  jq . website/static/.well-known/agents.json >/dev/null \
    || fail "agents.json is not valid JSON"
else
  echo "check-agent-seo: neither python3 nor jq is installed; skipping agents.json parse" >&2
fi

echo "check-agent-seo: ok"
