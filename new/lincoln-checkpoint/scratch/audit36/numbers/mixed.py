# Worlds of turns: things that change two of n letters, and turn them by a third of a circle or not (a = 0, 1, 2). Two are other if doing one, then the other, is not the same as the other way round. [u, v] is u, then v, then u.
import itertools, sys
def world(n,q=3):
    P=[(i,j,a) for i in range(n) for j in range(i+1,n) for a in range(q)]
    def f(t):                       # letter i with angle x goes to j with x+a, j with x to i with x-a
        i,j,a=t
        return tuple((j,a) if k==i else (i,(-a)%q) if k==j else (k,0) for k in range(n))
    def mul(g,h): return tuple((g[h[k][0]][0],(h[k][1]+g[h[k][0]][1])%q) for k in range(n))      # h first
    F=[f(t) for t in P]; ix={g:i for i,g in enumerate(F)}
    N=len(P); D=[[int(mul(F[a],F[b])!=mul(F[b],F[a])) for b in range(N)] for a in range(N)]
    m=[[ix[mul(F[a],mul(F[b],F[a]))] for b in range(N)] for a in range(N)]
    return N,D,m
def test(N,D,m):
    T=lambda u,w: m[u][w] if D[u][w] else w
    ok=all(D[a][a]==0 for a in range(N)) and all(D[a][b]==D[b][a] for a in range(N) for b in range(N))
    ok&=all(D[T(u,v)][T(u,w)]==D[v][w] for u in range(N) for v in range(N) for w in range(N))
    ok&=all(m[u][v]==m[v][u] for u in range(N) for v in range(N) if D[u][v])
    ok&=all(T(u,T(u,v))==v for u in range(N) for v in range(N))
    yes=no=0; places={}
    for u in range(N):
        for v in range(N):
            if D[u][v]:
                for w in range(N):
                    if w==m[u][v]: continue
                    places.setdefault((D[u][w],D[v][w]),set()).add(D[m[u][v]][w])
                    if D[u][w] and D[v][w]: yes+=D[m[u][v]][w]; no+=1-D[m[u][v]][w]
    sil=sum(1 for a in range(N) for b in range(a) if not D[a][b])
    return ok,places,yes,no,sil
if __name__=='__main__':
    for n,q in ((3,1),(4,1),(5,1),(3,3),(4,3),(5,3)):
        N,D,m=world(n,q); ok,pl,y,no,sil=test(N,D,m)
        print('%d letters, %d angles: %d things | meets all: %s | the four places: %s | last question, times yes %d, times no %d | silent pairs %d'%(n,q,N,ok,{k:sorted(v) for k,v in sorted(pl.items())},y,no,sil))
