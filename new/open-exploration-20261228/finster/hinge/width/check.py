"""Report 51. Exact quadratic-integer Gram checks for the contact operators."""
from itertools import combinations,product
from math import prod,gcd
import numpy as np
from flint import fmpz_mat
if not __debug__:raise SystemExit("assertions required")
E=np.eye(2,dtype="int64")
X=np.array([[0,1],[1,0]])
Y=np.array([[0,-1],[1,0]])
Z=np.diag([1,-1])
K=np.kron
g=np.stack([K(E,K(X,E)),K(Y,K(Y,E)),K(E,K(Z,X)),K(Y,K(Z,Y)),K(E,K(Z,Z))])
I=K(E,K(E,E));J0=K(Y,K(E,E))
H=np.stack(list(g)+[J0@a@b for a,b in combinations(g,2)])
assert all(np.array_equal(a@b+b@a,(2*I if i==j else 0*I)) for i,a in enumerate(g) for j,b in enumerate(g))
W=[tuple(2*s*int(i==j) for i in range(5)) for s in [1,-1] for j in range(5)]
D=[p for p in product([1,-1],repeat=5) if prod(p)==1]
def gamma(v):return sum(t*a for t,a in zip(v,g))
def form(f):
    n=len(f); q8=8 if n==10 else 12
    M=np.zeros((2,15*n,15*n),dtype='int64')
    for i,j in combinations(range(n),2):
        z=np.subtract(f[i],f[j])
        if z@z!=8:continue
        J=gamma(np.add(f[i],f[j]))
        h=np.concatenate([q8*H,J@H@J])
        a=(4*h).reshape(30,64)
        b=(-h@gamma(z)).reshape(30,64)
        def swap(a):return a.reshape(30,8,8).transpose(0,2,1).reshape(30,64).T
        c=[a@swap(a)+2*b@swap(b),a@swap(b)+b@swap(a)]
        r=np.r_[15*i:15*i+15,15*j:15*j+15]
        for m,k in zip(M,c):
            assert not k.imag.any()
            m[np.ix_(r,r)]+=k.real.astype('int64')
    den=2*(8*q8)**2
    c=gcd(den,int(np.gcd.reduce(M.ravel())))
    M//=c;den//=c
    return M[0],M[1],den
