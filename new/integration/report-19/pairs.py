"""Exact binary frame family. The edge labels specify only the synthetic data."""
from audit import *

def steps(m):
    if m>=6:
        old=m-4
        base=2+(old%2)
        out=steps(old)
        for i in range(base,old,2):
            for x in range(old,m):out.append((i,i+1,x))
        lists={2:'012 013 014 025 135 245 234',
               3:'013 014 015 026 136 246 234 235 456'}
        chart=list(range(base))+list(range(old,m))
        return out+[tuple(chart[int(x)] for x in word) for word in lists[base].split()]
    return [(0,1)]+[tuple(map(int,word)) for word in
                  {2:'',3:'012',4:'012 013 023',5:'012 013 014 023 234'}[m].split()]

def e(i):return 1<<(2*i)
def u(i):return 3*e(i)
def frame(m,a):
    V=axes(2*m)
    for d,(i,j) in enumerate(combinations(range(m),2)):
        if a>>d&1:
            for b in (0,1):
                V[2*i+b]^=u(j);V[2*j+b]^=u(i)
    return V
def probe(indices):
    if len(indices)==2:
        i,j=indices
        return u(i),e(i),e(j)
    i,j,k=indices
    return e(i)^u(j),e(j)^u(k),e(k)^u(i)
def defect(F,Q):
    x,y,z=Q
    return cubic(F,x,y,z)^dot(x&y,z)
def check(m):
    E=list(combinations(range(m),2));k=len(E);tests=steps(m)
    assert len(tests)==k//2+1
    found=set();counts=[]
    for indices in tests:
        S=set(combinations(indices,2))
        if len(S)>1:assert 1<=len(S&found)<=2
        found|=S;counts.append(len(found))
    assert found==set(E)
    out=dict(m=m,k=k,tests=tests,forced=counts)
    if m>5:return out
    allF=[frame(m,a)for a in range(1<<k)]
    assert len({tuple(sorted(F))for F in allF})==1<<k
    B=axes(2*m)
    for F in allF:assert [coord(F,f)for f in F]==B
    # Exhaust the basis of the alternating defect space. In particular every
    # scalar linear combination has constant derivative in the all-ones direction.
    nonzero=0
    for q in combinations(B,3):
        row=[defect(F,q)for F in allF]
        nonzero+=int(any(row))
        assert all(x^y==row[-1]for x,y in zip(row,reversed(row)))
        for i in range(k):
            for j in range(1<<k):
                if j>>i&1:row[j]^=row[j^(1<<i)]
        assert all(j.bit_count()<=2 for j,x in enumerate(row) if x)
    live=set(range(1<<k));counts=[]
    for indices in tests:
        mask=sum(1<<E.index(p)for p in combinations(indices,2))
        Q=probe(indices)
        for a,F in enumerate(allF):
            want=bool(a&mask) if len(indices)==2 else a&mask not in (0,mask)
            assert defect(F,Q)==want
            if want:live.discard(a)
        counts.append(len(live))
    assert live=={0} and counts==[1<<(k-j)for j in out['forced']]
    out.update(basis=len(list(combinations(B,3))),nonzero=nonzero,survivors=counts)
    if m<=4:
        # Independent optimum on the chart by union of all possible scalar columns.
        # x,y,z modulo characteristic. Each column is a set of excluded alternatives.
        vals=range(1,1<<(2*m-1))
        rows=set()
        for x,y,z in combinations(vals,3):
            if z==x^y:continue
            # Canonical sorted basis of the generated three-space.
            if min(x^y,x^z,y^z,x^y^z)<x or y>min(x^y,x^z,y^z,x^y^z):continue
            if z>min(x^z,y^z,x^y^z):continue
            rows.add(sum(1<<j for j,f in enumerate(allF)if defect(f,(x,y,z))))
        full=(1<<(1<<k))-2
        assert all(sum(1<<j for j,f in enumerate(allF) if defect(f,probe(b)))in rows for b in tests)
        small={a for a in rows if not any(a!=b and a|b==b for b in rows)}
        sizes=[]
        print("Incidence",m,len(rows),len(small),flush=True)
        for t in range(1,k//2+1):
            assert all(reduce(int.__or__,X)!=full for X in combinations(small,t))
            sizes.append(comb(len(small),t))
        out.update(columns=len(rows),maximal=len(small),excluded=sizes)
    return out

if __name__=='__main__':
    a=[check(m)for m in range(2,33)]
    print('Paired charts through rank 64, exhaustive through rank 10')
    for x in a[:4]:print(x['m'],x['survivors'],x.get('excluded'))
    save('pairs',dict(charts=a))
