"""Upper support lines by concavity on rational cells and Arb-directed endpoints."""
import math,json,sys
from pathlib import Path
from fractions import Fraction as Q
from flint import arb as R,ctx
ctx.prec=180
ln2=R(2).log()
def h(t):return -(t*t.log()+(1-t)*(1-t).log())/ln2
def binent(a,b):return (a+b)*h(a/(a+b))
def val(x):return R(x.numerator)/x.denominator
def tang(p,t):
    j=(binent(1-p,p*t)+binent(p,(1-p)*t))/2
    k=(p*(1+(1-p)/(t*p)).log()+(1-p)*(1+p/((1-p)*t)).log())/(2*ln2)
    return j-t*k,k
def witness(p,b):
    l,u=0,128
    for _ in range(58):
        t=(l+u)/2
        d=(p*math.log2(1+(1-p)/(t*p))+(1-p)*math.log2(1+p/((1-p)*t)))/2
        if d>b:l=t
        else:u=t
    return math.ceil(u*10**11)+10
# Cells are [left,right]. r=y/x remains unbounded. A single concave tangent
# at right controls every r and monotonicity controls every p in the cell.
def make():
    n=2**28
    low=n//65536
    a,b=Q(21,10),Q(43,1000)
    assert 1/Q(16)<a*b
    cells=[]
    while low<n//2:
        high=min(n//2,low+max(1,low//256))
        t=witness(high/n,float(b))
        cells.append([low,high,t])
        low=high
    return dict(n=n,alpha=str(a),beta=str(b),tScale=10**11,cells=cells)
path=Path('certificates/jordan.json')
if '--write' in sys.argv:path.write_text(json.dumps(make(),separators=(',',':'))+'\n')
d=json.loads(path.read_text())
assert d['alpha']=='21/10' and d['beta']=='43/1000'
n=d['n']
prev=n//65536
assert n==2**28
for l,u,t in d['cells']:
    assert l==prev and l<u<=n//2 and t>0
    j,k=tang(R(u)/n,R(t)/d['tScale'])
    assert k<val(Q(43,1000)) and j<val(Q(21,10))*h(R(l)/n),(l,u,t,j,k)
    prev=u
assert prev==n//2
data=json.loads(Path('../report-06/certificates/pairs.json').read_text())
floor=Q(data['cases']['edge']['gap'][0],data['scale'])
assert (floor-Q(43,1000))/Q(16,10)>Q(487,10000)
print(len(d['cells']),'Arb support-line cells, p <= 2^-16 analytically, every split > 0.0487')
