#!/usr/bin/env bash
# SPDX-FileCopyrightText: 2026 Jamie Rowe
# SPDX-License-Identifier: MIT
# Run the three SQL files on a real Db2 (Community Edition, in Docker) and check that Db2 reaches
# the same totals as the COBOL report. Needs Docker and about 4 GB of memory.
set -euo pipefail
cd "$(dirname "$0")/.."
NAME=maple-db2
WANT="$(awk '/^RECORDS ACCEPTED/{a=$3} /^TOTAL BALANCE/{b=$3} /^TOTAL INTEREST/{c=$3} END{gsub(",","",b); print a, b, c}' \
  data/expected/v1.1-PRODDATA/report.txt)"   # the signed-off COBOL report
trap 'docker rm -f "$NAME" >/dev/null 2>&1 || true' EXIT
PW="$(head -c 24 /dev/urandom | base64 | tr -dc 'A-Za-z0-9')"   # new for every run, never stored
docker run -d --name "$NAME" --privileged=true -e LICENSE=accept -e DB2INST1_PASSWORD="$PW" \
  -e DBNAME=MAPLE -e SAMPLEDB=false -e ARCHIVE_LOGS=false icr.io/db2_community/db2 >/dev/null
echo "Starting Db2, this takes a few minutes"
for i in $(seq 1 90); do
  if docker logs "$NAME" 2>&1 | grep "Setup has completed" >/dev/null; then break; fi
  [ "$i" -lt 90 ] || { echo "Db2 did not start in 15 minutes"; docker logs "$NAME" 2>&1 | tail -20; exit 1; }
  sleep 10
done
for f in 01_create_table 02_load_rows 03_reconcile; do docker cp -q "db2/$f.sql" "$NAME:/tmp/$f.sql"; done
docker exec "$NAME" sh -c 'chmod 644 /tmp/0*.sql'
out="$(docker exec "$NAME" su - db2inst1 -c \
  'db2 connect to MAPLE >/dev/null && db2 -stf /tmp/01_create_table.sql && db2 -stf /tmp/02_load_rows.sql && db2 -tf /tmp/03_reconcile.sql')"
echo "$out"
got="$(echo "$out" | awk '/^ *[0-9]+ +[0-9.]+ +[0-9.]+ *$/ {printf "%s %.2f %.2f", $1, $2, $3; exit}')"
echo "Db2:   ${got:-no totals found}"; echo "COBOL: $WANT"
if [ -n "${GITHUB_STEP_SUMMARY:-}" ]; then
  { echo "## Reconciliation on real Db2"; echo; echo "| | Accepted, balance, interest |"; echo "|---|---|"
    echo "| COBOL report | $WANT |"; echo "| Db2 | ${got:-no totals found} |"; } >> "$GITHUB_STEP_SUMMARY"
fi
[ "$got" = "$WANT" ] && echo "The totals agree"
