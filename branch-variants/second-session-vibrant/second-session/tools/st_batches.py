"""Pack the studies of 3-studies into reading batches and write one list file per batch. Opens collected files only to count lines."""
import json, re, os, collections
S = '/tmp/claude-0/s/359679107335/scratchpad'
F, CAP, MAXS = 160_000, 330_000, 12
inv = json.load(open(S + '/bw/st/inventory.json'))
scope = json.load(open('/home/user/obelisk-everything/7-background/20261222-observatory-context-NOT-AUTHORITATIVE/ActiveObservatory/scope.json'))
sess = []
for r in scope['rows']:
    m = re.search(r'rollout-(\d{4}-\d\d-\d\d)T(\d\d)-(\d\d)', json.dumps(r.get('segments')))
    sess.append((r['id'], r['title'], (m[1] + ' ' + m[2] + ':' + m[3]) if m else ''))
open(S + '/bw/st/sessions.tsv', 'w').write('id\ttitle\tstarted (time of the machine)\n' + '\n'.join('\t'.join(x) for x in sess) + '\n')
def session_of(sx):
    for a, b, c in sess:
        g = a.split('-')
        if g[0].endswith(sx) or g[1] == sx or g[0] == sx: return f'{a[:8]} "{b}", started {c}'
    return ''
MAINRX = re.compile(r'(^|/)(result|results|readme|theorem|theorems|synthesis|join|read|report|summary|findings|proof|paper|main|index|overview|notes|evidence|open|verification|conclusion|answer|study|claims|status)[^/]*\.(md|txt|tex)$', re.I)
def rank(f):
    top = f['inner'].count('/') == 0; main = bool(MAINRX.search(f['inner']))
    return (0 if top and main else 1 if top else 2 if main else 3, f['inner'].count('/'), f['inner'].lower())
units = []; twins = []
for st in inv:
    name = st['family'] + '/' + st['study']
    uniq = sorted([f for f in st['files'] if 'dup_of' not in f], key=rank)
    dups = [f for f in st['files'] if 'dup_of' in f]
    lean = [f for f in st['lean'] if 'dup_of' not in f]
    if not uniq:
        if st['files'] or st['lean']: twins.append((name, st['dup_mostly_of'] or (dups[0]['dup_of'].split('::')[0] if dups else ''), len(st['files']), len(st['lean'])))
        else: twins.append((name, '(no text files)', 0, len(st['lean'])))
        continue
    base = dict(name=name, family=st['family'], session=st['session'], sess_note=session_of(st['session']) if st['session'] else '', n_other=st['other'], lean=lean, dups=dups, total=st['uniq_bytes'], n_uniq=len(uniq))
    if st['uniq_bytes'] <= 300_000:
        units.append(dict(base, part='', full=[(f, None) for f in uniq], skim=[], bytes=st['uniq_bytes']))
    elif st['family'] != 'observatory-NOT-AUTHORITATIVE':
        # read all of it, in parts; the top-level files first, then each sub-folder in path order
        uniq = sorted(uniq, key=lambda f: (0 if f['inner'].count('/') == 0 else 1, f['inner'].lower()))
        # long documents: read all of it, in parts
        pieces = []
        for f in uniq:
            if f['size'] <= 300_000: pieces.append((f, None, f['size'])); continue
            try: lines = open(f['disk'], 'rb').read().split(b'\n')
            except Exception: pieces.append((f, None, f['size'])); continue
            a = 0; acc = 0
            for i, l in enumerate(lines):
                acc += len(l) + 1
                if acc >= 280_000 or i == len(lines) - 1:
                    pieces.append((f, (a + 1, i + 1), acc)); a = i + 1; acc = 0
        parts = [[]]; pb = 0
        for p in pieces:
            if pb + p[2] > CAP and parts[-1]: parts.append([]); pb = 0
            parts[-1].append(p); pb += p[2]
        for k, ps in enumerate(parts):
            units.append(dict(base, part=f'part {k + 1} of {len(parts)}', full=[(f, rng) for f, rng, _ in ps], skim=[], bytes=sum(x[2] for x in ps), lean=lean if k == 0 else [], dups=dups if k == 0 else []))
    else:
        full = []; skim = []; acc = 0
        for f in uniq:
            if acc + f['size'] <= F or not full: full.append((f, None)); acc += f['size']
            else: skim.append(f)
        units.append(dict(base, part='', full=full, skim=skim, bytes=acc + 6000 * min(len(skim), 30)))
