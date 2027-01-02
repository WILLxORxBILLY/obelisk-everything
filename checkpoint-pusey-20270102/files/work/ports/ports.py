import sympy as sp, itertools
from math import gcd
u=sp.symbols('a1 a2 b1 b2 c1 c2 w1 w2'); a,b,c,w=(u[0],u[1]),(u[2],u[3]),(u[4],u[5]),(u[6],u[7]); br=lambda p,q:p[0]*q[1]-p[1]*q[0]
def line(p,q): # traceless matrix that keeps the directions p and q (eigenvalues +[p,q], -[p,q])
    P=sp.Matrix([[p[0],q[0]],[p[1],q[1]]]); return (P*sp.diag(1,-1)*P.adjugate()).applyfunc(sp.expand)
A,B=line(a,b),line(b,c); N=(A*B-B*A).applyfunc(sp.expand); W=sp.Matrix(w); NW=N*W
form=sp.factor(br(w,(NW[0],NW[1]))); print('two lines meeting at b, boundary form at a probe w:',form)
print('  equals a constant times [a,c] [b,w]^2:',sp.simplify(form/(br(a,c)*br(b,w)**2)))
norm=lambda p:(lambda g,s:(s*p[0]//g,s*p[1]//g))(gcd(*map(abs,p)),1 if (p[0],p[1])>(0,0) and p[0]>0 or p[0]==0 and p[1]>0 else -1)
S={(1,0),(0,1),(1,1)}; H=12; steps=0
while True:
    new=set()
    for p,q in itertools.combinations(S,2):
        for x in S:
            if x in(p,q): continue
            al,be=br(x,q),br(p,x); y=(al*p[0]-be*q[0],al*p[1]-be*q[1]); y=norm(y)
            if max(map(abs,y))<=H and y not in S: new.add(y)
    if not new: break
    S|=new; steps+=1
allp={norm((x,y)) for x in range(-5,6) for y in range(-5,6) if (x,y)!=(0,0)}
print('from the three ports (1,0),(0,1),(1,1), by conjugation in lines: reached',len(S),'ports with entries up to',H,'; every port with entries up to 5 reached:',allp<=S)
