# The things themselves, listed one by one, for starts with copies on any net. Does the rule "start plus twice a sum of products" count them? COUNT.md says count.py shows this; count.py only runs the rule for larger starts.
import itertools
from collections import Counter
def test(m,rows,start,depth):
    # meanings: vectors over m basic items; rows: the net between them; start: list of meanings (copies allowed)
    def f(a,b):
        r=0
        for i in range(m):
            if a>>i&1: r^=rows[i]
        return bin(r&b).count('1')&1
    st=[('s',i) for i in range(len(start))]; k={t:start[t[1]] for t in st}
    T=list(st); s=Counter(start); n=Counter(start); bad=0; seen=0
    for t in range(depth):
        new=[]
        for u in T:
            for v in T:
                if f(k[u],k[v]): w=(u,v); k[w]=k[u]^k[v]; new.append(w)
        T=st+new
        if len(T)>60000: break
        assert len(set(T))==len(T)
        q=Counter(s)
        for a,b in itertools.combinations(sorted(n),2):   # each two kinds once
            if f(a,b): q[a^b]+=2*n[a]*n[b]
        n=q; c=Counter(k[u] for u in T); seen+=1; bad+=any(c[x]!=n[x] for x in set(c)|set(n))
    return seen,bad
tot=bad=0
for m in (2,3):
    E=list(itertools.combinations(range(m),2))
    for r in range(1<<len(E)):
        rows=[0]*m
        for i,(a,b) in enumerate(E):
            if r>>i&1: rows[a]|=1<<b; rows[b]|=1<<a
        for size in range(1,5):
            for st in itertools.combinations_with_replacement(range(1,1<<m),size):
                a,b=test(m,rows,st,3 if size<=2 else 2); tot+=a; bad+=b
print('levels of things listed one by one, starts of 1 to 4 items with copies:',tot,'rule wrong:',bad)
# three x, three y
n=(3,3,0); M=1<<40; out=[]
for t in range(45):
    if t<5: out.append((n,sum(n)))
    a,b,c=n; n=(3+2*b*c,3+2*a*c,2*a*b)
    if t>4: n=tuple(v%M for v in n)
print('three x and three y, by level:',out[:4]); print('settled: kind x',bin(n[0])[-12:],'kind both',n[2],'total mod 2^40',sum(n)%M)
# one act at a time, one x and one y, last digit of the total and of kind x
import random
random.seed(1); T=[1,2]; done=set(); d=[]; dx=[]
for _ in range(24):
    R=[(i,j) for i in range(len(T)) for j in range(len(T)) if T[i]!=T[j] and (i,j) not in done]
    i,j=random.choice(R); done.add((i,j)); T.append(T[i]^T[j]); d.append(len(T)%2); dx.append(T.count(1)%2)
print('one at a time: last digit of the total',d); print('                last digit of kind x  ',dx)
r=-0.76; 
for _ in range(60): r=r-(4*r**3-r+1)/(12*r*r-1)
print('the only ordinary number with a = 1 + 4a^3:',round(r,6),'then both',round(2*r*r,6),'all',round(2*r+2*r*r,6))
