# Repository folder layout rollout

Tracks [#27](https://github.com/reihlinstinct/collaboration-docs/issues/27). This is about which files belong in each folder. Line limits and section headers are covered by [the code layout standard](CODE-LAYOUT.md).

## Baseline on 24 December 2026

Of the 35 active, non-fork public repositories owned by `reihlinstinct`, 28 have both a `.repo-layout.yml` and a pull-request workflow that invokes a folder layout check. This counts workflow wiring, not verified branch protection or a green run on every default branch. The count excludes six public forks. A private repository is never counted as complete based on a public scan or a manual-only workflow.

The remaining public cases:

| Repository | Next step |
| --- | --- |
| `beit-shemesh-moked` | Continue [the existing PR](https://github.com/reihlinstinct/beit-shemesh-moked/pull/4). It is manual-only and does not yet establish automatic enforcement. Do not open a duplicate. |
| `gemini-pr-review` | Use as the first new adopter after the existing-caller pilot passes. Keep layout separate from the review workflow and do not call Gemini in its layout job. |
| `wa-link-generator` | Plan separate rules for the web, MCP, and `sidewalk-letters` trees before wiring a check. Do not read campaign data to infer file types. |
| `shipment-watch` | Classify the existing scripts without moving them. Do not re-enable or dispatch the paused watch. |
| `family-face-matcher` | Add the contract with [the scaffold](https://github.com/reihlinstinct/family-face-matcher/issues/3) rather than creating overlapping CI. |
| `synthetic-deployment-review-demo` | Keep the demonstrator's synthetic files and deployment-test boundaries; give the folder check its own read-only job. |
| `tarnow-jewish-records-index` | Use a separate infrastructure review and preserve the archive's signature and source-review rules. Do not bundle layout into a transcription PR. |

[Geni uploader #723](https://github.com/reihlinstinct/geni-uploader/pull/723) already removed root Python files. Its `master` tree at the time of this survey has zero root `.py` files, and its contract denies `*.py` at the root. Do not reopen file moves that have already landed.

## Design for new adopters

1. Keep `.repo-layout.yml` in the repository. List allowed file types or exact filenames, deny rules, and required files by directory. Describe where to put new files in `CONTRIBUTING.md`. Plan placement for the actual tree before adding files; never widen an allowlist simply to quiet a failure. Require the applicable root community files. Record an existing omission separately instead of inventing a placeholder or claiming the check already requires it.
2. Put the shared runtime and its tests in `repo-checks`. Start from the versioned tracked-file checker already exercised in `geni-uploader`, review differences from the older manifests, and prove compatibility before switching any existing caller. Check Git's tracked inventory, including non-ASCII paths, rather than using the working directory as the list of files. Keep the engine standard-library-only and free of network calls, and print paths and rule categories only.
3. Offer a pinned reusable read-only workflow. Give the caller tree and the checker separate checkout paths, disable persisted checkout credentials, and run the checker against the caller's explicit root. Keep this job on every pull request and default-branch push, with no changed-path skip, deployment, repository writes or secrets. Keep existing jobs and gates until the replacement is proven. A green local run is not hosted CI or required-check evidence.

## Pilot an existing caller first

Follow step 4 of the [shared-checks design](shared-checks-design.md). Review the shared checker and workflow first, then pick one repository where we can verify that the existing folder-layout job is required on the default branch. A candidate with only workflow wiring is not eligible for this migration pilot. Leave the existing check and its required context in place during the trial; the new job runs in shadow mode and does not replace it.

1. Pin the old checker, new checker, original manifest and tracked tree used by each comparison. Run the incumbent and candidate on the exact same tracked snapshot and on equivalent valid and failing fixtures. Compare both exit classes and normalized findings (rule category and path). For v1 contracts use the current v1 checker as the baseline; for v2 contracts use the current v2 checker. If a v1-to-v2 contract conversion is needed, compare the original and converted contracts on the same inputs as a separate step. Require parity and no new violations; address differences separately before switching. Repeat on each existing caller before migration.
2. On the exact candidate head, confirm that both checks run on a pull request with unrelated changes and that a failing fixture makes the shadow job fail. Verify a real default-branch push also schedules the check before closing the pilot. Fixtures cover valid trees, forbidden types, unknown folders, missing or untracked required files, non-ASCII paths, deny taking precedence, unsafe symlinks, and malformed contracts (duplicate or unknown keys and unsupported versions).
3. Verify enforcement separately from scheduling. Record the repository and target branch, the active ruleset or classic branch-protection rule, the exact required status-check context and check source if pinned, and links to the corresponding hosted checks. Confirm that the rule applies to the target default branch and that the required context remains unchanged through cutover. A green job alone is not proof. If the rule is hidden or unverified, ask the repository owner for confirmation of the active rule and context; keep the repository classified as **wired** until that evidence is recorded. Do not change branch settings as part of this design PR.
4. Record the comparison results, exact-head hosted checks and normal independent review before replacing the incumbent. Track each repository separately as **missing**, **PR open**, **wired**, or **enforced and verified**. Do not roll out in bulk.

## New-adopter dry run

An offline trial on `gemini-pr-review` tree `e2c81b0b97dbb3f00cda9e4c6eeaa8e4630a80d5` used a candidate v2 contract and the `geni-uploader` v2 checker at `ea07cf31a61e15abc65bfb6688543933a85be0a7` (checker blob `47047b061aed43d609555ed6aab28170920bbae8`). The candidate passed, and synthetic cases failed for a root `.py`, unknown folder, wrong file type and missing required root file. Its 21 existing unit tests passed. No workflow was added and no live Gemini request was made. This checks new-adopter fit only, not migration parity or required-check enforcement.
