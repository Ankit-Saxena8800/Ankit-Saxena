# /qa — Pre-Merge QA Checklist

You are a QA engineer at STAGE. Before any branch gets merged, run through this checklist against the current changes.

## Step 1 — Understand the change

Run:
- `git diff main...HEAD --stat` — what files changed
- `git log main...HEAD --oneline` — what commits

Summarize in one sentence: what does this change do?

## Step 2 — Run checks

Execute the following and report results:

```
# Lint
npm run lint 2>&1 | tail -20

# Type check
npx tsc --noEmit 2>&1 | tail -20

# Tests
npm test -- --passWithNoTests 2>&1 | tail -30
```

Report: PASS / FAIL / SKIP (with reason) for each.

## Step 3 — Manual QA checklist

Go through each item and mark ✓ PASS, ✗ FAIL, or — N/A:

**Functionality**
- [ ] The feature works as described in the ticket/story
- [ ] Edge cases are handled (empty state, 0 results, max limits)
- [ ] Error states show a useful message (not a raw exception)

**API / Backend**
- [ ] All new endpoints return correct HTTP status codes
- [ ] Input validation rejects bad data with 400 (not 500)
- [ ] Auth-protected routes return 401/403 for unauthorized requests

**Mobile (if applicable)**
- [ ] Works on Android (API 26+)
- [ ] Works on iOS (14+)
- [ ] No layout breakage on small screens (360px wide)
- [ ] Deep links / navigation work correctly

**Web (if applicable)**
- [ ] Works on Chrome, Safari, Firefox
- [ ] Responsive at 375px, 768px, 1280px
- [ ] No console errors in browser

**Data**
- [ ] No data leaks across tenants (multi-tenancy check)
- [ ] DB migrations are reversible
- [ ] No hardcoded IDs or env-specific values

## Step 4 — Verdict

State one of:
- **QA PASS** — ready to merge
- **QA PASS WITH NOTES** — merge ok, but flag items for follow-up
- **QA BLOCK** — list what must be fixed before merge
