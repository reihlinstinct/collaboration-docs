# Repository folder layout rollout

Tracks [#27](https://github.com/reihlinstinct/collaboration-docs/issues/27). This is about which files belong in each folder. Line limits and section headers are covered by [the code layout standard](CODE-LAYOUT.md).

## Baseline on 24 December 2026

Of the 35 active, non-fork public repositories owned by `reihlinstinct`, 28 have both a `.repo-layout.yml` and a pull-request workflow that invokes a folder layout check. This counts workflow wiring, not verified branch protection or a green run on every default branch. The six public forks are listed separately from repositories we maintain. A private repository is never counted as complete based on a public scan or a manual-only workflow.

The remaining public cases:

| Repository | Next step |
| --- | --- |
| `beit-shemesh-moked` | Continue [the existing PR](https://github.com/reihlinstinct/beit-shemesh-moked/pull/4). It is manual-only and does not yet establish automatic enforcement. Do not open a duplicate. |
| `gemini-pr-review` | Pilot the shared checker using a small Python tree. Keep it separate from the review workflow and do not call Gemini in its layout job. |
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

## Pilot acceptance

Review the shared checker and workflow first, then open one small caller PR in `gemini-pr-review`. In an offline trial on its default tree, the candidate contract passed with the existing checker; synthetic cases failed for a root `.py`, unknown folder, wrong file type and missing required root file. The repo's 21 existing unit tests passed. The trial added no workflow and made no live Gemini request.

Before counting the pilot as complete: run CI on the exact candidate, confirm an unrelated change still schedules the check, and record the native result and normal independent review. Keep independent fixtures for a valid tree, a disallowed type, an unknown folder, missing required files, non-ASCII paths, and a malformed manifest. Record per-repo status as missing, PR open, wired, or enforced and verified. Move repo by repo after the pilot, not in a bulk edit.
