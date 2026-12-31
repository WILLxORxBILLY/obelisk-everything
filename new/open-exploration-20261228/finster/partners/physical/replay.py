"""Exact polynomial proof, reading XY only through its paired real quadratics."""
import sympy as s
from pathlib import Path
import csv
import io

def emit(name, rows):
    buf=io.StringIO()
    csv.writer(buf,lineterminator='\n').writerows(rows)
    data=buf.getvalue()
    path=Path(__file__).with_name(name+'.csv')
    if path.exists():assert path.read_text()==data
    else:path.write_text(data)
    print(data,end='')

x,y,q=s.symbols('x y q')
p=q+1
u,v=p+x,q+y
d=s.expand(s.Rational(14,100)*((u+v)**2-4*p*q)+s.Rational(86,100)*((u-v)**2+2*(u*u+v*v-p*p-q*q)))
c2=s.Rational(125,24)**2/6
assert c2>4
f=s.Poly((4*p*p*q*q+2*p*q*d+c2*d*d/16)*d-(u*q+v*p)**2,q,x,y)
assert f.total_degree()==6
table=[['chart','positive','zero_in_7cube','minimum_positive','sum']]
for tag,a,b,h in [('below',x,y/2,1+y),('above',x,s.Rational(1,2)+2*y,1+y),('outer1',x,2+x+y,1),('outer2',x+y,2+y,1)]:
    w=s.Poly(sum(c*q**i*a**j*b**k*h**(6-k) for (i,j,k),c in f.terms()),q,x,y)
    assert all(m<=6 for m in w.degree_list())
    assert min(w.coeffs())>0
    table.append([tag,len(w.terms()),343-len(w.terms()),min(w.coeffs()),sum(w.coeffs())])
emit('charts',table)

# Admissible diagonal controls, mapped to trace-four matrices.
a,b,e,z=s.symbols('a b e z')
D=s.diag(a+e,a-e,-b+z,-b-z)
P,N=a*a-e*e,b*b-z*z
assert s.expand((D.det()*(D*D).trace()-(D.adjugate()**2).trace())/4-(P-N)*(a*a*N-b*b*P))==0
ctrl=[['case','label','g','B','F','cost','B_squared_over_F']]
def record(name,label,A,D):
    X,Y=[s.diag(*t)*4/s.Add(*t) for t in (A,D)]
    for T in [X,Y]:
        assert T.trace()==4
        assert all(sum(1 for w in T.diagonal() if sign*w>0)<=2 for sign in [1,-1])
    g=s.sqrt(X.det()*Y.det())
    B=(g*(X*Y).trace()-(X.adjugate()*Y.adjugate()).trace())/4
    r=list(map(abs,(X*Y).diagonal()))
    C=(43*sum(t*t for t in r)-9*sum(r)**2)/200
    F=C-s.Rational(7,50)*g
    if name=='corner':assert B*B==c2*F**3
    if name=='limit':assert B*B==4*g*g*F and F>0
    ctrl.append([name,label,g,B,F,C,B*B/F if F else 'NA'])
for j in [1,2,4,8,16,32,64,128]:
    t=1+1/s.Integer(j)
    record('limit',j,[2,6,-1,-3],[t/2,-s.Rational(1,6),1,-t/3])
record('corner',0,[4,4,-4,0],[4,4,-4,0])
for j in [-1,1]:
    record('anchor',j,[s.Rational(24,5),s.Rational(6,5),-1,-1],[1+2*j,1+2*j,1-2*j,1-2*j])
emit('controls',ctrl)

neg={(0,1),(0,2),(0,3),(1,2),(2,3),(3,1)}
def make(i):
    X=s.zeros(4)
    for j in range(4):
        if i!=j:
            X[j,j]=1
            k,l=sorted(set(range(4))-{i,j})
            X[k,l]=X[l,k]=-1 if (i,j) in neg else 1
    return X*s.Rational(4,3)
arr=[make(i) for i in range(4)]
for i,U in enumerate(arr):
    assert U.eigenvals()=={0:1,s.Rational(8,3):2,-s.Rational(4,3):1}
    for V in arr[:i]:
        assert (U*V).charpoly().all_coeffs()==[1,0,0,0,0]
print('rank-three floor clique of four OK')
