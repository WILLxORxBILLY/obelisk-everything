"""Sharp support construction. The HTML stack embeds this script's small cases."""
import json
from space import rank,bit

def calibrate(edges,s,k):
    A=[0]*s
    for a,b in edges:
        for i in range(s):
            if a>>i&1: A[i]^=b
            if b>>i&1: A[i]^=a
    assert A==[0 if i<k else bit(k+((i-k)^1)) for i in range(s)]

def make(d,k):
    s=d-k
    m=1<<s
    assert d%2==0 and 2<=k<=d//2
    if s==2:
        edges=[(0,1),(1,2),(2,3)]
    else:
        available=set(range(0,m,2))
        edges=[]
        for i in range(k,s,2):
            p,q=bit(i),bit(i+1)
            a=next(a for a in sorted(available) if a^p in available and a^q in available)
            b,c=a^p,a^q
            available.difference_update([a,b,c])
            edges.extend([(a,b^1),(b,c^1),(c,a^1)])
        edges.extend((a,a+1) for a in sorted(available))
        assert sorted(v for e in edges for v in e)==list(range(m))
    calibrate(edges,s,k)
    for j in range(m//2+1):
        cur=(edges if not j else edges[:max(0,len(edges)-2*j)]) if s==2 else edges[:m//2-j]
        M=[0]*(2*m)
        for a,b in cur:
            for i,l in ((a,b),(b,a)):
                M[i]^=bit(l+m)
                M[l+m]^=bit(i)
        assert rank(M)==2*m-4*j
        assert sum(bin(row).count('1') for row in M)==(12 if s==2 and not j else 2*m-4*j)
    return edges

if __name__=='__main__':
    from pathlib import Path
    data={}
    for d in (4,6,8,10,12):
        for k in range(2,d//2+1):
            e=make(d,k)
            if d<=8:
                data[str(d)+'-'+str(k)]=e
            print('PASS d=%d k=%d  %d budgets   initial squares=%d'%(d,k,(1<<(d-k-1))+1,len(e)*4))
    path=Path(__file__).with_name('stack.html')
    payload=path.read_text().split('const sets=')[1].split(';')[0]
    assert json.loads(payload)==json.loads(json.dumps(data))
    print('PASS embedded edge lists')

