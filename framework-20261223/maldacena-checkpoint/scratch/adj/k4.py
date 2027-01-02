import itertools
exec(open('sign.py').read().split("# adjacent contacts")[0])
# 1. the signed action group of the triangle, under each holonomy
C3=[[0,1,1],[1,0,1],[1,1,0]]; N=3; tri=[(0,1),(1,2),(0,2)]
def action_group(L,C,N):
    gens=[{1<<k:1} for k in range(N)]
    def act(Pw,Rw): return tuple(tuple(sorted(mul(mul(Pw,g,C,N),Rw,C,N).items())) for g in gens)
    # BFS over words; normalise by the common positive factor: compare actions up to positive scaling by dividing by gcd
    import math
    def norm(a):
        out=[]
        for t in a:
            gg=0
            for _,v in t: gg=math.gcd(gg,abs(v))
            out.append(tuple((k,v//gg) for k,v in t))
        return tuple(out)
    seen=set(); fr=[((),{0:1},{0:1})]; seen.add(norm(act({0:1},{0:1})))
    for depth in range(8):
        nx=[]
        for w,P,R in fr:
            for c in range(len(L)):
                P2=mul(P,L[c],C,N); R2=mul(L[c],R,C,N); a=norm(act(P2,R2))
                if a not in seen: seen.add(a); nx.append((w+(c,),P2,R2))
        fr=nx
        if not fr: break
    return len(seen)
for sg,name in (((1,1,1,1,1,1),"all coefficients +1"),((1,1,1,1,1,-1),"one coefficient -1")):
    L=[{1<<i:sg[2*c],1<<j:sg[2*c+1]} for c,(i,j) in enumerate(tri)]
    hol=1
    for c in range(3): hol*=-sg[2*c]*sg[2*c+1]
    print(f"triangle, {name}: holonomy {hol:+d}, signed actions generated: {action_group(L,C3,N)}")
# 2. chart of four, all six contacts: is the pair's sign fixed once the three independent cycle holonomies are fixed?
C4=[[0 if i==j else 1 for j in range(4)] for i in range(4)]; N=4; K4=list(itertools.combinations(range(4),2))
cycles=[(0,1,3),(0,2,4),(1,2,5)]   # edge indices of triangles 012, 013, 023 in the order of K4: (0,1),(0,2),(0,3),(1,2),(1,3),(2,3)
# triangle (0,1,2): edges (0,1)=0,(1,2)=3,(0,2)=1; (0,1,3): edges 0,(1,3)=4,(0,3)=2; (0,2,3): edges 1,(2,3)=5,2
cycles=[(0,3,1),(0,4,2),(1,5,2)]
words=[w for n in (3,4) for w in itertools.product(range(6),repeat=n)]
bym={}
for w in words: bym.setdefault(tuple(sorted(w)),[]).append(w)
import random; rng=random.Random(3); signs=[tuple(rng.choice((1,-1)) for _ in range(12)) for _ in range(24)]
gens=[{1<<k:1} for k in range(N)]; table={}
for sg in signs:
    L=[{1<<i:sg[2*c],1<<j:sg[2*c+1]} for c,(i,j) in enumerate(K4)]
    s=[-sg[2*c]*sg[2*c+1] for c in range(6)]; hv=tuple(s[a]*s[b]*s[c] for a,b,c in cycles)
    for ms,ws in bym.items():
        if len(ws)<2: continue
        P={w:prod(w,L,C4,N) for w in ws}; R={w:prod(tuple(reversed(w)),L,C4,N) for w in ws}
        for w1,w2 in itertools.combinations(ws,2):
            if all(rel(mul(mul(P[w1],g,C4,N),R[w1],C4,N),mul(mul(P[w2],g,C4,N),R[w2],C4,N))==1 for g in gens):
                table.setdefault((w1,w2),{}).setdefault(hv,set()).add(rel(P[w1],P[w2]))
dep=sum(1 for v in table.values() if len(set().union(*v.values()))>1); fixed=all(len(s)==1 for v in table.values() for s in v.values())
print(f"chart of four, words of length 3 and 4, 24 random sign choices: {len(table)} word pairs; sign depends on the parents' signs for {dep}; fixed once the three cycle holonomies are fixed: {fixed}")
