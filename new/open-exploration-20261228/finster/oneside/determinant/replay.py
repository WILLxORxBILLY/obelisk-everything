"""Direct Clifford products and the rank-one determinant formula."""
import csv
from fractions import Fraction as Q
import sympy as S
if not __debug__: raise SystemExit(2)
X=S.Matrix([[0,1],[1,0]])
Y=S.Matrix([[0,-S.I],[S.I,0]])
Z=S.diag(1,-1)
E=S.eye(2)
J=S.eye(4)
G=[S.kronecker_product(U,V) for U,V in [(X,E),(Y,E),(Z,X),(Z,Y),(Z,Z)]]
beta=Q(7,50)
def word(i,a):
    return S.sqrt(a)*G[i%5]*(-1)**(i//5)
def cube(i):
    s=[(-1)**(i>>j&1) for j in range(4)]+[(-1)**i.bit_count()]
    return sum((g*x for g,x in zip(G,s)),S.zeros(4))*S.sqrt(2)/2
def entry(X,Y,t):
    M=(X*Y).expand()
    w=Q(M.trace()/4)
    p=(M*M-2*w*M).expand()
    f=-Q(p[0,0])
    assert p==-f*J and f>0
    if w*w<f:
        price=beta*f
    else:
        price=(1-beta)*(2*w*w-f)-(1-2*beta)*w*w
    return price-t, w*w==f and M!=w*J
with open('replacement.csv') as fp:
    data=list(csv.DictReader(fp))
assert len(data)==52
for m,(name,a,t) in enumerate([('W',2,Q(19,20)),('D',Q(5,2),Q(19,20)),('loose',Q(100,49),Q(1)),('face',Q(100,49),Q(400,441)+beta*Q(51,49)**2)]):
    base=[cube(i) for i in range(16)] if name=='D' else [word(i,a) for i in range(10)]
    B=[J+q for q in base]
    n=len(B)
    assert all((q*q).expand()==a*J and q.trace()==0 and q.is_hermitian for q in base)
    h=entry(B[0],B[0],t)[0]
    c=-entry(B[0],B[1],t)[0]/h
    assert all(entry(B[i],B[j],t)[0]==-c*h for i in range(n) for j in range(i))
    defective=sum(entry(B[0],b,t)[1] for b in B[1:])
    assert defective==[8,10,0,0][m]
    den=1+c; low=(n-1)*c-1; cut=c-low
    r=c/(den*low)
    d=r-1/den
    f=Q(a-1)
    slope=(1+d)*(4*a+2*a*beta*f)/h + (n-1)*r*(2*a*beta*f)/h
    # Vary the common squared radius by the factor 1-t, taking the right derivative.
    # Here c below is the negative off-diagonal magnitude in the normalized table.
    stress=0
    for b in B[1:]:
        t0=Q((B[0]*b).expand().trace()/4)
        extra=max(0,2*f*a-2*t0*(t0-1)) if t0*t0==f*f else 0
        stress+=r*(extra-2*beta*f*a-c*a*(4+2*beta*f))/h
    assert (stress>0)==(name in ('W','D'))
    print(name,'direct common-motion derivative per site divided by z',stress)
    for step in range(13):
        row=data[13*m+step]
        u=Q(step,1000)
        M=J+(1-u)*base[0]
        h2=entry(M,M,t)[0]
        v=[entry(M,b,t)[0] for b in B[1:]]
        value=r**2*sum(v)**2/((1+d)**2*h*h2)
        det=((cut*sum(x*x for x in v)+c*sum(v)**2)/(h*h2)-den*cut)/(den**2*low)
        rem=(cut/(den**2*low))*(sum(x*x for x in v)-sum(v)**2/(n-1))/(h*h2)
        assert row['menu']==name
        assert list(map(Q,list(row.values())[1:]))==[a,t,u,d,value,det,rem,slope]
    print(name,'defective partners',defective,'all exact data recovered')
print('52 measured rows verified via Clifford products and contrast variance.')
