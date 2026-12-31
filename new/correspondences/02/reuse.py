"""Exhaustive minimum number of common binary lanes for orders three through five."""
from itertools import combinations
from collections import Counter
def rank(xs):
    piv={}
    for x in xs:
        while x and x.bit_length() in piv:x^=piv[x.bit_length()]
        if x:piv[x.bit_length()]=x
    return len(piv)
def run(n):
    axes=range(n)
    lower=[1<<i for i in axes]+[(1<<i)+(1<<j) for i,j in combinations(axes,2)]
    triples=[sum(1<<i for i in t) for t in combinations(axes,3)]
    sig=[sum(int((x&t)==t)<<i for i,t in enumerate(lower+triples)) for x in range(1,1<<n)]
    best={}
    for mask in range(1<<len(sig)):
        v=0
        for j,t in enumerate(sig):
            if mask>>j&1:v^=t
        if v%(1<<len(lower))!=(1<<n)-1:continue
        code=v>>len(lower)
        best[code]=min(best.get(code,999),mask.bit_count())
    assert len(best)==1<<len(triples)
    print('ordinary common lanes n',n,'by code',sorted(best.items()),'histogram',sorted(Counter(best.values()).items()))
for n in [3,4]:run(n)
def local(code):
    n=4
    slots=list(combinations(range(n),3))
    def mul(x,y):
        z=x&y
        for i,t in enumerate(slots):
            if code>>i&1:
                for a,b,c in __import__('itertools').permutations(t):
                    z^=((x>>a)&(y>>b)&1)<<c
        return z
    single=max(rank([mul(a,1<<i)^mul(a,mul(a,1<<i)) for i in range(4)]) for a in range(16))
    comm=max(rank([mul(a,mul(b,1<<i))^mul(b,mul(a,1<<i)) for i in range(4)]) for a in range(16) for b in range(16))
    return single,comm
print('single and commutator maxima at 123 + 124',local(3))
def five():
    n=5
    A=range(5)
    sets=lambda k:[sum(1<<i for i in t) for t in combinations(A,k)]
    singles,pairs,triples=map(sets,[1,2,3])
    large=triples+sets(4)+sets(5)
    cols=[sum(int(x&t==t)<<i for i,t in enumerate(pairs+triples)) for x in large]
    best={}
    for mask in range(1<<16):
        v=0;low=31
        for j,x in enumerate(large):
            if mask>>j&1:
                v^=cols[j];low^=x
        for j,x in enumerate(pairs):
            if v>>j&1:low^=x
        size=low.bit_count()+(v&1023).bit_count()+mask.bit_count()
        code=v>>10
        best[code]=min(best.get(code,99),size)
    top=max(best.values())
    assert len(best)==1024 and best[13]==10 and top==10
    print('five lanes histogram',sorted(Counter(best.values()).items()),'maximum',top,'first',min(k for k,v in best.items() if v==top))
five()
