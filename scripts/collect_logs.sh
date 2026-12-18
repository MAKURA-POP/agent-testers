#!/usr/bin/env bash
# Para el workflow «sin artifacts»: saca los informes cifrados del registro y los descifra como collect.sh.
# Uso: bash scripts/collect_logs.sh <run_id>
set -euo pipefail
RUN=$1; REPO=$(gh repo view --json nameWithOwner -q .nameWithOwner)
PRIV=$HOME/.mobile-agent-testers/${REPO//\//_}.pem; OUT=runs/$RUN; H=$(dirname "$0")
mkdir -p "$OUT/enc"
gh api "repos/$REPO/actions/runs/$RUN/jobs?per_page=100" -q '.jobs[]|select(.name|test("^(android|ios) "))|[.id,(.name|capture("\\((?<p>[a-z0-9_-]+)").p)]|@tsv' | while read -r J W; do
  gh api "repos/$REPO/actions/jobs/$J/logs" < /dev/null > "$OUT/enc/$J.log" || { echo "trabajo $J: sin registro"; continue; }
  python3 "$H/leer_log.py" "$OUT/enc/$J.log" "$OUT/enc/$J" "$W" || echo "trabajo $J: sin informe"
done
for key in "$OUT"/enc/*/*.key.bin; do
  [ -e "$key" ] || { echo "sin informes"; exit 1; }
  name=$(basename "$key" .key.bin); dir=$(dirname "$key")
  pass=$(openssl pkeyutl -decrypt -inkey "$PRIV" -pkeyopt rsa_padding_mode:oaep -in "$key")
  mkdir -p "$OUT/$name"
  openssl enc -d -aes-256-cbc -pbkdf2 -in "$dir/$name.tgz.enc" -pass "pass:$pass" | tar xz -C "$OUT/$name"
  python3 "$H/agent_status.py" "$OUT/$name/results/agent-output.json" "$OUT/$name/results/agent-errors.txt" "$name" || true
done
python3 "$H/summarize.py" "$OUT" > "$OUT/SUMMARY.md" && echo "Summary: $OUT/SUMMARY.md"
