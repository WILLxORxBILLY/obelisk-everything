import json, math, collections
import fa
runs=json.load(open('../../raw/failures/runs.json'))
conds=[]
for r in runs:
    c=(r['fam'],r['lam'],r['tau'])
    if c not in conds: conds.append(c)
def by_m(c, filt=lambda r: True):
    by={}
    for r in runs:
        if (r['fam'],r['lam'],r['tau'])==c and filt(r): by.setdefault(r['m'],[]).append(r)
    return by
print("baseline rival rate (m=0) by X, and tipped fraction by m for X==0 vs X!=0, pull conditions")
for c in conds:
    if c[1]==1.0: continue
    by=by_m(c)
    for X in (0,1,2):
        b=[fa.rate(r,1)*1000 for r in by[0] if r['X']==X]
        z=[fa.rate(r,2)*1000 for r in by[0] if r['X']==X]
        if b: print(c,'X',X,'n',len(b),'rival x1000 %.2f third %.2f'%(fa.mean(b),fa.mean(z)))
rows=[]
print()
print("Recomputed with X==0 runs only (pull really toward group's name) vs all")
for c in conds:
    for lab,f in (('all',lambda r:True),('X0',lambda r:r['X']==0),('Xnot0',lambda r:r['X']!=0)):
        if lab!='all' and c[1]==1.0: continue
        by=by_m(c,f)
        if any(len(by.get(m,[]))<2 for m in (0,1,2,3)): print(c,lab,'too few'); continue
        sp={m:fa.spread(by,m) for m in (1,2,3)}
        e={m:sp[m][0] for m in (1,2,3)}
        tt=fa.true_threshold(by); A=fa.predict_A(e)
        ns={m:len(by.get(m,[])) for m in (0,3,6,8)}
        fr=" ".join("%d:%.2f"%(m,fa.mean([1.0 if fa.tipped(r) else 0 for r in by[m]])) for m in sorted(by) if 3<=m<=9)
        print(c,lab,'n',ns,'sp x1000',' '.join('%.2f'%(v*1000) for v in e.values()),'tt',fa.fmt(tt),'A',fa.fmt(A),'|',fr)
