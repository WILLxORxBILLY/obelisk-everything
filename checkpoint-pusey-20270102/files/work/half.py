"""Is step 47's bit the same thing as the order sign? One to three cells. Items are bit masks."""
import itertools
pc=lambda x:bin(x).count('1')&1
def cell(n):
    m=2**n-1;return range(4**n),lambda u,v:pc((u&m)&(v>>n))^pc((u>>n)&(v&m))
def lin(images,n):   # linear map from images of basis bits
    def f(v):
        r=0
        for i in range(2*n):
            if v>>i&1:r^=images[i]
        return r
    return f
def J(n):   # is -> isn't -> both -> is, in every cell
    return lin([1<<(n+i) for i in range(n)]+[(1<<i)|(1<<(n+i)) for i in range(n)],n)
for n in(1,2,3):
    V,B=cell(n);j=J(n);T=lambda a,x:x^a if B(x,a) else x
    assert all(j(j(v))==v^j(v) for v in V) and all(B(j(u),j(v))==B(u,v) for u in V for v in V)
    s=lambda u,v:B(u,j(v))
    assert all(s(u,v)^s(v,u)==B(u,v) for u in V for v in V)            # half of the comparison
    assert all(s(u^v,w)==s(u,w)^s(v,w) for u in V for v in V for w in V) # so it composes
    assert all(s(a,a^x)!=s(a^x,a) for a in V for x in V if B(a,x))       # step 47: picks one of a, a+x at every x
    print(f'cells={n}: the cycle J gives a half of B, by plain comparison, and picks one actor at every crossing')
# one cell: J is two turns by other actors; the order of the two decides J or J^2
V,B=cell(1);T=lambda a,x:x^a if B(x,a) else x;j=J(1)
maps={(a,b):tuple(T(b,T(a,x)) for x in V) for a in(1,2,3) for b in(1,2,3) if a!=b}
print('one cell, a then b:',{k:('J' if m==tuple(map(j,V)) else 'J^2' if m==tuple(j(j(x)) for x in V) else '?') for k,m in maps.items()})
