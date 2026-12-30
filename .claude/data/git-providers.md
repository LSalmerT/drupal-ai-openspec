# Git Providers

Reference for the PR commands (`/create-pr`, `/review-pr`, `/ready-pr-in-review`, `/code-review`). The commands are provider-agnostic: they describe an **operation**, and this file says how to run it on each provider.

Supported providers: **GitHub** and **Bitbucket Cloud**. Bitbucket Data Center / Server is not supported.

## 1. Detect the provider

```bash
git remote get-url origin
```

| Remote host | Provider |
|---|---|
| `github.com` | GitHub |
| `bitbucket.org` | Bitbucket Cloud |
| Anything else | Not supported: tell the user and stop |

Extract the repository coordinates from the remote URL:

| Provider | Remote URL examples | Coordinates |
|---|---|---|
| GitHub | `git@github.com:org/repo.git`, `https://github.com/org/repo.git` | handled by `gh` |
| Bitbucket Cloud | `git@bitbucket.org:{workspace}/{repo}.git`, `https://bitbucket.org/{workspace}/{repo}.git` | `{workspace}`, `{repo}` |

PR URLs, when the user provides one:

| Provider | PR URL |
|---|---|
| GitHub | `https://github.com/org/repo/pull/12` |
| Bitbucket Cloud | `https://bitbucket.org/{workspace}/{repo}/pull-requests/12` |

## 2. Authentication

**GitHub:** `gh auth status` (fix outside the command with `gh auth login`).

**Bitbucket:** there is no official CLI. All calls go through `.claude/scripts/bitbucket-api.sh`, which reads credentials from environment variables. Never write tokens to files in the repository and never print them.

| Variable | Used for |
|---|---|
| `BITBUCKET_API_TOKEN` | Required. API token with scopes `read:pullrequest:bitbucket` and `write:pullrequest:bitbucket` (plus `read:user:bitbucket` and `read:workspace:bitbucket` for user lookups) |
| `BITBUCKET_EMAIL` | Atlassian account email, used with an API token (Basic auth). Omit when using a repository/workspace access token (Bearer) |

If `BITBUCKET_API_TOKEN` is missing, stop the provider steps and tell the user which variable to set. Do not ask for the token in the chat.

Script usage: `.claude/scripts/bitbucket-api.sh METHOD PATH [BODY_FILE]`. `PATH` is relative to the API base `https://api.bitbucket.org/2.0`. Write JSON bodies to a temporary file under `/tmp`, pass it as `BODY_FILE`, and delete it afterwards. Build bodies with the exact PR title and description; never interpolate user text into a shell string.

Path prefix used below: `REPO=/repositories/{workspace}/{repo}`

## 3. Operations

`<id>` is the PR number. `<branch>` is the source branch name.

### Check access

| Provider | Command |
|---|---|
| GitHub | `gh auth status` |
| Cloud | `bitbucket-api.sh GET /user` |

### Create PR (draft by default)

| Provider | Command |
|---|---|
| GitHub | `gh pr create --base <base> --title "<title>" --body "<body>" --draft` |
| Cloud | `POST $REPO/pullrequests` with `{"title","description","draft":true,"source":{"branch":{"name":"<branch>"}},"destination":{"branch":{"name":"<base>"}}}` |

Drafts need Bitbucket Cloud (April 2025 onward). If the draft field is rejected, create a normal PR and warn the user. The response contains the PR number (`id`) and its URL (`links.html.href`).

### View PR

Fields needed: number, title, description, source branch, author, draft state, URL, reviewers.

| Provider | Command |
|---|---|
| GitHub | `gh pr view <id-or-url> --json number,title,isDraft,headRefName,body,url,author,files` |
| Cloud | `GET $REPO/pullrequests/<id>` (`title`, `description`, `source.branch.name`, `author.display_name`, `draft`, `reviewers`) |

### List open PRs

| Provider | Command |
|---|---|
| GitHub | `gh pr list --json number,title,isDraft,headRefName` |
| Cloud | `GET $REPO/pullrequests?state=OPEN&q=state="OPEN" AND (draft=true OR draft=false)` (URL-encode the query; the extra clause makes drafts appear) |

To find a PR by Jira ticket (`/code-review`): GitHub `gh pr list --search "<TICKET>"`. Bitbucket: list open PRs and keep those whose title or source branch contains the ticket ID (on Cloud you can narrow with `q=title ~ "<TICKET>" OR source.branch.name ~ "<TICKET>"`).

### Changed files and diff

| Provider | Changed files | Diff |
|---|---|---|
| GitHub | `files` field of `gh pr view` | `gh pr diff <id>` |
| Cloud | `GET $REPO/pullrequests/<id>/diffstat` | `GET $REPO/pullrequests/<id>/diff` |

For review work, prefer the local `git diff origin/<base>...origin/<branch>` once the branch is checked out; use the provider diff only when the branch is not available locally.

### Comment on PR

| Provider | Command |
|---|---|
| GitHub | `gh pr comment <id> --body "<text>"` |
| Cloud | `POST $REPO/pullrequests/<id>/comments` with `{"content":{"raw":"<text>"}}` |

### Approve PR

| Provider | Command |
|---|---|
| GitHub | `gh pr review <id> --approve --body "<text>"` |
| Cloud | `POST $REPO/pullrequests/<id>/approve` (empty body), then post `<text>` as a comment |

### Mark ready for review (draft to ready)

| Provider | Command |
|---|---|
| GitHub | `gh pr ready <id>` |
| Cloud | `PUT $REPO/pullrequests/<id>` with `{"title":"<title>","draft":false,"reviewers":[<current reviewers>]}` |

An update **replaces** the reviewer list. Always read the PR first (View PR) and resend the existing reviewers, otherwise they are dropped.

### Add reviewer

| Provider | Command |
|---|---|
| GitHub | `gh pr edit <id> --add-reviewer "<login>"` |
| Cloud | Same `PUT` as above with `reviewers` = current reviewers + `{"account_id":"<account_id>"}` |

The reviewer identifier is the key from `.claude/data/mappings.json` (see section 4). If it is unknown on Bitbucket Cloud, look it up: `GET /workspaces/{workspace}/members` and match by display name. Ask the user to confirm before assigning anyone who is not in the mappings.

When marking ready and adding a reviewer in the same flow, send a single `PUT` with both changes.

### Labels

| Provider | Support |
|---|---|
| GitHub | `gh label list`, `gh label create`, `gh pr edit --add-label` |
| Bitbucket Cloud | **Not supported.** Skip label steps and list "labels skipped (not supported on Bitbucket)" in the summary |

## 4. User mappings

`.claude/data/mappings.json` maps provider users to Jira users:

```json
{
  "git_to_jira": {
    "github": { "<github-login>": { "name": "Full Name", "email": "email@example.com" } },
    "bitbucket-cloud": { "<account_id>": { "name": "Full Name", "email": "email@example.com" } }
  }
}
```

- Use only the section for the detected provider (`github` or `bitbucket-cloud`).
- The key is the identifier the provider API uses for reviewers: the GitHub login, the Bitbucket Cloud `account_id` (for example `557058:0a1b2c3d-...`).
- The PR author's identifier comes from the PR: GitHub `author.login`, Bitbucket Cloud `author.account_id`.
- Always use the mapped `email` for Jira assignment; never display names or account IDs.
