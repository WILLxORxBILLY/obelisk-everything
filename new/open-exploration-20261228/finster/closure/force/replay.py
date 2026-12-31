"""Independent rational controls for 59. No import from the first reader."""
from sympy import Rational as R, Poly, symbols, Matrix, sqrt, cancel, diff
from itertools import combinations
if not __debug__: raise RuntimeError("assertions required")
x,y,m=symbols("x y m")
def matrix(row):
 a,b,c,d,e,f=map(R,row.split())
 return Matrix([[a,b,c],[b,d,e],[c,e,f]])
M=list(map(matrix,["1187/1050 -55981/52500 -.33 1.01 .31 .2",
                   "317/144 -18013/9000 -3.15 2.55 4.2 8",
                   "281/144 2.22 -3.22 2.53 -3.66 5.4"]))
u=R(1,20000)
v=R(21,10**14)
w=R(8,10**7)
for a in M:
 for h in range(1,4):assert a[:h,:h].det()>0
 assert sqrt(R('.661')*v/a[0,0])+(abs(a[0,1])*sqrt(v)+abs(a[0,2])*v)/a[0,0]<R('1e-6')
C,H,Z=[(Matrix([[1,x,x*x]])*a*Matrix([1,y,y*y]))[0] for a in M]
i=x+R(1,5);j=y+R(1,5)
f=(1+i*j- R('1.35')*(i+j))*R(5,9)+R('.07')*(x*x+y*y)+m*C+(m*m-R(1,5))*H+m*(m*m-R(3,7))*Z
F=H/3+m*Z
def at(p):return p.subs({x:0,y:0})
for a,b,c,z,t in [('-0.5','-0.2',R('.06'),(m+R('.6'))**2/10,R('.0018')),
                  ('-0.2','0',0,R('.18')*(R('.2')-m),R('.003'))]:
 for add in (0,R('1.1')*(at(F)+c)):
    p=Poly(-at(f)-z-add*(R('.2')-m)**2-t,m)
    assert p.eval(R(a))>0 and p.count_roots(R(a),R(b))==0
def cap(a,b):
 r=sqrt((1-a)/2)*(R(5,3)+R('1.3')*(a-R(1,5)))
 return (r*sqrt((1-b)/2)-m)**2/(1+r*r)-(1+b)/2
h=(1-4*x)*(1-4*y)*(cap(i,j)+cap(j,i))/10-f
p=Poly(cancel(at(h)-R('1.2')*(m+R('.6'))**2),m)
q=Poly(cancel(at(diff(h,y))),m)
assert p.eval(-1)>0 and p.count_roots(-1,R('-.5'))==1
p=p.exquo(Poly((m+R('.6'))**2,m))
assert p.eval(-1)>0 and p.eval(R('-.5'))>0 and p.degree()==1
q=q.exquo(Poly(m+R('.6'),m))
assert q.degree()==2 and q.diff().eval(0)>0 and q.LC()<0 and q.eval(R('-.6'))!=0 and max(abs(q.eval(k)) for k in [-1,R('-.5')])<6
print("Sturm controls passed for both branches in both intervals. Contact multiplicities 2 and 1 verified.")
# Elementary derivative majorants for L=A²/B-q².
r=R('1.053');s=R('1.055')
assert R('.6324')**2<R('.4')-u/2 and R('.6325')**2>R('.4')+u/2
assert R('.6324')*(R(5,3)-R('1.3')*u)>r and R('.6325')*(R(5,3)+R('1.3')*u)<s
assert (r*R('.6324')+R('.5'))**2/(1+s*s)-R('.6')-u/2>R('.04')
A=1+s*R('.6325');B=1+r*r
assert A**2/B-R('.6')+u/2<1
a=R('.43');b=R('.38');aa=1;bb=R('3.24')
assert 2*A*a/B+A*A*b/B**2+R('.5')<2
assert 2*(a*a+A*aa)/B+4*A*a*b/B**2+A*A*(bb/B**2+2*b*b/B**3)<20
assert R('.201')*20+4*R('.801')+R('3.2')+30<60
assert 60+18+R('.201')*32/R('.32')<100
print("Cap value, derivative and Taylor loss controls passed.")
# Chord, increment and row controls.
H0=R('2.201');Z0=R('1.951');k=R(25,9)
def brace(m):return H0+Z0*(1+R('.2')-u+m)-k
for a0,b0 in [('.6','.55'),('.95','2.6')]:
 a=R(a0)
 assert (a-R('.2')-u)*brace(a)-k/10*(1-a)>R(b0)
assert R('.4')*brace(R('.2')-u)>R('.8') and R('.78')*brace(R('.2')-u)>R('1.5')
assert k*(R('.6')-u/2)-R('2.2')*R('.735')*R('.701')>R('.09')
assert k*(R('.6')-u/2)-R('2.2')*R('1.13')*(R('.2')+u)>R('1.1')
assert k/2>R('1.1')*R('1.13')
assert R('.5')+R('.3')*R('.89')+R('.45')*R('.89')**2>R('1.1')
assert sqrt(R('4.3')*R('.661')*v)+R('1.6001')*u*u+31*v<w
assert R('2.661')*v/(2*R('.06')**2)<R('8e-11')
assert sqrt(R('1010')*R('8e-11'))<R('.0004')
print("Harmonic, price, representative and row bounds passed.")
# Reconstruct the ten rows from their two negative coordinates, without sign data.
pairs=list(combinations(range(5),2))
basis=Matrix(5,5,lambda i,j: 1 if i==j else R(1,5))
cols=Matrix(5,10,lambda i,j: R(-3,5) if i in pairs[j] else R(1,5))
coeff=basis.inv()*cols
gram=cols.T*coeff
assert max(sum(abs(z) for z in coeff.col(i)) for i in range(10))<=3
assert all(gram[i,i]==1 for i in range(10))
assert all(gram[i,j]==(R(1,5) if set(pairs[i])&set(pairs[j]) else R(-3,5))
           for i,j in combinations(range(10),2))
assert 16*R('.067')*2501/2499<R('1.1')
print("Schur reconstruction of all 45 remaining pairs passed.")
