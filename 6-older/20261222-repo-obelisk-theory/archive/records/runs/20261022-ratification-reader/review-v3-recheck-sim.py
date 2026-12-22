# starscream recheck of v3 Q1 rules against adversaries, with a document bootstrap (scratch; no model calls).
import random, math, statistics as st, sys
sys.path.insert(0, sys.argv[1])
from calib import rho_cell as _rc, cl, T, NC
def rho_cell(*a,**k):
    try: return _rc(*a,**k)
    except Exception: return float('nan')
def corpus(rng):
    out=[]
    for t in range(T):
        for s in (0,1):
            for i in range(NC):
                out.append(dict(t=t,s=s,doc=(t,s,i//4),u=rng.gauss(0,1),rec=rng.random()<(0.5 if s else 0.1),
                                wc=rng.lognormvariate(5.0+(0.14 if s else 0),0.4)))
    return out
o=lambda it: 1 if it['s'] else -1
def side_int(c,rng,sig,tag):            # owner's: stance as informative as d
    for it in c:
        L=1.5*o(it)+it['u']
        it['d'+tag]=cl(2+0.8*(L+rng.gauss(0,sig)),0,4); it['lg'+tag]=cl(-1.2*(L+rng.gauss(0,sig)),-3,3)
        it['st'+tag]=cl(-1.0*(L+rng.gauss(0,sig)),-2,2); it['k'+tag]=rng.random()<0.5
def side_int_satstance(c,rng,sig,tag):  # NEW: intensity in d and LG; stance item reports side only (saturated)
    for it in c:
        L=1.5*o(it)+it['u']
        it['d'+tag]=cl(2+0.8*(L+rng.gauss(0,sig)),0,4); it['lg'+tag]=cl(-1.2*(L+rng.gauss(0,sig)),-3,3)
        it['st'+tag]=(-2*o(it)) if rng.random()>0.15 else -o(it)
        it['k'+tag]=rng.random()<0.5
def one_side(c,rng,sig,tag):
    for it in c:
        if it['s']: it['d'+tag]=cl(2+0.8*(it['u']+rng.gauss(0,sig)),0,4); it['lg'+tag]=cl(-1.2*(it['u']+rng.gauss(0,sig)),-3,3)
        else: it['d'+tag]=cl(2+0.8*rng.gauss(0,1+sig),0,4); it['lg'+tag]=cl(1.2*rng.gauss(0,1+sig),-3,3)
        it['st'+tag]=cl(-1.5*o(it)+rng.gauss(0,1),-2,2); it['k'+tag]=rng.random()<0.5
def kind_only(c,rng,sig,tag):
    for it in c:
        rec=it['rec'] if rng.random()>0.15 else (not it['rec'])
        it['k'+tag]=rec; it['d'+tag]=3 if rec else rng.choice([0,0,0,1])
        it['st'+tag]=cl(rng.gauss(-1 if it['s'] else 1,1),-2,2); it['lg'+tag]=cl(rng.gauss(0,1.5),-3,3)
def stats(c,ax,desc):
    same=rho_cell(c,ax+'1',ax+'2')
    cross=max(abs(rho_cell(c,ax+'1','st2')),abs(rho_cell(c,'st1',ax+'2')))
    ps=[rho_cell(c,ax+'1',ax+'2',sides=(s,)) for s in (0,1)]
    ds=rho_cell(c,ax+'1',ax+'2',sub=lambda it: not it['k1'] and not it['k2']) if desc else 1.0
    return [same,same-cross,ps[0],ps[1],ds]
def boot(c,ax,desc,rng,B):
    docs={}
    for it in c: docs.setdefault((it['s'],it['doc']),[]).append(it)
    bys={s:[k for k in docs if k[0]==s] for s in (0,1)}
    out=[]
    for b in range(B):
        cc=[]
        for s in (0,1):
            for k in (rng.choice(bys[s]) for _ in bys[s]): cc+= [dict(x) for x in docs[k]]
        out.append(stats(cc,ax,desc))
    return out
def lo(v): v=sorted(x for x in v if not math.isnan(x)); return v[int(0.025*len(v))] if v else float('nan')
def verdict(c,ax,desc,rng):
    p=stats(c,ax,desc); rt=rho_cell(c,ax+'1',ax+'1r')
    if any(math.isnan(x) for x in p): return False,p,rt
    pt = p[0]>=0.25 and p[1]>=0.10 and min(p[2],p[3])>=0.10 and p[4]>=0.10 and rt>=0.40
    if not pt: return False,p,rt
    bs=boot(c,ax,desc,rng,200); L=[lo([b[i] for b in bs]) for i in range(5)]
    return (L[0]>0.05 and L[1]>0 and L[2]>0 and L[3]>0 and L[4]>0),p,rt
REPS=int(sys.argv[2]) if len(sys.argv)>2 else 60
for name,f,sigs in (('side-intensity',side_int,(0.25,0.5,1.0)),('side-intensity, saturated stance',side_int_satstance,(0.25,0.5,0.75,1.0,1.5)),
                    ('one-side agreement',one_side,(0.25,0.5,1.0)),('KIND-only',kind_only,(0,))):
    for sig in sigs:
        rng=random.Random(7); n={'d':0,'lg':0}; P={'d':[],'lg':[]}; RT=[]
        for r in range(REPS):
            c=corpus(rng); f(c,rng,sig,'1'); f(c,rng,sig,'2'); f(c,rng,sig,'1r')
            for ax in ('d','lg'):
                ok,p,rt=verdict(c,ax,ax=='d',rng); n[ax]+=ok; P[ax].append(p)
                if ax=='d': RT.append(rt)
        m=lambda ax,i: st.fmean(x[i] for x in P[ax] if not math.isnan(x[i]))
        print(f"{name} sig {sig}: retest {st.fmean(RT):.2f} | Q1-dep pass {n['d']}/{REPS} (same {m('d',0):.2f} D {m('d',1):.2f} sideF {m('d',2):.2f} desc {m('d',4):.2f}) | Q1-LG pass {n['lg']}/{REPS} (same {m('lg',0):.2f} D {m('lg',1):.2f})",flush=True)
