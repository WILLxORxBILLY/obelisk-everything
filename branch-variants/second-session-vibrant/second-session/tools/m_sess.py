# Print rows of a session data file (.js: rows = [turn, role U/A/C, segment, line, UTC time, text]).
import json, re, sys
raw = open(sys.argv[1], encoding='utf8').read()
m = re.match(r'^\s*(?:(?:const|var|let)\s+)?[\w.$]+\s*(?:=|\()\s*', raw[:200])
body = raw[m.end():].rstrip().rstrip(';').rstrip(')')
rows = json.loads(body)
roles = sys.argv[2]; n = int(sys.argv[3]); t0 = sys.argv[4] if len(sys.argv) > 4 else ''; t1 = sys.argv[5] if len(sys.argv) > 5 else '9'
for r in rows:
    if r[1] not in roles: continue
    if not (t0 <= str(r[4]) <= t1): continue
    t = re.sub(r'\[@[^\]]*\]\([^)]*\)', ' ', str(r[5]))
    t = re.sub(r'\n\s*\n+', '\n', t).strip()
    print(f"\n[{str(r[4])[5:16]} {r[1]} turn {r[0]} line {r[3]}] {t[:n]}")
print('\nrows', len(rows))
