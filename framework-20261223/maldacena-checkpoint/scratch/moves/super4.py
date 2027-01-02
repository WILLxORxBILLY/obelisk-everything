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
Dr=4; CUT=cuts[int(sys.argv[1])]; tm=terms(even,Dr=Dr); TT={CUT:tens(tm,8,CUT)}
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
for A in [CUT]:
    k=8; MA=comm(seen(TT[A],rng),k); MB=comm(seen(TT[A].transpose(1,0,2),rng),k)
    def inn(o,M): return np.linalg.matrix_rank(np.array([x.ravel() for x in M]+[o.ravel()]),tol=1e-7)==np.linalg.matrix_rank(np.array([x.ravel() for x in M]),tol=1e-7)
    a=[inn(o,MA) for *_,o in W]; b=[inn(o,MB) for *_,o in W]; c=[np.allclose(o@L[A],L[A]@o) for *_,o in W]
    print("  ",A,"area kept:",sum(c),"| A:",sum(a),"B:",sum(b),"neither:",sum(not x and not y for x,y in zip(a,b)),"| one-sided but area changes:",sum((x or y) and not z for x,y,z in zip(a,b,c)))
