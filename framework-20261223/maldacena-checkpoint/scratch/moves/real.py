"""End-to-end on the actual 36 cells (+1 helper), amplitudes kept sparse. Phases included."""
import sys,os; os.environ["OPENBLAS_NUM_THREADS"]="1"
import numpy as np; from circuit import *
def par(a):
    a=a.copy()
    for s in(32,16,8,4,2,1): a^=a>>s
    return a&1
def tidy(k,v):
    u,i=np.unique(k,return_inverse=True); w=np.zeros(len(u),complex); np.add.at(w,i,v); m=abs(w)>1e-13; return u[m],w[m]
def word(P,s): k,v=s; return k^P[1],(1j)**P[0]*(1-2*par(k&P[2]))*v
def tn(P,s,ctl=None):
    k,v=s
    if ctl is not None:
        on=(k&ctl)!=0; a=tn(P,(k[on],v[on])); return tidy(np.concatenate([k[~on],a[0]]),np.concatenate([v[~on],a[1]]))
    k2,v2=word(P,s); return tidy(np.concatenate([k,k2]),np.concatenate([v,1j*v2])/2**.5)
def fl(P,s,ctl=None):
    if ctl is None: return tidy(*word(P,s))
    k,v=s; on=(k&ctl)!=0; a=word(P,(k[on],v[on])); return tidy(np.concatenate([k[~on],a[0]]),np.concatenate([v[~on],a[1]]))
def ket(r):
    p,q=r[3]^r[0],r[0]^r[1]; b=0
    for i in range(4):
        for t,x in(("zl",r[i-1]),("zr",r[i]),("zs",(p,q)[i%2])): b|=x*bit(t,i)
    s=(np.array([b]),np.array([1+0j])); drop=lambda w:herm(w[1],w[2]&~zmask)
    ws=[w for e in range(4) if r[e] for w in ringwords(e)]+(hubwords("a") if p else [])+(hubwords("b") if q else [])
    for w in ws: s=tn(drop(w),s)
    return s
def comb(c,ks): return tidy(np.concatenate([k for k,_ in ks]),np.concatenate([x*v for x,(_,v) in zip(c,ks)]))
def run(ops,s,ctl=None):
    for t,w in ops: s=tn(w,s,ctl) if t=="T" else fl(w,s,ctl)
    return s
def dist(a,b): k,v=tidy(np.concatenate([a[0],b[0]]),np.concatenate([a[1],-b[1]])); return float(np.sqrt((abs(v)**2).sum()))
def entropy(s,A):
    mA=sum(1<<c for c in range(n) if vert[c] in A); a,ia=np.unique(s[0]&mA,return_inverse=True); b,ib=np.unique(s[0]&~mA,return_inverse=True)
    M=np.zeros((len(a),len(b)),complex); M[ia,ib]=s[1]; G=M@M.conj().T if len(a)<=len(b) else M.conj().T@M
    e=np.linalg.eigvalsh(G); e=e[e>1e-12]; return float(-(e*np.log2(e)).sum()),e
def rule(x,A):
    p=abs(x)**2; pr=[2*least(r,A) for r in even]; blk={}
    for r,w in zip(even,p):
        key=(r[A[0]-1],r[A[0]]) if len(A)==1 else r; blk[key]=blk.get(key,0)+w
    return float(p@pr)-sum(w*np.log2(w) for w in blk.values() if w>1e-15)
if __name__=="__main__":
    part=sys.argv[1]; rng=np.random.default_rng(5); K=[ket(r) for r in even]; ix={r:i for i,r in enumerate(even)}
    rv=lambda:(lambda x:x/np.linalg.norm(x))(rng.normal(size=8)+1j*rng.normal(size=8))
    if part=="move":
        print("8 loop states orthonormal:",max(abs(np.vdot(1,1)*(dist(K[i],K[j])-2**.5)) for i in range(8) for j in range(i))<1e-12,"; terms per state",[len(k[0]) for k in K])
        w=0
        for l in even[1:]:
            x=rv(); y=np.zeros(8,complex)
            for r in even: y[ix[tuple(a^b for a,b in zip(r,l))]]=x[ix[r]]
            w=max(w,dist(run(move(l),comb(x,K)),comb(y,K)))
        print("7 moves on random superpositions of all 8 loop states, phases included, on 36 cells: worst distance from target %.0e"%w)
    if part=="half":
        H=1<<n; x=rv(); s=comb(x,K); plus=lambda s:tidy(np.concatenate([s[0],s[0]|H]),np.concatenate([s[1],s[1]])/2**.5); s=plus(s); w=e=0; used=[]
        for t in range(7):
            l=even[1:][t]
            while True:
                m=tuple(int(a) for a in rng.integers(0,2,4))
                if sum(a*b for a,b in zip(l,m))%2==0: break
            zm=herm(0,sum(bit("zr",i) for i in range(4) if m[i])); ops=[("F",zm)]+move(l)
            s=run(ops,s,H); s=tn((0,H,0),s); s=run(ops,s,H)
            y=np.zeros(8,complex)
            for r in even: y[ix[tuple(a^b for a,b in zip(r,l))]]=x[ix[r]]*(-1)**sum(a*b for a,b in zip(r,m))
            x=(x+1j*y)/2**.5; w=max(w,dist(s,plus(comb(x,K)))); used.append(2*sum(o[0]=="T" for o in ops))
            c=comb(x,K); e=max(e,max(abs(entropy(c,A)[0]-rule(x,A)) for A in cuts))
        print("7 half-moves in a row, one for each loop, with one helper cell and controlled turns (counts",used,"): worst distance %.0e ; area rule error, all 7 cuts, every step %.0e"%(w,e))
    if part=="flat":
        vec={r:tuple(2*least(r,A) for A in cuts) for r in even}; print("areas (bits) on the 7 cuts for each loop state:"); [print("  ",r,v) for r,v in vec.items()]
        print("all 8 area lists different:",len(set(vec.values()))==8)
        sup=set()
        for g in itertools.product(range(8),repeat=3):
            S_={(0,0,0,0)}
            for i in g: S_|={tuple(a^b for a,b in zip(s_,even[i])) for s_ in S_}
            for r in even: sup.add(frozenset(tuple(a^b for a,b in zip(s_,r)) for s_ in S_))
        sup=[s_ for s_ in sup if len(s_)>1]; bad=0
        for s_ in sup:
            x=np.array([(1j)**rng.integers(4) if r in s_ else 0 for r in even]); x/=np.linalg.norm(x); c=comb(x,K); flat=True
            for A in cuts:
                ev=entropy(c,A)[1]; flat&=ev.max()/ev.min()<1+1e-6
            bad+=flat
        print("even-weight superpositions over an affine set of loop states:",len(sup),"; flat on every cut:",bad)
    if part=="count":
        lab=lambda g:[v[1]|(v[2]<<n) for v in g]
        for l in even[1:]:
            ch=[n-(2*n-rk(lab(ST_:=state(r))+lab(state(tuple(a^b for a,b in zip(r,l)))))) for r in even]
            print("  loop",l,"turns used",sum(o[0]=="T" for o in move(l)),"; labels that must change, per state:",ch,"-> lower bound",max(ch))
