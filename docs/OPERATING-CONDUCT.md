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
  30 minutes. The Tarnów sweep itself carries that check: the reader,
  transcriber and dev manager chain runs continuously and reports as it goes,
  so no separate 30-minute timer is needed. If either watch stops, this rule
  needs its own 30-minute timer again until the chain is reporting.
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

## Tarnów register publishing (owner decision 2026-12-15, index cross-check 2026-12-29)

The Tarnów register transcriptions in `reihlinstinct/tarnow-jewish-records-index`
publish on green checks alone. Transcribed text is not code that needs a review:
branches, pull requests and merges on green required checks are standing
permission, without asking the owner for each batch. This is an explicit
exception to the review bullet of the merge gate in
[WORKING-WITH-GEMINI.md](WORKING-WITH-GEMINI.md#the-merge-gate-why-a-merge-waits);
the green-checks, signing, privacy and structure requirements still apply. Reviews from Pally, N9 and
Muse are welcome and useful, but none is a precondition for a merge. Signing,
the source-language rule, the privacy scan, the index rebuild and the batch-size
rule in that repository's CONTRIBUTING still apply.

Before a record is published, its names are cross-checked against the archive's
own index (skorowidz). Reading errors cluster in a surname's first letter or
final syllable, and the index catches them; two readings of the same page can
disagree with each other. A name the index contradicts is not published until
the scan has been read again.

Published records get the same check: a sample of published acts is compared
with the index, every contradiction is re-read against the original scan, and
confirmed errors go out as a corrective PR that names the act, the field, the
published reading, the corrected reading and the scan. A correction counts only
when the site shows the corrected reading.

Publication to the public site happens on merge. That is that repository's
approved route, not a separate live external effect needing a fresh approval for
each batch.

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

- The merge gate: green required checks, a qualifying review, and all
  repository-specific requirements, including required Code Owner approval,
  apply to both merge methods. Use a verified signed merge commit by default.
  Use a verified signed squash only when squash is the only enabled merge method
  and the repository permits it. See
  [WORKING-WITH-GEMINI.md](WORKING-WITH-GEMINI.md#the-merge-gate-why-a-merge-waits).
- Issue labels, milestones and picking order: [CONTRIBUTING](../CONTRIBUTING.md).
- Filing and evidence guardrails per collaborator: the working guides in
  this directory.
