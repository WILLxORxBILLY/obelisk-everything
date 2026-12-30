"""Exact rational controls for Precision.md, using the report 19 eight-name witness."""
from fractions import Fraction as F
from math import lcm, prod, log2
from pathlib import Path
import json
if not __debug__:
    raise RuntimeError("assertions required")
root = Path(__file__).resolve().parent
data = json.loads((root / "../signed/atlas/source.json").read_text())["rows"][1]
m = list(map(F, data["m"]))
p, u = F(3,620), F(617,620)
assert 269*F(447,133424)+17*F(149,42160)+8*p == 1
d = F(6,7)+sum(m)/294
U = sum(1-x*x for x in m)/294
assert 64*U == 3*(d*d+U)**2 and d == F(data["d"]) and U == F(data["U"])
print("Original rational seven-sphere input", d, U, "8 exact nonzero biases")

def lcd(xs):
    return lcm(*(x.denominator for x in xs))

def grid(x,b):
    return F(round(x*2**b),2**b)

def row(k,b):
    # Rational fixture. A geometric family of positive decay pairs, separate from
    # the asymptotic optimizers. z=1023/1024 and the common grid is uniform in k.
    M = 1 << (16384*k-1).bit_length()
    z = F(1023,1024)
    weight = [z]
    minus = [F(0)]
    A = [F(0)]
    R = [[F(0)]*(k+1) for _ in range(k+1)]
    R[0][0] = u
    mean = F(0)
    for j in range(1,k+1,2):
        lam, mu = grid(u/2**j,b), grid(u/2**(j+1),b)
        eta = F(1,8)
        tau0 = eta*(1-lam)*(lam-mu)/(1-mu-eta*(1-lam))
        t = grid(tau0/(1-mu),b-int(log2(M)))
        tau = (1-mu)*t
        c = grid(F(1,1024*8**j),b)
        x = (1-lam)*c
        X = F(1,4096) if j==1 else F(1,M)
        Y = F(1,8192) if j==1 else F(1,M)
        assert x < X and (u-mu)*Y > X*tau
        assert 0 < mu < lam < u and 0 < tau < 1-lam
        R[j][j],R[j][j+1],R[j+1][j+1] = lam,tau,mu
        weight.extend([X,Y])
        minus.extend([x,F(0)])
        A.extend([c*(lam+t),0])
    weight[2] += 1-sum(weight)
    assert weight[2] > 0 and lcd(weight) <= M and len(weight)==k+1
    for i in range(1,k+1):
        R[0][i] = (u*weight[i]-sum(weight[j]*R[j][i] for j in range(1,k+1)))/z
    for i in range(k+1):
        assert sum(weight[j]*R[j][i] for j in range(k+1)) == u*weight[i]
    exitp = [1-sum(row) for row in R]
    assert all(x>0 for x in exitp) and all(x>=0 for row in R for x in row)
    # Test the first-moment cancellation by solving for mean remaining misses.
    e = [F(0)]*(k+1)
    for i in range(k,-1,-1):
        e[i]=(sum(R[i])+sum(R[i][j]*e[j] for j in range(i+1,k+1)))/(1-R[i][i])
    assert sum(a*b for a,b in zip(minus,e)) == sum(A)
    assert sum(a*b for a,b in zip(weight,e)) == u/p
    assert 1-sum(weight[1:])==z and sum(minus)<1
    one = list(weight)
    y = list(minus)
    for n in range(18):
        assert sum(a*b for a,b in zip(one,exitp))==p*u**n
        exact=F(0)
        for j in range(1,k,2):
            lam,mu,tau = R[j][j],R[j+1][j+1],R[j][j+1]
            exact+=minus[j]*((1-lam)*lam**n+tau*((1-mu)*(lam**n-mu**n)/(lam-mu)-lam**n))
        assert sum(a*b for a,b in zip(y,exitp))==exact
        one,y = [[sum(V[j]*R[j][i] for j in range(k+1)) for i in range(k+1)] for V in (one,y)]
    # A rounded transfer in the hub breaks the independent name process.
    assert p != sum(a*b for a,b in zip(weight,exitp))-z*F(1,2**b)
    denom=lcd([*weight,*minus,*exitp,*[x for r in R for x in r]])
    assert (1023*620*2**(2*b)) % denom == 0
    return sum(minus),sum(A),denom,weight

