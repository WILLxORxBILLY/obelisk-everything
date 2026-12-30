"""Step 156, second road. Nets with no end, all ready comparisons at each beat, exact whole numbers. A[d] = how many things, at most n deep, join a place to the place that is d further on:
next A[d] = S[d] + 2 * sum over e of A[e] A[d - e] for d other than 0, and nothing at 0. 1. The rule itself, against building all things one by one on a short row. 2. The row, the square net and
the cubic net. Numbers are packed into one long integer for the product. Python standard library only. Agent-written, Dec 30, 2026."""
from fractions import Fraction as Fr
from itertools import product
from math import log
def square(A,k,w):                     # A: {d: number}, all |d_i| <= w; the same for A*A with |d_i| <= 2w
    side=4*w+1; bits=2*max(v.bit_length() for v in A.values())+2*len(A).bit_length()+2; bits+=-bits%8; by=bits//8; n=side**k
    buf=bytearray(n*by)
    for d,v in A.items():
        i=0
        for c in d: i=i*side+c+w
        buf[i*by:(i+1)*by]=v.to_bytes(by,'little')
    N=int.from_bytes(buf,'little'); Q=(N*N).to_bytes(2*n*by,'little'); out={}
    for d in product(range(-2*w,2*w+1),repeat=k):
        i=0
        for c in d: i=i*side+c+2*w
        v=int.from_bytes(Q[i*by:(i+1)*by],'little')
        if v: out[d]=v
    return out
def beats(k,n):
    S={}
    for i in range(k):
        for s in (1,-1): d=[0]*k; d[i]=s; S[tuple(d)]=1
    A=dict(S); w=1; yield A
    for _ in range(n):
        C=square(A,k,w); w*=2; C.pop((0,)*k,None); A={d:2*C.get(d,0)+S.get(d,0) for d in set(C)|set(S)}
        yield A
# 1. all things on a row of 9 start items (places 0..9), at most 3 deep, built one by one; the middle place is far enough from the ends for steps up to 4
T=[(i,i+1) for i in range(9)]; start=list(T); names={('s',i):(i,i+1) for i in range(9)}
for _ in range(2):
    new={('s',i):(i,i+1) for i in range(9)}
    L=list(names.items())
    for a,(p,q) in L:
        for b,(r,s) in L:
            sh={p,q}&{r,s}
            if len(sh)==1: x,y=sorted(({p,q}|{r,s})-sh); new[(a,b)]=(x,y)
    names=new
cnt={}
for e in names.values(): cnt[e]=cnt.get(e,0)+1
A=list(beats(1,2))[-1]; assert all(cnt.get((4,4+d),0)==A[(d,)] for d in (1,2,3,4)); print('row, all things at most 2 deep, built one by one: from place 4 by 1, 2, 3, 4:',[cnt.get((4,4+d),0) for d in (1,2,3,4)],'as the rule says')
def reach(A,u): return sum(v*sum(a*b for a,b in zip(u,d))**2 for d,v in A.items())
prev=None; o=[]
for n,A in enumerate(beats(1,9)):
    q=Fr(reach(A,(1,)),sum(A.values())); o.append((n,round(float(q),2))); assert prev is None or q>=2*prev; prev=q
print('row: (beat, mean square length)',o,'| the longest is 2^n; each at least twice the one before',flush=True)
for n,A in enumerate(beats(2,6)):
    r=[Fr(reach(A,u),sum(x*x for x in u)) for u in ((1,0),(0,1),(1,1),(3,4),(5,-2))]; assert len(set(r))==1
    if n>=4: print('square net, beat',n,'| reach the same in five directions, exactly | as many go by (5,0) as by (3,4), in parts:',round(float(Fr(A[5,0],A[3,4])),5),'| (7,1) to (5,5):',round(float(Fr(A[7,1],A[5,5])),5),
        '| links to walk: 5 and 7, 8 and 10 | fall of the logarithm for each unit of distance squared, at (3,0), (6,0), (6,4):',[round((log(A[1,0])-log(A[d]))/(d[0]**2+d[1]**2-1),5) for d in ((3,0),(6,0),(6,4))],flush=True)
for n,A in enumerate(beats(3,4)):
    r=[Fr(reach(A,u),sum(x*x for x in u)) for u in ((1,0,0),(1,1,0),(1,1,1),(1,2,-3))]; assert len(set(r))==1
    if n>=3: print('cubic net, beat',n,'| reach the same in four directions, exactly | (3,0,0) to (2,2,1):',round(float(Fr(A[3,0,0],A[2,2,1])),5),flush=True)
