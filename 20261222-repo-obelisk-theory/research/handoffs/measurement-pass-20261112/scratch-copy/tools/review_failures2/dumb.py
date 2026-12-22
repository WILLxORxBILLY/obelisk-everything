import sys, json, math, random
sys.path.insert(0,'..')
import failures2_analyze as A
runs=json.load(open('../../raw/failures2/runs.json'))
by={}
for r in runs:
    by.setdefault((r['fam'],r['lam'],r['g']),{}).setdefault(r['m'],[]).append(r)
conds=list(by)
def med(v): return A.median(v)
def stat_leak(bm,m=3,k=1,agg=med,failed=True):
    a=[A.rate(r,k) for r in bm[m] if not (failed and A.tipped(r))]; b=[A.rate(r,k) for r in bm[0]]
    return agg(a)-agg(b)
tips={c:A.tip_size(by[c]) for c in conds}
def evaluate(name, xs, uselog=True):
    ys=[tips[c] for c in conds]
    rho=A.spearman(xs,ys)
    mf=[];ma=[]
    ok = all(x>0 for x in xs) if uselog else True
    if ok:
        for i in range(len(xs)):
            ox=[(math.log(xs[j]) if uselog else xs[j]) for j in range(len(xs)) if j!=i]; oy=[ys[j] for j in range(len(xs)) if j!=i]
            a,b=A.fit_line(ox,oy); xi=math.log(xs[i]) if uselog else xs[i]
            mf.append(abs(a+b*xi-ys[i])); ma.append(abs(A.mean(oy)-ys[i]))
        print(f"{name:55s} rho {rho:+.2f}  LOO miss {A.median(mf):.2f} vs avg {A.median(ma):.2f}  -> {'PASS' if rho<=-0.7 and A.median(mf)<A.median(ma) else 'fail'}")
    else:
        print(f"{name:55s} rho {rho:+.2f}  (log impossible)")
S={}
S['leak at 3 (the statistic)']=[stat_leak(by[c]) for c in conds]
S['leak at 2']=[stat_leak(by[c],2) for c in conds]
S['leak at 3, MEAN not median']=[stat_leak(by[c],agg=A.mean) for c in conds]
S['original-name deficit at 3 (1-rate X)']=[-stat_leak(by[c],k=0) for c in conds]
S['third name at 3']=[stat_leak(by[c],k=2) for c in conds]
S['third name at 3 (+1e-4 floor)']=[max(stat_leak(by[c],k=2),1e-4) for c in conds]
S['rival use at m=0, no challenge (raw)']=[A.median([A.rate(r,1) for r in by[c][0]]) for c in conds]
S['NO DATA: 1/s* = lam*(2+g) (payoff only), as "leak"']=[c[1]*(2+c[2]) for c in conds]
S['NO DATA: rival match pay lam*(1+g)']=[c[1]*(1+c[2]) for c in conds]
S['leak at 3, first 15k of challenge only']=None
def rate_bins(run,k,bins):
    b=[run['ch'][i] for i in bins]; tot=sum(sum(x) for x in b); return sum(x[k] for x in b)/tot
S['leak at 3, first 15k of challenge only']=[med([rate_bins(r,1,[0,1,2]) for r in by[c][3] if not A.tipped(r)])-med([rate_bins(r,1,[0,1,2]) for r in by[c][0]]) for c in conds]
S['leak at 3, only last 5k bin']=[med([rate_bins(r,1,[11]) for r in by[c][3] if not A.tipped(r)])-med([rate_bins(r,1,[11]) for r in by[c][0]]) for c in conds]
for k,v in S.items(): evaluate(k,v)
print()
print("cond, tip, leak3, mean-leak, deficitX")
for c,x,y in zip(conds,S['leak at 3 (the statistic)'],S['leak at 3, MEAN not median']): print(c, round(tips[c],2), round(x*1000,2), round(y*1000,2))
print("\nFamily pairs (same payoffs, habit vs plan): does larger leak go with smaller tip?")
w=0
for lam in (1.0,0.8,0.65):
  for g in (0.0,0.5):
    h=('habit',lam,g); p=('plan',lam,g)
    lh=stat_leak(by[h]); lp=stat_leak(by[p])
    right=(lh>lp)==(tips[h]<tips[p]); w+=right
    print(f"  lam {lam} g {g}: habit leak {lh*1000:.2f} tip {tips[h]:.1f} | plan leak {lp*1000:.2f} tip {tips[p]:.1f} -> {'right' if right else 'WRONG'}")
print("family pairs read right:",w,"of 6")
