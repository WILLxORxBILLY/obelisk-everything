"""Two closed-square checks using independent feature formulas of 191."""
from pathlib import Path
from fractions import Fraction as F
def read(n,stop):
    source=Path('../alignment/'+n+'.py').read_text()
    g={}
    exec(source[:source.index('def '+stop+'(')],g)
    return g
a=read('cert','tests')
b=read('replay','compute')
def tests(x,y,S):
    if S:
        R=b['unit'](x/5,y/5);T=b['unit'](y/5,x/5)
        L,B=R[-3:-1]
        A=(R[2]+T[2])/2
        c,h,z,t=b['feat'](x);d,k,w,p=b['feat'](y)
        q=F
    else:
        R=a['level'](x/5);T=a['level'](y/5)
        L=R[0]*T[0]-R[1]*T[1];B=R[0]*T[0]+R[1]*T[1]
        def ff(r,t):return r[3]*r[2]*(r[5]+r[6])/t[2]
        A=(ff(R,T)+ff(T,R))/2
        c,h,z,t=a['features'](x);d,k,w,p=a['features'](y)
        q=a['q']
    H=h*k;Z=z*w;g=(t+p)/2-q(46,1000)
    slope=c*d+q(8,100)+2*L*(H-A)+Z*(3*L*L-q(3,7))
    return q(456,1000)*g-H/3-L*Z,slope-q(31,100)*(B+L)*g
def step(i,j,n,mode):
    def interval(i):
        if mode:
            Q=b['S']
            return b['Jet'](b['Bound'](i*Q//n,-(-(i+1)*Q//n)))
        return a['arb'](2*i+1,1)/(2*n)
    bounds=tests(interval(i),interval(j),mode)
    if all(v.a.a>10**16 if mode else v>a['q'](1,10**8) for v in bounds):return 1
    assert n<4096,(i,j,n,mode)
    return sum(step(i*2+p,j*2+r,n*2,mode) for p in range(2) for r in range(2))
assert __debug__
for m in [False,True]:
    print('Signed angular debit',('integer' if m else 'Arb'),step(0,0,1,m),'leaves, surplus > 1e-8')
