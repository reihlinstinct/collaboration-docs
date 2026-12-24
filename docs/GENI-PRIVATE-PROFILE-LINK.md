# Getting the link to a private Geni profile you are authorized to see

How to get a usable link to a private Geni profile when the tree owner has
asked for it and the profile is already open to the owner or to the account
that is used. General method only; no real profiles appear here. Written
2026-12-08.

## Scope and boundary

- Use this only for profiles the tree owner is already authorized to view:
  profiles in the owner's own tree, profiles shared with the owner's account
  by their manager, or profiles Geni itself shows to that account.
- Do not try to get around Geni's privacy settings. Do not collect profile
  IDs from search-result HTML or page source, and do not guess or enumerate
  IDs or URLs. If the profile is not open to the account, stop.
- Deciding which real person a profile represents belongs to the tree owner.
  This procedure only recovers a link.
- Do not contact profile managers or family-group members unless the owner
  explicitly asks.

## Steps

1. **Start from a route Geni gives you.** In order of preference:
   - Open the profile from the owner's own tree or from a link the manager
     shared with the owner.
   - Open it from a Geni page that already lists it for the account, such as
     the tree, a relative's profile, or the people search with the filters
     `names`, `parent_names`, `sibling_names`, `living_status` and
     `shared_status`.
2. **Use the link Geni offers.** Open the profile from that page and copy the
   address from the browser. If the people-search row only offers a Pro
   upgrade, check Geni's public surname directory before concluding that no
   link is available:
   - Open `https://www.geni.com/surnames/people/<surname>?page=N`, replacing
     `<surname>` with the surname from the request and `N` with a page number.
     Use the directory's pagination to find entries for the given name.
   - Follow only a profile link displayed in the directory. Confirm that the
     opened profile matches the details supplied by the owner (step 3), then
     copy the address from the browser. A name match or an upgrade link is
     not enough.
   - If no matching link is published, or the listed link also leads to an
     upgrade, sign-in, or access prompt, stop and use the access route below.
3. **Identify the profile from what the owner supplied.** The primary route
   is the owner's own identification: the owner names the profile, sends a
   link or a screenshot, or points to it in the owner's tree. If the request
   carries only details the owner wrote (for example a name), check the
   profile page the account is shown against those details only. Do not
   gather, compare or list any other detail from the page, such as family or
   manager lines. If the owner's details do not clearly match one profile,
   return no link and ask the owner.
4. **Return only the link** the owner's request led to, with the route used
   and one line saying it matches what the owner supplied. Do not add
   relationship, family or manager details.

## If access is missing

Ask the tree owner to request access from the profile's manager through
Geni's own sharing or invitation route, then repeat from step 1.
