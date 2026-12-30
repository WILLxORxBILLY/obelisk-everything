"""Exact rank controls and rounded conditional-information curves. No fitted source is used in a proof."""
from pathlib import Path
import numpy as np
from math import log,log2
from fractions import Fraction as F
import json,os
os.chdir(Path(__file__).resolve().parent)
if not __debug__:raise RuntimeError("assertions required")
s=json.loads(Path("atlas/source.json").read_text())
p0=F(s["paths"]["p"])
p=float(p0)
assert p0==F(3,620)

def determinant(mat):
    # Gaussian elimination over fractions
    ans=F(1)
    for j in range(len(mat)):
        w=mat[j][j]
        if not w:return F(0)
        ans*=w
        for i in range(j+1,len(mat)):
            a=mat[i][j]/w
            mat[i]=[x-y*a for x,y in zip(mat[i],mat[j])]
    return ans

for c,r in [(F(c),F(a,b)) for c,a,b in [(1,1,2),(2,7,8),(4,6,5),(5,4,3),(1,1,1)]]:  # Rational logistic odds. A constant sequence is the negative control.
    for d in range(2,10):
        seq=[p0*(1-p0)**t/(1+c*r**(t+1)) for t in range(2*d)]
        det=determinant([seq[i:i+d] for i in range(d)])
        assert (det==0)==(r==1)
print('Exact rational weighted Hankel determinants, orders 2..9, 4 nonzero slopes and one zero slope')

# Exact correction for replacing a tail by its mean. Test on rational conditional means.
for n in (1,3,9):
    a=1-p0
    x=[F((-1)**j,3) for j in range(n+3)]
    z=[p0*(j+1)-1 for j in range(n+3)]
    w=[p0*a**j for j in range(n+3)]
    m=sum(t*b*f for t,b,f in zip(w,x,z))
    g=sum(t*b for t,b in zip(w,x))
    u=sum(w[n:]); y=sum(t*b for t,b in zip(w[n:],x[n:]))/u
    v=x[:n]+[y]*3
    # Preserve two totals by splitting first two positions once more.
    e=m-sum(t*b*f for t,b,f in zip(w,v,z))
    v[0]-=e/(p0*w[0])
    v[1]+=e/(p0*w[1])
    assert sum(t*b*f for t,b,f in zip(w,v,z))==m
    assert sum(t*b for t,b in zip(w,v))==g
print('Two-point moment correction, exact linear identities on 3 finite weighted fixtures')

def solve(m,L):
    # Keep T=1..L and a single tail atom, with exact conditional score pL there.
    j=np.arange(L,dtype=float)
    w=np.r_[p*(1-p)**j,(1-p)**L]
    z=np.r_[p*(j+1)-1,p*L]
    assert abs(w.sum()-1)<2e-14 and abs((w*z).sum())<2e-14
    a,b=0.,m/(1-p)
    for _ in range(30):
        y=np.tanh(a+b*z)
        g=(w*y).sum()
        h=(w*y*z).sum()-m
        if abs(g)+abs(h)<1e-14:break
        v=w*(1-y*y)
        A,B,C=v.sum(),(v*z).sum(),(v*z*z).sum()
        a,b=a-(C*g-B*h)/(A*C-B*B),b-(A*h-B*g)/(A*C-B*B)
    assert abs(g)+abs(h)<1e-13
    e=a+b*z
    I=(m*b-(w*(np.logaddexp(e,-e)-log(2))).sum())/log(2)
    assert I+1e-13>=m*m/(2*(1-p)*log(2))
    return dict(m=m,L=L,intercept=a,slope=b,bits=I)
levels=[144,288,576,1152,2304,8192]
curves=[]
for x in range(52):
    m=x/200
    vals=[solve(m,L) for L in levels]
    assert all(x['bits']+1e-13>=y['bits'] for x,y in zip(vals,vals[1:]))
    # Exact formula for the dual error bound in real arithmetic.
    w=vals[-1]
    assert 2*abs(w['slope'])*(1-p)**8192/log(2)<1e-16
    curves.append(vals)
rows=[solve(float(F(x)),8192) for x in s['rows'][1]['m']]
print('Rounded bit costs on report 18 witness',*[round(o['bits'],10) for o in rows])
print('Rounded m=1/5 costs',*[round(o['bits'],10) for o in curves[40]])
print('Tail L=8192 mass below 10^-17:', (1-p0)**8192<F(1,10**17))
assert (1-p0)**8192<F(1,10**17)
data={'curves':curves,'witness':rows,'levels':levels,'p':str(p0)}
# Avoid storing irrelevant low digits of numeric illustrations.
def rounded(x):
    if isinstance(x,float):return round(x,12)
    if isinstance(x,dict):return {k:rounded(v) for k,v in x.items()}
    if isinstance(x,list):return list(map(rounded,x))
    return x
Path('atlas/information.json').write_text(json.dumps(rounded(data),indent=1)+'\n')
print('PASS')
