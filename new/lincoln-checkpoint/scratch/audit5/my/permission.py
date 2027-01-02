# Who may act? Orbit of one present thing (state x, starts at a) under turns by: start items only; start items + sums of two; + one triple. My own check of enactment-3e80's classification on small frames.
import itertools
from trace_lib import pc,mk
def orb(img,s,acts):
    X={s}; t=[s]
    while t:
        x=t.pop()
        for a in acts:
            if pc(img[a]&x)&1 and x^a not in X: X.add(x^a); t.append(x^a)
    return X
def rad(img,N): return [u for u in range(N) if img[u]==0]
bad=tot=0; exc=[]
for n in range(2,6):
    P=list(itertools.combinations(range(n),2))
    for m in range(1,1<<len(P)):
        img=mk(n,m,P); N=1<<n; R=rad(img,N); prof=len({img[u] for u in range(N)})-1
        s=next(1<<i for i in range(n) if img[1<<i])
        A1=[1<<i for i in range(n)]; A2=A1+[a^b for a,b in itertools.combinations(A1,2)]; A3=A2+[a^b^c for a,b,c in itertools.combinations(A1,3)]
        r=[len({img[x] for x in orb(img,s,A)}) for A in (A1,A2,A3)]
        # reduced graph
        rows={img[1<<i] for i in range(n)}-{0}; k=len(rows); reps=[next(1<<i for i in range(n) if img[1<<i]==w) for w in rows]
        clique=all(pc(img[a]&b)&1 for a,b in itertools.combinations(reps,2)); isexc=clique and (k==4 or k>=6)
        tot+=1; bad+=((r[1]!=prof)!=isexc) or r[2]!=prof
print('frames',tot,'| exceptions to "start items and sums of two may act -> every nonzero query is reached, except cliques of 4 or >=6; sums of three always suffice":',bad)
two=mk(4,sum(1<<k for k,p in enumerate(itertools.combinations(range(4),2)) if p in ((0,1),(2,3))),list(itertools.combinations(range(4),2)))
A1=[1,2,4,8]; A2=A1+[a^b for a,b in itertools.combinations(A1,2)]
print('two silent pairs, one state from a: actors = start items',len(orb(two,1,A1)),'| plus sums of two',len(orb(two,1,A2)),'of 15; a+c reached',5 in orb(two,1,A2))
