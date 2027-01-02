import itertools
def mul(A,Bv,C,N):
    out={}
    for s,ca in A.items():
        for t,cb in Bv.items():
            sg=0
            for i in range(N):
                if t>>i&1:
                    for j in range(i+1,N):
                        if s>>j&1: sg^=C[i][j]
            k=s^t; out[k]=out.get(k,0)+(-1 if sg else 1)*ca*cb
    return {k:v for k,v in out.items() if v}
def prod(word,L,C,N):
    r={0:1}
    for w in word: r=mul(r,L[w],C,N)
    return r
def rel(A,Bv):  # A = lam * B ?
    for l in (1,-1):
        if A=={k:l*v for k,v in Bv.items()}: return l
    return None
def study(name,N,C,contacts,maxlen):
    # contacts: list of (i,j); signs a,b per contact
    words=[w for n in range(2,maxlen+1) for w in itertools.product(range(len(contacts)),repeat=n)]
    bymulti={}
    for w in words: bymulti.setdefault(tuple(sorted(w)),[]).append(w)
    results={}  # (w1,w2) -> set of lam over sign choices (None if not same action)
    signs=list(itertools.product((1,-1),repeat=2*len(contacts)))
    gens=[{1<<k:1} for k in range(N)]
    for sg in signs:
        L=[{1<<i:sg[2*c],1<<j:sg[2*c+1]} for c,(i,j) in enumerate(contacts)]
        for ms,ws in bymulti.items():
            P={w:prod(w,L,C,N) for w in ws}; R={w:prod(tuple(reversed(w)),L,C,N) for w in ws}
            for w1,w2 in itertools.combinations(ws,2):
                same_act=all(rel(mul(mul(P[w1],g,C,N),R[w1],C,N),mul(mul(P[w2],g,C,N),R[w2],C,N))==1 for g in gens)
                if not same_act: continue
                lam=rel(P[w1],P[w2])
                results.setdefault((w1,w2),set()).add(lam)
    dep=[k for k,v in results.items() if len(v)>1]; none=[k for k,v in results.items() if None in v]
    print(f"{name}: word pairs with one multiset and one signed action (for some signs): {len(results)}; sign of the pair depends on the parents' signs: {len(dep)}; not a scalar multiple: {len(none)}")
    return results,dep
# adjacent contacts: three parents x, y, z all other to each other (all anticommute); contacts e = (x, y), f = (y, z)
C3=[[0,1,1],[1,0,1],[1,1,0]]
r,dep=study("adjacent e=(x,y), f=(y,z), all-positive chart",3,C3,[(0,1),(1,2)],6)
print("   examples:",[ (k,r[k]) for k in dep[:3]])
# disjoint contacts with a mixed cross matrix: x,y anticommute, z,w anticommute; cross pattern M
for pat in [(1,1,0,0),(1,0,0,1),(1,0,0,0),(0,1,1,0)]:
    C=[[0]*4 for _ in range(4)]; C[0][1]=C[1][0]=C[2][3]=C[3][2]=1
    for (i,j),bit in zip(((0,2),(0,3),(1,2),(1,3)),pat): C[i][j]=C[j][i]=bit
    r,dep=study(f"disjoint, cross pattern {''.join(map(str,pat))}",4,C,[(0,1),(2,3)],6)
    if dep: print("   examples:",[(k,r[k]) for k in dep[:2]])