def packet(k,b):
    L, split = 900, 145
    mass,late,D,alpha=row(k,b)
    def interval(l,r):
        # E[1_{l<=T<r}], E[T 1_{l<=T<r}]
        def tail(x):return u**(x-1)*(x+u/p)
        return u**(l-1)-u**(r-1),tail(l)-tail(r)
    f,g=interval(3,split)
    h,j=interval(split,L)
    rows=[]
    for bias in m:
        assert bias<0
        # Work with the negative of the original sign. Fit two early plateaux
        # with q1,q2 initially 1/2, then quantize and repair only q1,q2.
        a=F(1,2)-u**(L-1)*mass
        z=(1-abs(bias))/(2*p)-u**(L-1)*(L*mass+late)
        c=a-(p+p*u)/2
        v=z-(p+2*p*u)/2
        s,t=grid((c*j-v*h)/(f*j-g*h),b),grid((v*f-c*g)/(f*j-g*h),b)
        aa,zz=a-f*s-h*t,z-g*s-j*t
        q,r=(2*aa-zz)/p,(zz-aa)/(p*u)
        assert all(0<x<1 for x in [s,t,q,r])
        assert p*q+p*u*r+f*s+h*t+u**(L-1)*mass==F(1,2)
        assert 2*p*(p*q+2*p*u*r+g*s+j*t+u**(L-1)*(L*mass+late))-1 == bias
        assert q!=F(1,2) or r!=F(1,2)
        rows.extend([q,r,s,t])
    # One sufficient common alphabet (base times at most two b-bit factors).
    base=lcm(133424,42160,620)*512*lcm(447,149,3,617,133424-447,42160-149,620-3)
    alphabet=base*620**L*lcm(D,lcd(rows))
    copies=295*lcd([u**(L-1)*a for a in alpha]+[u**(L-2)])
    assert (295*620**(L-1)*lcd(alpha))%copies==0
    assert (base*620**L*620**(L+3)*10519*9*617*1023*2**(2*b))%alphabet==0
    return dict(K=k,b=b,tail_slot_bits=(D-1).bit_length(),tail_copy_count=lcd(alpha),
                example_port_bits=(alphabet-1).bit_length(),example_copy_bits=(copies-1).bit_length(),
                first_corrected=[round(float(x),9) for x in rows[:4]])

examples=[packet(k,b) for k in [2,4,8,16] for b in [64,96,128]]
print("12 positive rational machines, 8 exact held means each, K=2,4,8,16, b=64,96,128")
print("18 joint hit checks per machine. Uncorrected prefix and perturbed hub fail.")
print("At K=16 b=128, tail alphabet bits and tail copies",examples[-1]["tail_slot_bits"],examples[-1]["tail_copy_count"])

def ilog(n,p):
    k=0
    while n>=p:
        n//=p
        k+=1
    return k

def valuation(n,p):
    a=0
    while n%p==0:
        n//=p
        a+=1
    return a

def test_odds(v,r,n):
    denoms=[(1/(1+v*r**j)).denominator for j in range(n)]
    assert all(d*d<x*y for x,d,y in zip(denoms,denoms[1:],denoms[2:]))
    for prime in (2,3,5,7,11,13):
        values={valuation(d,prime) for d in denoms}
        assert len(values)<=3+ilog(n,prime)
for v in (F(7,9),F(1),F(2**48-1),F(174,125)):
    for r in (F(15,17),F(1,2),F(5,3),F(1,1+2**32)):
        test_odds(v,r,100)
print("16 exact geometric odds strings of length 100, denominator convexity and six valuation counts each")
def limit(s):
    n=16
    while n<=2*(3+ilog(n,2))**s:
        n*=2
    return n
limits=[dict(primes=s,N=limit(s)) for s in range(1,9)]
# A concrete arithmetic incompatibility missed at shorter lengths.
q=[1/(1+F(1,2)**i) for i in range(4)]
assert all(30**2%x.denominator==0 for x in q)
assert (1/(1+F(1,2)**4)).denominator==17
print("Common prime support {2,3,5} can match four consecutive logistic values but fails next on the 1/2 control")
# A rational determinant obstruction despite no fixed prime budget.
def det(A):
    b=[r[:] for r in A]
    p=F(1)
    for i in range(len(b)):
        assert b[i][i]
        p*=b[i][i]
        for j in range(i+1,len(b)):
            f=b[j][i]/b[i][i]
            for k in range(i,len(b)):b[j][k]-=f*b[i][k]
    return p
