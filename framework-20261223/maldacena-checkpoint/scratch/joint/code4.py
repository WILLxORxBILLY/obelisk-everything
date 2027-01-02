"""One hub, 4 boundary vertices 0..3, ring edges r_i=(i,i+1), spokes s_i. All 16 loop states in superposition.
Boundary vertex i holds: copies of r_{i-1}, r_i, s_i; ring line ends (Dr levels when present); spoke end (4 levels)."""
import os,sys,itertools,math,time; os.environ.setdefault("OPENBLAS_NUM_THREADS","1"); sys.path.insert(0,'../pool')
from glue import *
def m4(a,b):
    r=0
    for i in range(2):
        if b>>i&1:r^=a<<i
    return r^(7 if r&4 else 0)
def spokes(s,flag):
    on=[i for i in range(4) if s[i]]; f=(len(on)//2 if flag else 0)
    if not on: return [((-1,)*4,1.0)]
    out=[]
    for x in range(4):
        for y in (range(4) if len(on)==4 else (0,)):
            v=[-1]*4; w=[x,x] if len(on)==2 else [x,y,x^y,x^m4(2,y)]
            for i,e in zip(on,w): v[i]=(f,e)
            out.append((tuple(v),1.0))
    a=1/math.sqrt(len(out)); return [(v,a) for v,_ in out]
def build(Dr,flag,cfgs=None):
    terms=[]
    cf=cfgs or list(itertools.product((0,1),repeat=4))
    for k,r in enumerate(cf):
        s=[r[i-1]^r[i] for i in range(4)]
        for sp,a in spokes(s,flag):
            for q in itertools.product(*[(range(Dr) if r[i] else (-1,)) for i in range(4)]):
                amp=a*Dr**(-sum(r)/2)
                own=[(r[i-1],r[i],s[i],q[i-1],q[i],sp[i]) for i in range(4)]
                terms.append((k,own,amp))
    return cf,terms
def tens(terms,k,A):
    ia={};ib={};ent_=[]
    for c,own,amp in terms:
        a=tuple(own[i] for i in range(4) if i in A); b=tuple(own[i] for i in range(4) if i not in A)
        ent_.append((ia.setdefault(a,len(ia)),ib.setdefault(b,len(ib)),c,amp))
    T=np.zeros((len(ia),len(ib),k))
    for a,b,c,amp in ent_: T[a,b,c]+=amp
    return T
def least(r,A):
    s=[r[i-1]^r[i] for i in range(4)]; a=sum(s[i] for i in range(4) if i in A); b=sum(s)-a
    ring=sum(r[i] for i in range(4) if (i in A)!=((i+1)%4 in A)); return ring,a,b
if __name__=="__main__":
    Dr,flag=int(sys.argv[1]),int(sys.argv[2]); rng=np.random.default_rng(1)
    cf,terms=build(Dr,flag); k=len(cf); print("ring line levels",Dr,"joint writes its own line count on each line:",bool(flag))
    for A in[(0,),(1,),(2,),(3,),(0,2),(0,1),(0,3)]:
        t=time.time(); T=tens(terms,k,A); g=np.einsum('abk,abl->kl',T,T); assert np.allclose(g,np.eye(k))
        r=analyse(T.astype(complex),rng)
        if r is None: print("  cut",A,"no exact two-sided recovery"); continue
        bl,err=r; ok=True; seen_=set()
        for Q,da,db,ar in bl:
            idx=[c for c in range(k) if (abs(Q[c])**2).sum()>1e-9]; vals={round(least(cf[c],A)[0]*math.log2(Dr)+2*min(least(cf[c],A)[1:]),6) for c in idx}
            ok&= vals=={round(ar,6)}; seen_|={(least(cf[c],A)) for c in idx}
        print("  cut",A,"two-sided recovery exact; blocks",len(bl),"; area = lines added over the least surface:",ok,"; Harlow error %.0e"%err,"; areas seen",sorted({round(x[3],3)+0 for x in bl}),"; (ring,hub lines on A,hub lines on B):",sorted(seen_),f"{time.time()-t:.0f}s",flush=True)
