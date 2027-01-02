#!/usr/bin/env python3
"""Split the pointer text of the later-work fold-in (the other session's BACKFILL file) into themes, bullet by bullet.
Writes lw/themes/<THEME>.pointer.md (the bullets, verbatim, as pointers only) and lw/themes/<THEME>.ids.txt."""
import re, json, sys, collections, os
S = sys.argv[1]
T = open(S + '/lw/rec/deep-pass-20261222/BACKFILL-20261231.md', encoding='utf8').read().split('\n')
R = json.load(open(S + '/lw/records.json'))
RULES = [  # first match wins, on the bullet's title
 ('LWF', r'Billy|typed|user-role|Recorded answers|second-hand answer|What arrived|was read|recovery bundles|Limits|Checked here|transcripts|assignments|own work|corrections made here|Two corrections'),
 ('LWA', r'O22\.1|O1\b|necessity|stopped world|progress|never stuck|Never stuck|midnight foundation|fairness|liveness|The other two questions|Step 2\d\d|The argument|Verdict|caught'),
 ('LWC', r'O3\b|quarter|Quarter|sign\b|minus|square law|rank-one|512-phase|native battery|Section K|carrier|Paper 1[45]|Common_11|literal action|rank-eight'),
 ('LWD', r'O4\b|[Ww]eights|measure|F09|order rule|which class|convergence'),
 ('LWB', r'O2\b|witness|Witness|P1\b|record|custody|[Ii]dentity|present state|closure forgets|Same final state|Reading I|Reading W|Ports|refusals|continuation across'),
 ('LWE', r'join|Selection without names|D7|ledger|Blueprint|packet|obstacle|detached game|Two prices|Agreements|ranked lists|families|Integration'),
 ('LWG', r'.'),
]
bul = []; cur = None; sec = ''
for i, ln in enumerate(T):
    m = re.match(r'^## (.*)', ln)
    if m: sec = m.group(1); cur = None; continue
    m = re.match(r'^(?:- )?\*\*([^*]{2,200})\*\*', ln)
    if m:
        cur = dict(sec=sec, title=m.group(1), lines=[ln], start=i + 1); bul.append(cur)
    elif cur is not None and (ln.startswith('  ') or ln.startswith('- ') or ln.strip() == '' or not ln.startswith('#')):
        cur['lines'].append(ln)
IDRX = re.compile(r'\b(R\d{1,2}-\d{1,3}|M-\d{1,3})\b')
themes = collections.defaultdict(list)
for b in bul:
    txt = '\n'.join(b['lines'])
    b['ids'] = sorted(set(IDRX.findall(txt)))
    for key, rx in RULES:
        if re.search(rx, b['title']): b['theme'] = key; break
    themes[b['theme']].append(b)
os.makedirs(S + '/lw/themes', exist_ok=True)
allids = set()
for key, bs in sorted(themes.items()):
    ids = sorted(set(i for b in bs for i in b['ids']))
    ex = [i for i in ids if R.get(i, {}).get('_check') == 'exact']
    allids |= set(ids)
    out = [f'# Pointer text for theme {key}\n\nThese paragraphs are from `deep-pass-20261222/BACKFILL-20261231.md` of the first deep-pass session (branch `claude/modest-ramanujan-xt1cwm`, commit d041ebec3). They are pointers, not sources. Ids like R21-07 and M-32 name reader records; in the evidence index of this session the same record is `LW-R21-07`, `LW-M-32`.\n']
    for b in bs:
        out.append(f"\n### [{b['sec'][:70]}] line {b['start']}\n\n" + '\n'.join(b['lines']).strip() + '\n')
    open(f'{S}/lw/themes/{key}.pointer.md', 'w', encoding='utf8').write('\n'.join(out))
    open(f'{S}/lw/themes/{key}.ids.txt', 'w').write('\n'.join('LW-' + i for i in ex) + '\n')
    print(key, 'bullets', len(bs), 'chars', sum(len('\n'.join(b['lines'])) for b in bs), 'ids cited', len(ids), 'exact in index', len(ex))
    print('   ', ' | '.join(sorted(set(b['title'][:34] for b in bs)))[:900])
ex_all = [i for i, r in R.items() if r['_check'] == 'exact']
print('records exact', len(ex_all), '| cited by the pointer text', len([i for i in ex_all if i in allids]), '| not cited', len([i for i in ex_all if i not in allids]))
