#!/usr/bin/env bash
# Escribe los archivos ya cifrados de results.enc/ en el registro de la corrida (base64, con sha256).
# Los lee scripts/collect_logs.sh. Sirve cuando GitHub no deja guardar artifacts ni crear releases.
set -euo pipefail
P=$1
for f in "results.enc/$P.tgz.enc" "results.enc/$P.key.bin"; do
  [ -f "$f" ] && [ ! -L "$f" ] || { echo "falta $f"; exit 1; }
  sum=$(python3 -I -c 'import hashlib,sys;print(hashlib.sha256(open(sys.argv[1],"rb").read()).hexdigest())' "$f")
  echo "@@INICIO $(basename "$f") $sum"
  python3 -I -c 'import base64,sys
b=base64.b64encode(open(sys.argv[1],"rb").read()).decode()
for i in range(0,len(b),4000): print("@@D "+b[i:i+4000])' "$f"
  echo "@@FIN $(basename "$f")"
done
