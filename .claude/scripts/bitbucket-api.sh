#!/usr/bin/env bash
#
# Minimal Bitbucket REST client used by the PR commands (create-pr, review-pr,
# ready-pr-in-review, code-review) when the git remote is on Bitbucket.
#
# Usage:
#   .claude/scripts/bitbucket-api.sh METHOD PATH [BODY_FILE]
#
#   METHOD     GET, POST, PUT or DELETE
#   PATH       API path after the base URL, starting with "/"
#                e.g. /repositories/{workspace}/{repo}/pullrequests
#   BODY_FILE  Optional file with the JSON request body
#
# Environment (never store these in the repository):
#   BITBUCKET_API_TOKEN  Required. Bitbucket Cloud API token or access token.
#   BITBUCKET_EMAIL      Atlassian account email for an API token (Basic auth).
#                        Leave unset when using a repository/workspace access token (Bearer).

set -euo pipefail

if [[ $# -lt 2 ]]; then
  echo "Usage: $0 METHOD PATH [BODY_FILE]" >&2
  exit 2
fi

method="$1"
path="$2"
body_file="${3:-}"

if [[ -z "${BITBUCKET_API_TOKEN:-}" ]]; then
  echo "BITBUCKET_API_TOKEN is not set. See .claude/data/git-providers.md." >&2
  exit 3
fi

if [[ "$path" != /* ]]; then
  echo "PATH must start with '/'." >&2
  exit 2
fi

base_url="https://api.bitbucket.org/2.0"

# Pass credentials through a curl config on stdin so the token never appears
# in the process list.
if [[ -n "${BITBUCKET_EMAIL:-}" ]]; then
  auth_config="user = \"${BITBUCKET_EMAIL}:${BITBUCKET_API_TOKEN}\""
else
  auth_config="header = \"Authorization: Bearer ${BITBUCKET_API_TOKEN}\""
fi

args=(--silent --show-error --fail-with-body --request "$method" --config -
  --header "Accept: application/json")

if [[ -n "$body_file" ]]; then
  args+=(--header "Content-Type: application/json" --data-binary "@${body_file}")
fi

printf "%s\n" "$auth_config" | curl "${args[@]}" "${base_url}${path}"
