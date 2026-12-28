# Group one span's user-typed messages by their first words; print each family once with its count and time range, longest text.
import json, re, sys, collections
d0, d1, n = sys.argv[1], sys.argv[2], int(sys.argv[3]); key = int(sys.argv[4]) if len(sys.argv) > 4 else 34
g = collections.defaultdict(list)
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
    if len(t) < 8: continue
    g[re.sub(r'[^a-z]', '', t.lower())[:key]].append((d, t))
fams = sorted(g.values(), key=lambda v: min(x[0] for x in v))
for v in fams:
    v.sort(); longest = max(v, key=lambda x: len(x[1]))
    print(f'[{v[0][0][5:16]}{" x" + str(len(v)) + " to " + v[-1][0][5:16] if len(v) > 1 else ""}] {longest[1][:n]}')
print(len(fams), 'families')
