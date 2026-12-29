"""Unconditional response recurrence. Cross-check singleton and duplicate columns."""
from six import examples,edges,run,dot
from itertools import product
def coordinates(w):
    p=list(range(8))
    bits=0
    for a in w:
        i,j=[x-1 for x in edges[ord(a)-65]]
        if a=='F':
            bits^=(1<<p[i])|(1<<p[j])
        p[i],p[j]=p[j],p[i]
    return p,bits

def sites(x):
    return sum((1<<i)*dot(x,sum(1<<j for j,e in enumerate(edges) if i+1 in e)) for i in range(8))
tree={sites(x):x for x in range(256) if not x&32}
assert len(tree)==128
def read(f,p,b):
    z=dot(f,48)
    u=sum(dot(tree[1^(1<<i)],f)<<i for i in range(8))
    v=sum(((u^(b*z))>>k&1)<<i for i,k in enumerate(p))
    return tree[u^v]^48*(dot(u,b)^z*(b.bit_count()//2%2))
if __name__=='__main__':
    for i,T,u,v in examples():
        p,b=coordinates(u)
        q,c=coordinates(v)
        assert p==q and b!=c
        for a,d in T:
            assert not dot(b^c,(1<<(a-1))|(1<<(d-1)))
        for w in (u,v):
            assert all(read(f,*coordinates(w))==run(w,f) for f in range(256))
        print(i,'difference on starting sites',*[j+1 for j in range(8) if (b^c)>>j&1])
    for u in product('ABCDEFGH',repeat=3):
        p,b=coordinates(u)
        assert all(read(f,p,b)==run(u,f) for f in range(256))
    print('all 512 length-three words on all columns')
