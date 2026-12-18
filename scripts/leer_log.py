"""Saca del registro de un trabajo los archivos cifrados que escribió informe_al_log.sh. Uso: leer_log.py <log> <carpeta> <persona>
Solo acepta los dos archivos de esa persona; si aparecen repetidos vale el último, que es el del paso final."""
import base64, hashlib, os, re, sys
log, out, who = sys.argv[1:4]
valid = {who + ".tgz.enc", who + ".key.bin"}; files = {}
os.makedirs(out, exist_ok=True)
name = None
for line in open(log, encoding="utf-8", errors="replace"):
    line = re.sub(r"^\ufeff?\d{4}-\d\d-\d\dT[\d:.]+Z ", "", line.rstrip("\r\n"))
    m = re.fullmatch(r"@@INICIO ([\w-]+\.(?:tgz\.enc|key\.bin)) ([0-9a-f]{64})", line)
    if m and m[1] in valid: name, want, parts = m[1], m[2], []; continue
    if name and line.startswith("@@D "): parts.append(line[4:]); continue
    if name and line == "@@FIN " + name:
        data = base64.b64decode("".join(parts))
        if hashlib.sha256(data).hexdigest() != want: sys.exit(f"{name}: llegó incompleto")
        files[name] = data; name = None
if set(files) != valid: sys.exit("no está el informe de " + who)
for n, d in files.items(): open(os.path.join(out, n), "wb").write(d)
print(f"{who}: informe en {out}")
