# acts48.py -- own check of mir/CLAIMS.md, coded apart. 1: the runtime as four independent questions, a word in {None,0,1}^4 for each side; group given as (permutation of questions, flip of answers).
from itertools import permutations, product
from math import comb, factorial
P=list(product((None,0,1),repeat=4)); R=range(4)
AG=[(a,b) for a in P for b in P if all(x is None or y is None or x==y for x,y in zip(a,b))]
def move(g,a):
    p,m=g; r=[None]*4
    for q in R:
        if a[q] is not None: r[p[q]]=a[q]^m[p[q]]
    return tuple(r)
full=[(p,m) for p in permutations(R) for m in product((0,1),repeat=4)]
def sq():                                    # inputs 00,01,10,11 = 0..3: swap the two input bits, turn an input bit round; and turn the output round
    G=set()
    for s in (0,1):
        for c in range(4):
            p=tuple((((q&1)<<1|q>>1) if s else q)^c for q in R); G.update({(p,(0,)*4),(p,(1,)*4)})
    return sorted(G)
perm48=[(p,(o,)*4) for p in permutations(R) for o in (0,1)]
def table(G,name):
    for side in (0,1):
        c={}
        for a,b in AG:
            S=[(0,)+g for g in G if move(g,a)==a and move(g,b)==b]+([(1,)+g for g in G if move(g,a)==b and move(g,b)==a] if side else [])
            ps=[(0,q) for q in R if a[q] is not None and b[q] is None]+[(1,q) for q in R if b[q] is not None and a[q] is None]
            if len(ps)<2: continue
            fixed=[s for s in ps if all((s[0]^g[0],g[1][s[1]])==s for g in S)]
            inc=len({s[0] for s in ps})==2; k=min(len(fixed),3); c[inc,k]=c.get((inc,k),0)+1
        n=lambda f:sum(v for k,v in c.items() if f(k))
        print(f'{name} ({len(G)} maps), sides {"unnamed" if side else "named"}: two or more {n(lambda k:1)} | none fixed {n(lambda k:k[1]==0)} | just one fixed, so forced {n(lambda k:k[1]==1)} | two or more fixed {n(lambda k:k[1]>1)} || of these with new answers both ways: none {n(lambda k:k[0] and k[1]==0)}, just one {n(lambda k:k[0] and k[1]==1)}, more {n(lambda k:k[0] and k[1]>1)}')
table(full,'only ask is structure'); table([(p,(0,)*4) for p in permutations(R)],'the questions change places, yes and no keep their meaning'); table(perm48,'the questions change places, yes and no all at once'); table(sq(),'the two-bit inputs keep their square')
# by formula: a questions that only A forces, b that only B does
N=lambda a,b: comb(4,a)*comb(4-a,b)*2**a*2**b*3**(4-a-b)
print('formula: none fixed',sum(N(a,b) for a in range(5) for b in range(5-a) if a+b>1 and a!=1 and b!=1),'| just one',sum(N(a,b) for a in range(5) for b in range(5-a) if (a==1)!=(b==1) and a+b>1),'| one on each side',N(1,1))
h={}
for a in range(5):
    for b in range(5-a): k=factorial(a)*factorial(b); h[k]=h.get(k,0)+N(a,b)
print('whole runs, number of orders that nothing tells apart, a! b! (pairs):',dict(sorted(h.items())))
