import json, random
import fa
runs=json.load(open('../../raw/failures/runs.json'))
conds=[]
for r in runs:
    c=(r['fam'],r['lam'],r['tau'])
    if c not in conds: conds.append(c)
F={c:{} for c in conds}
for r in runs:
    c=(r['fam'],r['lam'],r['tau']); k,n=F[c].get(r['m'],(0,0)); F[c][r['m']]=(k+(1 if fa.tipped(r) else 0),n+1)
def tt_from(fr):
    ms=sorted(fr); f=[(m,fr[m]) for m in ms]
    for (m0,f0),(m1,f1) in zip(f,f[1:]):
        if f0<0.5<=f1: return m0+(0.5-f0)/(f1-f0)*(m1-m0)
    return f[0][0] if f[0][1]>=.5 else 30.0
rng=random.Random(3)
def draw(c):
    # posterior draw of the true tip probability per size (Jeffreys), monotone-ised, then a new 8/30-run experiment
    fr={}
    for m,(k,n) in F[c].items():
        p=rng.betavariate(k+0.5,n-k+0.5); kk=sum(rng.random()<p for _ in range(n)); fr[m]=kk/n
    return fr
r1=[];mid=[i for i,c in enumerate(conds) if c[2]!=0.2]; r2=[]
for _ in range(1000):
    a=[tt_from(draw(c)) for c in conds]; b=[tt_from(draw(c)) for c in conds]
    r1.append(fa.spearman(a,b)); r2.append(fa.spearman([a[i] for i in mid],[b[i] for i in mid]))
def q(v):
    v=sorted(v); return 'median %.2f 5%% %.2f 95%% %.2f P(>=0.7) %.2f'%(v[500],v[50],v[949],sum(x>=.7 for x in v)/len(v))
print('test-retest rank agreement of the measured true tip (Jeffreys posterior, 12 conds):',q(r1))
print('10 conds without tau 0.2:',q(r2))
