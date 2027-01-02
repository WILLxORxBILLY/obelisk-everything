"""Deterministic figure data. Dyadic arithmetic for the four-phase sign tests."""
from fractions import Fraction as F
from itertools import permutations
from pathlib import Path
from collections import Counter
import json,csv,hashlib
assert __debug__
class I:
 def __init__(self,x,y=None):self.x,self.y=F(x), F(x if y is None else y)
 def __add__(self,b):
    if not isinstance(b,I):b=I(b)
    return I(self.x+b.x,self.y+b.y)
 __radd__=__add__
 def __neg__(self):return I(-self.y,-self.x)
 def __sub__(self,b):return self+(-b)
 def __mul__(self,b):
    if not isinstance(b,I):b=I(b)
    a=[x*y for x in [self.x,self.y] for y in [b.x,b.y]]
    return I(min(a),max(a))
 __rmul__=__mul__
 def inv(self):
    assert self.x>0
    return I(1/self.y,1/self.x)
 def mid(self):return float((self.x+self.y)/2)
def K(h):
    if h==0: return I(F(9,4)-F(47,800))
    a,b,c,d=9,-54-14*h,81+26*h,-36
    assert 18*a*b*c*d-4*b**3*d+b*b*c*c-4*a*c**3-27*a*a*d*d<0
    u,v=h.numerator,h.denominator
    unit=2**144
    def sg(j):
        X=j*j
        return 9*(X-4*unit**2)*(X-unit**2)**2*v-(14*X-26*unit**2)*X*u*unit**2
    l,r=unit,unit*2
    assert sg(l)<0<sg(r)
    while l+1<r:
        m=(l+r)//2
        if sg(m)<0:l=m
        else:r=m
    y=I(F(l,unit),F(r,unit));x=y*y
    R=x+4*y.inv()
    return F(43,200)*(x*x+8*x.inv())-F(9,200)*R*R-F(47,800)
def det(M):
    ans=I(0)
    for p in permutations(range(len(M))):
        prod=I((-1)**sum(i>j and a<b for i,a in enumerate(p) for j,b in enumerate(p)))
        for j,a in enumerate(p):prod=prod*M[j][a]
        ans+=prod
    return ans
ph=[]
for k in range(1,81):
    w=F(10**6-k*k,10**6+k*k)
    row=[K(2*(q-1)) for q in [1,w,2*w*w-1,4*w**3-3*w]]
    P=[[row[abs(i-j)] for j in range(4)] for i in range(4)]
    minor=[det([r[:j] for r in P[:j]]) for j in range(1,4)]
    def q(a,b):return sum(P[i][j]*(x*y) for i,x in enumerate(a) for j,y in enumerate(b) if x*y)
    a,b=[-1,1,0,0],[-1,3,-3,1]
    odd=q(a,a)*q(b,b)-q(a,b)*q(b,a)
    assert min(v.x for v in minor)>0 and odd.y<0
    if k==10:assert -F(44,10**13)<odd.x<=odd.y<-F(41,10**13)
    ph.append([*[a.mid() for a in minor],odd.mid()])
V=[i for i in range(32) if not i.bit_count()%2]
frames={k:[str(F(n-i,i*(n-1))) for i in range(1,n+1)] for k,n in [('W',10),('D',16)]}
trials=list(csv.DictReader(Path('../translate/trials.csv').read_text().splitlines()))
assert [row['compact_coefficient'] for row in trials]==['374/75','922/1125','32432/91875']
data=Path('../active/tree.bin').read_bytes()
assert hashlib.sha256(data).hexdigest()=='998325e53ef934e8407b7b5f455609df3a87b2346efdad55466b5f8e0cb62b8a'
it=iter(data)
counts=Counter()
# Slice S=.98 and a=2.5 by following first/last children where split.
rectangles=[]
def walk(a,b,show):
    tag=next(it)
    if tag<=6:
        assert 1<=tag<=6
        counts[tag]+=1
        j=int.from_bytes(bytes(next(it) for _ in range(3)),'big') if tag==6 else 0
        if show:rectangles.append([a[0],a[2],b[0],b[2],tag,j])
    else:
        k=tag-7
        assert 0<=k<4 and a[k]+1<b[k]
        aa=a[:];bb=b[:]
        aa[k]=bb[k]=(a[k]+b[k])//2
        walk(a,bb,show and k!=3)
        walk(aa,b,show and k!=1)
walk([0,980000,0,2000000],[16000000,16000000,7000000,2500000],True)
assert next(it,None) is None and sum(counts.values())==87056
assert sum((c-a)*(d-b) for a,b,c,d,*_ in rectangles)==16*7*10**12
# Independent display controls from the closed contact branches.
# These Decimal numerical checks validate the graphic, not the optimization proof.
from decimal import Decimal as D,getcontext
getcontext().prec=65
upper=[]
for j in (0,1,2):
    n=[10,10,16][j]
    a=D(5)/2 if j==2 else D(2)
    q=a-1
    U=[-D(2).sqrt(),D(2).sqrt()]+[D(0)]*8 if j==0 else ([(-1)**(i+1)*(D(2)/5).sqrt() for i in range(n)] if j==1 else [D(1-2*(u&1))/D(2).sqrt() for u in V])
    series=[]
    for k in range(1,141):
        s=D(k)/1000
        p=[D(1)/n-(D('.56')*q+D(16)/n)*q.sqrt()*x*s/(8*a) for x in U]
        g=[((q*(1+s*s)).sqrt()+x*s)**2 for x in U]
        mark=[i for i,x in enumerate(U) if (x>0 if j==2 else x<0)]
        h=abs((1+g[mark[0]]).sqrt()-a.sqrt())
        mass=sum((2+g[i])*p[i] for i in mark)
        L=D('.14')*sum(x*y for x,y in zip(p,g))**2+4*sum(x*x*(y+1) for x,y in zip(p,g))
        if j==0:L+=8*p[0]*p[1]*s*s
        assert L>D('.94') and min(p)>0 and abs(sum(p)-1)<D('1e-55')
        value=(L-D('.94'))/(mass*h)**2
        if j==0:assert value<(140+14*h*h)/(1+(D(2).sqrt()-h)**2)**2
        series.append([float(f'{L:.13f}'),float(f'{value:.10f}')])
    upper.append(series)
stair=list(csv.DictReader(Path('../response/stair.csv').read_text().splitlines()))
assert len(stair)==41
for row in stair:
    m,n=int(row['carrier']),int(row['n'])
    h=F(-1,m-1) if m!=20 else -F(19,581)
    assert F(row['e'])==(1+(n-1)*h)/n<F(row['q_min'])==F(1,n)
figures=dict(upper=upper,stair=stair,ph=ph,V=V,frames=frames,trials=trials,cells=rectangles,totals=list(counts[j] for j in range(1,7)))
payload=json.dumps(figures,separators=(',',':'))
Path('data.json').write_text(payload+'\n')
out=Path('template.html').read_text()
for k,x in [('/*DATA*/',payload),('BODYHERE',Path('body.js').read_text()),('TABSHERE',Path('tabs.js').read_text())]:
    out=out.replace(k,x)
Path('Population.html').write_text(out)
