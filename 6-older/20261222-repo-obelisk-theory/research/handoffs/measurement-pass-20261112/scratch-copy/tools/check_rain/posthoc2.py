import sys, os, statistics, random
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
import rain_run, rain_test as R
exps,_=rain_run.read('../../raw/rain_data')
R.set_rules('adapted')
med=statistics.median
def go(need_dry, need_match, floor):
    out=[]
    for ex in exps:
        drys=[r for r in ex['runs'] if r['kind']=='dry']; wets=[r for r in ex['runs'] if r['kind']=='wet' and r['mode']=='rain']
        if len(wets)!=1: continue
        if need_dry and len(drys)!=1: continue
        wet=R.clean(wets[0]); sw=R.first_base_step(wet)
        if sw is None: continue
        if need_match:
            dry=R.clean(drys[0]); sd=R.first_base_step(dry)
            if sd is None or abs(sw[0]-sd[0])>0.1*sd[0]: continue
        pw=R.plateau(wet,sw)
        if pw is None or not R.settled(wet,sw,strict=False): continue
        if floor and not (0.05<=pw/sw[0]<=0.95): continue
        tops=[(s,R.plateau(wet,s)) for s in R.steps(wet)[1:]]
        tops=[(s,p) for s,p in tops if p is not None and R.settled(wet,s,strict=False)]
        if not tops: continue
        s,p=max(tops,key=lambda x:x[0][0])
        if s[0]<140 or pw<=0: continue
        k0=sw[0]-pw; m=sw[0]*k0/(sw[0]-k0); pred=s[0]/(1+s[0]/m)-k0
        out.append(dict(site=ex['site'],rise=(s[0]-p)-k0,pred=pred,idx=((s[0]-p)-k0)/pred if pred>=15 else None))
    ix=[r['idx'] for r in out if r['idx'] is not None]
    um=lambda v: sorted(v)[len(v)//2]
    print(need_dry,need_match,floor,"n",len(out),"sites",len({r['site'] for r in out}),"rise med %.2f/%.2f pred %.2f idx %.3f/%.3f n=%d"%(med([r['rise'] for r in out]),um([r['rise'] for r in out]),med([r['pred'] for r in out]),med(ix),um(ix),len(ix)))
for a in (False,True):
    for b in (False,True):
        for c in (False,True):
            if b and not a: continue
            go(a,b,c)
