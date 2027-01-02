"""t mod 16, 32, 64, 3, 9 over every code with t on record, by pattern (section 7ai)."""
import json, glob, math
tt={}
for l in open('glue.jsonl'):
    r=json.loads(l)
    if r['basis']: tt[tuple(r['basis'])]=(r['pattern'],r['fp'].get('8,8,4',0))
for fn in sorted(glob.glob('roam_1*.jsonl'))+['fps.jsonl']:
    for l in open(fn): r=json.loads(l); tt[tuple(r['basis'])]=(r['pattern'],r['t'])
for pat in sorted({v[0] for v in tt.values()}):
    ts=[v[1] for v in tt.values() if v[0]==pat]
    print('%-15s codes %d; t mod 16: %s; mod 3: %s; mod 48: %s'%(pat,len(ts),sorted({x%16 for x in ts}),sorted({x%3 for x in ts}),sorted({x%48 for x in ts})))
