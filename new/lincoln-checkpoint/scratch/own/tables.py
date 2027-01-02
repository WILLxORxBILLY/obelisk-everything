# idea to test: for any start, a record has no minus just when there is a table, one sign for each meaning, that every act agrees with. Start items independent (bits), comparison matrix G.
from itertools import combinations,product,permutations
import sys
def setup(n,edges):
    G=[[0]*n for _ in range(n)]
    for i,j in edges: G[i][j]=G[j][i]=1
    B=lambda p,q: sum(G[i][j] for i in range(n) if p>>i&1 for j in range(n) if q>>j&1)&1
    beta=lambda p,q: sum(G[i][j] for i in range(n) if p>>i&1 for j in range(i) if q>>j&1)&1   # bring letters in order
    return G,B,beta
def meanings(n,B):
    M={1<<i for i in range(n)}; go=True
    while go:
        new={p^q for p in M for q in M if B(p,q)}-M; go=bool(new); M|=new
    return sorted(M)
def explore(n,edges,acts):
    G,B,beta=setup(n,edges); seen=set(); tot=free=bad=0
    st=tuple((1<<i,0,i) for i in range(n))     # meaning, sign, name
    def agree(h):                                # is there a table? start signs 0; each act forces t(p+q)=t(p)+t(q)+beta
        t={1<<i:0 for i in range(n)}
        for (p,q) in [(u[0],v[0]) for u,v in h]:  # acts in the order done: makers have been made, so t(p), t(q) are known
            w=t[p]^t[q]^beta(p,q)
            if t.setdefault(p^q,w)!=w: return False
        return True
    def go(h,T,left):
        nonlocal tot,free,bad
        k=frozenset(h)
        if k in seen: return
        seen.add(k); tot+=1; sg={}; clean=all(sg.setdefault(m,s)==s for m,s,_ in T); free+=clean; bad+=clean!=agree(h)
        if left:
            for u in T:
                for v in T:
                    if B(u[0],v[0]) and (u,v) not in k: go(h+((u,v),),T+((u[0]^v[0],u[1]^v[1]^beta(u[0],v[0]),(u[2],v[2])),),left-1)
    go((),st,acts); return tot,free,bad
for n,a in ((2,5),(3,4),(4,3)):
    for bits in product((0,1),repeat=n*(n-1)//2):
        E=[e for e,b in zip(combinations(range(n),2),bits) if b]
        if not E: continue
        r=explore(n,E,a)
        if n<4 or bits in ((1,1,1,1,1,1),(1,0,0,0,0,1),(1,0,0,1,0,1)): print(n,E,'sets',r[0],'no minus',r[1],'exceptions',r[2],'| meanings',len(meanings(n,setup(n,E)[1])),'start',n)
# tables that treat all start items alike under the cyclic turn of three
G,B,beta=setup(3,[(0,1),(0,2),(1,2)]); M=meanings(3,B); P=lambda p:(p<<1|p>>2)&7; free=[m for m in M if m not in (1,2,4)]; ok=[]
for bits in product((0,1),repeat=len(free)):
    t={1:0,2:0,4:0,**dict(zip(free,bits))}; lead={(p,q) for p in M for q in M if B(p,q) and t[p]^t[q]^beta(p,q)==t[p^q]}
    if all((P(p),P(q)) in lead for p,q in lead): ok.append(t)
print('three items other to each other: meanings',M,'| tables',2**len(free),'| that treat the three alike under the turn x to y to z to x:',len(ok),ok[:2])
