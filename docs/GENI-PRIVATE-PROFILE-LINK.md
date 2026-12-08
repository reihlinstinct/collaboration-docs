# Finding a direct link to a private Geni profile

How to turn a screenshot or a description of a private Geni profile into its
direct link, using a free (Basic) Geni account. General method only; no real
profiles appear here. Written 2026-12-08.

## Why this is needed

A private profile's name is hidden from people outside its family group, and
on a Basic account every "View Profile" button leads to a Pro signup page, so
the search row offers no clickable link. The profile's numeric GUID is still
present in the search page's HTML, and Geni serves a minimal profile page at
the direct URL even to Basic accounts. Use those two facts.

## Steps

1. **Filter the people search.** Start at
   `https://www.geni.com/search?search_type=people` and add every identifying
   detail from the request as a filter parameter: `names`, `parent_names`,
   `sibling_names`, `living_status` (`living` or `deceased`) and
   `shared_status` (`private`). Page through with `&page=2`, `&page=3` and so
   on until the row with the expected manager appears.
2. **Extract the GUID from the row's full HTML.** Each result row carries the
   profile GUID as a number of 15 to 20 digits, for example inside element
   ids such as `shared_icon_<guid>`. Extract the candidates per row with the
   regex `[0-9]{15,20}`. Never truncate the row HTML before extracting: a
   sliced row loses the GUID and then looks like "no ID in the row".
3. **Verify each candidate at its direct URL.** Open
   `https://www.geni.com/people/private/<guid>`. Even on a Basic account this
   renders a minimal page with an "Immediate Family" block (Child of,
   Sibling of) and a "Managed by:" line. Match those against the screenshot
   or the request details. A match on both immediate family and manager is
   the identification.
4. **Report the direct link** `https://www.geni.com/people/private/<guid>`.
   If more than one candidate matches partially, report all of them with
   what distinguishes each. Never guess between candidates.

## Rules

- Deciding which real person a profile represents belongs to the tree owner.
  This procedure only recovers the link.
- If the family or manager lines do not match the request, the candidate is
  wrong. Keep paging through the search results or report the near misses.
- Do not contact profile managers or family-group members unless the owner
  explicitly asks.
