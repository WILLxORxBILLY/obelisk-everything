"""Report 47. Independent interpolation replay from physical quantities.

Angular arguments are actual cosines. Multiply by each positive denominator
only after evaluating the physical expression. Uses python-flint.
"""
import csv
from math import comb
from pathlib import Path
from functools import lru_cache
from flint import fmpq as Q, fmpq_mat as Mat, fmpq_poly as Poly
if not __debug__:raise RuntimeError('assertions required')

# Triangular entries (00, 01, 02, 11, 12, 22) on (1,x,x²). Only the cubic
# PSD check uses +26 on its middle diagonal. f uses the raw signed entry.
forms=[
 (Q(1187,1050), -Q(56269,52500), Q(8,25), Q(1341,1000), -Q(533,50), 331),
 (Q(317,144), -Q(18337,9000), -Q(41,25), Q(1109,125), Q(961,25), 197),
 (Q(281,144), Q(57,25), -Q(41,100), -Q(10059,500), -Q(809,25), 499),
]
for i,(a,b,c,d,e,h) in enumerate(forms):
    d+=26 if i==2 else 0
    # LDL elimination without determinants
    v=d-b*b/a
    assert a>0 and v>0 and h-c*c/a-(e-b*c/a)**2/v>0

k=Q(25,9)
m=Poly([0,1])

def single(x):
    h=3*x/1000
    d=1+6*h*h
    # t and q are in units sqrt(2/5) and sqrt(3/5) respectively.
    t=(2-d-6*h)/d
    q=(2-d+4*h)/d
    mark=1-4*t*t/5
    assert 1+mark==6*q*q/5 and t>0 and q>0 and d>=1
    return t,q,d,mark-Q(1,5)

@lru_cache(maxsize=4608)
def calc(X,Y):
    t,q,d,x=single(X)
    s,r,e,y=single(Y)
    D=d*e
    tt=2*t*s/5
    qq=3*q*r/5
    l,b=qq-tt,qq+tt
    R=(1-4*x)*(1-4*y)/5
    assert R>0 and 0<l<1 and b<=1
    def form(a,b,c,h,g,z):
        return (a+b*y+c*y*y)+x*(b+h*y+g*y*y)+x*x*(c+g*y+z*y*y)
    C,H,Z=[form(*f) for f in forms]
    i,j=x+Q(1,5),y+Q(1,5)
    G=(20+20*i*j-27*i-27*j)/100
    f=k*G+(x*x+y*y)/100+C*m+H*(m*m-Q(1,5))+Z*(m**3-3*m/7)
    F=H/3+m*Z
    def cap(a,b,u,t,q):
        # Physical rational cap and positive denominator (1+alpha² t_i²) a^6 b².
        alpha=Q(5,3)+13*u/10
        den=1+alpha**2*2*t*t/5
        L=(m-alpha*tt)**2/den-3*q*q/5
        return L,den*a**6*b*b
    L,A=cap(d,e,x,t,r)
    M,B=cap(e,d,y,s,q)
    P=(R**2*L*M-f**2)*(D**8*A*B)
    center=(-600+19*X+19*Y-8*X*Y)/1000
    jet=P(m+center)
    # Constant, first derivative and the entire remaining Taylor polynomial.
    tail=Poly(jet.coeffs()[2:])(m-center)
    assert P==jet[0]+jet[1]*(m-center)+tail*(m-center)**2
    high=(k*(m+b)-R)*(m-l)-f
    assert high(l)==-f(l)
    return {'hinge':-f(l)*D**7, 'one':high(1)*D**4,
            'slope':high.derivative()(l)*D**6, 'Z':Z*D**4,
            'F1':(k-F(1))*D**4, 'Fl':(k/2-F(l))*D**5,
            'Fneg':-F*D**4, 'cap':L*A, 'far':(R*L-f)*(D**4*A),
            'square':P, 'curvature':tail-Q(1,10),
            'zero':jet[0], 'deriv':jet[1],
            'transition':-f*D**4, 'base':-f*D**6,
            'spread':-(f+F*(l-m)**2)*D**6,
            'growth':(k*qq-2*F*(l-m))*D**5, 'l':l, 'D':D,
            'Hlo':(H-2)*D**4,'Hhi':(Q(12,5)-H)*D**4,
            'Zlo':(Z-Q(17,10))*D**4,'Zhi':(Q(21,10)-Z)*D**4,
            'angle':(1-4*l)*D,'positive':l*D,'clip':(k/2-Q(11,10)*F(l))*D**5,
            'reserve':-(f+Q(11,10)*F*(l-m)**2)*D**6,
            'rise':(k*qq-Q(11,5)*F*(l-m))*D**5}

# Degree bounds independent of the certificate CSV. Each d has degree 2 and
# each x numerator degree 4. D^4 f has bidegree (8,8), A,B have bidegrees
# (12,4),(4,12), so P has (32,32). Bilinear center substitution adds <=6
# to P, <=5 to P' and <=4 to the quadratic remainder. Sector Y=Xt changes
# bidegree (a,b) into (a+b,b) before division by the exact power of X.
tasks=[]
def task(label,dx,dy=None,n=0,lo=0,hi=0,order=0,key=None):
    tasks.append((label,dx,dy or dx,n,lo,hi,order,key or label))
