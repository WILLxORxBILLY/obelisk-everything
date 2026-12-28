# Join the sweep rows with their claims; write all accounts by kind, and the step lists by date.
import json, glob, os, re, collections
S = '/tmp/claude-0/s/359679107335/scratchpad'
E = json.load(open(S + '/bw/d/evidence.json'))
rows = []
for p in sorted(glob.glob(S + '/bw/d/rows/B*.jsonl')):
    for l in open(p, encoding='utf8'):
        if l.strip():
            try: r = json.loads(l)
            except Exception: continue
            e = E.get(r.get('claim'))
            if not e: continue
            r['when'] = (e.get('time') or e.get('date') or 'date unknown'); r['file'] = e.get('file'); r['line'] = e.get('line'); r['quote'] = e.get('quote'); r['speaker'] = e.get('speaker'); rows.append(r)
def key(r):
    w = r['when']; return (0, w) if re.match(r'20\d\d-\d\d-\d\d', w) else (1, w)
rows.sort(key=key, reverse=False)
json.dump(rows, open(S + '/bw/d/accounts.json', 'w'), ensure_ascii=False)
k = collections.Counter(r.get('kind') for r in rows); print('rows', len(rows), dict(k))
dated = [r for r in rows if key(r)[0] == 0]; undated = [r for r in rows if key(r)[0] == 1]
def short(f): return re.sub(r'^.*?/(?=[^/]*/[^/]*$)', '…/', f or '') if f and len(f) > 70 else (f or '')
with open(S + '/bw/d/STEP-LISTS.md', 'w') as o:
    st = [r for r in rows if r.get('kind') == 'steps' and r.get('steps')]
    o.write(f'# Every list of steps for the algorithm found in the readers\' claims\n\nAgent-written, 2026-12-22. {len(st)} rows, newest first. Dates and times come from the claim or from the saved session files. The speaker is a plain label.\n\n')
    for r in sorted([x for x in st if key(x)[0] == 0], key=key, reverse=True) + [x for x in st if key(x)[0] == 1]:
        o.write(f"## {r['when'][:16]} · {r.get('speaker')} · `{r['claim']}`\n\n" + '\n'.join(f'{i+1}. {s}' for i, s in enumerate(r['steps'])) + f"\n\n- Differs: {r.get('differs', '')}\n- Where: `{r.get('file')}` line {r.get('line')}\n- Quote: \"{(r.get('quote') or '')[:420]}\"\n\n")
with open(S + '/bw/d/ACCOUNTS-BY-KIND.md', 'w') as o:
    o.write('# Accounts of the algorithm in the readers\' claims, by kind, newest first\n\nAgent-written, 2026-12-22. One line per row of the sweep. Open `accounts.json` or the claim id for the quote and file.\n')
    for kind in ('definition', 'usage', 'start', 'runs', 'limit', 'change', 'conflict', 'origin'):
        rs = [r for r in rows if r.get('kind') == kind]
        o.write(f'\n## {kind} ({len(rs)})\n\n')
        for r in sorted([x for x in rs if key(x)[0] == 0], key=key, reverse=True) + [x for x in rs if key(x)[0] == 1]:
            o.write(f"- {r['when'][:16]} · {r.get('speaker')} · `{r['claim']}` · {r.get('what', '')}" + (f" · differs: {r['differs']}" if r.get('differs') and r['differs'] != 'same' else '') + '\n')
print('step lists', len([r for r in rows if r.get('kind') == 'steps']), 'written')
