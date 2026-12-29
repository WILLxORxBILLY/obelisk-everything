"""Independent checks via XOR convolution of all feasible origin masks."""
from itertools import combinations
import json, os, subprocess
from Constraints import triangles, feasible, example, rank


def transform(v):
    k=1
    while k<len(v):
        for i in range(0,len(v),2*k):
            for j in range(i,i+k):
                a,b=v[j],v[j+k]
                v[j],v[j+k]=a+b,a-b
        k*=2


def differences(v):
    a=list(v)
    transform(a)
    a=[x*x for x in a]
    transform(a)
    assert all(x>=0 and x%len(a)==0 for x in a)
    return {x for x,w in enumerate(a) if w}


def components(n,T):
    todo=(1<<n)-1
    while todo:
        part=todo&-todo
        while True:
            old=part
            for t in T:
                if t&part: part|=t
            if part==old:break
        e=sum(bool(t&part) for t in T)
        yield part, (part.bit_count()==2*e+1)
        todo^=part


def check(n,T):
    ok=feasible(n,T)
    trees=[C for C,tree in components(n,T) if tree]
    good={w for w in range(1<<n) if all(w&C!=C for C in trees)}
    assert differences(ok)==good
    # Equal numbers of products. Verify every allowed difference at
    # its least conceivable common count. Also test the optimal codes.
    by_size={}
    for i,a in enumerate(ok):
        if a: by_size.setdefault(i.bit_count(),[]).append(i)
    target={w for w in good if w.bit_count()%2==0}
    if n<=8:
        found={p^q for k,words in by_size.items() for p in words for q in words if not p&q}
        assert found==target
    else:
        assert all(w.bit_count()//2 in by_size for w in target)
        for h,words in by_size.items():
            a=bytearray(1<<n)
            for w in words:a[w]=1
            found=differences(a)
            assert found<=target and all(w in found for w in target if w.bit_count()==2*h)
    cyc=((1<<n)-1)^sum(trees)
    assert len(good)>=1<<(n-len(trees))
    def encode(p):
        y=p
        for c in trees:
            if p&(c&-c): y ^= c
        return y
    def known_count(p):
        return encode(p)&~(cyc&-cyc)
    assert len({encode(p) for p,a in enumerate(ok) if a})==sum(ok)
    assert len({(p.bit_count(),known_count(p)) for p,a in enumerate(ok) if a})==sum(ok)
    return sum(ok),n-len(trees),n-len(trees)-bool(cyc)


def native(name,order):
    raw=subprocess.check_output([os.environ['B'],'run',name+'.obl'])
    result=json.loads(raw)['payload']['result']
    assert result['all_satisfied']
    v=result['values']
    E=list(map(set,order.split()))
    n=len(E)
    m=n//2
    expected=[[len(a&b)%2 for b in E] for a in E]
    assert v['a']==v['b']==expected
    rows=[sum(x<<j for j,x in enumerate(r)) for r in expected]
    assert len(set(rows))==n and rank(rows)==4
    T=triangles(rows)
    ok=feasible(n,T)
    first=(1<<m)-1
    assert ok[first] and ok[first<<m]
    for supply in (first,first<<m):
        direct=sum(any(t>>i&1 and (t&supply).bit_count()==2 for t in T)
                   for i in range(n) if not supply>>i&1)
        assert (direct==m)==(n==10)
    print(name,n*n,'ordered entries agree, all origins reversed, masks and parity costs',check(n,T))


def all_small():
    for n in range(7):
        E=list(combinations(range(n),2))
        families=set()
        for m in range(1<<len(E)):
            rows=[0]*n
            for k,(i,j) in enumerate(E):
                if m>>k&1:
                    rows[i]|=1<<j
                    rows[j]|=1<<i
            families.add(tuple(triangles(rows)))
        for t in families:check(n,t)
        print('all',n,'slot tables, distinct triangle families',len(families))
    # Include a cyclic component together with multiple tree components.
    assert check(10,[7,11,112,896])==(160,8,7)
    print('two trees and a cycle: 160 masks, 8 XOR bits, 7 with count')
    native('Path','04 01 12 23 02 03 13 14')
    native('Pentagon','01 12 23 34 04 02 24 14 13 03')
    _,T=example()
    print('12 positions: masks, XOR bits, XOR bits with count',check(12,T))


if __name__=='__main__':
    all_small()
