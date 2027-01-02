"""Collect all (A8, t) from glue.jsonl, steer_*.jsonl and roam_*.jsonl by pattern; t mod 48; common values."""
import json, glob, collections
vals=collections.defaultdict(dict)
for r in [json.loads(l) for l in open('glue.jsonl') if json.loads(l)['basis']]:
    vals[r['pattern']].setdefault((r['fp'].get('8,8,8',0),r['fp'].get('8,8,4',0)),r['basis'])
for fn,pat in [(f,None) for f in glob.glob('steer_*.jsonl')+glob.glob('roam_*.jsonl')]:
    for l in open(fn):
        r=json.loads(l); p=r.get('pattern') or ('d4^4 d8^2 d10' if fn in ('steer_0.jsonl','steer_1.jsonl') else 'd6^4 e7^2')
        vals[p].setdefault((r['A8'],r['t']),r['basis'])
for p,v in vals.items():
    print('%-15s distinct (A8, t): %d;  t mod 48: %s'%(p,len(v),dict(sorted(collections.Counter(t%48 for _,t in v).items()))))
common=set(vals['d4^4 d8^2 d10'])&set(vals['d6^4 e7^2'])
print('(A8, t) reached by both patterns: %s'%sorted(common)[:10])
if common: json.dump({k:vals[k][min(common)] for k in vals},open('match48.json','w'))
A=set(vals['d4^4 d8^2 d10']); B=set(vals['d6^4 e7^2'])
close=sorted((abs(a[1]-b[1]),a,b) for a in A for b in B if a[0]==b[0])[:3]; print('closest with equal A8:',close)
