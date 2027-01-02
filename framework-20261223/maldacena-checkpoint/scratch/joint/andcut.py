"""The two bad cuts. With r01... fixed so that the crossing ring edges are empty, A={0,1} privately knows i (edge 01), B={2,3} privately knows j (edge 23).
hub lines on A = 2i, on B = 2j, least = 2 min(i,j) = 2 (i AND j)."""
import sys,itertools,math; sys.path.insert(0,'../pool'); from code4 import *
# 1. confirm area = AND on sharp states, from the model itself
print("private questions (i,j) -> hub lines (A,B), least:",[((i,j),least((i,0,j,0),(0,1))[1:],min(least((i,0,j,0),(0,1))[1:])) for i in(0,1) for j in(0,1)])
def vec(copies):
    """tensor A x B x 4 for lines of 4**copies levels. A index = (i, pair state), B = (j, pair state)"""
    D=4; full=np.zeros((16,16)); 
    for x in range(4):
        for y in range(4): full[x*4+y,(x^y)*4+(x^m4(2,y))]+=.25
    phi=np.zeros(16); phi[[0,5,10,15]]=.5
    F=np.array([[1.]]); p=np.array([1.])
    for _ in range(copies): F=np.kron(F,full); p=np.kron(p,phi)
    d=len(p); T=np.zeros((2*(d+1),2*(d+1),4))                  # level d = empty
    e=np.zeros(d+1); e[d]=1; P=np.append(p,0); FF=np.zeros((d+1,d+1)); FF[:d,:d]=F
    for i in(0,1):
        for j in(0,1):
            M=FF if i and j else np.outer(P if i else e,P if j else e)
            T[i*(d+1):(i+1)*(d+1),j*(d+1):(j+1)*(d+1),2*i+j]=M
    return T,2*math.log2(4**copies)
rng=np.random.default_rng(0)
for c in(1,2):
    T,area=vec(c); dev=[]
    for _ in range(300 if c==1 else 60):
        x=rng.normal(size=4)+1j*rng.normal(size=4); x/=np.linalg.norm(x)
        s=ent(np.einsum('abk,k->ab',T,x)[:,:,None]); p=abs(x[3])**2
        # guess: both sides can read i AND j; area p*(2 lines); rest = ordinary entropy of A's private question
        b=np.array([[x[0],x[1]],[x[2],0]]); sb=np.linalg.svd(b,compute_uv=False)**2
        sb=H(sb)                               # unnormalised block entropies incl. -sum lambda log lambda
        g=p*area+sb-(p*math.log2(p)); dev.append(s-g)
    n=len(dev); print("line levels",4**c,"(bits per line",2*c,"): S - (area*P(i AND j) + bulk entropy): mean %.4f, worst %.4f"%(np.mean(dev),max(map(abs,dev))),"; chance of misreading the AND from 2 lines: 1/%d"%(16**c))
# 2. which families of loop states are exact on all 7 cuts?
cf=list(itertools.product((0,1),repeat=4)); cuts=[(0,),(1,),(2,),(3,),(0,2),(0,1),(0,3)]
def spans():
    seen=set()
    for r in range(5):
        for gens in itertools.combinations(range(1,16),r):
            s={0}
            for g in gens: s|={x^g for x in s}
            for sh in range(16): seen.add(frozenset(x^sh for x in s))
    return seen
res={}
for S_ in sorted(spans(),key=lambda s:(len(s),sorted(s))):
    if len(S_)<2: continue
    cfg=[cf[i] for i in sorted(S_)]; _,terms=build(1,0,cfg); good=0; jump=False; areas=False
    for A in cuts:
        r=analyse(tens(terms,len(cfg),A).astype(complex),rng,harlow=0)
        if r is not None:
            good+=1
            ab={least(c,A)[1:] for c in cfg}; sides={(a<b)-(a>b) for a,b in ab if a!=b}
            if len(sides)==2: jump=True
            if len({least(c,A)[0]+min(least(c,A)[1:]) for c in cfg})>1: areas=True
    k=(len(cfg),good); res.setdefault(k,[0,0,0]); res[k][0]+=1; res[k][1]+=jump; res[k][2]+=areas
print("families of loop states (size, cuts exact of 7) -> [how many families, least surface switches sides, area varies]:"); [print("  ",k,v) for k,v in sorted(res.items())]