from math import comb
from fractions import Fraction as Q
from pathlib import Path
import sys
rows=['law,scope,denominator,gap,low_to_high_coefficients,multiplicity_per_embedding']
def check(A,B,d,gap,label,f):
    M=fmpz_mat(np.block([[A,2*B],[B,A]]).tolist())
    z=M.charpoly()
    assert z.degree()==M.nrows()
    unit,facs=z.factor()
    assert unit==1
    zero=0;count=0
    select,sep={
        (10,'graph'):([8,-18,1],Q(1)),
        (10,'single'):([16,-24,1],Q(1)),
        (16,'graph'):([144,-56,1],Q(271,100)),
        (16,'single'):([324,-84,1],Q(5))
    }[len(f),label]
    sharp=0
    for p,n in sorted(facs,key=lambda q:q[0].coeffs().__str__()):
        c=list(map(int,p.coeffs()))
        assert n%2==0 and c[-1]==1
        if c[0]==0:
            assert c==[0,1]
            zero+=n//2
        else:
            if c==select:
                assert sum(v*sep**i for i,v in enumerate(c))<0
                sharp=n//2
            else:
                assert all((-1)**(j+len(c)-1)*sum(c[i]*comb(i,j)*sep**(i-j) for i in range(j,len(c)))>0 for j in range(len(c)))
            for j in range(len(c)):
                sign=(-1)**(j+len(c)-1)
                assert sign*sum(c[i]*comb(i,j)*(d*gap)**(i-j) for i in range(j,len(c)))>0
        count+=(len(c)-1)*n//2
        rows.append(','.join(map(str,('W' if f==W else 'D',label,d,gap,' '.join(map(str,c)),n//2))))
    assert 2*count==M.nrows()
    assert zero==(0 if label=='single' else 30)
    assert sharp==({10:20,16:3}[len(f)] if label=='graph' else 3)
    print('minimum from',select,'multiplicity',sharp)
    print('W' if f==W else 'D',label,'rank',count-zero,'nonzero eigenvalues >',gap)
for f in (W,D):
    A,B,d=form(f)
    assert np.array_equal(A,A.T) and np.array_equal(B,B.T)
    check(A,B,d,Q(2 if f==W else 4,5),'graph',f)
    check(A[:15,:15],B[:15,:15],d,Q(6 if f==W else 13,10),'single',f)
data='\n'.join(rows)+'\n'
log=Path('spectrum.csv')
if '--write' in sys.argv:log.write_text(data)
assert log.read_text()==data

# Scalar reserves. Negative powers of ten are exact fractions throughout.
def tiny(k): return Q(1,10**k)
for n,a,e,theta in [(10,Q(2),Q(4,5),Q(17,40)),(16,Q(5,2),Q(5,8),Q(67,150))]:
    q=a-1
    lam=Q(7,50)
    alpha=2*lam*q+Q(4,n)
    beta=4*lam*q+Q(16,n)
    assert theta*4*q*e==a*alpha and Q(2,5)<theta<Q(9,20)
    assert Q(86,100)-theta/2+3*(lam-theta/2)>Q(1,5)
    assert beta<=Q(11,5) and 2*beta**2*n*a/5/(8*a)**2<1
    assert 2*(Q(1,32))**2>tiny(3)
    assert 1/(2*(Q(4,5)-Q(1,40))**3)<4
assert 2*8**2*4*40+4*8*20**3+20**4 < 10**6
assert 2*10**10*(10**5+1)<10**20//2
d=tiny(50)
assert tiny(3)-2*10**10*d-10**19*tiny(25)-10**25*d>tiny(4)
rs=tiny(130); R=tiny(56)
assert 16*(6*R)**2+16*(100*rs)**2 < d*d
assert 11*(tiny(117)+10**4*rs)<R**2/200
assert 16*rs<tiny(117)
assert (1+50+10)**2<10**5
assert tiny(118)/10**5>=tiny(515)
print('contact stress, Taylor, cloud, outside and transport reserves checked')

# High-radius projection, contact rounding, unitarization.
t=tiny(1024)
assert (Q(47,50)+tiny(510))/(1-t)**2 <= Q(47,50)+2*tiny(510)
assert 4*Q(1,32)<=Q(1,4)-Q(1,8)
assert (1+4*3)*3+4*3<=2*26 and 7*(26+32)+4<1000
assert (4000*30)**2 *30*2*t < (tiny(505)-2*tiny(510))**2
assert 5000*tiny(505)<tiny(500)
assert tiny(505)+10*33*tiny(500)<tiny(496)
for l,v,c in [(0,1,(1,8,1)),(Q(1,5),Q(3,5),(1,10,5))]:
    c1,c2,c3=c
    assert c1+c2*l-c3*v==0 and c1+c2*l*l+c3*v*v==Q(sum(c),5)
    K=Q(2)/(1+v)**2
    B=2*v-l
    assert K>=Q(1,2) and K*B>Q(1,10) and K*(v*v-2*v*l+Q(3,8))>Q(1,10)
    assert Q(1,14)+K*(l+B/3)<2
assert (14+4+2*(1+2*14))*tiny(496)<tiny(491)
assert tiny(161)*tiny(330)==tiny(491)
assert (3+10)*tiny(157)<tiny(155)
err=0
for _ in range(5):
    assert 2*tiny(152)+16*err+tiny(152)+8*(2*tiny(152)+16*err)<=200*(err+tiny(152))
    err=200*(err+tiny(152))
assert err<tiny(139)
assert (tiny(500)+2*t)/tiny(132)**2<tiny(235)
assert tiny(159)+tiny(235)+t<tiny(130)
print('projection through unbounded interval, contact probabilities and Clifford corrections checked')

# Fourteen cap extension. Incidence is checked on every deleted opposite pair.
def cos(u,v):
    return Q(sum(x*y for x,y in zip(u,v)),5)
omitted=0
for a,b in combinations(D,2):
    if cos(a,b)!=Q(-3,5):continue
    omitted+=1
    J=[v for v in D if v!=a and v!=b]
    assert sum(cos(u,v)==Q(1,5) for u,v in combinations(J,2))==60
    for w in D:
        assert sum(cos(u,w)==Q(-3,5) for u in J) in [4,5]
assert omitted==40
assert 12*100+4+12<10**4
assert 2*8*8*16*Q(86,100)+2*64*48*Q(72,100)<10**4
assert 10**6*tiny(4810)<tiny(4800)/2
assert 40**16*10**(4810*16)<10**77100
assert 77100+4800+4-100000+1 < -18000
assert 2*16*tiny(9000)+4*tiny(2400)<tiny(2398)
assert 32*tiny(2396)+128*tiny(9000)+8*tiny(93980)+tiny(49998)<tiny(2390)
assert Q(16,100)+Q(1,5)*Q(1,25)+Q(4,10)*Q(3,5)*Q(1,5)+Q(1,25)==Q(256,1000)
assert Q(256,1000)/Q(64,100)==Q(2,5)
assert 120*Q(1,8)-8*14*Q(5,16)+20==0
assert 120*tiny(1180)+62*tiny(2370)+112*tiny(100000)<20*tiny(1170)
assert tiny(1170)+14*tiny(4700)<tiny(1024)
print('40 deleted opposite pairs, cap cover powers, overlap and uncovered probability checked')
