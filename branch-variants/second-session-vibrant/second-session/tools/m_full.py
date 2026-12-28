# Print user-typed messages in full for a time window (UTC), optional regex.
import json, re, sys
t0, t1 = sys.argv[1], sys.argv[2]; pat = re.compile(sys.argv[3], re.I) if len(sys.argv) > 3 else None; mx = int(sys.argv[4]) if len(sys.argv) > 4 else 3000
seen = set()
for l in open('/home/user/obelisk-everything/deep-pass-20261222/second-session/typed-messages/ALL-BY-DATE.jsonl', encoding='utf8'):
    m = json.loads(l)
    if m.get('kind') != 'typed': continue
    d = str(m.get('date'))[:19]
    if not (t0 <= d <= t1): continue
    t = re.sub(r'\s+', ' ', m.get('text') or '').strip()
    if pat and not pat.search(t): continue
    k = t[:200]
    if k in seen: continue
    seen.add(k)
    print(f"\n[{d}] id={m.get('id')} files={str(m.get('files') or m.get('file') or '')[:230]}\n{t[:mx]}")
