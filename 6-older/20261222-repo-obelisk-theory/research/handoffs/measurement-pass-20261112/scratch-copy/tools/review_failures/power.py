import json, random
import fa
runs=json.load(open('../../raw/failures/runs.json'))
conds=[]
for r in runs:
    c=(r['fam'],r['lam'],r['tau'])
    if c not in conds: conds.append(c)
B={c:{} for c in conds}
for r in runs: B[(r['fam'],r['lam'],r['tau'])].setdefault(r['m'],[]).append(r)
t0=[fa.true_threshold(B[c]) for c in conds]
rng=random.Random(7)
rhos=[];rhos_mid=[];rA=[]
mid=[i for i,c in enumerate(conds) if c[2]!=0.2]
for _ in range(400):
    t1=[fa.true_threshold(fa.resample(B[c],rng)) for c in conds]
    t2=[fa.true_threshold(fa.resample(B[c],rng)) for c in conds]
    rhos.append(fa.spearman(t1,t2)); rhos_mid.append(fa.spearman([t1[i] for i in mid],[t2[i] for i in mid]))
    # A's rho under resampling
    a=[]
    for c in conds:
        rb=fa.resample(B[c],rng); e={m:fa.spread(rb,m)[0] for m in (1,2,3)}
        p=fa.predict_A(e); a.append(30.0 if p is None or p==float('inf') or p>30 else p)
    rA.append(fa.spearman(a,t1))
def q(v):
    v=sorted(x for x in v if x==x); return 'median %.2f  5%% %.2f  95%% %.2f  P(>=0.7) %.2f'%(v[len(v)//2],v[int(.05*len(v))],v[int(.95*len(v))-1],sum(x>=0.7 for x in v)/len(v))
print('rho between two independent bootstrap replicates of the TRUE tip, 12 conds:',q(rhos))
print('same, the 10 conditions without tau 0.2:',q(rhos_mid))
print('rho of A vs true under resampling:',q(rA))
print('true tips:',[round(x,2) for x in t0])
