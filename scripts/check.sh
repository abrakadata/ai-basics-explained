#!/usr/bin/env bash
# Static consistency checks for ai-concepts.html (no browser needed). Exit 1 on any failure.
set -u
cd "$(dirname "$0")/.."
F=ai-concepts.html; fail=0
ok(){ echo "  ok   $1"; } ; bad(){ echo "  FAIL $1"; fail=1; }
[ -f "$F" ] || { echo "  FAIL $F not found in $(pwd) — it must stay at the repo root"; exit 1; }

echo "Checking $F"

# 1. nav hrefs -> anchors
missing=$(for id in $(grep -oE 'href="#[a-z][a-z0-9-]*"' "$F" | sed 's/href="#//;s/"//' | sort -u); do
  grep -q "id=\"$id\"" "$F" || echo "$id"; done)
[ -z "$missing" ] && ok "all nav hrefs resolve to an id" || bad "nav hrefs with no anchor: $missing"

# 2. sections[] ids exist
missing=$(sed -n '/const sections = \[/,/\];/p' "$F" | grep -oE "'[a-z-]+'" | tr -d "'" | while read -r id; do
  grep -q "id=\"$id\"" "$F" || echo "$id"; done)
[ -z "$missing" ] && ok "all sections[] ids exist" || bad "sections[] ids with no anchor: $missing"

# 3. data-def keys == DEFS keys, no duplicates
defs_used=$(grep -oE 'data-def="[^"]+"' "$F" | sed 's/data-def="//;s/"//')
dups=$(echo "$defs_used" | sort | uniq -d)
[ -z "$dups" ] && ok "no duplicate data-def markers" || bad "term marked more than once: $dups"
used_sorted=$(echo "$defs_used" | sort -u)
defined=$(sed -n '/const DEFS = {/,/^  };/p' "$F" | grep -oE '^    "[a-z-]+": \{' | sed 's/^    "//;s/": {//' | sort -u)
diff_out=$(diff <(echo "$used_sorted") <(echo "$defined"))
[ -z "$diff_out" ] && ok "data-def keys match DEFS keys ($(echo "$defined" | wc -l) terms)" || bad "data-def/DEFS mismatch:
$diff_out"

# 4. self-contained
ext=$(grep -oE '(src|href)="https?://[^"]+"' "$F")
[ -z "$ext" ] && ok "no external src/href" || bad "external references found: $ext"

# 5. balanced style/script tags
for t in style script; do
  o=$(grep -c "<$t[ >]" "$F"); c=$(grep -c "</$t>" "$F")
  [ "$o" = "$c" ] && ok "<$t> balanced ($o)" || bad "<$t> open=$o close=$c"
done

[ $fail = 0 ] && echo "All checks passed." || { echo "Some checks FAILED."; exit 1; }
