import itertools, math
exec(open('sign.py').read().split("# adjacent contacts")[0])
C3=[[0,1,1],[1,0,1],[1,1,0]]; N=3; tri=[(0,1),(1,2),(0,2)]; gens=[{1<<k:1} for k in range(N)]
def trivial(P,R,C):   # W g W^rev is a positive multiple of g for every generator
    for g in gens:
        a=mul(mul(P,g,C,N),R,C,N)
        if set(a)!=set(g) or any(v<=0 for v in a.values()): return False
    return True
for sg,name in (((1,1,1,1,1,1),"twisted"),((1,1,1,1,1,-1),"untwisted")):
    L=[{1<<i:sg[2*c],1<<j:sg[2*c+1]} for c,(i,j) in enumerate(tri)]
    hits=[]
    for n in range(1,7):
        for w in itertools.product(range(3),repeat=n):
            P=prod(w,L,C3,N); R=prod(tuple(reversed(w)),L,C3,N)
            if trivial(P,R,C3): hits.append(w)
        if hits: break
    print(name,"shortest words acting trivially:",hits[:6])
# the word (e0 e1 e2)^k: which k acts trivially in each case?
for sg,name in (((1,1,1,1,1,1),"twisted"),((1,1,1,1,1,-1),"untwisted")):
    L=[{1<<i:sg[2*c],1<<j:sg[2*c+1]} for c,(i,j) in enumerate(tri)]
    ks=[k for k in range(1,9) if trivial(prod((0,1,2)*k,L,C3,N),prod(tuple(reversed((0,1,2)*k)),L,C3,N),C3)]
    print(name,"(e0 e1 e2)^k acts trivially for k in",ks)
