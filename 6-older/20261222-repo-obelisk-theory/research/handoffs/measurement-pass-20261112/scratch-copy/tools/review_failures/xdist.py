import json,collections
runs=json.load(open('../../raw/failures/runs.json'))
print(len(runs))
d=collections.defaultdict(collections.Counter)
tipX=collections.defaultdict(lambda: collections.Counter())
for r in runs:
    c=(r['fam'],r['lam'],r['tau'])
    d[c][r['X']]+=1
    last=r['ch'][-1]; t=last[0]/sum(last)<0.5
    if t and r['m']<=7: tipX[c][(r['m'],r['X'])]+=1
for c in d: print(c, dict(d[c]), 'tipped m<=7 by (m,X):',dict(tipX[c]))
