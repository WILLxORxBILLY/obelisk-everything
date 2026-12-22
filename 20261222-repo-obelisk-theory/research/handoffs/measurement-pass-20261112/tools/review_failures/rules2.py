import json, math, random
import fa
runs=json.load(open('../../raw/failures/runs.json'))
conds=[]
for r in runs:
    c=(r['fam'],r['lam'],r['tau'])
    if c not in conds: conds.append(c)
def by_m(c, x0=False):
    by={}
    for r in runs:
        if (r['fam'],r['lam'],r['tau'])==c and (not x0 or c[1]==1.0 or r['X']==0): by.setdefault(r['m'],[]).append(r)
    return by
CAP=30.0
cap=lambda v: CAP if (v is None or v==float('inf') or v>CAP) else v
def evaluate(x0, label):
    tts=[];As=[];names=[]
    for c in conds:
        by=by_m(c,x0); e={m:fa.spread(by,m)[0] for m in (1,2,3)}
        tts.append(fa.true_threshold(by)); As.append(fa.predict_A(e)); names.append(c)
    t=[cap(v) for v in tts]; a=[cap(v) for v in As]
    rho=fa.spearman(a,t)
    errs=sorted(abs(x-y) for x,y in zip(a,t)); med=errs[6]; medtrue=(errs[5]+errs[6])/2
    # excluding n/a
    keep=[i for i in range(12) if As[i] is not None]
    rho_ex=fa.spearman([a[i] for i in keep],[t[i] for i in keep])
    m=fa.mean(t); be=sorted(abs(x-m) for x in t)
    loo=sorted(abs(t[i]-fa.mean(t[:i]+t[i+1:])) for i in range(12))
    k55=sorted(abs(x-5.5) for x in t)  # constant the author could have pre-stated from earlier runs (between 4 and 6)
    print(label,'rho %.2f rho_excl_na %.2f (n %d) medmiss errs[6] %.2f true-median %.2f baseline-in-sample %.2f LOO %.2f const5.5 %.2f'%(rho,rho_ex,len(keep),med,medtrue,be[6],loo[6],k55[6]))
    print('  true',[round(x,2) for x in t]); print('  A   ',[round(x,2) for x in a])
    return names,t,a
n,t,a=evaluate(False,'AS RUN  ')
evaluate(True,'X0 ONLY ')
# sub-dials
def sub(idx): return fa.spearman([a[i] for i in idx],[t[i] for i in idx])
print('sharp dial idx 0,4,5,6,10,11 rho', round(sub([0,4,5,6,10,11]),2), ' excl plan tau.05:', round(sub([0,4,5,6,11]),2))
print('pull habit', round(sub([0,1,2,3]),2),'pull plan', round(sub([6,7,8,9]),2),'pull 8',round(sub([0,1,2,3,6,7,8,9]),2))
# A with 'within-condition' ranking only among the 8 tau=0.1 conds, and A without the feedback term (spread curve alone reaching 0.5)
