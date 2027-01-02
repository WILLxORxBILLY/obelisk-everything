# exactly which connected starts alternate? claim: iff the start is all-1 under an additive yes/no reading, or all-0 under a quadratic form whose comparison is B
from lib import *
import itertools
rng=np.random.default_rng(4); B=sym(2); N=16
lin=[[B(p,u) for u in range(N)] for p in range(N)]
q0=[((u&1)*(u>>1&1)+(u>>2&1)*(u>>3&1))%2 for u in range(N)]
quads=[[(q0[u]+lin[p][u])%2 for u in range(N)] for p in range(N)]
ok=alt=onlyq=n=0
def connected(S):
    seen={S[0]}; st=[S[0]]
    while st:
        a=st.pop()
        for b in S:
            if b not in seen and B(a,b): seen.add(b); st.append(b)
    return len(seen)==len(S)
ex=None
for k in range(2,8):
  for st in itertools.combinations(range(1,16),k):
    S=closure(st,B)
    if not connected(S): continue
    # parities of sizes for each meaning
    par={s:set() for s in S}
    for s in st: par[s].add(1)
    ch=True
    while ch:
        ch=False
        for a in S:
            for b in S:
                if B(a,b):
                    new={(i+j)%2 for i in par[a] for j in par[b]}-par[a^b]
                    if new: par[a^b]|=new; ch=True
    al=all(len(par[s])==1 for s in S); L=any(all(l[s] for s in st) for l in lin); Q=any(not any(q[s] for s in st) for q in quads); n+=1; ok+= al==(L or Q); alt+=al
    if al and not L: onlyq+=1; ex=ex or (st,len(S))
print('connected starts on two pairs (sets of 2 to 7 meanings):',n,'| rule right:',ok,'| alternate:',alt,'| alternate only through a quadratic form:',onlyq,'e.g.',ex)
# do the F2-type starting tables with independent meanings always alternate? yes: linear functional exists. families: rank 8 quadratic sets: table of otherness invertible?
for r,e in ((2,1),(2,-1),(3,1),(3,-1),(4,1),(4,-1)):
    S,b=quad(r,e); M=np.array([[b(u,v) for v in S] for u in S]); ev=np.linalg.eigvalsh(M); print('quadratic set',len(S),'degree',set(M.sum(1).tolist()),'eigenvalues',sorted({round(float(x),5) for x in ev}))
for m in range(3,13):
    S,b=edges(m); M=np.array([[b(u,v) for v in S] for u in S]); ev=np.linalg.eigvalsh(M); print('edges',m,sorted({round(float(x),5) for x in ev}),end=' ; ')
print()
