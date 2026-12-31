"""Independent rational checks of all ordered triples. No generator imports."""
from fractions import Fraction as F
import csv,itertools
if not __debug__:raise RuntimeError('require checks')
def poly(row,t):
    assert len(row)<=16
    return sum(c*t**i for i,c in enumerate(row))
laws={(name,j):[list(map(int,part.split())) for part in (n,d)] for name,j,n,d in list(csv.reader(open('laws.csv')))[1:]}
assert len(laws)==12
proof={(name,j):list(map(int,row)) for name,j,*row in csv.reader(open('proof.csv'))}
assert len(proof)==28 and all(min(r)>=0 and max(r)>0 for r in proof.values())
for i in range(1,102):
    T=F(i)
    l=T/(5+5*T)
    n=-(1+l)/(1+5*l)
    angles=(1,n,l)
    def lag(a,b,c):return (F(1,5)+b*c)/((a-b)*(a-c))
    x,y,z=(lag(*p) for p in [angles,(n,1,l),(l,n,1)])
    def val(name):return poly(proof[name,'n'],T)/poly(proof[name,'d'],T)
    assert x+y*n**4+z*l**4-F(3,35)==val('quartic')
    u=1-l; w=l-n
    slope=-u*u/(3*w*w)
    assert val('slopequadratic')==(u*u+slope*(w*w-2*u*w))/(w*w)
    assert val('slopesix')==u+(n-l)*slope
    for name in ['quadratic','six']:
        law=[]
        for j,tri in zip('pqrthg',[(1,1,1),(1,n,n),(1,l,l),(n,n,l),(n,l,l),(l,l,l)]):
            P,D=laws[name,j]
            value=poly(P,l)/poly(D,l)
            assert value==(0 if name=='quadratic' and j=='t' else val(name+j))
            law.extend((*a,value) for a in set(itertools.permutations(tri)))
        E=lambda f:sum(prob*f(a,b,c) for a,b,c,prob in law)
        for e in range(4):assert E(lambda a,b,c:a**e)==[1,0,F(1,5),0][e]
        assert E(lambda a,b,c:a*b)==0 and E(lambda a,b,c:a*b*c)==F(1,25)
        if name=='six':assert E(lambda a,b,c:a*a*b)==0
        assert E(lambda a,b,c:a*a*b*c)!=0 or E(lambda a,b,c:a*a*b)!=0
        for a,b,c,P in law:
            det=1+2*a*b*c-a*a-b*b-c*c
            assert det>=0 or P==0 or (name=='six' and 25*l*l+8*l<1 and sorted((a,b,c))==[n,n,l])
print('PASS 101 rational substitutions, two triple extensions, all ordered Gram patterns.')
a=F(9,4)
total=0
for m,p in [(1,F(19,240)),(-F(5,7),F(343,1560)),(F(1,9),F(729,1040))]:
    H=1+a*m; R=max(abs(H),a-1)
    total+=p*(F(43,50)*(2*R**2-(a-1)**2)-F(18,25)*R**2)
assert total==F(149,160)
d=F(11112,10**7)
assert d>(5+F(1,4500))/4500
u=(6+d)*d
assert total+F(19,240)*d*(F(1543,100)+d)+F(343,1560)*u*(F(35,100)+u)+F(729,1040)*d*(F(8056,1000)+d)<F(18789,20000)
print('PASS lifted split price with rounded-up coefficients and perturbation.')
