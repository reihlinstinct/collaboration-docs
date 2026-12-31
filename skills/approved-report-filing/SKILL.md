---
name: approved-report-filing
description: File one approved report with the Jerusalem municipality through the reviewed packaging and submission lanes. Load before filing an approved case, changing either lane, or reaching for any other way to submit a report.
---

# Approved report filing

Scope: the filing route for one already-approved report. This skill grants no
new task, account access, spending or publishing permission, and it does not
approve any particular case.

## The rule this skill exists for

**The lane is the route.** A report reaches the municipality only through
`package-approved-report.yml` followed by `submission-branch.yml` in
[parking-reporter-app](https://github.com/reihlinstinct/parking-reporter-app),
on a reviewed revision, with the owner's approval on the exact bytes.

Do not improvise another way to file: no filing from an agent sandbox, no
municipal web form, no ad-hoc script, no "just this once" path, no reusing a
package built by something other than the lane. If the lane breaks, fix the
lane in a reviewed pull request and file through it. A workaround that puts a
case in front of the city outside this route is the failure this skill is
written to prevent.

## Load before work

- [Contributor rules](../../CONTRIBUTING.md)
- [Canonical merge gate](../../docs/WORKING-WITH-GEMINI.md#the-merge-gate-why-a-merge-waits)
- [Parking 106 reporting](../parking-106-reporting/SKILL.md) and
  [parking-reporter-app](../parking-reporter-app/SKILL.md), which own the
  pipeline and the app this lane lives in

## Two lanes, one case

| Step | Workflow | What it does | What it must not do |
|---|---|---|---|
| Package | `package-approved-report.yml` | Builds, validates, encrypts and pins one approved case | No municipal request, no municipal credential |
| Submit | `submission-branch.yml` | Verifies owner, source and pins, then files exactly one case | No second case, no replay, no repair of a failed package |

Both lanes are dispatched by hand. Both refuse a re-run attempt, a different
actor, or a confirmation token they do not expect.

## 1. Prepare the approved package in the private repo

The private data repository holds the plaintext package, one directory per
case, containing `spec.json` plus the photos the spec names (`original.jpg`,
`approved.jpg`). The spec carries exactly one case; `reportId`, the Hebrew
`text`, `subjectCode`, `streetCode`, `streetName`, `houseNumber`,
`locationDescription` and the coordinates all live there.

- The text is the request the city will read. Any change to it changes the
  package digests, so it needs the owner's approval of those words before
  anything is built (see step 3).
- Keep every version immutable. A revised package goes in a new directory and
  a new commit; never rewrite the bytes an approval already covers.

## 2. Dispatch the packaging lane

Dispatch on `main`; the job refuses any other ref.

| Input | Value |
|---|---|
| `confirm` | `PACKAGE_APPROVED_REPORT_ONCE` |
| `source_sha` | full 40-hex commit that is already completed and green |
| `private_ref` | immutable commit holding the plaintext package |
| `private_spec_path` | path to that case's `spec.json` |
| `expires_hours` | 1 to 6 |

The lane reads the whole check-run inventory of `source_sha` and refuses
anything not completed and green, ignoring only its own `package` row. That is
why a dispatch seconds after a merge fails: the merge commit's own CI is still
running. Wait for the source commit to be quiet before dispatching.

The lane emits the **flat single-case layout** the filing lane's reader
wants: `trial.json`, `originals/`, `photos/` at the archive root. Before
[#1224](https://github.com/reihlinstinct/parking-reporter-app/pull/1224) it
emitted the builder's batch layout (`manifest.json` plus `cases/000/`), which
the filing reader refused with "approved JSON missing or too large" ten
minutes into a dispatch. If a package ever comes out in the batch layout, the
lane is behind: fix the lane, do not hand-lift the archive.

## 3. The four pins and the owner's preflight

The run publishes `dispatch-pins.json`:

```json
{
  "schemaVersion": 1,
  "cases": 1,
  "outerSha256":  "sha256 of the encrypted package that will be filed",
  "jsonSha256":   "sha256 of trial.json",
  "originalSha256": "sha256 of the original photo",
  "outgoingSha256": "sha256 of the approved photo",
  "packageSha256": "sha256 of the flat package zip",
  "expiresAt": "ISO 8601 with offset"
}
```

`outerSha256` and `expiresAt` belong to that build. The other digests describe
the bytes and stay stable for the same inputs.

Persist the encrypted artifact in the private repo at
`batches/<slug>/input.zip.enc`, where `<slug>` matches
`[A-Za-z0-9][A-Za-z0-9_-]{0,79}`, and confirm its sha256 equals
`outerSha256`.

Bring the digests to the owner and let him approve **those exact bytes**. His
approval is the gate; an agent never supplies it, and a change of one word of
text invalidates it.

## 4. Create the submission branch

The filing lane only accepts a branch named for the photo it files:

```
submission/<first 24 hex characters of originalSha256>
```

That is the original photo's digest, not the report JSON's and not the
package's. The lane checks the branch name, and it also requires the branch
head to be the approved source commit itself.

## 5. Dispatch the submission lane

| Input | Value |
|---|---|
| `confirm` | `FILE_ONE_APPROVED_REPORT` |
| `source_policy` | `current` |
| `source_sha` | blank for current `main`, or an explicit full commit that the branch head equals |
| `private_ref` | immutable commit holding the encrypted package |
| `private_path` | `batches/<slug>/input.zip.enc` |
| `outer_sha256` | from the pins |
| `json_sha256` | from the pins |
| `original_sha256` | from the pins |
| `outgoing_sha256` | from the pins |
| `expires_at` | from the pins, with its offset, inside six hours |
| `other_writers_fenced` | `CONFIRMED` |

The source guard requires the approved source, the branch head and
`GITHUB_SHA` to be one commit, reads that commit's whole check-run inventory,
and refuses anything not completed and green, ignoring only `submission-source`
and `submit-one`.

Read the refusals literally:

- `SUBMISSION_SOURCE_REFUSED reason=CHECKS_FAILED failed=1 ... names=package`
  - another lane's failed row is sitting on the source commit. The submission
  lane does not ignore a `package` row, so the source commit has to advance to
  a clean green commit. A failed lane row on `main` blocks every filing until
  `main` moves.
- `source check not completed: <name>` - dispatched too early.
- `SUBMISSION_STOPPED_RECONCILE_NO_REPLAY` alone on stdout - the lane stopped
  before any municipal write, almost always at the durable claim. Decrypt the
  evidence artifact before guessing: the claim write needs **contents write**
  on the private repo, and a read-only token stops there silently.

## 6. Receipt

A successful run ends with the municipal case number in the receipt. Record it
against the case, with the run id and the digests that were filed.

The city may categorise the case differently from the request (a bollard
request arriving as a barrier-post case, for example). Do not contest the
category as part of filing; the case number is the outcome.

## Operating rules

- One dispatch, one case. Never retry a run that may already have reached the
  municipality; the claim exists to make a replay impossible, and a refusal
  that says nothing reached the city is the only state in which a new dispatch
  is allowed.
- Never move `main` to make a filing pass, and never dispatch a lane from a
  commit whose CI is still running.
- The environment secrets that the lane uses (`submission-no-review`) can only
  be changed with a fresh confirm-access step in the GitHub UI. A save that
  silently changes nothing means that step was skipped, not that the value was
  accepted.
- Keep private material private: no photos, plates, reporter details or
  digests of private bytes in the public repo or in a public comment.
