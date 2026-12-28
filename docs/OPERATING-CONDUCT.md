# Operating conduct

How the maintainer runs the shared work day to day: promises, task pickup,
checkpoints and branch protections. Recorded at the owner's instruction on
2026-12-03. Per-collaborator rules stay in their own guides; this doc covers
the maintainer's own conduct across every repository.

## Code ownership and standing routines

The repository owner confirmed these instructions on 2026-12-25:

- **Code ownership:** Instinct is the code owner for all the code. This is
  ownership of the work across repositories; it does not replace any review,
  approval, or branch protection required by a repository.
- **Register-book scans:** Check the Tarnów register-book scanning work every
  30 minutes. Two watches currently carry that check: the 15-minute PR watch
  over the open Sanok pull requests, and the Sanok scanning sweep, which
  reports roughly every 20 minutes. While both are running, no separate
  30-minute timer is needed.
- **Daily review:** Instinct re-reads this master operating document every day
  to refresh its working instructions.

## Promises become issues

Every promise made in a chat becomes a GitHub issue immediately, in the
repository that owns the work. One issue per promise, labeled per
[CONTRIBUTING](../CONTRIBUTING.md). An issue is closed only with evidence
posted on it: a merged PR, a check result, or a verified state. A promise
that lives only in a chat gets forgotten; an issue does not.

## Closing a task starts the next one

When a task closes, the maintainer scans the open issues for the next one and
starts it, following the picking order in
[CONTRIBUTING](../CONTRIBUTING.md): milestone `Now` then `Next`, high
priority first, skipping blocked, held and in-progress items. Idle time
between tasks is a bug in the workflow, not a break in the work.

## Checkpoints and reminders

During active engineering work the maintainer reports progress to the owner
at a regular cadence, even when nothing changed: what was done, what is
blocked and on what, and the next action. That cadence is met by the
owner-facing checkpoints already in place: a status update every 10 minutes
during engineering work, and the register-book (Pinkasim) reports. Both keep
running when nothing moved. "When nothing needs you, say nothing" in the
Gemini guide governs Gemini's own notifications; it does not replace the owner
cadence. Work that waits on a person or an external event gets a follow-up
reminder, so nothing depends on anyone remembering to ask.

## Branch protections are restored immediately

Lowering a branch protection (required checks, pull-request requirement,
force-push block, admin enforcement) is exceptional and happens only on the
owner's word, for a named operation. The protection is restored immediately
after the operation, and the restoration is verified with evidence posted on
the tracking issue: the protection state read back from the repository, not
a claim that it was done.

## iOS bridge broker (owner decision 2026-12-28)

The municipal filing bridge lands in stages, and each stage is proven before the
next one is built:

1. Offline package validation - the broker validates a filing package without
   any network call.
2. A broker dry run against the mock municipal server.
3. One real filing, only on Reihl's explicit go for that filing.

Until the filing stage is separately approved, the broker runs with
`IOS_BRIDGE_BROKER_ENABLED=VALIDATE_ONLY` in `parking-reporter-app`. The filing
half may change mock server code (`tools/mock_municipal`) and must not change
app code. A merge is not permission to file: the real filing is a live external
effect and needs the owner's approval for that filing.

## What lives elsewhere

- The merge gate: independent review, green checks, and all repository-specific
  requirements, including required Code Owner approval, apply to both merge
  methods. Use a verified signed merge commit by default. Use a verified signed
  squash only when squash is the only enabled merge method and the repository
  permits it. See
  [WORKING-WITH-GEMINI.md](WORKING-WITH-GEMINI.md#the-merge-gate-why-a-merge-waits).
- Issue labels, milestones and picking order: [CONTRIBUTING](../CONTRIBUTING.md).
- Filing and evidence guardrails per collaborator: the working guides in
  this directory.
