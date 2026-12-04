# Parking filing: daily 04:30 readiness check

Standing daily order from Reihl, recorded 2026-12-04. The parking-reporter owner agent (Instinct) runs this every day at 04:30 Israel time, so that the morning filing batches can go out without a delay. Reihl's words: the agent has approval to do whatever is needed to keep the pipeline in order.

## What is checked
1. **Tokens.** The app token, the private-archive writer token and the parking-stats read token are valid and not close to expiry. Current expiry dates: app token 2027-03-03, archive writer token 2027-01-02, parking-stats read token 2027-01-03. Renew at least a week ahead.
2. **Filing branch.** The frozen filing branch exists, its head is the expected commit and its required checks are green. Old failed batch runs on it are not required checks.
3. **Merges.** Nothing needed for filing is waiting on a merge. Open PRs are only reported. Frozen or reviewer-owned PRs are not touched.
4. **Live city login.** Run the login-only city-readonly-checks workflow on `main`. The workflow environment needs one reviewer click by the owner account. A sudo prompt on GitHub is passed with the vault authenticator code.
5. **Gate.** The approved-case-batch gate accepts a dry description of the branch head (green head, environment branch policy covers the branch).
6. **Pages.** The parking-stats Pages build is green.

## What the agent may fix without asking
- Create or rotate its own fine-grained tokens (read-only or writer, one repository only) and store them as environment secrets. Values are never printed or put in chat.
- Edit workflows and the environment branch policy in the project's own repositories.
- Re-run a failed read-only check or a Pages build.

## Limits
- Never replay an accepted filing. Never file anything at 04:30. Filing needs the user's request or morning approval.
- Do not touch frozen PRs, the frozen branch, or another person's PRs.
- Repository settings, spending and new permissions beyond the list above need the user's approval through Instinct.
- No private archive writes while a batch is running.

## Reporting
- One line to Instinct each day: ready, or what was fixed, or what is blocked. Instinct decides what the user hears.
- Shabbat: no message to the user unless Instinct says. The check still runs and any fix still happens.
- Failures are reported with the run link and the next step, not as a long log.
