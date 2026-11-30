#!/bin/bash
# Swap the live pond's memory for the made-up demo memory in pond/demo-memory/.
# The real memory is moved (never deleted) to ~/pond-memory-backup-<time>/.
# Run on the Sprite: bash scripts/demo-reset.sh [repo folder, default ~/the-pond]
# Then restart the service so the in-process chats are cleared too.
set -euo pipefail
SRC="$(cd "$(dirname "$0")/.." && pwd)/pond/demo-memory"
cd "${1:-$HOME/the-pond}"
B=~/pond-memory-backup-$(date +%Y%m%d-%H%M%S)
mkdir -p "$B"
for f in pond/memory pond/pond_log.md pond/last_seen.txt pond/picture.json; do
  [ -e "$f" ] && mv "$f" "$B/"
done
cp -r "$SRC/memory" pond/memory
cp "$SRC/pond_log.md" pond/pond_log.md
SRC="$SRC" python3 - <<'PY'
import json, time
p = json.load(open(__import__("os").environ["SRC"] + "/picture.json")); p["at"] = int(time.time())
json.dump(p, open("pond/picture.json", "w"))
PY
date +%s > pond/last_seen.txt
echo "Real memory backed up to $B:"; ls -la "$B"
echo "Demo memory in place:"; ls pond/memory
