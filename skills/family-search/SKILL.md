---
name: family-search
description: Find a person in genealogy sources, decide whether they are already in the tree, read a profile's family and dates, and hand grounded dates to a family calendar. Load before any family-tree search, profile read, branch walk or family-calendar build.
---

# family-search

Scope: the method for searching family sources and reading what they return.
This skill grants no new task, account access, spending or publishing
permission. Writes to a live tree stay with the tree owner.

## What this covers

Six jobs, in the order they run, with the section each one lives in:

1. **Search** — find the person in the sources the owner can see (§1).
2. **Check** — establish whether the person is already in the tree, and what
   we already hold on them (§2).
3. **Read** — take the family and the dates off a profile correctly (§3, §4).
4. **Prove** — turn what was found into a cited source (§7).
5. **Hand off** — pass only grounded dates on, and everything else to a gap
   list (§8).
6. **Report** — one consolidated summary per round, every claim with its
   source (§8, and the Reporting section of
   [references/tree-and-uploads.md](references/tree-and-uploads.md)).

## Load before work

- [Getting the link to a private Geni profile](../../docs/GENI-PRIVATE-PROFILE-LINK.md)
- [geni-uploader](../geni-uploader/SKILL.md) — the only route for writes
- [Contributor rules](../../CONTRIBUTING.md) — public-repo privacy baseline
- [Sources and archives](references/sources-and-archives.md)
- [Evidence and sources](references/evidence-and-sources.md)
- [Tree, duplicates and uploads](references/tree-and-uploads.md)
- [Branch walk](references/branch-walk.md)

## Public-repo rules

- No real names, profile IDs, private paths or dates in this skill, its
  references, tests or examples. Every example uses invented names.
- A family's real data lives in the private data repository, never here.
- Describe a method, never a family.

## 1. Search

Check first what is already held: the private extraction and tree
repositories and the record-index transcriptions. Then work in the order the
account can actually see, and stop at the first prompt:

1. The owner's own tree.
2. A relative's profile that already lists the person.
3. People search, with the filters the site offers (given name, parent
   names, sibling names, living status, shared status).
4. The public surname directory, for a surname the owner supplied. At most
   three pages, including the first.
5. If every route leads to a sign-in, upgrade or access prompt, stop. Do not
   work around the prompt, and do not assemble IDs or URLs from page source.

A search result is a lead, not an identification. Only the owner decides
which real person a profile is.

## 2. Check before adding

Before treating someone as new, look for them in the tree by name **and** by
the people already attached to the relatives you reached them through. A
person entered twice is worse than a person entered late.

## 3. Read the profile

- Read the **Immediate Family panel**, not the page's field cells. The
  panel carries the whole family in one place: "Son/Daughter of …",
  "Husband/Wife of …", "Father/Mother of …", and the list under it with each
  relationship named. Reading single cells misses spouses and children
  entirely and produces a false "missing" list.
- A parent's page lists their children even when a child's own page is not
  open to the account: the name usually appears, and an unopened child can
  appear as `<private>` in the same list (see §6).
- Take the Hebrew name field when the site has one; it decides how the person
  is spelled in Hebrew output.

## 4. Date quality — the rule that matters most

Sources give three different things and they must never be mixed:

| What the page says | What it is | What you may do |
| --- | --- | --- |
| A full date | A date | Use it |
| A Hebrew date with no year | Day and month only | Use day and month, no age |
| `estimated between X and Y` | A computed range | **Not a date.** Record unknown |

Never turn an estimate into a birthday, an age, an event or a sentence that
reads like a fact. If a branch has only estimates, say so and stop; the dates
come from the owner.

Record, for every date: the Gregorian value, the Hebrew value, and the source
that gave it. Where a document the owner supplied and a site reading
disagree, the owner's document decides the value you report and hand off, and
you say which one you used. The profile field itself stays the owner's call;
nothing here changes a field from a contested reading
([references/evidence-and-sources.md](references/evidence-and-sources.md)).

Never assert a place by inference. If the page does not name it, it is not
known.

## 5. Branch walk

To cover a branch, walk it in generations and save as you go — see
[references/branch-walk.md](references/branch-walk.md). Two rules from
experience:

- Verify the founding couple first. A branch named by the owner ("the X and Y
  branch") must be confirmed on a page that states the relationship, not
  assumed from a name match.
- Space the reads. Stop on throttling rather than retrying; a rate limit that
  trips costs more than a slower walk.

## 6. Private people

`<private>` on a page means **this account** cannot see that person. It does
not mean the person is absent from the tree. The owner's own session often
sees them, because the owner manages those profiles.

- Do not attempt to bypass the privacy setting, and do not report a private
  person as missing.
- Report them as private, with the relationship the page does show (for
  example, a visible spouse with six private children).
- Ask the owner for a screenshot of that page or for the dates. Where the
  owner wants the profile itself opened to this account, that goes through
  Geni's own sharing route, which the owner requests from the manager; see
  [Getting the link to a private Geni profile](../../docs/GENI-PRIVATE-PROFILE-LINK.md).
  Neither route bypasses the privacy setting.

## 7. Prove

Every finding leaves with the scan, a direct link to the source, a crop per
person, the original text with a translation, and the facts the record
proves with their values. A summary without the scan is not a source. Keep
verified, tree-only and uncertain apart, and keep a source's contradiction
with the profile visible instead of resolving it. The detail is in
[references/evidence-and-sources.md](references/evidence-and-sources.md).

## 8. Hand off

A calendar or a report receives only what this method grounded:

- Events only for real dates.
- Everything else in a gap list, grouped per household, saying what is
  missing and who can supply it (owner, private profile, or a document).
- Say what was already present and what was added, so the owner can check
  without re-reading the branch.
