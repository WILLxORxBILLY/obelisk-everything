"""Independent rational checks using a different lift (subtract the row jump).
No assumed eigenmode, numerical root, or mod-p rank test."""
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parents[1]))
from arena import exact,H,s
from math import comb
def val(x):
    if not x:return 100000
    def f(q):return (int(q)&-int(q)).bit_length()-1
    return f(x.p)-f(x.q)
def test(n,c):
    K=n-1
    c=s.Rational(c)
    w=(1-c)/(2*c-1)
    h=2*w
    r=lambda i:2*i+1
    # Avoid dividing at a zero transfer coefficient, restart after singular bond.
    z=[s.S(1)]
    for k in range(1,K):
        if k+c==0:z=[s.S(0)]*k+[s.S(1)]
        else:z.append((k-c)*z[-1]/(k+c))
    Z=z[-1]
    t=(K-c)*Z
    d=(2+K/(w*r(K)))*t
    scale=s.S(2)**-min(map(val,z+[d])) if val(c)==0 else s.S(2)**-min(map(val,z))
    z=[x*scale for x in z];Z*=scale;t*=scale;d*=scale
    jump=s.Matrix([r(i)*z[i] for i in range(K)]+[d])
    radial=s.Matrix([(1-2*c)*x/2 for x in jump[:-1,:]]+[K*t/(2*w)])
    # Y here removes a CONSTANT row jump over the E triangle instead of a checkerboard.
    M=s.Matrix([radial[i]/r(i)-r(i)*jump[i]/2 for i in range(n)])
    I=s.eye(n)
    P=4*h*I
    for i in range(K):
        v=I[:,i]-I[:,i+1]
        P+=2*(i+1)*s.diag(*[s.Rational(1,r(j)) for j in range(n)])*v*v.T
    Q=[I,I]
    V=[s.zeros(n,1)]*2
    for j in range(K):
        Q.append((2*I+P)*Q[-1]-Q[-2])
        b=P*jump
        for i in range(j):b[i]=0
        b[j]=2*h*jump[j]+s.Rational(2*(j+1),r(j))*(jump[j]-jump[j+1])
        V.append((2*I+P)*V[-1]-V[-2]+b)
    col0=sum(Q[1:],s.zeros(n)).inv()*(M-sum(V[1:],s.zeros(n,1)))
    table=s.Matrix.hstack(*[q*col0+b for q,b in zip(Q[1:],V[1:])])
    E=table+jump*s.ones(1,n)
    # Verify every checkerboard forcing, including both choices of wall baseline.
    for wall in (s.S(0),Z):
        a=z+[wall]
        D=d-r(K)*wall
        Y=table.copy()
        for i in range(n):
            for j in range(i+1):
                Y[i,j]+=jump[i]-(-1)**(i+j)*r(j)*a[i]
        Y[K,K]-=D
        assert Y*s.ones(n,1)==s.Matrix([-c*x for x in z]+[-t+K*wall])
        for j in range(K):
            F=Y[:,j+1]-(2*I+P)*Y[:,j]+Y[:,max(0,j-1)]
            for i in range(n):
                if i<j:v=0
                elif i==j:v=4*(w+1)*r(i)*a[i]+2*(i+1)*(a[i+1]-a[i])
                else:
                    f=2*i*(a[i-1]-a[i])
                    f+=2*(i+1)*(a[i+1]-a[i]) if i<K else -4*n*a[i]
                    v=(-1)**(i+j)*r(j)*(8*(w+1)*a[i]+f/r(i))
                    if i==K and j==K-1:v-=D
                assert F[i]==v,(n,c,wall,i,j)
    # Independent link equations in the actual arena, including the last row.
    host=H.Cone3D(n);L,R=exact(host)
    amounts=s.Matrix([2*n*host.vol[a,i,j]*(E[i,j] if a=='E' else table[i,j]) for a,i,j in host.sites])
    residual=L*amounts-8*w*amounts
    mass=[s.S(0)]*n
    for key,u,v in zip(host.sites,amounts,residual):
        a,i,j=key
        if i!=j and j<K:assert v==0
        if a=='E':mass[i]+=2*u
    for i in range(K):
        assert sum(residual[host.sites.index((a,i,i))] for a in 'EI')==0
    assert all(sum(amounts[l] for l,key in enumerate(host.sites) if key[1]==i)==radial[i] for i in range(n))
    # E prefix defect in (4), scaled by n. Individual sheet equations generally fail.
    T=[n*(k*sum(E[k,j]-E[k-1,j] for j in range(k))-h*sum(mass[:k])) for k in range(1,n)]
    assert any(T) or sum(mass)!=0
    if val(c)>0:
        if n%2==0:
            level=min(val(c),val(n*n*Z/2))
            for k in range(1,n,2):
                pred=-2*c*z[k-1] if k<K else d-r(K)*Z
                assert val(T[k-1]-pred)>level+1,(n,c,k,level,T[k-1],pred)
        else:
            level=min(val(c),val(K*Z))
            assert val(n*sum(mass)+t)>level
            for k in range(1,n,2):
                assert val(T[k-1]+2*c*z[k-1])>level+1,(n,c,k)
    elif n%2:
        assert val(n*sum(mass)-(d-t))>0
        if val(d-t)>0:
            for k in range(1,K,2):
                assert val(T[k-1]+(n-k)*(z[k-1]+z[k]))>1
if __name__=='__main__':
    for n in range(3,14):
        for c in [0,2,-2,4,-4,8,16,32,64,256,3,-1,5,9,17,s.Rational(4,3),s.Rational(7,3)]:
            test(n,c)
        print('wall',n,'17 exact profiles',flush=True)
    for n in range(2,131,2):
        for l in range(n):
            b=sum((-1)**(n-1+j)*(2*j+1)*comb(n-j+l,2*l+2) for j in range(n-1))
            assert val(s.Integer(b))>=val(s.Integer(n))-1-l
    print('alternating convolution checked through 130')
