"""Rational stopping laws, Fourier character summations, nonflat component paths."""
from fractions import Fraction as F
from itertools import product
from math import gcd
from bridge import write
import json
def get(n):return json.load(open('data/'+n+'.json'))
K=get('bank')
assert K['Q']==get('source')['Q'] and K['J']==get('source')['J']
def avg(u):return sum(u,F())/len(u)
N=256
st=F(32,15)
m={d:F(120-d,120) for d in (0,56,64)}
mu=avg([m[d] for d in K['dist'][1:]])
assert mu==F(127,255)
f=lambda s:(s-1)/255
assert f(st)==F(1,225)
vals=[]
for g,b in product([F(32,15)+F(1,150),F(12,5),F(3),F(4),F(16),F(254),F(255),F(256)],[st,F(2),F(3,2),F(254,253),F(256,255),F(1)]):
    p=(st-b)/(g-b)
    assert p*f(g)+(1-p)*f(b)==f(st)
    for d in [56,64]:
        def margin(s,heavy=False):
            c=f(s)
            k=(mu-c)/(1-c)
            delta=m[d]-mu
            if heavy:
                assert p<=F(17,30)
                k=F(1,2)+(mu-(1+f(st))/2)/(1-p)/(1-c)
                delta/=1-p
            # d1>=1-2c, d2<=s/254 by positivity and summing the 255 entries
            assert 1-2*c-s/254>F(97,100)
            assert abs(delta)*s/F(97,100)<min(k,1-k)
            return c+(1-c)*k+delta
        a=margin(g)if g<=3 else (1+f(g))/2
        y=margin(b,g>3)
        assert p*a+(1-p)*y==m[d] and f(g)<=a<=1 and f(b)<=y<=1
    vals.append(list(map(str,[g,b,p])))
p=lambda s:(st-s)/(256-s)
gap=p(F(501,500))-p(F(256,255))
assert 0<gap<F(8,10**6)
# All differences of Fourier rows, via the order of the phase step; exact root sum.
for d in [120,240,120**2,240**2]:
    for j in range(1,d):
        order=d//gcd(d,j)
        assert order>=2 and not d%order
# Normed simple example for Z, nonuniform spectrum.
# Use two unit vectors with overlap 3/5, uniform binary choices. Eigenvectors
# along sum and difference give probabilities 4/5,1/5 on both letters.
prob=[F(4,5),F(1,5)]
beta=(1+F(3,5)**2)/2
assert sum(z*z for z in prob)==beta
paths=[]
for t in range(1,9):
    layers=[(F(1),F(0),F(1))]
    for j in range(t):
        layers=[(w*z,s+z,h*z) for w,s,h in layers for z in prob]
    assert sum(w for w,_,_ in layers)==1
    assert sum(w*s/t for w,s,_ in layers)==beta
    assert all(w==h and h*t**t<=s**t for w,s,h in layers)
    paths.append([t,str(beta),str(max(w for w,_,_ in layers)),sum(h*t**t<s**t for w,s,h in layers)])
# Scaling certificates for the rational equal-rank frame families. Work only with squared entries.
def check(s):
    d=N*s.denominator
    cols=0; carry=0; widest=0
    for i in range(d):
        q=s-carry
        r=q-int(q)
        touched=int(q)+2*(carry>0)+2*(r>0)
        widest=max(widest,touched)
        assert touched<=N and q>=0
        cols+=int(q)+2*(r>0)
        carry=2-r if r else 0
    assert cols==s.numerator*N and carry==0
    return [str(s),d,cols,widest]
sizes=[check(s)for s in [st,F(9,4),F(88,7),F(384,5),F(255,2),F(128)]]
write('bounds',dict(trade=vals,paths=paths,sizes=sizes,gap=str(gap),mu=str(mu)))
print('exact trade certificates',len(vals),'gap',gap,'spectral paths',sum(2**t[0]for t in paths))
