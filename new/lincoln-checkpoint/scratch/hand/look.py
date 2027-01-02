# hold two things, x and y. act; the target gives way to the result. count the x's and y's in each held thing.
import itertools
from math import gcd
def play(word):
    p,q=(1,0),(0,1)                      # (number of x, number of y)
    for c in word:
        s=(p[0]+q[0],p[1]+q[1])
        if c=='q': q=s                   # p acts on q: q is turned
        else: p=s
    return p,q
N=11; seen={}; bad=0; newest={}
for n in range(N+1):
    for w in itertools.product('pq',repeat=n):
        p,q=play(w); d=p[0]*q[1]-p[1]*q[0]; bad+=d!=1; bad+=(p,q) in seen; seen[(p,q)]=w
        m=(p[0]+q[0],p[1]+q[1]); newest.setdefault(m,[]).append(w)
print('histories up to',N,'acts:',len(seen),'| determinant not 1, or two histories with one pair:',bad)
M=12; cop=[(a,b) for a in range(1,M) for b in range(1,M) if gcd(a,b)==1 and a+b<=M]
print('mixes a x + b y with no common factor, a+b <=',M,':',len(cop),'| made next by exactly one history:',sum(len(newest.get(c,[]))==1 for c in cop),'| any with a common factor made:',sum(gcd(*m)>1 for m in newest))
def undo(p,q):
    w=''
    while (p,q)!=((1,0),(0,1)):
        if p[0]>=q[0] and p[1]>=q[1]: p=(p[0]-q[0],p[1]-q[1]); w='p'+w
        else: q=(q[0]-p[0],q[1]-p[1]); w='q'+w
    return w
print('history read back from the two counts alone:',all(undo(*k)==''.join(w) for k,w in seen.items()))
# meaning = counts mod 2: is "other" the determinant mod 2, and is nothing ever silent?
print('held pair always other, newest never nothing:',all((p[0]%2,p[1]%2)!=(q[0]%2,q[1]%2) and (p[0]%2,p[1]%2)!=(0,0)!=(q[0]%2,q[1]%2) for p,q in seen))
# every nonnegative integer pair of columns with determinant 1, small entries: is it reached?
K=6; allm=[((a,b),(c,d)) for a in range(K) for b in range(K) for c in range(K) for d in range(K) if a*d-b*c==1]
print('all 2x2 tables of counts below',K,'with determinant 1:',len(allm),'| each has a history:',sum(play(undo(*m))==m for m in allm))
