"""Exact F09 certificates from the actual 72-call basis on a declared ten-cut pool."""
from fractions import Fraction as Q
import json
h=json.load(open('../centre/hinge/hinge.json'))
v=json.load(open("native/tests.json"))[1]
assert h['edges']==v['subsets']
stock=[a+b for a,b in h['cells']];charge=[a-b for a,b in h['cells']]
n=sum(stock);assert n==5120
def dot(a,b):return sum(x*y*m for x,y,m in zip(a,b,stock,strict=True))
def total(a):return sum(x*y for x,y in zip(a,charge,strict=True))
def orthogonal(a,base):
    y=a[:]
    for z in base:
        k=Q(dot(y,z),dot(z,z))
        y=[x-k*t for x,t in zip(y,z,strict=True)]
    return y
def run(chosen):
    cols=[];s=Q(0)
    for w,a in chosen:
        p=list(range(20))
        for j in w:p=[v['steps'][ord(j)-65][i]for i in p]
        assert all(p[i]==(i^int(a[i//2]<0))for i in range(20))
        z=orthogonal(a,cols);assert dot(z,z)>0
        gain=Q(total(z)**2,n*dot(z,z))
        s+=gain
        print(w or 'empty',total(a),gain,s);cols.append(z)
    assert s==sum(Q(x*x,y*n)for x,y in zip(charge,stock,strict=True))==Q(3099,20480)
    assert s!=Q(sum(x*x for x in charge),n**2)
    assert sum(len(w)for w,_ in chosen)==72
print("word raw-total gain cumulative")
run(h['chosen'])
run(h['chosen'][:1]+h['chosen'][:0:-1])
