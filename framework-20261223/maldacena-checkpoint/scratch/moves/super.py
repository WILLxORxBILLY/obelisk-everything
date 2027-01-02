from hub import *
rng=np.random.default_rng(3)
# operator level: moves are exact, phase included
I=lambda v:v
def Ca(v,s=1):
    for w in words("a"): v=(v+1j*s*wact(*w,v))/2**.5
    return v
def Cb(v,s=1):
    for w in words("b"): v=(v+1j*s*wact(*w,v))/2**.5
    return v
e=max(max(np.abs(Ca(T(0,q))-T(1,q)).max(),np.abs(Ca(T(1,q),-1)-T(0,q)).max()) for q in(0,1)); f=max(max(np.abs(Cb(T(p,0))-T(p,1)).max(),np.abs(Cb(T(p,1),-1)-T(p,0)).max()) for p in(0,1))
print("hub moves exact including phase, all four hub states: worst error %.0e"%max(e,f))
Dr=2; tm=terms(even,Dr=Dr); TT={A:tens(tm,8,A) for A in cuts}; allok=True;w=0
for A in cuts:
    M=TT[A]; assert np.allclose(np.einsum('abk,abl->kl',M.conj(),M),np.eye(8)); r=analyse(M,rng,harlow=3)
    ok=r is not None
    if ok:
        w=max(w,r[1])
        for Q,da,db,a in r[0]:
            v={round(least(even[c],A)[0]*math.log2(Dr)+2*least(even[c],A)[1],6) for c in range(8) if (abs(Q[c])**2).sum()>1e-9}; ok&=v=={round(a,6)}
    allok&=ok
print("new joints, even family: all 7 cuts exact two-sided recovery, area = adds + least:",allok,"; Harlow error %.0e"%w)
# logical moves and readings on the 8 states
ix={r:i for i,r in enumerate(even)}
def X(l): 
    M=np.zeros((8,8)); 
    for r in even: M[ix[tuple(a^b for a,b in zip(r,l))],ix[r]]=1
    return M
def Zm(m): return np.diag([(-1)**(sum(a*b for a,b in zip(r,m))%2) for r in even]).astype(complex)
W=[]
seen_=set()
for l in even:
    for m in itertools.product((0,1),repeat=4):
        o=X(l)@Zm(m); key=(l,tuple(np.diag(Zm(m)).real))
        if key in seen_: continue
        seen_.add(key); W.append((l,m,o))
print("logical words:",len(W))
L={A:np.diag([least(r,A)[0]*2+2*least(r,A)[1] for r in even]).astype(float) for A in cuts}   # 2 bits per line
print("cut: words that change nothing on that cut's area / readable or doable by A alone / by B alone / by neither ; one-sided words that change the area")
for A in cuts:
    k=8; MA=comm(seen(TT[A],rng),k); MB=comm(seen(TT[A].transpose(1,0,2),rng),k)
    def inn(o,M): return np.linalg.matrix_rank(np.array([x.ravel() for x in M]+[o.ravel()]),tol=1e-7)==np.linalg.matrix_rank(np.array([x.ravel() for x in M]),tol=1e-7)
    a=[inn(o,MA) for *_,o in W]; b=[inn(o,MB) for *_,o in W]; c=[np.allclose(o@L[A],L[A]@o) for *_,o in W]
    print("  ",A,"area kept:",sum(c),"| A:",sum(a),"B:",sum(b),"neither:",sum(not x and not y for x,y in zip(a,b)),"| one-sided but area changes:",sum((x or y) and not z for x,y,z in zip(a,b,c)))
mv=[(l,m,o) for l,m,o in W if any(l)]; print("moving words (loop part not zero):",len(mv),"; keep the area on ALL cuts:",sum(all(np.allclose(o@L[A],L[A]@o) for A in cuts) for *_,o in mv))
# dynamics: 60 random turns by logical words, check the entropy rule at every step on every cut
an={A:analyse(TT[A],rng,harlow=0)[0] for A in cuts}
x=np.zeros(8,complex); x[ix[(0,0,0,0)]]=1; err=0; hist=[]
def rule(A,x):
    MA=comm(seen(TT[A],rng),8); tot=0
    for Q,da,db,ar in an[A]:
        y=Q.conj().T@x; p=np.linalg.norm(y)**2
        if p<1e-12: continue
        u,s,vh=np.linalg.svd(np.array([(Q.conj().T@m@Q).ravel() for m in MA]),full_matrices=False); on=[vh[i].reshape(Q.shape[1],-1) for i in range((s>1e-8).sum())]
        R=np.outer(y,y.conj())/p; r=sum(np.trace(R@o.conj().T)*o for o in on); tot+=p*ar+p*(H(np.linalg.eigvalsh((r+r.conj().T)/2))-math.log2(db))-p*math.log2(p)
    return tot
import random; random.seed(2)
for t in range(40):
    l,m,o=random.choice(W); h=o if np.allclose(o@o,np.eye(8)) else 1j*o
    x=(x+1j*h@x)/2**.5; assert abs(np.linalg.norm(x)-1)<1e-9
    for A in cuts: err=max(err,abs(ent(np.einsum('abk,k->ab',TT[A],x)[:,:,None])-rule(A,x)))
    if t%8==7: hist.append([round(float((x.conj()@L[A]@x).real),2) for A in cuts])
print("40 random turns by moves and readings, rule checked at every step on all 7 cuts: worst error %.0e"%err); print("  mean area on the 7 cuts, every 8 turns:",hist)