ds=[]
for n in range(2,10):
    x, v, a = F(1,2), F(3,5), F(1,3)
    B=[[a*(1-a)**(i+j)/(1+v*x**(i+j)) for i in range(n)] for j in range(n)]
    d0=abs(det(B))
    y=a**n*(1-a)**(n*(n-1))*v**(n*(n-1)//2)*x**(n*(n-1)*(n-2)//3)
    y*=prod((1-x**j)**(2*(n-j)) for j in range(1,n))
    y/=prod(1+v*x**(i+j) for i in range(n) for j in range(n))
    assert y==d0
    ds.append(dict(order=n,log2_determinant=round(log2(d0),9)))
print("Exact Hankel determinant product through order nine")

def proxy(L,b=48):
    # Decimal exp only proposes integer odds. Every inequality certifying the
    # eventual excess uses those integers and exact outward rational bounds.
    from decimal import Decimal, localcontext
    weights=json.loads((root/"../signed/atlas/information.json").read_text())["witness"]
    c=1<<64
    X=1<<120
    whole=1<<b
    mass,late,tailD,alpha=row(2,b)
    tail=u**(L-1)
    end=tail*(L+2+u/p)
    common=620**(L-1)*whole**2*2*3*10519
    names=lcm(133424,42160,620)
    port=names*(names-int(names*p))*512*tailD*common
    copies=295*620**(L-1)*lcd(alpha)
    def ceil(a,b):return (a+b-1)//b
    def test(w,bias):
        with localcontext() as ctx:
            ctx.prec=40
            a,s=-Decimal(str(w['intercept'])),-Decimal(str(w['slope']))
            r=round(c*(-6*s/620).exp())
            v=round(c*(-2*a+1234*s/620).exp())
        assert c//2<=r<c and c//2<=v<=2*c
        lo=hi=v*(X//c)
        var=X*X
        ys=[]
        early=[]
        for t in range(1,L):
            lower=lo*X//(X+lo)
            upper=ceil(hi*X,X+hi)
            var=min(var,lower*(X-lower),upper*(X-upper))
            if t<3:
                early.append((lower,upper))
            else:
                f=(lower*whole+X//2)//X
                assert 0<f<whole and max(abs(f*X-lower*whole),abs(f*X-upper*whole)) <= X
                ys.append(f)
            lo=lo*r//c
            hi=ceil(hi*r,c)
        assert var>0
        # Horner accumulation, over the same L-1 denominator as the tail.
        S=T=0
        power=1
        for t,f in reversed(list(enumerate(ys,3))):
            e=3*f*power
            S=617*S+e
            T=617*T+t*e
            power*=620
        den=power*620**2*whole
        A=F(1,2)-F(617**2*S,den)-tail*mass
        Z=(1-abs(bias))/(2*p)-F(617**2*T,den)-tail*(L*mass+late)
        q1,q2=(2*A-Z)/p,(Z-A)/(p*u)
        assert 0<q1<1 and 0<q2<1
        assert common%A.denominator==common%Z.denominator==0
        assert p*q1+p*u*q2==A and p*q1+2*p*u*q2==Z
        bound=F(2*X*X,var*whole**2)
        for q,w,(lo,hi) in zip([q1,q2],[p,p*u],early):
            f=q.numerator*X//q.denominator
            err=max(abs(f-hi),abs(f+1-lo))
            bound+=w*F(2*err**2,min(lo*(X-lo),hi*(X-hi)))
        return bound+end
    bound=max(test(w,bias) for w,bias in zip(weights,m))
    bits=0
    while bound*(1<<(bits+1))<=1:bits+=1
    assert bound<=F(1,2**bits)
    return dict(L=L,b=b,K=2,phase_count=295-8+8*(L+2),gap_at_most_power=-bits,
                sufficient_slot_bits=(port-1).bit_length(),sufficient_private_copy_bits=(copies-1).bit_length())
actual=[proxy(n) for n in (4096,6144,8192)]
print("Certified upper bounds on each of eight excesses, in bits",actual)
out=dict(source=dict(m=list(map(str,m)),p=str(p),d=str(d),U=str(U),names=294,words=4382),
         note="Finite test of rational forward realization with two fitted early plateaux. No optimality claim for these fixture sizes.",
         controls=examples,prime_bound=limits,determinants=ds,proxy=actual)
(root/'precision.json').write_text(json.dumps(out,indent=2)+'\n')
print("PASS")
