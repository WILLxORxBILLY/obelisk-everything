"""Main pair: t mod 16 and mod 48 against A8 mod 48, over every code with t on record (both patterns)."""
import json, glob, collections
tt={}
for l in open('glue.jsonl'):
    r=json.loads(l)
    if r['basis']: tt[tuple(r['basis'])]=(r['pattern'],r['fp'].get('8,8,8',0),r['fp'].get('8,8,4',0))
for fn in sorted(glob.glob('roam_1*.jsonl'))+['fps.jsonl']:
    for l in open(fn): r=json.loads(l); tt[tuple(r['basis'])]=(r['pattern'],r['A8'],r['t'])
for pat in ('d6^4 e7^2','d4^4 d8^2 d10'):
    v=[(a,t) for p,a,t in tt.values() if p==pat]; by=collections.defaultdict(set)
    for a,t in v: by[a%48].add(t%48)
    print('%-15s codes %d; A8 mod 48 -> t mod 48: %s'%(pat,len(v),{k:sorted(s) for k,s in sorted(by.items())}))
