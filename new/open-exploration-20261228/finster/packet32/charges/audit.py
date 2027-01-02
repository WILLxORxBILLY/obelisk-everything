"""No imports from the subdivider. Exact tests with expanded forms."""
from decimal import Decimal
from fractions import Fraction as F
from pathlib import Path
from csv import reader
import sympy as S
assert __debug__
def bracket(x):
    n=10**18
    t=int(n*(Decimal(x.numerator)/x.denominator).sqrt())
    a,b=F(max(0,t-1),n),F(t+1,n)
    assert a*a<=x<=b*b
    return a,b
def leaf(a,b,c,d):
    if c>b:return 1
    a,d=max(a,c),min(b,d)
    if 25*(a+1)*10 >= 576 and (b+1)*250 <= 676 and c>=F(7,5):return 1
    z=bracket(10*(1+a))[0]/5
    k=min(2*(b-c)/(1+bracket(1+a)[0]),bracket(b+1)[1]-1)
    line=(221*z-21-12*k)/200
    assert line>0
    q=line**2+F(21,1000)*(3-2*d)+F(1764,1000000)*(3-2*d)**2
    T=(188-42*c)/125
    if q>T*T:return q-T*T
    w,W=(1+a)/2,(1+b)/2
    h0=8*(a+3)
    def f(h,n,j):
        opt=[F(0),(16*h-12*n*(b+d)-(24*(2+b) if j==5 else 0))/250]
        if j<=2:opt.append((2700*h-n*(1248*b+2802*d))/100000)
        if j<5:opt.append((100*h-n*((129 if j==1 and n==15 else 183)*b+21*d))/1000)
        return max(opt)
    F1=min(f(10+min(12*w,4*bracket(5*w)[0]+2*w),10,1),
           f(h0-max(1,(1-bracket(5*W)[1])**2),15,1))
    F2=min(f(h0-max(4*W+F(20,3),8*W+F(8,3)),14,2),F(32,750)*(F(32,3)-9*d))
    left={6:T}
    for j in range(1,6):
        lost=(2*j+4)*(1+W) if j*W>j+4 else j+(j+4)*W+2*bracket(j*(j+4)*W)[1]
        left[j]=T-max(f(h0-lost,16-j,j),{1:F1,2:F2}.get(j,F(0)))
    M=[0]+[i*max(left[j]/j for j in range(i,7)) for i in range(1,5)]+[T]
    return q-min(T*M[1],sum((l-r)**2 for l,r in zip(M,M[1:])))
rows=list(reader(Path('ledger.csv').read_text().splitlines()))[1:]
boxes=[tuple(map(F,row[:4])) for row in rows]
cuts=sorted({x for a,b,c,d in boxes for x in (a,b)})
assert cuts[0]==0 and cuts[-1]==F(21,4)
for l,r in zip(cuts,cuts[1:]):
    edge=0
    for u,v in sorted((c,d) for a,b,c,d in boxes if a<=l and r<=b):
        assert edge==u and v>u
        edge=v
    assert edge==F(3,2)
for box in boxes:
    assert leaf(*box)>0
print('independent exact coverage and lower tests',len(boxes))
R,z=S.symbols('R z')
P=4*R**2+S.Rational('.14')*(R**2-1)**2-S.Rational('.315')
V=S.Rational('1.105')*z-S.Rational('.105')
assert S.expand(P.subs(R**2,5*z**2/2)-10*V**2-7*(z-1)**2*(500*z**2+1000*z-163)/4000)==0
Q=S.Rational
f=Q('.6')*(2*(Q('.698')*R-Q('.105'))-Q('.06')*(R-1))+(Q('1.86')*(1+R**2)-Q('5.16')*R)*(R-1)
assert S.Poly(f,R).count_roots(1,S.oo)==0 and f.subs(R,1)>0
print('positive split polynomial',f.expand())
