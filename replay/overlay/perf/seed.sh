#!/usr/bin/env bash
# Workflows to show in pairrun's runs, through the app's own API: 40 definitions, one run of each.
set -euo pipefail
api=http://localhost:$PORT/api
post() { curl --fail-with-body --silent --show-error --max-time 30 -H 'Content-Type: application/json' -d "$2" "$api/$1" > /dev/null; }
for i in $(seq -w 1 40); do
  post metadata/workflow '{"name":"pairrun_'"$i"'","version":1,"description":"Made for pairrun","schemaVersion":2,"ownerEmail":"pairrun@example.com",
    "tasks":[{"name":"set","taskReferenceName":"set_ref","type":"SET_VARIABLE","inputParameters":{"number":"'"$i"'"}}]}'
  post "workflow/pairrun_$i" '{}'
done
# The runs are finished in the background: wait until the search shows them all.
for _ in $(seq 60); do
  n=$(curl --silent "$api/workflow/search?query=status%3DCOMPLETED&size=100" | grep -o '"totalHits":[0-9]*' | cut -d: -f2 || true)
  [ "${n:-0}" -ge 40 ] && exit 0
  sleep 1
done
echo "only ${n:-0} of 40 runs finished" >&2; exit 1
