# All changes of one or of two pairs of six letters (60 things). [u, v] is u, then v, then u. Two are other if the order in which they are done matters. No fairness: does "the turn changes no comparison" with "new" give the third place?
import itertools
n=6; idp=tuple(range(n))
def tr(*ps):
    l=list(range(n))
    for a,b in ps: l[a],l[b]=b,a
    return tuple(l)
P=list(itertools.combinations(range(n),2)); F=[tr(p) for p in P]+[tr(p,q) for p,q in itertools.combinations(P,2) if not set(p)&set(q)]
mul=lambda g,h: tuple(g[h[i]] for i in range(n)); ix={g:i for i,g in enumerate(F)}; N=len(F)
D=[[int(mul(a,b)!=mul(b,a)) for b in F] for a in F]; m=[[ix[mul(a,mul(b,a))] for b in F] for a in F]
T=lambda u,w: m[u][w] if D[u][w] else w
print(N,'things; keeps:',all(D[T(u,v)][T(u,w)]==D[v][w] for u in range(N) for v in range(N) for w in range(N)),
 '; no two the same to all:',len(set(map(tuple,D)))==N,'; [u,v] never v again:',all(m[u][v]!=v for u in range(N) for v in range(N) if D[u][v]))
bad=[(u,v,k) for u in range(N) for v in range(N) if D[u][v] for k in range(N) if D[u][k] and not D[v][k] and not D[m[u][v]][k]]
print('third place fails',len(bad),'times, e.g.',[F[i] for i in bad[0]] if bad else None)
