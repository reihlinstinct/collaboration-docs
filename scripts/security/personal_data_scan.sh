#!/usr/bin/env bash
# Scan tracked Markdown/YAML for personal data and secrets.
# Exemptions are stripped per token, never per line (#22, #56):
# - Allowlisted strings are removed only when the WHOLE token has an exact
#   allowed shape: an email on users.noreply.github.com or example.invalid, a
#   github.com/reihlinstinct URL or owner/repo path, a *.example.invalid host,
#   or the bare word reihlinstinct. A token must start and end at a boundary
#   (anything outside letters, digits and . _ % + @ / -), so an allowlisted word
#   glued to other text (a token, an address, a number, or a path after an
#   address) is not exempt and the rest is still checked.
# - Token and private-key shapes are never exempted: they are checked on the
#   unstripped line, so an allowed URL path cannot hide a credential.
# - Exact 40-hex action pins (owner/action@<40 hex>) on `uses:` lines trip the
#   numeric checks, so those tokens are removed before the two numeric checks
#   only.
set -u
cd "$(git rev-parse --show-toplevel)"
files=$(git ls-files '*.md' '*.yml')
fail=0
uses_pin='[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+@[a-f0-9]{40}'
# Token boundaries: the start of the content after "file:line:", or one
# character outside the run class (which includes the underscore).
lb='(^[^:]*:[0-9]+:|[^A-Za-z0-9._%+@/_-])'
rb='([^A-Za-z0-9._%+@/_-]|$)'

strip_allowed() { # remove whole allowlisted tokens from the content after "file:line:"
  sed -E ":a
    s#$lb[A-Za-z0-9._%+-]+@users\.noreply\.github\.com$rb#\1\2#
    s#$lb[A-Za-z0-9._%+-]+@([A-Za-z0-9-]+\.)*[A-Za-z0-9-]*example\.invalid$rb#\1\3#
    s#$lb(https?://)?(www\.)?github\.com/reihlinstinct(/[A-Za-z.-]+|/[0-9]{1,5})*$rb#\1\5#
    s#$lb(https?://)?([A-Za-z-]+\.)*example\.invalid(/[A-Za-z.-]+|/[0-9]{1,5})*$rb#\1\5#
    s#$lb(reihlinstinct/[A-Za-z-]+|reihlinstinct)$rb#\1\3#
    ta"
}

check() { # label regex - report file:line only, never the matched content
  hits=$(grep -HnEI "$2" $files | strip_allowed | grep -EI "$2" | cut -d: -f1-2 || true)
  if [ -n "$hits" ]; then
    printf '%s\n' "$hits"
    echo "::error::possible $1 found"; fail=1; fi
}

check_raw() { # label regex - credential shapes are never exempt, so no allowlist stripping (#56)
  hits=$(grep -HnEI "$2" $files | cut -d: -f1-2 || true)
  if [ -n "$hits" ]; then
    printf '%s\n' "$hits"
    echo "::error::possible $1 found"; fail=1; fi
}

check_num() { # label regex - like check, with exact 40-hex uses: pins stripped per token
  hits=$(grep -HnEI "$2" $files | sed -E "/uses:/s|$uses_pin||g" | strip_allowed | grep -EI "$2" | cut -d: -f1-2 || true)
  if [ -n "$hits" ]; then
    printf '%s\n' "$hits"
    echo "::error::possible $1 found"; fail=1; fi
}

check "email address" '[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}'
check_num "phone-like number" '(\+?[0-9]{1,3}[ -])?[0-9]{2,3}[ -][0-9]{3}[ -][0-9]{3,4}'
check_num "long ID-like number" '[0-9]{8,}'
check_raw "token" '(gh[pousr]_[A-Za-z0-9_-]{20,}(\.[A-Za-z0-9_-]+)*|github_pat_[A-Za-z0-9_]{30,}|xox[bp]-[A-Za-z0-9-]{10,}|AKIA[A-Z0-9]{16})'
check_raw "private key" 'BEGIN [A-Z ]*PRIVATE KEY'
exit $fail
