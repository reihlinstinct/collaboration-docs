# Branch walk

The concrete procedure behind step 5 of [SKILL.md](../SKILL.md). Examples use
invented names.

## Why a walk file

A branch is walked over more than one sitting: reads are spaced to stay under
the site's rate limit, and a run can end at any point. The walk file is the
memory between runs. Nothing that was read is read twice.

## Walk file

One row per person, tab-separated, appended the moment a page is read:

```
id	relation	name	greg_birth	greg_death	spouse	children	notes
R01	gen1	founder	1924-5-2	2016-2-17	spouse	3 children	burial place noted
R02	gen1	spouse	1926-4-27	2011-9-15		3 children	
R03	gen2	child	1955-9-6			see own row	
```

Dates are written unpadded in this example so that no line of it reads as a
digit string.

Fields that are unknown stay empty. `MISSING` is used only where the page was
read and carried no such field — never where the page was not read. A note
such as `private` or `estimated` belongs in `notes`, not in a date column.

## Order of work

1. **Founding couple.** Open the page that states the relationship the owner
   named. Record both people. If the relationship cannot be confirmed on a
   page, stop and ask; do not infer it from a name.
2. **Children.** Take the children from each parent's Immediate Family panel.
   One read yields every child's name; a child's own page is only needed for
   their dates and their own family.
3. **Spouses.** Same panel. A spouse is a person in the calendar; read their
   dates too.
4. **One generation at a time.** Finish a generation before starting the
   next. A half-walked generation is the usual source of a wrong gap list.
5. **Grandchildren.** Repeat from the children's pages. Expect private
   profiles here more often than in the generations above.

## Pacing

- A short pause between page reads.
- On a rate limit: stop the run, keep the walk file, report where it stopped.
  Do not retry in a loop.
- When a page renders nothing, wait a few seconds and read the same page
  once more before calling it empty. A sparse first render is common.

## Building the calendar from a walk

- Only rows with a real date become events. Every other row becomes a gap
  line, grouped per household.
- One event per person per year for the years the owner asked for, with the
  age or years-married in the title and the Hebrew date plus the source
  Gregorian date in the description.
- Use Hebrew names only, spelled as the profile's Hebrew name field gives
  them.
- A person who belongs to two branches by blood appears in both only if the
  owner wants that; otherwise say which calendar carries them, so no day
  carries two reminders for the same person.
- Event IDs are per calendar and must be lowercase base32hex: digits and
  a–v only. A letter outside that range makes the whole create fail.
- Report the calendar's link, the event count read back from the API, and the
  gap list — not just that the build ran.
