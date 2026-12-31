#!/usr/bin/env bash
# SPDX-FileCopyrightText: 2026 Jamie Rowe
# SPDX-License-Identifier: MIT
# The whole release story on one Linux machine: build v1.0, test it, promote it, meet a bad record in
# production, fix it as an emergency, back it out in QA and put it back.
# Libraries are folders, and GnuCOBOL stands in for the mainframe compiler. The same story on real z/OS
# is in evidence/auto-run. Usage: scripts/release-night.sh
set -uo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
LIB="$ROOT/build/release-night"; OUT="$LIB/out"; LOG="$LIB/release-night.md"
rm -rf "$LIB"; mkdir -p "$OUT" "$LIB"/{DEV,QA,PROD,BKUPDEV,BKUPQA,BKUPPROD}
pass=0; fail=0
printf '| Step | Result | |\n|---|---|---|\n' > "$LOG"

record() { # ok|bad  step  detail
  local word=PASS
  if [ "$1" = ok ]; then pass=$((pass+1)); else fail=$((fail+1)); word=FAIL; fi
  printf '  [%s] %s: %s\n' "$word" "$2" "$3"; printf '| %s | %s | %s |\n' "$2" "$word" "$3" >> "$LOG"
}
expect() { # step  wanted  got  detail
  if [ "$2" = "$3" ]; then record ok "$1" "$4"; else record bad "$1" "$4 (expected $2, got $3)"; fi
}
say() { printf '\n== %s\n' "$*"; }

build() { # v1.0|v1.1 : compile in DEV, and only in DEV
  if [ "$1" = v1.0 ]; then
    sed -E '/^.{72}CHG0002/ s/^(.{6})./\1*/' "$ROOT/src/cobol/MPINTCLC.cbl" > "$LIB/DEV/MPINTCLC.cbl"
  else cp "$ROOT/src/cobol/MPINTCLC.cbl" "$LIB/DEV/MPINTCLC.cbl"; fi
  cobc -x -std=ibm -o "$LIB/DEV/MPINTCLC" "$LIB/DEV/MPINTCLC.cbl" 2> "$OUT/compile.log"
}
promote() { # FROM TO : back up the target, then copy source and program together
  rm -f "$LIB/BKUP$2"/*; cp -p "$LIB/$2"/* "$LIB/BKUP$2/" 2>/dev/null
  cp -p "$LIB/$1"/* "$LIB/$2/"
}
backout() { cp -p "$LIB/BKUP$1"/* "$LIB/$1/"; }
finger() { sha256sum "$LIB/$1/MPINTCLC" | cut -c1-12; }
sorted() { # sort the input into 80-byte records, as STEP020 does
  LC_ALL=C sort "$ROOT/data/$1DATA.txt" | while IFS= read -r l; do printf '%-80.80s' "$l"; done > "$OUT/$1.SORTED"
}
step030() { # ENV DATA : run the program on the sorted file
  rm -f "$OUT/$2.RPT" "$OUT/$2.REJ"
  DD_ACCTIN="$OUT/$2.SORTED" DD_RPTOUT="$OUT/$2.RPT" DD_REJOUT="$OUT/$2.REJ" "$LIB/$1/MPINTCLC" > "$OUT/$1-$2.log"; RC=$?
}
stream() { sorted "$2"; step030 "$1" "$2"; }
pat() { # DATA BASELINE : 0 when the report matches the signed-off one exactly
  diff <(fold -w 80 "$OUT/$1.RPT" | sed 's/ *$//') <(sed 's/ *$//' "$ROOT/data/expected/$2/report.txt") > "$OUT/pat.txt"; echo $?
}
total() { sed -n "s/.*$2 *//p" "$OUT/$1.log" | tr -d ' '; }

say "Build v1.0 and test it"
build v1.0; expect "Build v1.0 in DEV" 0 $? "compiled"
stream DEV TEST; expect "Unit run in DEV" 4 "$RC" "return code 4, one planned reject"
promote DEV QA; stream QA TEST
expect "Acceptance test in QA" 0 "$(pat TEST v1.0-TESTDATA)" "report matches the signed-off baseline"

say "CHG0001: release v1.0"
promote QA PROD
expect "Same program everywhere" "$(finger DEV)" "$(finger PROD)" "DEV and PROD fingerprint $(finger PROD)"
stream PROD TEST; expect "Check production" 0 "$(pat TEST v1.0-TESTDATA)" "report matches the signed-off baseline"

say "First night with real data"
stream PROD PROD
expect "v1.0 meets a blank balance" 4 "$RC" "return code 4, the same as any normal night"
expect "The count gives it away" 9 "$(total PROD-PROD ACCEPTED)" "9 accounts accepted, but only 8 are good"
expect "Compare with the baseline" 1 "$(pat PROD v1.1-PRODDATA)" "the report does not match, so the bad record is caught"
BAD="$(total PROD-PROD 'TOTAL BALANCE')"
echo "  Total balance with the bad record, on this machine: $BAD"

say "CHG0002: emergency fix"
build v1.1; expect "Build v1.1 in DEV" 0 $? "compiled"
promote DEV QA; stream QA PROD
expect "Emergency test in QA" 0 "$(pat PROD v1.1-PRODDATA)" "8 accepted, 2 rejected, matches the baseline"
promote QA PROD; step030 PROD PROD
expect "Restart from STEP030" 0 "$(pat PROD v1.1-PRODDATA)" "sorted file reused, report now correct"
expect "Total after the fix" 639,353.84 "$(total PROD-PROD 'TOTAL BALANCE')" "639,353.84"

say "Backout drill in QA"
backout QA; stream QA TEST
expect "QA is back on v1.0" 0 "$(pat TEST v1.0-TESTDATA)" "matches the v1.0 baseline"
stream QA PROD; expect "And it really is v1.0" 9 "$(total QA-PROD ACCEPTED)" "it accepts the bad record again"
promote DEV QA; expect "QA returned to v1.1" "$(finger PROD)" "$(finger QA)" "same fingerprint as PROD, $(finger QA)"

printf '\n%s passed, %s failed\n' "$pass" "$fail"
if [ -n "${GITHUB_STEP_SUMMARY:-}" ]; then
  { echo "## Release night: $pass passed, $fail failed"; echo; cat "$LOG"; echo
    echo "With the bad record, v1.0 on this machine reported a total balance of **$BAD**. The right answer is **639,353.84**."; } >> "$GITHUB_STEP_SUMMARY"
fi
[ "$fail" -eq 0 ]
