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
def sd(v):
    m=fa.mean(v); return math.sqrt(sum((x-m)**2 for x in v)/(len(v)-1))
def binrates(r,k):
    return [b[k]/sum(b) for b in r['ch'][-9:]]
def feats(by):
    F={}
    sp={m:fa.spread(by,m)[0] for m in (1,2,3)}
    F['spread3']=sp[3]; F['spread1+2+3']=sp[1]+sp[2]+sp[3]
    # robust spread at 3: median of run rates minus median baseline
    med=lambda v: sorted(v)[len(v)//2]
    F['median_spread3']=med([fa.rate(r,1) for r in by[3]])-med([fa.rate(r,1) for r in by[0]])
    F['third3']=fa.spread(by,3,k=2)[0]
    F['loss_of_X_3']=-(fa.mean([fa.rate(r,0) for r in by[3]])-fa.mean([fa.rate(r,0) for r in by[0]]))
    F['runSD_ratio3']=sd([fa.rate(r,1) for r in by[3]])/sd([fa.rate(r,1) for r in by[0]])
    # within-run burstiness: SD across 5,000-meeting bins of rival share, mean over runs, ratio to m=0
    w=lambda m: fa.mean([sd(binrates(r,1)) for r in by[m]])
    F['binSD_ratio3']=w(3)/w(0)
    F['max_bin_excess3']=fa.mean([max(binrates(r,1)) for r in by[3]])-fa.mean([max(binrates(r,1)) for r in by[0]])
    # log-log slope (power law) of spread on m
    pts=[(math.log(m),math.log(v)) for m,v in sp.items() if v>0]
    f=fa.fit_line([p[0] for p in pts],[p[1] for p in pts]) if len(pts)>=2 else None
    F['loglog_slope']=f[1] if f else float('nan')
    # early-challenge (first 15,000 meetings, unmeasured bins) vs late
    early=lambda m: fa.mean([sum(b[1] for b in r['ch'][:3])/sum(sum(b) for b in r['ch'][:3]) for r in by[m]])
    F['early_spread3']=early(3)-early(0)
    # recovery: rival excess in first 500 meetings after release at m=3
    rec=lambda m: fa.mean([r['rec'][0][1]/sum(r['rec'][0]) for r in by[m]])
    F['rec0_spread3']=rec(3)-rec(0)
    F['baseline_rival0']=fa.mean([fa.rate(r,1) for r in by[0]])
    return F
for x0 in (False,True):
    tts=[];FF=[]
    for c in conds:
        by=by_m(c,x0); tts.append(fa.true_threshold(by)); FF.append(feats(by))
    print('== habit pull conditions restricted to X=0:' if x0 else '== as run (all runs):')
    tau01=[i for i,c in enumerate(conds) if c[2]==0.1]
    for k in FF[0]:
        v=[f[k] for f in FF]
        ok=[i for i in range(12) if v[i]==v[i]]
        rho=fa.spearman([v[i] for i in ok],[tts[i] for i in ok])
        rho8=fa.spearman([v[i] for i in tau01 if v[i]==v[i]],[tts[i] for i in tau01 if v[i]==v[i]])
        print('  %-18s rho(all 12) %+.2f   rho(8 tau=0.1 conds) %+.2f   values %s'%(k,rho,rho8,' '.join('%.3g'%x for x in v)))
    print('  true',' '.join('%.2f'%t for t in tts))
