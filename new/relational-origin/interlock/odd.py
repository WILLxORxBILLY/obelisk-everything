"""Independent even-link implementation. No loaded fixtures or native bridge."""
from math import gcd
def check(m,t):
    # Construct a projection directly from positive calls, by solving
    # consecutive link equations with the free global bit fixed by parity.
    x=[0]*m;h=[0]*m;A=[(1<<i)|(1<<((i+1)%m)) for i in range(m)]
    state=0
    for i in range(m):
        k=i*t%m;h[k]=1^(state&A[k]).bit_count()%2;state^=A[k]
    for i in range(1,m):x[i]=x[i-1]^h[i-1]
    p=sum(1<<i for i,a in enumerate(x)if a^(sum(x)%2))
    k=pow(t,-1,m);k=m-k if k%2 else k
    assert p.bit_count()==k
    cuts=[]
    for i in range(m):
        cuts.append(p)
        a=A[i*t%m]
        assert (p&a).bit_count()==1
        p^=a
    assert p==cuts[0] and len(set(cuts))==m
    z=k
    v=[1^(p&y).bit_count()%2 for y in cuts]
    assert v.count(0)==z
    for i,a in enumerate(cuts):
        r=min(i,m-i)
        assert v[i]==int(min(r,k,m-k)%2==0)
        assert a==((p<<(i*t%m))|(p>>(m-i*t%m)))&((1<<m)-1)
    g=gcd(m,z)
    assert z//g%2==0 and (m-z)//g%2==1
    if m<=35:
        seen=set();n=0
        for i in range(m):
            for j in range(m):
                if (i,j)in seen:continue
                r,s=i,j;n+=1;steps=0
                while (r,s)not in seen:
                    seen.add((r,s));steps+=1
                    if (cuts[r]&cuts[s]).bit_count()%2:s=(s-1)%m
                    else:r=(r+1)%m
                assert (r,s)==(i,j)and steps==m*m//g
        assert n==g
    return k,z,g
n=0
for m in range(3,202,2):
    for t in range(1,m):
        if gcd(m,t)==1:
            k,z,g=check(m,t);n+=1
            if m==7 or (m==27 and k==22):print('m stride k zeros orbits period',m,t,k,z,g,m*m//g)
print(n,'unit strides through m=201. Full orbit traversals through m=35.')
