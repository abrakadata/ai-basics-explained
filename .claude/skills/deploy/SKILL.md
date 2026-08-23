---
name: deploy
description: "Commit all pending changes, push the current branch, and deploy ai-concepts.html straight to Firebase production (https://ai-basics-explained.web.app). No preview channel and no post-deploy verification — the user inspects and tests in PROD themselves. Trigger: /deploy [optional commit message]."
---

# /deploy

Ship the working tree to production in one pass: **commit → push → `scripts/deploy.sh`**.

The user has explicitly chosen to verify in production by eye. Do **not** run a preview channel, do not curl the live URL afterwards, do not take screenshots, and do not ask for confirmation at any step — the invocation *is* the confirmation.

## Steps

1. **Inspect** — `git status --short` and `git diff --stat`. If there is nothing to commit *and* the branch is already up to date with its remote, skip to step 4 (still deploy; the user may want a redeploy).
2. **Commit** — stage every tracked and untracked change **except** `public/` and `.firebase/` (both git-ignored) and anything else already ignored. Commit message:
   - If `$ARGUMENTS` is non-empty, use it verbatim as the subject line.
   - Otherwise write one conventional-prefix subject (`feat:` / `fix:` / `style:` / `refactor:` / `copy:` / `docs:` / `chore:`) that summarises the diff in ≤ 72 chars.
   - Do **not** add a `Co-Authored-By` or any other AI-attribution trailer — plain message only.
3. **Push** — `git push -u origin HEAD`. Push whatever branch is checked out; never switch branches or merge into `main` on the user's behalf.
4. **Deploy** — `scripts/deploy.sh` (no arguments). It runs `scripts/check.sh` first and aborts on any failure; if it aborts, report the failing check verbatim and stop — do not try to fix content as part of `/deploy`.
5. **Report** — one short message: commit hash + subject, branch pushed, and the line `Live: https://ai-basics-explained.web.app`. If the branch is not `main`, add one sentence noting that `main` does not yet contain the commit.

## Rules

- One logical commit per invocation; do not split or squash history.
- Never force-push, never rewrite history, never touch `public/` by hand.
- If `git push` is rejected (non-fast-forward), stop and report — do not pull/rebase automatically.
- If the tree is clean and the remote is current, say so in one line and still run the deploy.
