---
name: parking-106-reporting
description: Operate and develop the Jerusalem 106 municipal reporting pipeline - the public parking-report-helper engine and its private records runner. Load before changing, running or reviewing any part of the 106 filing workflow.
---

# Parking 106 reporting

Scope: the reporting pipeline only. This skill grants no new task, account
access, spending or publishing permission.

## What this solution is

[parking-report-helper](https://github.com/reihlinstinct/parking-report-helper)
is the public engine: it turns citizen photo evidence of street hazards in
Jerusalem (mainly sidewalk parking) into ready-to-file Hebrew municipal
reports, checks vehicles against the government registry, files cases through
the municipality's 106 API and keeps duplicate and audit state. The public
repo holds code, a captured subject catalog and synthetic tests only. Real
photos, plates, reporter identity, registry snapshots and credentials live in
a separate private data repository that runs reviewed versions of this code.

## Load before work

- Repo [README](https://github.com/reihlinstinct/parking-report-helper#readme) and [docs/API106.md](https://github.com/reihlinstinct/parking-report-helper/blob/main/docs/API106.md)
- [Contributor rules](../../CONTRIBUTING.md)
- [Canonical merge gate](../../docs/WORKING-WITH-GEMINI.md#the-merge-gate-why-a-merge-waits)

## Operating rules

- Nothing private in the public repo: no photos, plates, ID numbers,
  reporter details, credentials or real registry snapshots.
- Live 106 calls, read-only ones included (even the catalog GET needs a
  municipal session token), run only from the approved private runner within
  an assigned task; agent work stays offline: tests, mocks and dry runs. A
  real submission that opens a municipal case follows the approval rules
  Instinct states for the task; never file from an unreviewed change.
- One report per vehicle; never risk a duplicate case. Retries only while
  nothing has reached the municipality.
- If a plate is unreadable, check the private reports archive first for a
  repeat vehicle. Compare the archived original with the new photo, then
  cross-check the plate and vehicle against the official registry. Matching
  the location or model alone is not enough. Ask the user only if no
  certain match remains. Never guess a plate or attach an old photo as
  evidence of the new incident.
- Submission limits. Photos: at most 5 compressed photos per case. This is
  the project's own cap (user decision, 2026-11-22, so the city's system is
  not overloaded), not a city rule. A reviewer reports that the city's public
  106 web form shows a lower limit (3 attachments of up to 5 MB each); that
  is not verified for the API route, and past API cases carried up to 3
  photos. Batch size: the one observed failure is a 65.7 MB, 12-case package
  on 2026-12-10, which failed at the worker's FETCH step with reason DIGEST
  before any case was filed; earlier successful batches were 38 MB or less.
  The real threshold is not verified, so treat 40 MB as a conservative
  operating limit: check the package size before dispatching, and split a
  larger submission into several batches well under it, dispatched one after
  another because the worker runs batches sequentially.
- Private-runner Actions minutes are budgeted: run tests on code changes
  only.
- Report wording rules (category choice, registry facts, address style) are
  owned by the private runner's reviewed configuration; do not restate them
  from memory.

## Apply and report

Confirm the assigned issue, repository, scope and exact head before work.
Report the issue or PR link, head SHA, what changed or ran, checks and limits
through the established coordination channel. State what was actually
verified; never claim a filing, test or review that did not run.
