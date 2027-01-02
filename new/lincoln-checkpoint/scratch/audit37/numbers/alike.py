# "No place is preferred", asked as strongly as it goes for one thing and for two: a world in which any thing can be turned into any other, and any two others into any two others. Has it one answer to the last question?
# Things: the 45 points p of the space of four places over the four numbers 0, 1, a, a + 1 with h(p, p) = 0, where h(x, y) = sum of x_i * y_i^2. The turn by p sends x to x + h(x, p) p. Two are other if h is not 0.
import itertools
def mul(a,b):
    r=(a if b&1 else 0)^((a<<1) if b&2 else 0); return r^7 if r&4 else r
def h(x,y):
    s=0
    for a,b in zip(x,y): s^=mul(a,mul(b,b))
    return s
def norm(x):
    c=next(a for a in x if a); i=mul(c,c); return tuple(mul(i,a) for a in x)
P=[x for x in itertools.product(range(4),repeat=4) if any(x) and norm(x)==x and h(x,x)==0]; ix={p:i for i,p in enumerate(P)}; N=len(P); R=range(N)
D=[[int(h(x,y)!=0) for y in P] for x in P]
Tt=[[ix[norm(tuple(a^mul(h(x,p),b) for a,b in zip(x,p)))] for x in P] for p in P]
T=lambda u,w: Tt[u][w]; m=Tt
print(N,'things | self',all(D[a][a]==0 for a in R),'| both ways',all(D[a][b]==D[b][a] for a in R for b in R),'| the turn leaves the silent',all(T(u,w)==w for u in R for w in R if not D[u][w]),
 '| keeps',all(D[T(u,v)][T(u,w)]==D[v][w] for u in R for v in R for w in R),'| fair',all(m[u][v]==m[v][u] for u in R for v in R if D[u][v]),'| twice',all(T(u,T(u,v))==v for u in R for v in R),
 '| F19',all(T(u,T(v,w))==T(T(u,v),T(u,w)) for u in R for v in R for w in R),'| no two the same to all',len(set(map(tuple,D)))==N)
def orbits(X):
    X=set(X); out=[]
    while X:
        a=X.pop(); q=[a]; o={a}
        while q:
            a=q.pop()
            for u in R:
                b=tuple(T(u,x) for x in a)
                if b not in o: o.add(b); q.append(b)
        X-=o; out.append(o)
    return out
print('kinds of place by turns: things',len(orbits((a,) for a in R)),'| pairs of others',len(orbits((a,b) for a in R for b in R if D[a][b])),'| silent pairs',len(orbits((a,b) for a in R for b in R if a!=b and not D[a][b])))
tri=orbits((a,b,c) for a in R for b in R for c in R if D[a][b] and D[a][c] and D[b][c] and c!=m[a][b])
print('threes, each other to the rest:',sorted((len(o),'yes' if D[m[min(o)[0]][min(o)[1]]][min(o)[2]] else 'no') for o in tri))
