"""Two presentations, counted over Cartesian powers. Exact small certificates."""
from collections import Counter
from itertools import product, combinations, combinations_with_replacement
import csv
from random import Random
from pathlib import Path

def parity(x): return x.bit_count()%2
def sign(x): return 1-2*parity(x)
def coords(k): return tuple(combinations_with_replacement(range(k),2))
def restriction(p,q,k):
    # Dual coordinate z with z.S = q^T S p
    return sum(1<<i for i,(a,b) in enumerate(coords(k)) if
        ((p>>a&1)*(q>>b&1)) ^ ((p>>b&1)*(q>>a&1)*(a!=b)))
def action(p,k):
    masks=[restriction(p,1<<j,k) for j in range(k)]
    return [sum(parity(s&u)<<i for i,u in enumerate(masks)) for s in range(1<<len(coords(k)))]
def spectrum(f):
    a=f[:]
    h=1
    while h<len(a):
        for j in range(0,len(a),2*h):
            for l in range(j,j+h):
                a[l],a[l+h]=a[l]+a[l+h],a[l]-a[l+h]
        h*=2
    return {i:y for i,y in enumerate(a) if y}
def span(basis):
    s=[0]
    for v in basis:
        s+=[x^v for x in s]
    return s
def flat(f,k):
    for p in range(1,1<<k):
        counts=[0]*(1<<k)
        for u,n in zip(action(p,k),f): counts[u]+=n
        assert len(set(counts))==1
def witness(k):
    m=len(coords(k))
    V=range(1<<k)
    U=range(1<<m)
    invisible=sorted(set(U)-{restriction(p,q,k) for p in V for q in V})
    assert len(invisible)==2**m-1-(2**k-1)*2**(k-1)
    random=Random(100+k)
    for trial in range(10000):
        basis=random.sample(invisible,m)
        s=span(basis)
        if len(set(s))==len(U) and s[-1] in invisible:
            circuit=basis+[s[-1]]
            break
    else: raise AssertionError('no certificate')
    # Independent check that the sole relation uses all entries.
    assert [i for i,x in enumerate(span(circuit)) if x==0]==[0,(1<<(m+1))-1]
    print('k',k,'coordinate order',coords(k),'invisible circuit',circuit)
    pair=[]
    for eps in [1,-1]:
        f=[m+2+sum(sign(z&x) for z in basis)+eps*sign(circuit[-1]&x) for x in U]
        assert min(f)>0
        flat(f,k)
        assert spectrum(f)=={0:len(U)*(m+2),**{z:len(U) for z in basis},circuit[-1]:eps*len(U)}
        pair.append(f)
    f,g=pair
    assert all(any(f[x]!=g[x^u] for x in U) for u in U)
    # For each subset of frequencies used an odd number of times, compare
    # invariant signs. Repeats cancel in pairs and the zero sign agrees.
    first=min(i.bit_count() for i,z in enumerate(span(circuit)) if z==0 and i>>m)
    assert first==m+1
    print('first distinguishing order',first,'totals',sum(f),sum(g),'ranges',[(min(v),max(v)) for v in pair])
    with open(f'evidence/k{k}.csv','w') as fp:
        w=csv.writer(fp,lineterminator='\n')
        w.writerow(['matrix_code','plus','minus'])
        w.writerows((i,a,b) for i,(a,b) in enumerate(zip(f,g)))
    if k==3:
        def corr(h,a,b):return sum(h[x]*h[x^a]*h[x^b] for x in U)
        assert all(corr(f,a,b)==corr(g,a,b) for a,b in product(U,repeat=2))
        for r in range(1,first+1):
            print('k3 all copies equal, order',r,'difference',sum(a**r-b**r for a,b in zip(f,g)))
            assert (sum(a**r-b**r for a,b in zip(f,g))!=0)==(r==first)

def plane2():
    k=2
    a,b,c=[action(p,k) for p in (1,2,3)]
    assert all((a[i]^b[i])==c[i] for i in range(8))
    # Independent ambient check. First two coordinates are silent to each other.
    def D(x,y):return parity((x>>2 & y) ^ (y>>2 & x))
    words=[(x,y,x^y) for x,y in product(range(4,8),range(8,12)) if D(x,y)==0]
    lifts=[(4|a[s],8|b[s],12|c[s]) for s in range(8)]
    assert set(lifts)==set(words)
    for s,t in product(range(8),repeat=2):
        v,w=lifts[s],lifts[t]
        assert [D(v[i],w[j]) for i,j in ((0,0),(0,1),(1,1))]==[(s^t)>>l&1 for l in range(3)]
    # Exhaust all nonnegative counts with total 8.
    def parts(total,n):
        if n==1:
            yield [total]
        else:
            for i in range(total+1):
                for tail in parts(total-i,n-1):yield [i]+tail
    good=[]
    for f in parts(8,8):
        if all(sum(f[s] for s in range(8) if r[s]==v)==2 for r in [a,b,c] for v in range(4)):
            good.append(f)
    assert good==[[1+j*sign(s) for s in range(8)] for j in (-1,0,1)]
    print('k2 8 completions, 64 paired tables, 6435 integer populations of size 8. Flat:',good)
    def word(x):
        v=[v for i,v in enumerate('abcd') if x>>i&1]
        item=v[0]
        for o in v[1:]:item=f'other({item},{o})'
        return item
    lines=['# Ordered by the code a+2b+4c of the symmetric matrix (entries in the report).',
           'model Cleavage {',' port [a,b,c,d]',
           ' compare = [[0,0,1,0],[0,0,0,1],[1,0,0,0],[0,1,0,0]]',
           '}']
    for i,name in enumerate(['one','two','sum']):
        lines.append('case '+name+' = ['+','.join(word(v[i]) for v in lifts)+']')
        lines.append(f'read row{i} = [compare(c,{name}),compare(d,{name})]')
    lines+=['read zero = other(compare(a,one),compare(a,one))',
            'read parity = other(other(compare(c,one),compare(d,one)),compare(d,two))']
    for i,name in enumerate(['one','two','sum']):
        lines+=[f'prove force(zero,0,compare({p},{name}),{(i+1)>>j&1})' for j,p in enumerate('ab')]
        lines+=[f'refute covers(row{i},parity)']
    for i,j in combinations(range(3),2):
        lines+=[f'prove covers([row{i},row{j}],parity)',f'prove covers([row{i},row{j}],row{3-i-j})']
    lines+=['prove force(zero,0,other(compare(d,one),compare(c,two)),0)']
    Path('Cleavage.obl').write_text('\n'.join(lines)+'\n')

if __name__=='__main__':
    plane2()
    for k in [3,4]:witness(k)
