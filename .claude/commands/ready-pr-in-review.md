---
name: ready-pr-in-review
description: Move a PR (GitHub or Bitbucket) from Draft to Ready for Review, assign a reviewer, add labels where supported, and sync the related Jira ticket to In Review with the correct assignee.
allowed-tools: Bash(gh pr list:), Bash(gh pr view:), Bash(gh pr ready:), Bash(gh pr edit:), Bash(gh label list:), Bash(gh label create:), Bash(.claude/scripts/bitbucket-api.sh:*), Bash(git remote -v:), Bash(git remote get-url:*), Bash(.claude/scripts/jira-api.sh:*), Bash(cat .claude/data/mappings.json:), Read, Grep
---

# Put PR in Review

Prepares a Pull Request for technical review and synchronizes the related Jira ticket. Works with GitHub and Bitbucket Cloud.

## Git provider

Read `.claude/data/git-providers.md` first. Detect the provider from `git remote get-url origin` and use the matching command for each operation. The `gh` examples below are the GitHub variants; for Bitbucket use the equivalent operation (List open PRs, View PR, Mark ready, Add reviewer) from that file. Never print tokens.

## Input

- PR URL or PR number
  If not provided → run the **List open PRs** operation (GitHub: `gh pr list --json number,title,isDraft,headRefName`) and ask.

---

## Workflow

### 1. Identify and display the PR

Run the **View PR** operation. On GitHub:

```bash
gh pr view <number-or-url> --json number,title,isDraft,headRefName,body,url,author
```

Display:
- PR number, title, branch
- Draft status
- Author
- Jira ticket (detected from title, body, or branch — e.g. `PRJ-703`)

---

### 2. Single ask — reviewer + labels

First, load the mappings:

```bash
cat .claude/data/mappings.json
```

Build a numbered list from the `git_to_jira.<provider>` entries (provider key: `github` or `bitbucket-cloud`), excluding the PR author.
Format each entry as: `<N>. <name> (<identifier>)`

Ask once:

> PR **#<number>** — <title>
>
> Who is the code reviewer?
> [numbered list from mappings, author excluded]
> (or type a different username)
>
> Any labels to add? (leave blank to skip — common: `backend`, `frontend`, `bug`, `enhancement`, `drupal`). Not available on Bitbucket — omit this question there.

If reviewer picks a number → resolve to that identifier automatically.
If labels are left blank → skip label steps entirely, do not ask again.

---

### 3. Move PR to Ready for Review

If PR is Draft, run the **Mark ready for review** operation. On GitHub:

```bash
gh pr ready <number-or-url>
```

If already ready → skip silently.

---

### 4. Assign reviewer

Run the **Add reviewer** operation. On GitHub:

```bash
gh pr edit <number-or-url> --add-reviewer "<github-username>"
```

On Bitbucket, steps 3 and 4 are a single update that replaces the reviewer list: reuse the reviewers read in step 1 and add the new one.

---

### 5. Add labels (only if provided in step 2, GitHub only)

On Bitbucket skip this step and report "labels skipped (not supported on Bitbucket)".

Check existing labels:

```bash
gh label list
```

Create any missing ones:

```bash
gh label create "<label>" --color "84b6eb"
```

Assign:

```bash
gh pr edit <number-or-url> --add-label "<label>"
```

---

### 6. Jira auth check

Run the **Check access** operation from `.claude/data/jira.md` (`jira-api.sh GET /myself`). Read that file first for all Jira calls.

If fails or the `JIRA_*` variables are missing → skip all Jira steps silently, list them as manual actions in the final summary.
Do not ask the user for credentials.

---

### 7. Verify Jira ticket

Run the **View ticket** operation.

If ticket not found → skip Jira steps, report in summary.

---

### 8. Move Jira ticket to In Review

Run **Move to status** with the target status `In Review`. If your Jira workflow names it differently (e.g. "Ready for Code Review"), adjust the status name here.

---

### 9. Resolve Jira assignee

Load shared mappings:

```bash
cat .claude/data/mappings.json
```

Resolution priority:
1. Reviewer identifier found in `git_to_jira.<provider>` → use mapped `email` directly
2. Not found → fall back to Jira user lookup
3. No confident match → ask the user before assigning

Resolve the email to an `accountId` with **Find user**, then run **Assign**.

Always start from the email in mappings — never display names.

---

### 10. Add Jira comment with full PR content

Fetch the full PR details with the **View PR** operation. On GitHub:

```bash
gh pr view <number-or-url> --json title,body,url,author,headRefName
```

Build the Jira comment by combining:
- PR title
- PR URL
- Author (provider identifier → full name from mappings if available)
- Reviewer (full name from mappings if available)
- The **full PR body** as-is (preserve all sections, headings, code blocks)

Post it with the **Comment** operation.

Comment body template:

```text
This ticket is ready for code review.

PR: <pr-url>
Author: <full-name>
Reviewer: <reviewer-full-name>

---

<full PR body copied verbatim>
```

This gives the reviewer everything in Jira without needing to open the Git provider.

---

### 11. Final summary

Display:

| Action | Result |
|--------|--------|
| PR | #<number> — <title> |
| Draft → Ready | ✓ / already ready |
| Reviewer assigned | <reviewer identifier> |
| Labels added | <labels> / skipped (none requested, or not supported on Bitbucket) |
| Jira ticket | <ticket> |
| Jira status | In Review / skipped (reason) |
| Jira assignee | <name> / skipped (reason) |
| Jira comment | ✓ / skipped |

List any remaining manual steps if Jira was skipped.

---

## Rules

- Do not modify a PR without clearly identifying it
- If URL provided, do not ask for PR number
- Only create labels if the user confirmed them in step 2
- Always use `.claude/data/mappings.json` (`git_to_jira.<provider>`) for provider → Jira email resolution
- Never use display names for Jira assignment; resolve the mapped email to an `accountId`
- Jira auth failure → skip Jira silently, never block the Git provider flow
- On Bitbucket, an update replaces the reviewer list: always resend the existing reviewers
- Never echo `BITBUCKET_API_TOKEN`
- Never echo `JIRA_API_TOKEN`
