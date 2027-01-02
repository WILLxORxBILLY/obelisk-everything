"""Report 211. Rational verification of the two scalar charts. Python 3.11+."""
from collections import Counter
from fractions import Fraction as R
from math import isqrt
from pathlib import Path
from sys import argv

def root(x, up=False):
    q = 2**40
    r = R(isqrt((x*q*q)//1),q)
    assert 0 <= r and r*r <= x < (r+R(1,q))**2
    return r+R(int(up),q)

def bulk(a,A,b,g):
    # Rectangle a..A, b..g; first intersect with g <= A.
    a,g = max(a,b),min(g,A)
    if g<b:
        return 'empty',1
    T = 1+R('.336')*(R('1.5')-b)
    Q = ((4+R('2.9632')*a+R('1.0368')*b+R('.14')*b*b-R('.315'))/10
         +R('.042')*(R('1.5')-b)+R('.007056')*(R('1.5')-b)**2)
    Q -= R('.005')*(R('1.5')+A-2*b)
    if Q>T*T:
        return 'trivial',Q-T*T
    # A common lower bound for the bivector mass.
    s = max(R(0),(a*a-g*g)/(4*(1+A+root(1+A,True))))
    W,w = (1+A-s)/2,(1+a-s)/2
    Y = root(5*W,True)
    m = R(1,6)
    M = [0]*5+[1]
    for j in range(5,0,-1):
        c = 24+8*(a-s)
        h = c-((root(j,True)+root((j+4)*W,True))**2
               if W<=1+R(4,j) else (1+W)*(4+2*j))
        B = (24-R('4.082')*j)*s
        def f(h,B,l):
            r = R('.64')*(h+B)-l*R('.48')*(A+g)
            return R(max(h+B-l*(R('1.29')*A+R('.21')*g),r,
                       R('.26')*r+R('.1036')*(h-l*R('1.5')*g) if j<=2 else 0,R(0)),10)
        F = f(h,B,16-j)
        if j==1:
            adj = min(10+12*w,10+4*root(5*w)+2*w)
            F = max(F,min(f(adj,R('9.83')*s,10),f(c-max(1,(1-Y)**2),B,15)))
        if j==2:
            F = max(F,min(f(c-max(R(20,3)+4*W,8*W+R(8,3)),B,14),f(R(32,3),0,6)))
        assert isinstance(F,R)
        m = max(m,(1-F/T)/j)
        if j!=5:
            M[j] = j*m
    U = min(m,sum((l-r)**2 for l,r in zip(M,M[1:])))
    return 'prefix' if U==m else 'abel',Q-U*T*T

def corner(d,D,t,T):
    # delta in d..D and (A-g)/delta in t..T.
    a = R('1.5')+min((t-1)*d,(t-1)*D)
    A = R('1.5')+max((T-1)*d,(T-1)*D)
    g = R('1.5')-d
    l = t*(a+R('1.5')-D)/(4*(1+A+root(1+A,True)))
    u = (t-1-l)/2
    W = R('1.25')+u*D
    assert W>=1
    h = 2*u+20*u/(R('2.5')+root(5*W,u>=0))
    r = R('.064')*(h+R('9.83')*l)-R('.48')*(T-2)
    k = max(R(0),r,R('.26')*r+R('.01036')*(h+15))
    h = 23+8*(a-l*d)
    B = R('19.918')*l*d
    r = R('.64')*(h+B)-15*R('.48')*(A+g)
    F = max(R(0),r,R('.26')*r+R('.1036')*(h-15*R('1.5')*g))/10
    k = min(k,R('.72'),F/D)
    return 'corner',R('.29132')*t+2*k-R('1.077')-D*((R('.336')-k)**2+k*k)

counts = Counter()
rows = ['chart,lo1,hi1,lo2,hi2,rule,margin_floor_1e9']
def solve(test,a,A,b,g,n=0):
    rule,gap = test(a,A,b,g)
    assert isinstance(gap,(int,R))
    if gap <= 0:
        if n>=40:
            raise ArithmeticError((test,a,A,b,g))
        if (A-a>2*(g-b) if test is bulk else 20*(A-a)>g-b):
            m=(a+A)/2
            solve(test,a,m,b,g,n+1)
            solve(test,m,A,b,g,n+1)
        else:
            m=(b+g)/2
            solve(test,a,A,b,m,n+1)
            solve(test,a,A,m,g,n+1)
    else:
        counts[rule]+=1
        rows.append(','.join(map(str,(test.__name__,a,A,b,g,rule,(10**9*gap)//1))))
if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Assertions required')
    solve(bulk,R(0),R(7),R(0),R('1.25'))
    solve(corner,R(0),R('.25'),R(0),R(5))
    out = '\n'.join(rows)+'\n'
    path = Path(__file__).with_name('cells.csv')
    if argv[1:]==['--write']:
        path.write_text(out)
    assert out==path.read_text()
    print('exact rational subdivision',dict(counts),'total',len(rows)-1)
    for chart in ('bulk','corner'):
        print('weakest', min((x for x in rows if x.startswith(chart)),key=lambda x:int(x.split(',')[-1])))
