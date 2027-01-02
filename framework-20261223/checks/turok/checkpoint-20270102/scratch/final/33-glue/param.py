"""The one free number in the pairs of weight-8 words: the count of ordered pairs of weight-8 words sharing 4 places (t).
For each pattern and each A8: the values of t reached; are the steps between values in both patterns multiples of one number,
and do the two patterns' values ever fall in the same class?"""
import json, collections, math
rows=[json.loads(l) for l in open('glue.jsonl') if json.loads(l)['basis']]
vals=collections.defaultdict(set)
for r in rows: vals[(r['pattern'],r['fp'].get('8,8,8',0))].add(r['fp'].get('8,8,4',0))
for (p,a8),v in sorted(vals.items(),key=lambda x:(x[0][1],x[0][0])): print('A8=%4d  %-15s t in %s'%(a8,p,sorted(v)))
g=0
for v in vals.values():
    v=sorted(v)
    for x in v[1:]: g=math.gcd(g,x-v[0])
print('steps inside a pattern and A8: all multiples of %d'%g)
for a8 in sorted({k[1] for k in vals}):
    A=vals.get(('d4^4 d8^2 d10',a8)); B=vals.get(('d6^4 e7^2',a8))
    if A and B:
        steps=sorted({abs(x-y) for x in A for y in B}); print('A8=%d: gaps between the patterns: %s  (in units of %d: %s)'%(a8,steps[:6],g,[s/g for s in steps[:6]] if g else '-'))
