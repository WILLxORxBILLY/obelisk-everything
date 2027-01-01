# twins48.py -- own check of twins/CLAIMS.md: the signs of rings, in worlds where each two are taken once. Things are tuples; words have signs (start items square to plus).
from itertools import combinations, permutations
from functools import lru_cache
import random
G=[[0,1],[1,0]]                                   # one x and one y
def B(p,q): return ((p&1)*(q>>1&1)+(p>>1&1)*(q&1))&1
def mul(a,b):                                     # (sign, meaning): letters in the order x, y; moving x past y turns the sign
    return (a[0]*b[0]*(-1 if (a[1]>>1&1) and (b[1]&1) else 1),a[1]^b[1])
@lru_cache(None)
def word(t): return (1,t) if isinstance(t,int) else mul(word(t[0]),word(t[1]))
def mean(t): return word(t)[1]
@lru_cache(None)
def depth(t): return 0 if isinstance(t,int) else 1+max(map(depth,t))
@lru_cache(None)
def size(t): return 1 if isinstance(t,int) else size(t[0])+size(t[1])
@lru_cache(None)
def swap(t): return 3-t if isinstance(t,int) else (swap(t[0]),swap(t[1]))
def grow(sel,D):
    P=[1,2]; S=set(P)
    for _ in range(D):
        new=[(a,b) for a in P for b in P if B(mean(a),mean(b)) and sel(a,b,P)]
        for t in new:
            if t not in S: S.add(t); P.append(t)
    return P,S
def rings(P,S,k):
    for c in combinations(P,k):
        for q in permutations(c[1:]):
            if q[0]<=q[-1] if False else P.index(q[0])>P.index(q[-1]): continue       # each ring once, one way round
            r=(c[0],)+q; n=[(r[i],r[(i+1)%k]) for i in range(k)]
            if all(B(mean(a),mean(b)) for a,b in n): yield r,n
def signs(P,S,k):
    plus=minus=both=turned=0; out={}
    for r,n in rings(P,S,k):
        h=[[t for t in ((a,b),(b,a)) if t in S] for a,b in n]
        if any(len(x)==2 for x in h): both+=1; continue
        if any(len(x)==0 for x in h): continue
        w=(1,0)
        for x in h: w=mul(w,word(x[0]))
        assert w[1]==0
        t=sum(x[0]!=e for x,e in zip(h,n)); sq=1
        for a in r: sq*=mul(word(a),word(a))[0]
        assert w[0]==(-1)**t*sq                          # sign = turned links, times the squares of the places
        out[r]=w[0]; turned+=t&1
        if w[0]>0: plus+=1
        else: minus+=1
    return plus,minus,both,turned,out
old=lambda a,b,P:P.index(a)<P.index(b)
random.seed(1); C={}
def lot(a,b,P):
    k=(a,b) if (a,b) in C else (b,a)
    if k not in C: C[k]=random.random()<.5
    return C[k]==(k==(a,b))
deeper=lambda a,b,P:depth(a)>depth(b) or depth(a)==depth(b)
print('one x and one y, each two taken once. rings of 3 and 4 places; plus, minus, with both twins on some link, rings with an odd number of turned links')
for name,sel,D in (('the older first',old,3),('by lot',lot,3),('the deeper first, both where as deep',deeper,2)):
    P,S=grow(sel,D); R=P[:12]
    inner=[a for a in P if depth(a)<D]
    for k in (3,4,5):
        p=signs(inner,S,k); print(f'  {name} | {len(P)} things | rings of {k} among those of all but the last round:',p[:4])
# change x and y: does a ring and its mirror have the same sign?
P,S=grow(old,4); inner=[a for a in P if depth(a)<4]
out=signs(inner,S,3)[4]; out4=signs(inner,S,4)[4]
def canon(r): i=min(range(len(r)),key=lambda j:repr(r[j])); a=r[i:]+r[:i]; b=(a[0],)+a[1:][::-1]; return min(a,b,key=repr)
for k,o in ((3,out),(4,out4)):
    m={canon(r):v for r,v in o.items()}; both=[(r,v,m[canon(tuple(swap(a) for a in r))]) for r,v in m.items() if canon(tuple(swap(a) for a in r)) in m]
    print(f'  the older first, 4 rounds: rings of {k}:',len(m),'| whose mirror is there too:',len(both),'| of these with the other sign:',sum(v!=w for _,v,w in both))
# all total orders on 4 places: how often is an odd number of links turned?
for k in (3,4,5,6):
    L=list(permutations(range(k))); t=sum(sum(p[i]>p[(i+1)%k] for i in range(k))&1 for p in L); print(f'  {k} places in a line, the earlier always first: an odd number of turned links in {t} of {len(L)}')
# each made thing with its two makers: the three add up to nothing, and the sign says which twin it is
P,S=grow(lot,3); made=[t for t in P if not isinstance(t,int)]
ok=all(mul(mul(word(t[0]),word(t[1])),word(t))[1]==0 and mul(mul(word(t[0]),word(t[1])),word(t))[0]==-mul(mul(word(t[0]),word(t[1])),word((t[1],t[0])))[0] for t in made)
print('  by lot: each of',len(made),'made things with its makers adds up to nothing, and the other twin gives the other sign:',ok)
# a thread
t=[1,2,(1,2)]
for _ in range(6): t.append((1,t[-1]))
S=set(t); print('  a thread, x with the newest: rings of 3, 4, 5:',[sum(1 for r,n in rings(t,S,k) if all(a in S or a[::-1] in S for a in n)) for k in (3,4,5)],'| made things whose sign beside their makers is a fact:',len(t)-2)
