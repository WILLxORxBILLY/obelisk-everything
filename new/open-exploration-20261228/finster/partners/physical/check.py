"""Independent standard-library replay via tensor interpolation and direct roots."""
import csv
from fractions import Fraction as R
from math import isqrt, prod
from itertools import product, combinations
from pathlib import Path
def rows(name):
    with Path(__file__).with_name(name+'.csv').open() as f:
        return list(csv.reader(f))[1:]
nodes=range(7)
basis=[]
for i in nodes:
    row=[R(1)]
    for j in nodes:
        if i!=j:
            nxt=[R(0)]*(len(row)+1)
            for k,v in enumerate(row):
                nxt[k]-=j*v/(i-j)
                nxt[k+1]+=v/(i-j)
            row=nxt
    basis.append(row)
def cost(sum1,sum2):
    return R(43,200)*sum2-R(9,200)*sum1*sum1
def val(chart,q,x,t):
    y,h=[(R(t,2+2*t),1+t),(R(1+4*t,2+2*t),1+t),(2+x+t,1),(2+t,1)][chart]
    X=x+t if chart==3 else x
    s1,s2=2*(q+1+X),2*(q+y)
    g=q*(q+1)
    F=cost(s1+s2,s1*s1+s2*s2-2*((q+1)**2+q*q))-R(7,50)*g
    b=(s1*q+s2*(q+1))*R(1,4)
    assert F>0
    return (F*(4*g*g+8*g*F+R(125,24)**2/6*F**2)-b*b)*4*h**6

charts=rows('charts')
assert len(charts)==4
for idx,(name,n,z,lo,total) in enumerate(charts):
    arr={t:val(idx,*t) for t in product(nodes,repeat=3)}
    for _ in range(3):
        arr={(j,k,d):sum(arr[i,j,k]*basis[i][d] for i in nodes) for j,k,d in product(nodes,repeat=3)}
    pos=[v for v in arr.values() if v]
    assert min(pos)==R(lo)>0 and len(pos)==int(n)==343-int(z)
    assert sum(pos)==R(total)
    for q,x,t in [(7,8,9),(12,10,7)]:
        assert val(idx,q,x,t)==sum(a*q**i*x**j*t**k for (i,j,k),a in arr.items())
    print(name,len(pos),min(pos),'OK')
cases=rows('controls')
assert len(cases)==11
for (name,lab,*out) in cases:
    j=int(lab)
    if name=='limit':
        A=[2,6,-1,-3];a=R(1)+R(1,j);D=[a/2,-R(1,6),1,-a/3]
    elif name=='corner':
        A=D=[1,1,-1,0]
    else:
        assert name=='anchor' and abs(j)==1
        A=[24,6,-5,-5];D=[1+2*j]*2+[1-2*j]*2
    roots=[16*R(a)*b/(sum(A)*sum(D)) for a,b in zip(A,D)]
    g2=prod(roots);g=R(isqrt(g2.numerator),isqrt(g2.denominator))
    assert g*g==g2
    B=(g*sum(roots)-sum(map(prod,combinations(roots,3))))/4
    C=cost(sum(map(abs,roots)),sum(t*t for t in roots))
    F=C-R(7,50)*g
    assert [g,B,F,C,B*B/F]==list(map(R,out))
    if name=='limit':assert B*B==4*F*g*g
    if name=='corner':assert 3456*B*B==15625*F**3
print('direct roots',len(cases),'OK')

# Use the all-positive diagonal and signed off-diagonal parity criterion.
def eps(i,j):
    if i==0:return -1
    if j==0:return 1
    return -1 if (j-i)%3==1 else 1
for i in range(4):
    assert prod(eps(i,j) for j in range(4) if j!=i)==-1
    for j in range(i):
        assert eps(i,j)+eps(j,i)==0
print('complementary product of compressions vanishes on six edges OK')
