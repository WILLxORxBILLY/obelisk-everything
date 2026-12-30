"""Independent reader. Fractions, no SymPy. Identity by exact interpolation."""
from fractions import Fraction as Q
from pathlib import Path
import csv
if not __debug__:raise SystemExit('enable assertions')
def P(n,t):
    a,b=Q(1),t
    for j in range(2,n+1):
        a,b=b,((2*j+1)*t*b-(j-1)*a)/(j+2)
    return b
def H(t):
    # sixth power by plain polynomial multiplication in s^2
    r=[Q(1)]
    for _ in range(6):
        r=[a*t*t+b*(1-t*t) for a,b in zip(r+[0],[0]+r)]
    moment=Q(1)
    total=0
    for j,a in enumerate(r):
        total+=a*moment
        moment*=Q(2*j+1,2*j+4)
    return total
def costs(l):
    G=(47*(1-l)**2-7*(1+l)**2)/200
    v=(1+l)/(1+5*l)
    k=2/(1+v)**2
    b=(2*v-l)/3
    price=k*(v*v-2*v*l+Q(3,8))
    a=Q(2,5)-3*G/2
    j=Q(1,5)-G-3*l*l-2*l*G
    C=4*l+Q(1,2)
    q=Q(1,10)-(1+17*l)*G/16
    u=Q(5,14)-k*(l+b)**2/2
    return [3*b,price,1+Q(9,50)-Q(1,14)-k*(1+b),k*(v+l)-Q(1,2),
            u,u+1-2*k*(l+b),G,3*G+2*l-Q(2,5),a-Q(1,10),
            C/14-a/3,C*price-2*l,q-j/2,q+j/2]
def harmonic(i,l):
    v=(1+l)/(1+5*l)
    # solve the moment equations
    y=(Q(1,5)+l)/((1+v)*(l+v))
    x=(y*(l+v)-l)/(1-l)
    z=1-y-x
    assert x-v*y+l*z==x-v**3*y+l**3*z==0
    if i=='even':return x-y/2-z*H(l)
    if i=='odd':return (x-y*H(v)-41*z*l/20)/l
    if i=='tail':return x-y*H(v)-z*H(l)
    n=int(i)
    return (x+y*P(n,-v)+z*P(n,l))/(l**(n%2)*(1-5*l if n==7 else 1))
names='B H high low mixed mixed2 floor derivative E z h minus plus'.split()
expected=[(n,Q(),Q(9,20) if j<6 else Q(1,5)) for j,n in enumerate(names)]
expected+=[(str(i),Q(j,10),Q(j+1,10)) for i in range(4,12) for j in range(2)]
expected+=[('even',Q(),Q(1,50)),('odd',Q(),Q(1,50)),('tail',Q(1,50),Q(1,5))]
def read():
    for f in ['coefficients','harmonic']:
        for i,a,b,c,m,*values in csv.reader(Path(__file__).with_name(f+'.csv').open()):
            if f=='coefficients':
                assert c==str(int(i not in ('E','low')))
                a,b,c='0',a,b
            q=list(map(Q,values))
            assert min(q)>=0 and q[-1]>0 and (q[0]>0 or (c=='N' and i in ('E','low')))
            assert len(q)==int(m)+1<=33
            yield (i,Q(a),Q(b)),c,q
def unmap(coeff,l,a,b):
    return sum(q*(l-a)**i*(b-l)**(len(coeff)-1-i) for i,q in enumerate(coeff))/(b-a)**(len(coeff)-1)
r=list(read())
assert len(r)==2*len(expected)
for j,(name,a,b) in enumerate(expected):
    (k1,c1,num),(k2,c2,den)=r[2*j:2*j+2]
    assert k1==k2==(name,a,b) and c1+c2=='ND'
    # rational numerator & denominator degrees <= 40 before comparison,
    # <= 72 after crossing with any ledger entry. 81 exact points suffice.
    for i in range(1,82):
        t=a+i*(b-a)/82
        f=costs(t)[j] if j<len(names) else harmonic(name,t)
        assert f*unmap(den,t,a,b)==unmap(num,t,a,b)
assert 4 < Q(41,20)**2*(1-Q(1,50)**2)**3
print('PASS 32 sign tests, 2592 exact interpolation equalities, including degree 7 endpoint')
print('PASS independent zonal recurrence and derivative tail')
