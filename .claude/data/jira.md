# Jira

Reference for the Jira steps of `/create-pr`, `/review-pr` and `/ready-pr-in-review`. Jira (Cloud, including custom domains) is reached through the REST API v3 with `.claude/scripts/jira-api.sh`; no Jira CLI is needed.

## Authentication

Credentials come from environment variables. Never write them to files in the repository and never print them.

| Variable | Value |
|---|---|
| `JIRA_BASE_URL` | Site URL, e.g. `https://jira.example.com` |
| `JIRA_EMAIL` | Atlassian account email |
| `JIRA_API_TOKEN` | Atlassian API token |

If a variable is missing or the **Check access** call fails, skip all Jira steps silently and list them as manual actions in the final summary. Do not ask for credentials in the chat.

Usage: `.claude/scripts/jira-api.sh METHOD PATH [BODY_FILE]`. `PATH` is relative to `{JIRA_BASE_URL}/rest/api/3`. Write JSON bodies to a temporary file under `/tmp`, pass it as `BODY_FILE` and delete it afterwards. Never interpolate user text into a shell string.

## Operations

`<ticket>` is the issue key (e.g. `PRJ-356`).

| Operation | Call |
|---|---|
| Check access | `GET /myself` |
| View ticket | `GET /issue/<ticket>?fields=summary,status,assignee` |
| Move to status | `GET /issue/<ticket>/transitions`, find the transition whose `to.name` matches the target status (e.g. "In Progress", "In Review"), then `POST /issue/<ticket>/transitions` with `{"transition":{"id":"<id>"}}`. If none matches, skip and report it as a manual action |
| Find user | `GET /user/search?query=<email>` (URL-encode); use the `accountId` of the result |
| Assign | `PUT /issue/<ticket>/assignee` with `{"accountId":"<accountId>"}` |
| Comment | `POST /issue/<ticket>/comment` with the body below |

A ticket already in the target status needs no transition.

Comment body (v3 uses Atlassian Document Format). Send one paragraph per line of the comment:

```json
{"body":{"type":"doc","version":1,"content":[{"type":"paragraph","content":[{"type":"text","text":"<line>"}]}]}}
```

## Rules

- Jira failures never block the Git provider flow.
- Assign by the `email` from `.claude/data/mappings.json`, resolved to an `accountId` with **Find user**; never use display names. If the lookup returns no user, skip the assignment and report it.
- Writes (transition, assign, comment) require the user's confirmation flow defined in each command.
