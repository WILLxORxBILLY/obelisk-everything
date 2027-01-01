"""All local calibrations. A failure means equal signs at both ends of one hit."""
import json
from math import comb
from collections import Counter
from itertools import combinations
from pathlib import Path
assert __debug__
m=json.load(open('macros/catalog.json'))
edges=[]
for i in range(6):
    for j,g in enumerate(m['steps']):
        k,b=divmod(g[2*i],2)
        if k==i:continue
        assert k>=6 and g[2*k+b]==2*i
        edges.append([i,k,"ABCD"[j],b])
assert len(edges)==12
def bad(z):
    return [r for r,(i,j,_,b) in enumerate(edges) if (z>>i ^ z>>j ^ b)&1==0]
W=[bad(i)for i in range(1024)]
assert min(map(len,W))==2
def poly(n):
    q=comb(n,2);P=Counter()
    for k in range(n+1):
        a=k*(n-k)
        for r in range(a+1):
            P[q-a+2*r]+=comb(n,k)*2**(q-a)*comb(a,r)
    assert sum(P.values())==2**(n+q)
    assert min(P)==(n-1)**2//4 and min(P)+max(P)==2*q
    return P
assert Counter(map(len,W))==poly(4)
print('Actual edges i,j,actor,flip',edges)
print('Bad in original',W[0], 'best',min(range(1024),key=lambda i:len(W[i])))
print('Counts by failures',sorted(poly(4).items()))
def lower(N,p):
    from fractions import Fraction as Q
    E=p*comb(N-1,p)
    v=max(Q((k-1)**2//4,k*(k-1))for k in [N-p+1,p+1])
    b=-(-E*v.numerator//v.denominator)
    return b,E
def exact(N,p):
    # Sum out ordinary vertices independently. Zero initial-mask gauge.
    vertices=list(combinations(range(N-1),p-1))
    index={v:i for i,v in enumerate(vertices)}
    rows=[[(index[u[:k]+u[k+1:]],(p-1-k)%2) for k in range(p)]for u in combinations(range(N-1),p)]
    prices=[]
    for z in range(1<<(len(vertices)-1)):
        js=[sum((z>>i^b)&1 for i,b in row) for row in rows]
        prices.append(sum(min(j,p-j) for j in js))
    return min(prices)
def tournament(n):
    # Orient pairs from earlier to later in the cyclic order over half the circle.
    def t(i,j):
        return 1 if 2*((j-i)%n)<n or (2*((j-i)%n)==n and i<j) else -1
    assert all(t(i,j)==-t(j,i)for i,j in combinations(range(n),2))
    out=[sum(t(i,j)>0 for j in range(n) if i!=j)for i in range(n)]
    x=sum(abs(t(i,j)-t(i,k)+t(j,k))==1 for i,j,k in combinations(range(n),3))
    assert x==sum(comb(k,2) for k in out)==n*((n-2)**2//4)//2
    return x
pairs=[]
for N in range(4,36):
    P=poly(N-1)
    for p in range(2,N-1):
        t=min(p,N-p)
        b,e=lower(N,p)
        if t==2:opt=min(P)
        elif t==3:
            opt=tournament(N-1)
            if N<=7:assert exact(N,t)==opt
            assert b==opt
        else:continue
        assert b<=opt
        pairs.append([N,p,b,opt,e])
print('Exact (N,p,bound,optimum,edges)',pairs[:12],len(pairs),'layers')
Path('gauge.json').write_text(json.dumps(dict(edges=edges,bad=W,prices=pairs),separators=(',',':'))+'\n')

# Test all twelve two-hit rounds under all ten-bit sign conventions.
from functools import reduce
src=['model Gauge { case 1024 }']
def bits(L):return '['+','.join(map(str,L))+']'
def col(k,v):src.append(f'read {k} = {v}')
for i in range(10):col('h'+str(i),bits(z>>i&1 for z in range(1024)))
col('zero','other(h0,h0)')
col('one',bits([1]*1024))
for r,(i,j,_,b)in enumerate(edges):
    col('ok'+str(r),f'other(other(h{i},h{j}),'+('one' if b else 'zero')+')')
    col('expect'+str(r),bits(int(r not in w)for w in W))
    src.append(f'prove force([zero],0,other(ok{r},expect{r}),0)')
for r in range(12):
    t=reduce(lambda a,b:f'change({a},{b})',[f'ok{i}' for i in range(12) if i!=r])
    src.append(f'prove force([zero],0,{t},0)')
Path('Gauge.obl').write_text('\n'.join(src)+'\n')
