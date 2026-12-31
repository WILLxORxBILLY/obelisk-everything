"""Exact polynomial chart for thirty physical price probes."""
import sympy as s
from itertools import combinations
from pathlib import Path
import csv,io,sys
assert __debug__
def conv(x,y):
    z=[0]*17
    for i,a in enumerate(x):
        for j,b in enumerate(y):
            z[i+j]+=a*b
    return s.Matrix(z)
V=s.Matrix([[int(x) for x in r] for r in csv.reader(Path('curve.csv').read_text().splitlines())])
a,b=[V[:,k]for k in range(4)],[V[:,k]for k in range(4,8)]
W=[conv(a[j],a[j])+conv(b[j],b[j]) for j in range(4)]
for i,j in combinations(range(4),2):
    W.extend([2*(conv(a[i],a[j])+conv(b[i],b[j])),2*(conv(b[i],a[j])-conv(a[i],b[j]))])
L=s.Matrix.hstack(*W)
T=L[:16,:]
print('first determinant',T.det(), 'height',max(map(abs,V)))
A=T.inv()
print('inverse entry bound',s.ceiling(max(map(abs,A))),'tail',s.ceiling(max(map(abs,L[16:,:]*A))))
print('last column',list(A[:,-1]))
D=L[16:,:]*A
e=s.Rational(1,200)
assert (1+s.Rational(1,4096))**16<1+e
assert max(map(abs,90882048*A))<=5 and max(map(abs,D))<=s.Rational(1,3)
assert list(90882048*A[:,15])==[1,1,-1,-4]+[0]*12
nodes=range(1,31)
def ev(i):
    r=s.Rational(i,131072)
    return s.Matrix([[r**j for j in range(17)]])*L
Q=s.Matrix.vstack(*map(ev,nodes))
tr=s.Matrix([[1]*4+[0]*12])
H=s.Matrix([-1,-1,1,4]+[0]*12)
def normal(ids):
    v=s.Matrix([1]+[0]*16)
    for i in ids:v=v*(-s.Rational(i,131072))+s.Matrix([0]+list(v)[:16])
    a=v[:16,:]
    b=s.Matrix([0]+list(v)[:15])
    d=(D*a)[0]/(1-(D*b)[0])
    assert abs(d)<s.Rational(1,2)
    x=-90882048*A*(a+d*b)
    assert 6*max(map(abs,x-H))<s.Rational(1,4)
    return 4*x/(tr*x)[0]
def order(x):
    x=abs(x)
    assert x>0
    k=0
    while x<1:x*=10;k-=1
    assert 1<=x<10
    return k
out=io.StringIO()
w=csv.writer(out,lineterminator='\n')
w.writerow(['omitted','plus_start','other','height','log_gap','difference_num','difference_den'])
for j in nodes:
    rest=[i for i in nodes if i!=j]
    a,b=rest[:15],rest[15:]
    x=normal(a)
    y=(normal(b+[j])-normal(b+[a[0]]))/8
    assert (tr*x)[0]==4 and (tr*y)[0]==0
    assert max(map(abs,y))<s.Rational(1,100)
    u,v=Q*(x+y),Q*(x-y)
    assert [i for i in nodes if u[i-1]**2!=v[i-1]**2]==[j]
    h=sum(Q[j-1,:4])
    gap=s.Rational(68,25)*(u[j-1]**2-v[j-1]**2)/h**2
    w.writerow([j,a[0],a[-1],order(max(map(abs,y))),order(gap),gap.p,gap.q])
f=Path('deletions.csv')
if '--write' in sys.argv:f.write_text(out.getvalue())
assert f.read_bytes()==out.getvalue().encode()
print('30 deleted probes. Rational trace-four pairs with exactly the named price difference.')
