"""The signs of a start with loops, in whole numbers. Step 192, by trying. Agent-written, Dec 31, 2026 (Maldacena session).
1. The cube: all 4,096 ways to put a sign on its twelve links. 2. The turns it then makes, against those of the row with a branch (arms 1 2 4). 3. 300 other linked starts drawn from the same 120 things."""
import numpy as np, itertools
def turns(G,cap=3000):
    n=len(G); R={tuple(s*int(x) for x in np.eye(n,dtype=int)[k]) for k in range(n) for s in (1,-1)}; todo=list(R)
    while todo:
        v=np.array(todo.pop())
        for k in range(n):
            u=v.copy(); u[k]-=G[k]@v; u=tuple(int(x) for x in u)
            if u not in R:
                R.add(u); todo.append(u)
                if len(R)>cap: return None
    return R
cube=[(i,i^(1<<k)) for i in range(8) for k in range(3) if i<i^(1<<k)]; arms=[(i,i+1) for i in range(6)]+[(2,7)]
def form(n,E,s):
    G=2*np.eye(n,dtype=int)
    for (a,b),x in zip(E,s): G[a,b]=G[b,a]=x
    return G
def loops4(s):
    d={frozenset(e):x for e,x in zip(cube,s)}; out=[]
    for a,b in ((1,2),(1,4),(2,4)):
        for base in (0,7-a-b): out.append(d[frozenset((base,base^a))]*d[frozenset((base^a,base^a^b))]*d[frozenset((base^a^b,base^b))]*d[frozenset((base^b,base))])
    return tuple(out)
pos=[]; sem=0
for s in itertools.product((1,-1),repeat=12):
    m=np.linalg.eigvalsh(form(8,cube,s)).min(); 
    if m>1e-9: pos.append(s)
print("cube: 4096 ways to put the signs; form above 0 for",len(pos),"= 2^7 (changing x to -x) times",len(pos)/128,"; loops of 4 then:",{loops4(s) for s in pos})
Gc=form(8,cube,pos[0]); R=turns(Gc); Ga=form(8,arms,[-1]*7); Ra=turns(Ga)
print("turns: cube with those signs",len(R),", all minus",turns(form(8,cube,[-1]*12)),"(None = more than 3000), arms 1 2 4",len(Ra),"; determinants",round(np.linalg.det(Gc)),round(np.linalg.det(Ga)))
two=lambda R:{tuple(x%2 for x in r) for r in R}; print("by twos:",len(two(R)),len(two(Ra)))
S=Gc-2*np.eye(8,dtype=int); print("S*S = 3:",(S@S==3*np.eye(8)).all()," (S+1)^2 = 2(2+S):",((S+np.eye(8))@(S+np.eye(8))==2*Gc).all())
# any other start among the same 120 things: lift the kinds to turns of arms 1 2 4, read the signs off, do they give the same 240? and are the signs the only ones, up to x -> -x?
rng=np.random.default_rng(3); L=[np.array(r) for r in sorted(Ra) if next(x for x in r if x)>0]; done=same=0; shapes=set()
def linked(B):
    seen={0}; q=[0]
    while q:
        a=q.pop()
        for b in range(8):
            if B[a][b] and b not in seen: seen.add(b); q.append(b)
    return len(seen)==8
def odd_det(M): return round(np.linalg.det(M))%2
while done<300:
    pick=[L[i] for i in rng.choice(120,8,replace=False)]; M=np.array(pick)
    if not odd_det(M): continue
    H=M@Ga@M.T
    if not linked(H%2): continue
    # by twos: do these 8 make all 120?
    adj=H%2; K={1<<i for i in range(8)}; bits=[sum(int(adj[i,j])<<j for j in range(8)) for i in range(8)]
    B=lambda u,v:sum(bin(bits[i]&v).count('1') for i in range(8) if u>>i&1)%2
    todo=list(K)
    while todo:
        u=todo.pop()
        for i in range(8):
            if B(u,1<<i) and u^(1<<i) not in K: K.add(u^(1<<i)); todo.append(u^(1<<i))
    done+=1; shapes.add(tuple(sorted(adj.sum(0)))+(len(K),)); T=turns(H); same+=(T is not None and len(T)==2*len(K))
print("300 other linked starts from the 120 things: with the signs read off, whole-number turns = twice the things made by twos in",same,"; different degree lists",len(shapes),"; sizes",sorted({x[-1] for x in shapes}))
print("as said" if len(pos)==128 and {loops4(s) for s in pos}=={(-1,)*6} and len(R)==len(Ra)==240 and len(two(R))==len(two(Ra))==120 and same==300 else "NOT as said")
