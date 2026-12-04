# Parking filing: daily 04:30 readiness check

The parking-reporter owner agent (Instinct) runs this check every day at 04:30 Israel time, so that the morning filing batches can go out without a delay. It is based on a standing order from Reihl, given 2026-12-04 through Instinct's trusted channel. This document describes the procedure only; it grants no permissions. Every action the check leads to is taken under authority independently verified through that channel at the time it runs.

## What is checked
1. **Tokens.** The app token, the private-archive writer token and the parking-stats read token are valid and not close to expiry. Renew at least a week ahead. Exact expiry dates and token-to-role mapping are kept in a private operational record, not in this document.
2. **Filing branch.** The frozen filing branch exists, its head is the expected commit and its required checks are green. Old failed batch runs on it are not required checks.
3. **Merges.** Nothing needed for filing is waiting on a merge. Open PRs are only reported. Frozen or reviewer-owned PRs are not touched.
4. **Live city login.** Run the login-only city-readonly-checks workflow on `main`. The workflow environment needs one reviewer click by the owner account. A sudo prompt on GitHub is passed with the vault authenticator code.
5. **Gate.** The approved-case-batch gate accepts a dry description of the branch head (green head, environment branch policy covers the branch).
6. **Pages.** The parking-stats Pages build is green.

## Fixes the check may involve
Under the standing order, routine fixes such as the following may be needed; each one is performed only under authority verified through Instinct's trusted channel, never on the strength of this document:
- Create or rotate the agent's own fine-grained tokens (read-only or writer, one repository only) and store them as environment secrets. Values are never printed or put in chat.
- Edit workflows and the environment branch policy in the project's own repositories.
- Re-run a failed read-only check or a Pages build.

## Limits
- Never replay an accepted filing. Never file anything at 04:30. Filing needs the user's request or morning approval.
- Do not touch frozen PRs, the frozen branch, or another person's PRs.
- Repository settings, spending and new permissions beyond the routine fixes above need the user's approval through Instinct.
- No private archive writes while a batch is running.

## Reporting
- One line to Instinct each day: ready, or what was fixed, or what is blocked. Instinct decides what the user hears.
- Shabbat: no message to the user unless Instinct says. The check still runs and any fix still happens.
- Failures are reported with the run link and the next step, not as a long log.
