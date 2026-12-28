# Print the different user-typed messages of one day (or a span), in time order, cut to N characters.
import json, re, sys, collections
d0, d1, n = sys.argv[1], sys.argv[2], int(sys.argv[3])
skip = re.compile(sys.argv[4], re.I) if len(sys.argv) > 4 else None
seen = set(); out = []; per = collections.Counter()
for l in open('/home/user/obelisk-everything/deep-pass-20261222/second-session/typed-messages/ALL-BY-DATE.jsonl', encoding='utf8'):
    m = json.loads(l)
    if m.get('kind') != 'typed': continue
    d = str(m.get('date'))[:19]
    if not (d0 <= d[:10] <= d1): continue
    t = m.get('text') or ''
    t = re.sub(r'\[@[^\]]*\]\([^)]*\)', ' ', t)
    t = re.sub(r'\[([^\]]{1,60})\]\(codex://[^)]*\)', r'[\1]', t)
    t = re.sub(r'# Files mentioned by the user:.*?## My request[^:]*:', ' ', t, flags=re.S)
    t = re.sub(r'## Referenced chats with Codex:.*?## My request[^:]*:', ' ', t, flags=re.S)
    t = re.sub(r'# Response annotations.*?(?=## My request|$)', ' ', t, flags=re.S)
    t = re.sub(r'<attached_files>.*?</attached_files>', ' ', t, flags=re.S)
    t = re.sub(r'## My request[^:]*:', ' ', t)
    t = re.sub(r'\s+', ' ', t).strip()
    k = re.sub(r'[^a-z]', '', t.lower())[:90]
    if len(t) < 8 or k in seen: continue
    if skip and skip.search(t): continue
    seen.add(k); per[d[:10]] += 1; out.append((d, t))
if n == 0:
    for k in sorted(per): print(k, per[k])
else:
    for d, t in sorted(out): print(f'[{d[5:16]}] {t[:n]}')
    print(len(out), 'different messages')
