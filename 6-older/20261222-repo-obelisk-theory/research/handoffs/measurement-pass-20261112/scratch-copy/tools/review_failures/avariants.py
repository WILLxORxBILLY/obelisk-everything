import json, math
import fa
runs=json.load(open('../../raw/failures/runs.json'))
conds=[]
for r in runs:
    c=(r['fam'],r['lam'],r['tau'])
    if c not in conds: conds.append(c)
def by_m(c,x0):
    by={}
    for r in runs:
        if (r['fam'],r['lam'],r['tau'])==c and (not x0 or r['X']==0 or c[1]==1.0): by.setdefault(r['m'],[]).append(r)
    return by
med=lambda v: sorted(v)[len(v)//2]
def A_nofb(e):
    pts=[(m,math.log(v)) for m,v in e.items() if v>0]; f=fa.fit_line([p[0] for p in pts],[p[1] for p in pts])
    if f is None: return None
    a,b=f
    return (math.log(0.5)-a)/b if b>0 else float('inf')
def A_power(e):
    # power law in m, with the same feedback iteration
    pts=[(math.log(m),math.log(v)) for m,v in e.items() if v>0]; f=fa.fit_line([p[0] for p in pts],[p[1] for p in pts])
    if f is None: return None
    a,b=f; m=0.1
    while m<=60:
        s=0.0
        for _ in range(2000):
            x=m+(24-m)*s; s2=min(1.0,math.exp(a+b*math.log(x)))
            if s2>=0.5: return m
            if abs(s2-s)<1e-12: break
            s=s2
        m+=0.1
    return float('inf')
cap=lambda v: 30.0 if (v is None or v==float('inf') or v>30) else v
for x0 in (False,True):
    tt=[];res={'A(mean)':[],'A(median)':[],'A no feedback':[],'A power-law':[]}
    for c in conds:
        by=by_m(c,x0); tt.append(fa.true_threshold(by))
        e={m:fa.spread(by,m)[0] for m in (1,2,3)}
        em={m:med([fa.rate(r,1) for r in by[m]])-med([fa.rate(r,1) for r in by[0]]) for m in (1,2,3)}
        res['A(mean)'].append(fa.predict_A(e)); res['A(median)'].append(fa.predict_A(em))
        res['A no feedback'].append(A_nofb(e)); res['A power-law'].append(A_power(e))
    print('X0 only' if x0 else 'as run')
    t=[cap(v) for v in tt]
    for k,v in res.items():
        p=[cap(x) for x in v]; errs=sorted(abs(a-b) for a,b in zip(p,t))
        print('  %-14s rho %+.2f  median miss %.2f  values %s'%(k,fa.spearman(p,t),(errs[5]+errs[6])/2,' '.join(fa.fmt(x).strip() for x in v)))
# actual spread at 4 and 5 vs A's fitted curve extrapolation (untipped runs only), default conditions
print('extrapolation check: measured spread x1000 at m=4,5 (untipped runs) vs fitted log-line from 1-3')
for c in conds:
    by=by_m(c,False); e={m:fa.spread(by,m)[0] for m in (1,2,3)}
    pts=[(m,math.log(v)) for m,v in e.items() if v>0]; f=fa.fit_line([p[0] for p in pts],[p[1] for p in pts])
    base=fa.mean([fa.rate(r,1) for r in by[0]])
    out=[]
    for m in (4,5):
        u=[fa.rate(r,1) for r in by[m] if not fa.tipped(r)]
        meas=(fa.mean(u)-base)*1000 if u else float('nan')
        fit=math.exp(f[0]+f[1]*m)*1000 if f else float('nan')
        out.append('m%d meas %.1f (n%d) fit %.1f'%(m,meas,len(u),fit))
    print(' ',c,' | '.join(out))
