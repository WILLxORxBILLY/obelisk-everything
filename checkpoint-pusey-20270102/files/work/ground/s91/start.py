# digits: 0 neither, 1 x, 2 j, 3 y. Places read two ways: all charged members of the full silent set (step 91), or only those the start gives (x on one plane).
import itertools
def B(u,v): return sum(a!=0 and b!=0 and a!=b for a,b in zip(u,v))%2
q=lambda u: sum(a!=0 for a in u)%2
add=lambda u,v: tuple(a^b for a,b in zip(u,v))
def closure(S):
    W=set(S); new=set(S)
    while new:
        nx=set()
        for u in new:
            for v in list(W):
                if B(u,v):
                    w=add(u,v)
                    if w not in W: nx.add(w)
        W|=nx; new=nx
    return W
def single(r,i,d): return tuple(d if k==i else 0 for k in range(r))
def on(r,P,d=1): return tuple(d if k in P else 0 for k in range(r))
for r,joints in((2,[(0,1)]),(3,[(0,1,2)]),(4,[(0,1,2),(1,2,3)]),(4,[(0,1,2,3)]),(5,[(0,1,2,3,4)]),(5,[(0,1,2),(2,3,4)]),(6,[(0,1,2),(2,3,4),(3,4,5)])):
    S=[single(r,i,d) for i in range(r) for d in(1,2)]+[on(r,P) for P in joints]
    W=closure(S); ch=[u for u in W if q(u)]; al=[u for u in itertools.product((0,1),repeat=r) if q(u)]
    st=[single(r,i,1) for i in range(r)]
    ex=lambda pl: sum(1 for p,p2 in itertools.combinations(pl,2) if any(B(e,p) and B(e,p2) and sum(B(e,x) for x in pl)==2 for e in ch))
    n=lambda pl: len(pl)*(len(pl)-1)//2
    print(f"planes {r}, joint on {joints}, joint charged {[len(P)%2==1 for P in joints]}: made {len(W)}, charged {len(ch)} | all places {len(al)}: pairs joined {ex(al)} of {n(al)} | start's places {len(st)}: pairs joined {ex(st)} of {n(st)}")
