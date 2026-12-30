#!/usr/bin/env bash
#
# Minimal Jira Cloud REST client used by the PR commands (create-pr, review-pr,
# ready-pr-in-review). Works with any Jira Cloud site, including custom domains.
#
# Usage:
#   .claude/scripts/jira-api.sh METHOD PATH [BODY_FILE]
#
#   METHOD     GET, POST or PUT
#   PATH       API path after /rest/api/3, starting with "/", e.g. /issue/PRJ-1
#   BODY_FILE  Optional file with the JSON request body
#
# Environment (never store these in the repository):
#   JIRA_BASE_URL   Site URL, e.g. https://jira.example.com
#   JIRA_EMAIL      Atlassian account email
#   JIRA_API_TOKEN  Atlassian API token

set -euo pipefail

if [[ $# -lt 2 ]]; then
  echo "Usage: $0 METHOD PATH [BODY_FILE]" >&2
  exit 2
fi

method="$1"
path="$2"
body_file="${3:-}"

for var in JIRA_BASE_URL JIRA_EMAIL JIRA_API_TOKEN; do
  if [[ -z "${!var:-}" ]]; then
    echo "$var is not set. See .claude/data/jira.md." >&2
    exit 3
  fi
done

if [[ "$path" != /* ]]; then
  echo "PATH must start with '/'." >&2
  exit 2
fi

# Pass credentials through a curl config on stdin so the token never appears
# in the process list.
auth_config="user = \"${JIRA_EMAIL}:${JIRA_API_TOKEN}\""

args=(--silent --show-error --fail-with-body --request "$method" --config -
  --header "Accept: application/json")

if [[ -n "$body_file" ]]; then
  args+=(--header "Content-Type: application/json" --data-binary "@${body_file}")
fi

printf "%s\n" "$auth_config" | curl "${args[@]}" "${JIRA_BASE_URL%/}/rest/api/3${path}"
