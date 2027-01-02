import sys, os, statistics
sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
import rain_run, rain_test as R
exps,_=rain_run.read('../../raw/rain_data')
R.set_rules('adapted')
med=statistics.median; um=lambda v: sorted(v)[len(v)//2]
def go(name, firstp, firstset, topkey, need_dry=True):
    out=[]
    for ex in exps:
        drys=[r for r in ex['runs'] if r['kind']=='dry']; wets=[r for r in ex['runs'] if r['kind']=='wet' and r['mode']=='rain']
        if len(wets)!=1 or (need_dry and len(drys)!=1): continue
        wet=R.clean(wets[0]); sw=R.first_base_step(wet)
        if sw is None: continue
        pw=firstp(wet,sw)
        if pw is None or not firstset(wet,sw) or pw<=0: continue
        tops=[(s,R.plateau(wet,s)) for s in R.steps(wet)[1:]]
        tops=[(s,p) for s,p in tops if p is not None and R.settled(wet,s,strict=False)]
        if not tops: continue
        s,p=topkey(tops)
        if s[0]<140: continue
        k0=sw[0]-pw; m=sw[0]*k0/(sw[0]-k0); pred=s[0]/(1+s[0]/m)-k0
        out.append(dict(site=ex['site'],rise=(s[0]-p)-k0,pred=pred,idx=((s[0]-p)-k0)/pred if pred>=15 else None))
    ix=[r['idx'] for r in out if r['idx'] is not None]; rs=[r['rise'] for r in out]
    print(f"{name}: n {len(out)} sites {len({r['site'] for r in out})} rise {um(rs):.2f} q1 {sorted(rs)[len(rs)//4]:.2f} q3 {sorted(rs)[3*len(rs)//4]:.2f} pred {um([r['pred'] for r in out]):.2f} idx {um(ix):.3f} n={len(ix)} rose>5 {sum(x>5 for x in rs)} fell>5 {sum(x<-5 for x in rs)}")
hi=lambda t: max(t,key=lambda x:x[0][0]); last=lambda t: t[-1]
p5=lambda w,s: R.plateau(w,s); p10=lambda w,s: R.plateau(w,s,10.0)
s5=lambda w,s: R.settled(w,s,strict=False); s10=lambda w,s: R.settled(w,s,strict=True); none=lambda w,s: True
for nm,fp,fs in (("p5 s5",p5,s5),("p10 s10",p10,s10),("p10 s5",p10,s5),("p5 nosettle",p5,none),("p10 nosettle",p10,none)):
    for tn,tk in (("highest",hi),("last",last)):
        go(nm+" "+tn,fp,fs,tk)
