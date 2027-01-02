"""Independent integer/rational controls for plots and extrema."""
from fractions import Fraction as F
from pathlib import Path
import json
import sympy as s
assert __debug__
d=json.loads(Path('data.json').read_text())
for graph,counts in [('W',[4,1,5]),('D',[6,2,6,2])]:
    g=d[graph]
    assert [len(r) for r in g['layers']]==counts
    seen=set()
    for layer in g['layers']:
        assert not seen.intersection(layer)
        seen.update(layer)
    assert seen==set(g['labels'])
    assert len(g['edges'])=={'W':40,'D':80}[graph]
    for i,a in enumerate(g['labels']):
        for j,b in enumerate(g['labels']):
            dot=sum(x*y for x,y in zip(g['coords'][i],g['coords'][j]))
            assert (dot==(graph=='D'))==([min(a,b),max(a,b)] in g['edges'])
for i,entry in enumerate(d['loss'],2):
    p,target,cap,gap,rounded=map(F,entry)
    assert p==F(1,10**i)
    assert target==F(37,125)*p and cap==p*p/10
    assert gap/p==F(37,250)-F(101,20)*p
    assert rounded<=10**5*gap/p<rounded+1
for entry in d['domains']:
    s_,q,spread,c=map(F,entry)
    assert q*(s_-1)**2==spread
    assert 100*c==51-172*spread
for h,entry in enumerate(d['hinge'],1):
    a,b=map(F,entry);z=F(h,1000)
    assert a==F(999,2000)*z+F(17,25)*F(999,1000)**2*z*z
    assert b==F(21,50)*z*z and 0<b<a
for j,k in enumerate(d['weighted'],35):
    def ok(z):
        # sqrt(0.00021)+sqrt(0.00012) <= z sqrt(j/1000)
        v=z*z*F(j,1000)-F(33,100000)
        return v>=0 and v*v>=4*F(21,100000)*F(12,100000)
    assert ok(F(k,100000)) and not ok(F(k-1,100000))
assert d['weighted'][0]==13602
for j,row in enumerate(d['sections'],25):
    p,n,offset,gain=map(F,row)
    assert p==F(1,10**j) and n*10**7==p and 100*offset==23*p*p
    assert gain==(p*p/100 if p<=F(1,10**40) else 0)
I=s.eye(2);B=s.diag(1,-1);A=s.Matrix([[0,1],[1,0]])
P=[]
for i,(x,y) in enumerate(d['ring']):
    R=(I+s.Rational(x)*B+s.Rational(y)*A)/2
    assert R*R==R and R.trace()==1
    U=s.kronecker_product(2*R-I,I)
    Z=(-1)**i*s.kronecker_product(R,B)
    assert U*Z==Z and Z.trace()==0
    P.append((U,Z))
K=s.Matrix(8,8,lambda i,j: (P[i][1]*P[j][1]).trace()/2)
H=s.Matrix(8,8,lambda i,j: (1+(P[i][0]*P[j][0]).trace()/4)/2)
for h,x in enumerate(d['gram']):
    assert sum(K)/64==s.Rational(x)
    K=K.multiply_elementwise(H)
assert s.Rational(d['gram'][16])==s.Rational(63337925285487,625000000000000)
print('PASS signed coordinates, anchor layers, 49 split controls, 51 radial mixtures')
print('PASS 1000 angular tests, 66 outward wedge ceilings, 41 spectral sections')
print('PASS 8 four-dimensional trace matrices and 17 exact Gram means')
for i,row in enumerate(d['inactive'],1):
    a,v,w=map(F,row)
    assert -F(1,10**12)<a<0
    assert v==F(57,125)-F(31*i,10000) and w==max(0,v)
    assert (w>0)==(155*i<22800)
print('PASS 200 inactive hinges including both clipping sectors')
