"""Check disks on the original quartics with a determinant expansion by permutations."""
import csv,ast,re,itertools as it
from math import comb
from fractions import Fraction as Q
from mpmath import iv
if not __debug__:raise RuntimeError
iv.dps=210
z=iv.mpf;I=iv.mpc
root=iv.sqrt(2)
def basis(k):
    def entry(a,b):
        j=k//2
        if j==2:return (-1)**a.bit_count() if a==b else 0
        m=2>>j
        if a!=b^m:return 0
        return (-1 if j and b&2 else 1)*(I(0,(-1 if b&m else 1))if k%2 else 1)
    return iv.matrix([[entry(a,b)for b in range(4)]for a in range(4)])
def shape(s):
    g=[basis(k)*(1 if v=='+' else -1)for k,v in enumerate(s)]
    return iv.eye(4)+sum(g,iv.zeros(4))*root/2+(g[0]-g[1])*(g[2]-g[3])*I(0,1)/200
def quartic(Z):
    c=[I(0) for _ in range(5)]
    for p in it.permutations(range(4)):
        b=[I((-1)**sum(x>y for x,y in it.combinations(p,2)))]
        for i,j in enumerate(p):
            b.append(I(0))
            for l in range(i+1,-1,-1):
                b[l]=-b[l]*Z[i,j]+(b[l-1]if i==j and l else I(0))
        c=[v+w for v,w in zip(c,b)]
    return c
def read(s):
    a=Q(s);return z(a.numerator)/a.denominator
D=z('1e-38')
X=shape('+++++')
sums=[z(0)for _ in range(5)]
rows=list(csv.reader(open('example.csv')))[1:]
assert sorted(r[0]for r in rows)==sorted(''.join(t) for t in it.product('+-',repeat=5)if t.count('-')%2==0)
for signs,poly,data,*expected in rows:
    Z=X*shape(signs)
    c=quartic(Z)
    for value,(v,w) in zip(reversed(c),re.findall(r'\(([-0-9/]+), ([-0-9/]+)\)',poly),strict=True):
        assert abs(value-(read(v)+root*read(w)))<z('1e-190')
    mod=[];seen=[]
    for a,b,m in ast.literal_eval(data):
        r=I(a,b)/10**43
        assert 1<=m<=4 and all(abs(r-y)>2*D for y in seen)
        seen.append(r)
        costs=[abs(sum(c[k]*comb(k,j)*r**(k-j) for k in range(j,5)))*D**j for j in range(5)]
        assert costs[m]>sum(v for j,v in enumerate(costs)if j!=m)
        mod.extend([abs(r)+z(['-1e-38','1e-38'])]*m)
    assert len(mod)==4
    s=sum(mod)/4;q=sum(v*v for v in mod)/4
    g=z('2.24930001')
    h=(sum((Z*Z)[j,j].real for j in range(4))/4-g)/2
    R=iv.sqrt(z('2.5'))
    t=(1+R-z('.01'))*(R-1-z('.01'))/((1+R+z('.01'))*(R-1+z('.01')))
    w=4*(1-t)/(iv.sqrt((9-t)*(1-t))+z('4.44')*t-z('.44'))
    price=z('.86')*q-z('.72')*s*s
    vals=[(q-s*s)/64,s*s/16,price,z('.14')*g+(h+abs(h))/(2+z('.72')*w),price if signs=='+++++' else z('.14')*g]
    for k,(v,b) in enumerate(zip(vals,expected,strict=True)):
        assert int(b)<v*10**28<int(b)+3
        sums[k]+=v/16
for v,row in zip(sums,open('example.log').readlines()[:5],strict=True):
    b=int(row.split()[-1])
    assert b<v*10**28<b+3
print('Original quartics verified by permutation determinants. All disks, multiplicities, 80 prices and 5 totals enclosed.')
