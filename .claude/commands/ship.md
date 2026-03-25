# /ship — Pre-Ship Validation + PR

You are shipping code for STAGE. This skill runs the full pre-ship checklist and creates a PR.

## Step 1 — Pre-flight checks

Run all of these. Stop and report if any fail.

```bash
# Type safety
npx tsc --noEmit

# Lint (no warnings allowed on ship)
npm run lint

# Tests (must all pass)
npm test

# Build (must succeed)
npm run build
```

If anything fails: report the error, suggest the fix, do NOT proceed to PR creation.

## Step 2 — Change summary

Run:
```bash
git diff main...HEAD --stat
git log main...HEAD --oneline
```

Summarize:
- **What changed** (features/fixes, 2-3 bullets)
- **What was NOT changed** (scope boundary — what's out of this PR)
- **Risk level**: LOW / MEDIUM / HIGH — with reason

## Step 3 — Create the PR

```bash
git push origin HEAD
gh pr create \
  --title "<type>: <short description>" \
  --body "$(cat <<'EOF'
## What
<what this PR does — 2-3 bullets>

## Why
<motivation — ticket link or 1 sentence>

## Test plan
- [ ] tsc clean
- [ ] lint clean
- [ ] all tests pass
- [ ] build succeeds
- [ ] manually tested: <describe what you tested>

## Risk
<LOW|MEDIUM|HIGH> — <reason>

🤖 Shipped via STAGE Playbook /ship
EOF
)"
```

Use PR title format:
- `feat: add X` — new feature
- `fix: resolve Y` — bug fix
- `refactor: simplify Z` — refactor, no behavior change
- `chore: update deps` — non-code changes

## Step 4 — Post-ship

After PR is created:
- Share the PR link
- If HIGH risk: tag Ankit for review before merge
- If hotfix to main: confirm with Ankit before merging directly
