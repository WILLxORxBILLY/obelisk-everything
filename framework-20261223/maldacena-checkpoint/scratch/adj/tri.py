import itertools
exec(open('sign.py').read().split("# adjacent contacts")[0])
def study2(N,C,contacts,maxlen):
    words=[w for n in range(2,maxlen+1) for w in itertools.product(range(len(contacts)),repeat=n)]
    bymulti={}
    for w in words: bymulti.setdefault(tuple(sorted(w)),[]).append(w)
    gens=[{1<<k:1} for k in range(N)]; out={}
    for sg in itertools.product((1,-1),repeat=2*len(contacts)):
        L=[{1<<i:sg[2*c],1<<j:sg[2*c+1]} for c,(i,j) in enumerate(contacts)]
        hol=1
        for c in range(len(contacts)): hol*=-sg[2*c]*sg[2*c+1]   # product of s_e = -a_e b_e
        for ms,ws in bymulti.items():
            P={w:prod(w,L,C,N) for w in ws}; R={w:prod(tuple(reversed(w)),L,C,N) for w in ws}
            for w1,w2 in itertools.combinations(ws,2):
                if not all(rel(mul(mul(P[w1],g,C,N),R[w1],C,N),mul(mul(P[w2],g,C,N),R[w2],C,N))==1 for g in gens): continue
                out.setdefault((w1,w2),{}).setdefault(hol,set()).add(rel(P[w1],P[w2]))
    return out
C3=[[0,1,1],[1,0,1],[1,1,0]]
out=study2(3,C3,[(0,1),(1,2),(0,2)],5)
dep=[k for k,v in out.items() if len(set().union(*v.values()))>1]
byhol=[k for k,v in out.items() if all(len(s)==1 for s in v.values()) and len(set().union(*v.values()))>1]
only_one_hol=[k for k,v in out.items() if len(v)==1]
print("triangle of contacts on three parents all other: word pairs with one multiset and one signed action:",len(out))
print("  the pair's sign depends on the parents' signs:",len(dep),"; of these, fixed once the holonomy is fixed:",len(byhol))
print("  pairs that have one signed action only under one holonomy:",len(only_one_hol))
ex=[(k,out[k]) for k in byhol[:4]]; print("  examples:",ex)