def skey(u): return (u['family'], u['session'] or 'zzzz', u['name'].lower(), u['part'])
units.sort(key=skey)
batches = []; cur = []; cb = 0
for u in units:
    if cur and (cur[0]['family'] != u['family'] or cb + u['bytes'] > CAP or len(cur) >= MAXS): batches.append(cur); cur = []; cb = 0
    cur.append(u); cb += u['bytes']
if cur: batches.append(cur)
os.makedirs(S + '/bw/st/batches', exist_ok=True)
for f in os.listdir(S + '/bw/st/batches'): os.remove(S + '/bw/st/batches/' + f)
meta = []
for i, b in enumerate(batches):
    bid = f'B{i + 1:03d}'; L = [f'# Reading list {bid}: family {b[0]["family"]}, {len(b)} studies', '']
    for u in b:
        L.append(f'## STUDY {u["name"]}' + (f'   ({u["part"]})' if u['part'] else ''))
        L.append(f'- Unique text in the whole study: {u["total"] / 1000:.0f} KB in {u["n_uniq"]} files. Other files (data, logs, programs): {u["n_other"]}.')
        if u['sess_note']: L.append(f'- The code in the folder name points to session {u["sess_note"]}.')
        L.append('- Read in full:')
        for f, rng in u['full']:
            L.append(f'  - `{f["disk"]}`' + (f' lines {rng[0]} to {rng[1]}' if rng else '') + f'  (label `{f["label"]}`; {f["size"] / 1000:.1f} KB' + (f'; archive date {f["date"]}' if f.get('date') else '') + ')')
        if u['skim']:
            L.append(f'- Skim, first 80 lines each ({len(u["skim"])} files' + (', the first 30 are listed' if len(u['skim']) > 30 else '') + '):')
            for f in u['skim'][:30]: L.append(f'  - `{f["disk"]}`  (label `{f["label"]}`; {f["size"] / 1000:.1f} KB)')
        if u['lean']:
            L.append(f'- Lean files ({len(u["lean"])}; open one only to copy the statement of a theorem that the text relies on): ' + ', '.join('`' + f['disk'] + '`' for f in u['lean'][:8]) + (' ...' if len(u['lean']) > 8 else ''))
        if u['dups']:
            src = collections.Counter(f['dup_of'].split('::')[0] for f in u['dups'])
            L.append(f'- {len(u["dups"])} more text files are exact copies of files in: ' + ', '.join(f'{k} ({v})' for k, v in src.most_common(4)) + '. Do not read them again.')
        L.append('')
    open(f'{S}/bw/st/batches/{bid}.md', 'w', encoding='utf8').write('\n'.join(L))
    meta.append(dict(id=bid, family=b[0]['family'], studies=[u['name'] + ((' ' + u['part']) if u['part'] else '') for u in b], bytes=sum(u['bytes'] for u in b)))
json.dump(meta, open(S + '/bw/st/batches.json', 'w'), ensure_ascii=False)
open(S + '/bw/st/TWINS.tsv', 'w', encoding='utf8').write('study\tsame text as\ttext files\tlean files\n' + '\n'.join(f'{a}\t{b}\t{c}\t{d}' for a, b, c, d in twins) + '\n')
fam = collections.Counter(m['family'] for m in meta)
print('batches:', len(meta), '| units:', len(units), '| twins (no new text):', len(twins))
for k, v in fam.items(): print(f'  {k:32} {v:3d} batches  {sum(m["bytes"] for m in meta if m["family"] == k) / 1e6:6.2f} MB to read  {sum(len(m["studies"]) for m in meta if m["family"] == k):4d} units')
print('max batch KB', max(m['bytes'] for m in meta) / 1e3, '| min', min(m['bytes'] for m in meta) / 1e3)
