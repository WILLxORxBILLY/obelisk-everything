"""Independent host checks for BINARY and RECOVERY, with no high-order rank oracle."""
from wedge import slow,H,exact,s,np
import math
from pathlib import Path
from residue import data

def rank(rows):
    piv={}
    for x in rows:
        while x:
            k=x.bit_length()
            if k not in piv:
                piv[k]=x
                break
            x^=piv[k]
    return len(piv)

def bits(row):
    return sum(int(z.p%2)<<j for j,z in enumerate(row))

def host(n):
    h=H.Cone3D(n)
    A,R=exact(h)
    D=s.diag(*[s.Rational(4*n*h.vol[v]) for v in h.sites])
    mat=list(map(bits,(D.inv()*A*D).tolist()))
    def step(x):
        y=0
        while x:
            i=x&-x
            y^=mat[i.bit_length()-1]
            x-=i
        return y
    Y=list(map(bits,(R*D).tolist()))
    L=data(n)['binary']
    piv={}
    kernel=[]
    for k in range(L+2):
        for i,x in enumerate(Y if k==0 else Y[:-1]):
            v=1<<(n*k+i)
            while x:
                j=x.bit_length()
                if j not in piv:
                    piv[j]=x,v
                    break
                a,b=piv[j]
                x^=a
                v^=b
            else:
                assert k==L+1
                kernel.append((v>>n)%2**n)
        Y=list(map(step,Y))
    assert kernel
    if n%2 and 9<n and L<n:
        d=2*(n-L)+1
        pairs=[(1<<i)|(1<<(n-1-i)) for i in range(d//2,n//2,d)]
        assert len(kernel)==len(pairs)==rank(kernel)==rank(kernel+pairs)

def slow_check(n):
    S,G=slow(n,9)
    # The graph program uses diagonal densities. For the leading SG/8 and
    # the paired columns modulo 32 their O(4) reparametrization disappears.
    E=np.eye(2*n,dtype='int64')[:,::2]
    I=np.eye(2*n,dtype='int64')[:,1::2]
    L=np.zeros_like(S)
    for k in range(1,n,2):
        L[:k-1]+=E[:,k]-E[:,k-1]
        if k%4==1:L[k-1:k+1]+=E[:,k]-E[:,k-1]
        if (n-k)%4==2:L[k-1:k+1]+=I[:,k]-I[:,k-1]
    T=S@G%32
    assert not np.any((T-8*L)%16)
    assert not np.any(T@G%32)
    U=E[:,1::2]+E[:,:-1:2]
    # Lift the E pair inputs in ker S modulo 32.
    P=np.hstack([E[:,1::2],I[:,1::2],E[:,[-1]]])
    for _ in range(12):
        y=S@U%32
        dy=np.diff(y,axis=0)
        U=(U-P@np.vstack([dy[::2],dy[1::2],y[-1:]]))%32
    assert not np.any(S@U%32)
    for i in range((n-1)%4 if n%4==1 else 3,n-1,4):
        assert np.array_equal(T[i]@U%32,16*(np.arange(n//2)>=(i+1)//2))

def small():
    X=s.Symbol('X')
    Q=[1,X+1]
    for _ in range(17):Q.append((X*Q[-1]+Q[-2]).expand())
    def poly(a):return s.Poly(a,X,modulus=2)
    for b,h,base in [(3,1,[2,4]),(3,2,[2,26,14,42,46]),
                     (5,1,[2,24,22,16]),(5,2,[2,962,694,110,58,326,414,674,364])]:
        V=poly(X*Q[b//2]**2)**h
        u=[];gen=[]
        for i in range(b*h):
            a=(math.gcd(2*i+1,b)-1)//2
            u.append(poly(Q[i]).exquo(poly(Q[a])).invert(V))
            if a==0:gen.append(u[-1]*poly(X))
            if i and i%2==0 and (b==3 or i%5 not in (2,3)):
                gen.append(u[-1]+u[-2])
        enc=[sum((int(f.nth(i))%2)<<i for i in range(b*h)) for f in [g.rem(V) for g in gen]]
        assert set(base)<=set(enc) and rank(base)==b*h-1
    for p,d,tests in [(3,5,[(3,1)]),(5,5,[(1,3),(3,1)]),(5,7,[(1,3),(5,2)])]:
        Z=poly(X*Q[d//2]**2)
        V=poly(Q[p//2].subs(X,Z.as_expr()))
        for i,w in tests:
            u=poly(Q[i]).invert(V)
            assert w==sum((int((u*Z**j).rem(V).nth(V.degree()-1))%2)<<j for j in range(p//2))

if __name__=='__main__':
    small()
    for n in range(2,23):host(n)
    for n in range(3,42,2):slow_check(n)
    print('Full host binary first loss through 22, slow tests through 41 and all induction bases passed')