task('hinge',24,14,order=2)
task('one',12,8,order=2)
task('slope',12)
task('Z',8)
task('F1',8)
task('Fl',10)
task('Fneg',8,8,1,-1000,-470)
task('cap',12,4,2,-1000,-505)
task('far',20,12,3,-1000,-810)
task('square-a',32,32,6,-810,-720,key='square')
task('square-b',32,32,6,-540,-505,key='square')
task('curvature',36,36,4,-720,-540)
for h in ('-1','1'):
    task('tangent'+h,74,38,order=2)
    task('derivative'+h,73,37,order=1)
task('transition',8,8,3,-505,-470)
def intervals(tests):
    for lo,hi in [(-470,-300),(-300,-150),(-150,0),(0,None)]:
        for key,deg,n in tests:
            task(key+str(lo),deg+(2*n if hi is None else 0),n=n,lo=lo,hi=hi,key=key)
intervals([('base',12,3),('spread',12,3),('growth',10,2)])
cut=len(tasks)
for label,deg in [('Hlo',8),('Hhi',8),('Zlo',8),('Zhi',8),('angle',2),('positive',2),('clip',10)]:
    task(label,deg)
intervals([('reserve',12,3),('rise',10,2)])

def bmat(n,pts):
    return Mat([[comb(n,j)*x**j*(1-x)**(n-j) for j in range(n+1)] for x in pts])
@lru_cache(None)
def axis(n,angular=False):
    # Nonzero signed arguments in the mark coordinates, including both
    # signs. Angular nodes are endpoints and equidistant interior points.
    args=[Q(i,max(1,n)) if angular else Q(4*i-2*n+1,2*n+2) for i in range(n+1)]
    return args,bmat(n,args if angular else [(z+1)/2 for z in args]).inv()

def test(label,dx,dy,n,lo,hi,order,key):
    xs,U=axis(dx)
    ys,V=axis(dy)
    ts,W=axis(n,True)
    def value(X,Y):
        a=calc(X,X*Y if order else Y)
        if order:
            # Numerators are symmetric in physical x,y, whereas division
            # uses the coordinate in the chosen dominant sector.
            if key.startswith('tangent'):
                return [a['zero']/X**2+Q(9,1000)*int(key[7:])*a['deriv']/X]
            if key.startswith('derivative'):
                return [Q(9,2500)+int(key[10:])*a['deriv']/X]
            return [a[key]/X**order]
        p=a[key]
        if not n:return [p]
        assert p.degree()<=n
        if hi is None:
            assert lo==0
            # m ranges from 0 to physical l. Homogenize only here.
            z=[p(a['l']*t)*a['D']**n for t in ts]
            if n==3:assert z[-1]==a['hinge']*a['D']**2
            return z
        return [p((lo+(hi-lo)*t)/1000) for t in ts]
    values=Mat([value(x,y) for x in xs for y in ys])*W.transpose()
    rows=[]
    for a in range(n+1):
        grid=Mat(dx+1,dy+1,[values[r,a] for r in range(values.nrows())])
        controls=U*grid*V.transpose()
        if order:
            # Nonzero quotient nodes alone don't exclude a pole at X=0.
            # Multiply back by X^order, then use four extra X nodes at
            # every Y. Degrees before division <=28,16,76,74 respectively
            # for hinge, one, tangent and derivative. Thus dx+5 equalities
            # prove a polynomial identity in X. The Y degree <=dy.
            assert not n and order<=2
            extra=[Q(-1),Q(-1,3),Q(1,3),Q(1)]
            assert len(set(xs+extra))==dx+5
            assert bmat(dx,[(x+1)/2 for x in extra])*U*grid==Mat([
                   [value(x,y)[0] for y in ys] for x in extra])
        if hi is None and n==3 and a==n:
            continue # end control certified by hinge, including X=Y=0
        v=min(controls.entries())
        assert v>0,(label,a,v)
        rows.append((label,a,dx,dy,(dx+1)*(dy+1),int(v*10**12)))
    print(label,len(rows),'arrays, floor scaled by 10^12',min(r[-1] for r in rows),flush=True)
    return rows

# The rational coordinate covers one full closed mark interval. For
# |h| <= hmax, t, q are positive; the numerator of dt/dh is
# -6-24 h+36 h². Consequently i=1-4t²/5 is increasing.
hmax=Q(3,1000)
assert 1-6*hmax-6*hmax**2>0 and -6+24*hmax+36*hmax**2<0
for endpoint in (-1,1):
    i=Q(1,5)+single(Q(endpoint))[3]
    assert 0<i<Q(1,4)
    print('endpoint',endpoint,'i =',i,'a =',2/(1-i))
# At the common D contact, the unsquared cap is strictly positive.
contact=calc(Q(0),Q(0))
assert contact['l']==Q(1,5) and contact['D']==1
assert contact['cap'](-Q(3,5))>0 and contact['far'](-Q(3,5))==0
for key in ('hinge','one','zero','deriv'):
    assert calc(Q(0),Q(0))[key]==0
for filename,batch in [('ledger.csv',tasks[:cut]),('transfer.log',tasks[cut:])]:
    all_rows=[r for t in batch for r in test(*t)]
    with Path(__file__).with_name(filename).open() as stream:
        ledger=csv.reader(stream)
        assert next(ledger)==['test','angular_index','nx','ny','count','floor_min_times_1e12']
        assert [(r[0],*map(int,r[1:])) for r in ledger if r]==all_rows
    print('PASS',filename,len(all_rows),'arrays,',sum(r[4] for r in all_rows),
          'positive controls. All exact scaled lower floors match.')
assert Q(9,1000)*Q(2,5)==Q(9,2500) # tangent-to-curvature completion
print('PSD pivots, omitted moving endpoints, sector poles and double contact checked.')
