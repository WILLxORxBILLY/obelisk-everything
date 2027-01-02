import sys,itertools,math,time; sys.path.insert(0,'../pool'); sys.argv=sys.argv
from code4 import *
rng=np.random.default_rng(2); cf=list(itertools.product((0,1),repeat=4)); cuts=[(0,),(1,),(2,),(3,),(0,2),(0,1),(0,3)]
def run(cfg,Dr,flag,verbose=True):
    _,terms=build(Dr,flag,cfg); k=len(cfg); allok=True; w=0; lines=[]
    for A in cuts:
        T=tens(terms,k,A); assert np.allclose(np.einsum('abk,abl->kl',T,T),np.eye(k))
        r=analyse(T.astype(complex),rng,harlow=3)
        if r is None: allok=False; lines.append((A,"NOT exact")); continue
        ok=True; ar=set(); sf=set()
        for Q,da,db,a in r[0]:
            idx=[c for c in range(k) if (abs(Q[c])**2).sum()>1e-9]; v={round(least(cfg[c],A)[0]*math.log2(Dr)+2*min(least(cfg[c],A)[1:]),6) for c in idx}
            ok&=v=={round(a,6)}; ar.add(round(a,3)+0); sf|={least(cfg[c],A) for c in idx}
        allok&=ok; w=max(w,r[1]); lines.append((A,"exact, area rule",ok,"areas",sorted(ar),"(ring,hub A,hub B)",sorted(sf)))
    return allok,w,lines
if sys.argv[1]=="find":
    # which halves of the loop space work
    for mask in range(1,16):
        for par_ in(0,1):
            cfg=[c for i,c in enumerate(cf) if (sum(c[j] for j in range(4) if mask>>j&1)&1)==par_]
            ok,_,L=run(cfg,1,0); 
            if ok: print("family: parity of ring edges",[j for j in range(4) if mask>>j&1],"=",par_,"-> all 7 cuts exact")
if sys.argv[1]=="even":
    Dr=int(sys.argv[2]); cfg=[c for c in cf if sum(c)%2==0]; t=time.time(); ok,w,L=run(cfg,Dr,0)
    print("EVEN RING FAMILY, 8 loop states (3 questions), ring line levels",Dr,": all 7 cuts exact two-sided recovery and area = adds + least:",ok,"; worst Harlow error %.0e; %.0fs"%(w,time.time()-t)); [print("  ",x) for x in L]
