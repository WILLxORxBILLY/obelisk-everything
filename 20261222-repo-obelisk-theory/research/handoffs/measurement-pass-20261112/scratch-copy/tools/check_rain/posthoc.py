import sys, os, statistics, random
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import mine as M
from collections import defaultdict
exps=M.load()
def wetonly(e, need_dry=False):
    W=[w for w in e['runs'].get('WET',[]) if not w['runon']]
    if len(W)!=1: return None
    if need_dry and len(e['runs'].get('DRY',[]))!=1: return None
    wx=M.clean(W[0]['raw']); ws=M.steps(wx)
    if not ws or not (50<=ws[0][0]<=80): return None
    def wset(I,s):
        if wx[s[-1]][0]-wx[s[0]][0]<5: return None
        l=M.win(wx,s,5,None)
        if len(l)<2: return None
        h=len(l)//2
        if abs(M.mean(l[-h:])-M.mean(l[:h]))>0.08*I: return None
        return M.mean(l)
    Iw,sw=ws[0]; pw=wset(Iw,sw)
    if pw is None: return None
    k0=Iw-pw
    cand=[(I,p) for I,s in ws[1:] for p in [wset(I,s)] if p is not None]
    if not cand or k0<=0 or pw<=0: return None
    I,p=max(cand)
    if I<140: return None
    m=Iw*k0/(Iw-k0); pred=I/(1+I/m)-k0
    o=dict(site=e['site'],rise=(I-p)-k0,pred=pred,k0=k0,k1=I-p,s0=pw/Iw,s1=p/I)
    if pred>=15: o['idx']=((I-p)-k0)/pred
    return o
for nd in (False,True):
    rows=[o for e in exps for o in [wetonly(e,nd)] if o]
    print("need dry:",nd,"usable",len(rows),"sites",len({r['site'] for r in rows}))
    med=statistics.median
    print("  k0 med",med([r['k0'] for r in rows]),"k1 med",med([r['k1'] for r in rows]))
    print("  rise med %.2f pred med %.2f"%(med([r['rise'] for r in rows]),med([r['pred'] for r in rows])))
    ix=[r for r in rows if 'idx' in r]
    print("  idx med %.3f n=%d sites=%d"%(med([r['idx'] for r in ix]),len(ix),len({r['site'] for r in ix})))
    print("  share first %.2f top %.2f"%(med([r['s0'] for r in rows]),med([r['s1'] for r in rows])))
    print("  rose>5",sum(r['rise']>5 for r in rows),"fell>5",sum(r['rise']<-5 for r in rows))
    rng=random.Random(1); print("  idx boot", M.boot(ix,'idx',rng), "\n  rise boot", M.boot(rows,'rise',rng))
