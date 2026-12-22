# Merge the typed-message records of all source families into one list by date. Plain facts only: nothing is ranked.
import json, glob, os, re, csv, collections
S = '/tmp/claude-0/s/359679107335/scratchpad'; D = '/home/user/obelisk-everything/deep-pass-20261222/second-session/typed-messages'
csv.field_size_limit(10**9)
MT = {}
p = S + '/their/deep-pass-20261222/MESSAGE-TIMES.tsv'
if os.path.exists(p):
    for r in csv.DictReader(open(p, encoding='utf8'), delimiter='\t'): MT[f"{r['number in Grand150']}.{r['segment']}.{r['line']}"] = r['time']
LAB = {}
for p in glob.glob(S + '/bw/read/*.labels.tsv'):
    for l in open(p, encoding='utf8'):
        a = l.rstrip('\n').split('\t')
        if len(a) >= 2 and a[0].startswith('01-codex-'): LAB[a[0]] = (a[1].strip(), a[2].strip() if len(a) > 2 else '')
R = []; fam = collections.OrderedDict()
for p in sorted(glob.glob(S + '/bw/raw/*.jsonl')):
    f = os.path.basename(p)[:-6]
    for l in open(p, encoding='utf8'):
        if not l.strip(): continue
        try: e = json.loads(l)
        except Exception: continue
        if not isinstance(e.get('text'), str) or not e.get('id'): continue
        e['family'] = f.replace('-added', '')
        if e['family'].startswith('01-'):
            if e.get('locator') in MT: e['date'] = MT[e['locator']]; e['date_basis'] = 'message time from the saved session file'
            if e['id'] in LAB: e['kind'] = {'typed': 'typed', 'mixed': 'typed', 'pasted': 'pasted', 'machine': 'machine', 'unsure': 'typed'}.get(LAB[e['id']][0], e['kind']); e['label_note'] = ' '.join(LAB[e['id']])
        R.append(e)
ws = lambda t: re.sub(r'\s+', ' ', t).strip()
def core(t):
    t = re.sub(r'(?s)^\s*# (Files|Applications) (mentioned|pasted) by the user:.*?## My request:', '', t)
    return re.sub(r'\W+', '', t.lower())
groups = collections.OrderedDict()
for e in R:
    k = core(e['text'])
    if len(k) < 3 or ws(e['text']) == '[excluded]': continue
    groups.setdefault(k, []).append(e)
def dkey(e):
    d = e.get('date') or ''
    return d if re.match(r'20\d\d-\d\d-\d\d', d) else ''
pref = {'typed': 0, 'handwritten': 0, 'pasted': 1, 'machine': 2, 'quoted-by-ai': 3}
out = []
for k, g in groups.items():
    dated = sorted([e for e in g if dkey(e)], key=lambda e: (dkey(e)[:10], -len(dkey(e))))
    first = (dated[0] if dated else g[0])
    best = sorted(g, key=lambda e: (pref.get(e.get('kind'), 4), 0 if dkey(e) else 1, -len(dkey(e))))[0]
    out.append(dict(id=best['id'], date=dkey(first) or '', kind=best.get('kind'), platform=best.get('platform'), session=best.get('session', ''), file=best.get('file'), line=best.get('line'), text=best['text'], times_sent=len([e for e in g if e['family'].startswith('01-')]) or 1, copies=len(g), other_ids=[e['id'] for e in g if e['id'] != best['id']][:8], families=sorted({e['family'] for e in g})))
out.sort(key=lambda e: (0, e['date']) if e['date'] else (1, e['id']))
os.makedirs(D, exist_ok=True)
with open(D + '/ALL-BY-DATE.jsonl', 'w', encoding='utf8') as f:
    for e in out: f.write(json.dumps(e, ensure_ascii=False) + '\n')
k = collections.Counter(e['kind'] for e in out); pl = collections.Counter(e['platform'] for e in out)
mo = collections.Counter((e['date'][:7] or 'no date') for e in out)
ch = collections.Counter(); 
for e in out: ch[e['kind']] += len(e['text'])
fam = collections.OrderedDict()
for e in R:
    a = fam.setdefault(e['family'], collections.Counter()); a['records'] += 1; a[e.get('kind') or '?'] += 1
with open(D + '/INDEX.md', 'w', encoding='utf8') as f:
    f.write('# Index of typed messages\n\nAgent-written, 2026-12-22. This is a list of messages on the user side of AI sessions, and of one handwritten page, found in every file type of the collection. It is an index of plain facts. Who wrote a text carries no weight, so nothing here is ranked.\n\n')
    f.write(f'- `ALL-BY-DATE.jsonl`: {len(out):,} different messages, oldest first, merged from {len(R):,} records. A message that exists in several copies or exports is listed once, with the other record ids.\n- One file per source family holds the records as extracted, with the notes of the extractor (`<family>.md`).\n- Each record text was checked word for word against its source file by a script. Messages read from images are the exception: their notes say so.\n- `kind`: `typed` = typed by the user; `pasted` = sent by the user but written by someone else (AI text, a document, a prepared prompt); `quoted-by-ai` = an AI document quotes the user and the original message was not found; `handwritten` = the notebook page; `machine` = no person wrote it. For the Codex sessions the labels come from a reader of this session. For the other families they come from the extractors and were not audited.\n- Dates: Codex messages carry the time from the saved session file. Others carry the best date the extractor could prove. Many have none.\n\n')
    f.write('## Different messages by kind\n\n| Kind | Messages | Characters |\n|---|---|---|\n' + ''.join(f'| {a} | {b:,} | {ch[a]:,} |\n' for a, b in k.most_common()))
    f.write('\n## By month\n\n| Month | Messages |\n|---|---|\n' + ''.join(f'| {a} | {b:,} |\n' for a, b in sorted(mo.items())))
    f.write('\n## By tool\n\n| Tool | Messages |\n|---|---|\n' + ''.join(f'| {a} | {b:,} |\n' for a, b in pl.most_common()))
    f.write('\n## Records by source family\n\n| Family | Records | typed | pasted | quoted-by-ai | handwritten |\n|---|---|---|---|---|---|\n' + ''.join(f"| `{a}` | {c['records']:,} | {c['typed']:,} | {c['pasted']:,} | {c['quoted-by-ai']:,} | {c['handwritten']:,} |\n" for a, c in fam.items()))
print('records', len(R), 'different messages', len(out), dict(k)); print(sorted(mo.items())); print(pl.most_common(12)); print({a: b for a, b in ch.items()})
