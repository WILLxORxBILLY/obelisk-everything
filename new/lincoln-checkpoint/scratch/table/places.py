# Can "the last question has one answer everywhere" be had from F19 (turns carry the makings along) or from "no place is preferred"? The world of eighteen, and the one of thirty.
from mixed import world
for n in (4,5):
    N,D,m=world(n,3); T=lambda u,w: m[u][w] if D[u][w] else w
    f19=all(T(u,T(v,w))==T(T(u,v),T(u,w)) for u in range(N) for v in range(N) for w in range(N))
    def orbits(X):
        X=set(X); out=[]
        while X:
            q=[X.pop()]; o={q[0]}
            while q:
                a=q.pop()
                for u in range(N):
                    b=tuple(T(u,x) for x in a)
                    if b not in o: o.add(b); q.append(b)
            X-=o; out.append(o)
        return out
    R=range(N); one=orbits((a,) for a in R); oth=orbits((a,b) for a in R for b in R if D[a][b]); sil=orbits((a,b) for a in R for b in R if a!=b and not D[a][b])
    tri=orbits((a,b,c) for a in R for b in R for c in R if D[a][b] and D[a][c] and D[b][c] and c!=m[a][b])
    print(N,'things | F19 holds:',f19,'| kinds of place by turns: things',len(one),', others',len(oth),', silent pairs',len(sil),', threes each other to the rest',[(len(o),'yes' if D[m[min(o)[0]][min(o)[1]]][min(o)[2]] else 'no') for o in tri])
