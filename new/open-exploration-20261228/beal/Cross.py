"""Check both spectral identities against the independent actor-count solution."""
from fractions import Fraction as F
from Certificates import solve,verify,target
from Windows import row,rhs,S

def check(m):
    w=solve(m)
    verify(m,w)
    n=m+1
    nodes=[F(2)**(-r)-F(2)**(r-n)+F(2)**-n for r in range(n)]
    normal=2**m*sum(target(m))
    for r,x in enumerate(nodes):
        p=total=1
        for i in range(m):
            p*=2**(i+2)*(x-nodes[m-i])
            total+=p
        assert total*sum(w)==sum(a*x**t for t,a in enumerate(w))*normal
        k=min(r,n-r)
        d=n-2*k
        scale=2**(2*k*(n-k))
        s=int(r>k)
        assert int(total*scale*S/F(2)**(m*(m+3)//2))==rhs(k,d,s)
        items,_=row(k,d,s)
        for (h,odd),value in items.items():
            j=k+h
            def mon(a):
                return F(2)**(-2*j*j+j*a)*x**(2*n-4*j+a)
            col=mon(-2) if not j else mon(0) if not odd else mon(1) if j==1 else (mon(-1)+mon(1))/2
            assert int(S*scale*col)==value

if __name__=='__main__':
    for m in range(1,41):check(m)
    print('all spectral targets and scaled local entries agree at sizes 1 through 40')
