# One digest file for the writers: step lists (newest first) and the other accounts by kind.
import json, re, collections
S = '/tmp/claude-0/s/359679107335/scratchpad'
rows = json.load(open(S + '/bw/d/accounts.json'))
def key(r):
    w = r['when']; return (0, w) if re.match(r'20\d\d-\d\d-\d\d', w) else (1, w)
def srt(rs): return sorted([x for x in rs if key(x)[0] == 0], key=key, reverse=True) + [x for x in rs if key(x)[0] == 1]
seen = set(); out = []
out.append('# Digest: every account of the algorithm found in the readers\' claims\n\nAgent-written, 2026-12-22, by script from the sweep of the first session\'s reader claims. Newest first inside each part. Each line gives: when · speaker (a plain label) · the claim id to cite · the content. "Differs" compares with the six steps of 2026-12-18 and the four questions of CANON.md. Rows with the same content were merged: "also" lists the other claim ids.\n')
def norm(s): return re.sub(r'\W+', '', (s or '').lower())[:90]
st = [r for r in rows if r.get('kind') == 'steps' and r.get('steps')]
groups = collections.OrderedDict()
for r in srt(st):
    k = norm(' '.join(str(x) for x in r['steps']))
    groups.setdefault(k, []).append(r)
out.append(f'\n## Part 1. Lists of steps ({len(groups)} different lists from {len(st)} claims)\n')
for k, g in groups.items():
    r = g[0]; also = ', '.join(x['claim'] for x in g[1:6])
    old = key(r)[0] == 0 and r['when'] < '2026-11-26'
    if old: out.append(f"- {r['when'][:10]} · {r.get('speaker')} · `{r['claim']}` · " + ' / '.join(str(s)[:70] for s in r['steps'])[:330])
    else: out.append(f"\n**{r['when'][:16]} · {r.get('speaker')} · `{r['claim']}`**" + (f" (also {also})" if also else '') + '\n' + '\n'.join(f'{i+1}. {str(s)[:160]}' for i, s in enumerate(r['steps'][:9])) + (f"\n- Differs: {str(r.get('differs', ''))[:220]}" if r.get('differs') and r['differs'] != 'same' else '') + '\n')
for kind, title in (('definition', 'What it is or does'), ('usage', 'How it is used'), ('start', 'Where it starts'), ('runs', 'What runs'), ('change', 'Corrections and replacements'), ('conflict', 'Does not fit the first session\'s account'), ('limit', 'Limits and open points'), ('origin', 'Early forms')):
    rs = [r for r in rows if r.get('kind') == kind and (kind in ('origin', 'start', 'conflict', 'change') or key(r)[0] == 1 or r['when'] >= '2026-12-11')]
    g2 = collections.OrderedDict()
    for r in srt(rs): g2.setdefault(norm(r.get('what')), []).append(r)
    out.append(f'\n## Part: {title} ({len(g2)} rows)\n')
    for k, g in g2.items():
        r = g[0]
        out.append(f"- {r['when'][:16]} · {r.get('speaker')} · `{r['claim']}` · {str(r.get('what', ''))[:230]}" + (f" · differs: {r['differs']}" if r.get('differs') and r['differs'] not in ('same', '') and kind in ('definition', 'conflict') else ''))
t = '\n'.join(out); open(S + '/bw/d/DIGEST.md', 'w').write(t)
head = t.split('\n## ')[0]
parts = {m[1]: m[2] for m in re.finditer(r'\n## (Part[^\n]*)\n(.*?)(?=\n## Part|\Z)', t, re.S)}
def pick(*names): return '\n'.join('## ' + k + '\n' + v for k, v in parts.items() if any(n in k for n in names))
files = {'D1-steps.md': pick('Lists of steps'), 'D2-conflicts-and-changes.md': pick('Does not fit', 'Corrections'), 'D3-what-runs.md': pick('What runs'), 'D4-start-and-early-forms.md': pick('Where it starts', 'Early forms'), 'D5-definitions.md': pick('What it is'), 'D6-usage.md': pick('How it is used'), 'D7-limits.md': pick('Limits')}
for f, body in files.items():
    open(S + '/bw/d/' + f, 'w').write(head + '\n' + body); print(f, len(body))
print('digest chars', len(t), 'step lists', len(groups))
