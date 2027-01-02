#!/usr/bin/env python3
"""Print later-work reader records in full.
usage: lw_show.py LW-R21-07 LW-M-32 ...      (ids, with or without the LW- prefix)
       lw_show.py --study observer-composition [--kind countermodel]
       lw_show.py --grep 'regex over quote, status, rests_on and notes' [--max 40]
Only records with check 'exact' are in the evidence index and may be cited."""
import json, re, sys
S = '/tmp/claude-0/s/359679107335/scratchpad'
R = json.load(open(S + '/lw/records.json'))
a = sys.argv[1:]; mx = int(a[a.index('--max') + 1]) if '--max' in a else 60
def show(i, r):
    print('=' * 8, 'LW-' + i, '| check:', r['_check'], '| kind:', r.get('kind'), '| study:', r.get('study'))
    if r.get('_commit'): print('file :', r['_path'], 'line', r['_line'], '| branch', r.get('_branch') or '-', '| commit', r['_commit'][:10], '| on disk:', f"{S}/lw/files/{r['_commit']}/{r['_path']}")
    else: print('source:', r.get('source'))
    print('quote:', r.get('claim'))
    for k in ('status', 'rests_on', 'obligations', 'role', 'assessment', 'deep_pass_link', 'note'):
        if r.get(k): print(f'{k}:', r[k] if isinstance(r[k], str) else json.dumps(r[k], ensure_ascii=False))
if '--study' in a:
    st = a[a.index('--study') + 1]; kd = a[a.index('--kind') + 1] if '--kind' in a else None; n = 0
    for i, r in R.items():
        if st in (r.get('study') or '') + ' ' + (r.get('_path') or '') and (not kd or r.get('kind') == kd):
            show(i, r); n += 1
            if n >= mx: break
elif '--grep' in a:
    rx = re.compile(a[a.index('--grep') + 1], re.I); n = 0
    for i, r in R.items():
        if rx.search(' '.join(str(r.get(k) or '') for k in ('claim', 'status', 'rests_on', 'note', 'assessment', 'deep_pass_link', 'study'))):
            show(i, r); n += 1
            if n >= mx: break
else:
    for i in a:
        i = i[3:] if i.startswith('LW-') else i
        if i in R: show(i, R[i])
        else: print('no such record:', i)
