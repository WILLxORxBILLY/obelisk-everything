# symlaw48.py -- own check of CLAIMS-symlaw.md. Each side is a word in {None,0,1}^4 (what it is sure of); cases are words in {0,1}^4.
from itertools import permutations, product, combinations
P=list(product((None,0,1),repeat=4)); R=range(4); X=list(product((0,1),repeat=4))
ok=lambda a,b:all(x is None or y is None or x==y for x,y in zip(a,b))
def move(g,a):
    p,m=g; r=[None]*4
    for q in R:
        if a[q] is not None: r[p[q]]=a[q]^m[p[q]]
    return tuple(r)
I=tuple(R)
# 1. do all 16 translations keep every rule of L? sets of sends at once, with refusal, all 6561 pairs, on supports as sets of cases (so nothing is assumed of the words)
sup=lambda a:frozenset(x for x in X if all(v is None or x[q]==v for q,v in enumerate(a)))
S={a:sup(a) for a in P}; bad=0
def at_once(A,B,T):                      # T: set of (side, q); the sender must be sure; the receiver keeps what fits all; refused if nothing is left
    out=[A,B]
    for d,q in T:
        v={x[q] for x in (A,B)[d]}
        if len(v)>1: return 'not a send'
        v,=v; out[1-d]=frozenset(x for x in out[1-d] if x[q]==v)
    return tuple(out) if all(out) else 'refused'
acts=[(d,q) for d in (0,1) for q in R]; sets=[c for k in range(1,9) for c in combinations(acts,k)]
import random; random.seed(1); pairs=[(a,b) for a in P for b in P]
for m in X:
    t=lambda U:frozenset(tuple(u^w for u,w in zip(x,m)) for x in U)
    for a,b in pairs:
        for T in random.sample(sets,3)+[((0,q),) for q in R]:
            r=at_once(S[a],S[b],T); r2=at_once(t(S[a]),t(S[b]),T); bad+=(r2!=(r if isinstance(r,str) else tuple(map(t,r))))
print('1. all 16 translations, all 6561 pairs, single sends and 3 sets of sends at once each: broken rules',bad)
# 2. what do the two uniform masks keep that the others do not?
alike=[m for m in X if all((x[i]^m[i]==x[j]^m[j])==(x[i]==x[j]) for x in X for i in R for j in R)]
aff=[m for m in X if (m[0]^m[1]^m[2]^m[3])==0]
print('2. masks that keep "these two questions have the same answer":',alike,'| masks that keep "the rule is affine" (Runtime.md: price 0 or 1):',len(aff))
# 3. counts
AG=[(a,b) for a in P for b in P if ok(a,b)]
def count(masks,roles):
    G=[(p,m) for p in permutations(R) for m in masks]; c={}
    for a,b in AG:
        ps=[(0,q) for q in R if a[q] is not None and b[q] is None]+[(1,q) for q in R if b[q] is not None and a[q] is None]
        if not ps: continue
        T=[(0,)+g for g in G if move(g,a)==a and move(g,b)==b]+([(1,)+g for g in G if move(g,a)==b and move(g,b)==a] if roles else [])
        k=sum(all((s[0]^g[0],g[1][s[1]])==s for g in T) for s in ps); inc=len({s[0] for s in ps})==2; i=0 if k==1 else 1 if k>1 else 2
        c[i]=c.get(i,0)+1; c['i',i]=c.get(('i',i),0)+inc
    return [c.get(i,0) for i in (0,1,2)],[c.get(('i',i),0) for i in (0,1,2)]
for n,m in (('theirs: 24 x 2 x roles = 96',alike),('24 x 8 affine masks x roles = 384',aff),('all: 24 x 16 x roles = 768',X)):
    print('3.',n,'| forced, several kept, none:',*count(m,True),'(second: new answers both ways)')
