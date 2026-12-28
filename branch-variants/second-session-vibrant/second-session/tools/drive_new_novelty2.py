# Do the JSON, JSONL and CSV files of the new Drive zips hold text that is in no repo text and in no new .md file?
import csv, re, os, sys, json, collections
csv.field_size_limit(10**9)
S = '/tmp/claude-0/s/359679107335/scratchpad'; N = S + '/drive-new-20261222'
key = lambda s: re.sub(r'[\W_]+', '', s).lower()
seen = set()
for r in csv.DictReader(open(S + '/uniq.tsv'), delimiter='\t'):
    if r['text'] != '1' or int(r['size']) > 40_000_000: continue
    l = r['label']
    if not l.startswith(('5-conversations', '7-background', '1-obl-language', '3-studies/whole-picture', '4-outside-problems/20261222-repo-obelisk-research')): continue
    if not l.lower().endswith(('.md', '.txt', '.tex', '.json', '.jsonl', '.html', '.js')) and '.' in l.rsplit('/', 1)[-1]: continue
    try: t = open(r['disk'], encoding='utf8', errors='replace').read()
    except Exception: continue
    if l.lower().endswith(('.json', '.jsonl', '.js')): t = t.replace('\\n', '\n')
    for ln in t.split('\n'):
        k = key(ln)
        if len(k) >= 40: seen.add(hash(k))
rows = [r for r in csv.DictReader(open(N + '/members.tsv'), delimiter='\t') if r['in_repo'] == 'no']
md = set()
for r in rows:
    if os.path.splitext(r['path'])[1].lower() in ('.md', '.txt'):
        for ln in open(r['disk'], encoding='utf8', errors='replace').read().split('\n'):
            k = key(ln)
            if len(k) >= 40: md.add(hash(k))
def strings(o):
    if isinstance(o, str): yield o
    elif isinstance(o, dict):
        for v in o.values(): yield from strings(v)
    elif isinstance(o, list):
        for v in o: yield from strings(v)
out = open(N + '/new_lines_data.tsv', 'w', encoding='utf8')
for r in rows:
    e = os.path.splitext(r['path'])[1].lower()
    if e not in ('.json', '.jsonl', '.csv'): continue
    t = open(r['disk'], encoding='utf8', errors='replace').read(); texts = []
    try:
        if e == '.json': texts = list(strings(json.loads(t)))
        elif e == '.jsonl': texts = [s for l in t.split('\n') if l.strip() for s in strings(json.loads(l))]
        else: texts = [c for row in csv.reader(t.split('\n')) for c in row]
    except Exception as ex: texts = t.split('\n')
    a = b = c = 0; ex = []
    for s in texts:
        for ln in str(s).split('\n'):
            k = key(ln)
            if len(k) < 40 or re.fullmatch(r'[0-9a-f]{40,}', k): continue
            h = hash(k)
            if h in seen: a += len(ln)
            elif h in md: b += len(ln)
            else:
                c += len(ln); out.write(f"{r['path']}\t{ln}\n")
                if len(ex) < 2: ex.append(ln[:150])
    print(f"{(r['container'][:24] + '!' if r['container'] else '') + r['path'][:52]:78} in repo text {a:>9,} | in the new .md files {b:>9,} | in neither {c:>9,}")
    for x in ex: print('      e.g.', x)
