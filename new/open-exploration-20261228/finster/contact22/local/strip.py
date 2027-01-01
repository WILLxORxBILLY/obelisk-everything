"""All remaining spectral weights in the .02 tube via degree-three Bernstein."""
from contact import *
def check(fn):
    A,Y,C,D,E,F,G,R=[truncate(p) for n,p in sorted(read(fn))]
    def lo(p):return p.c.get(ZERO,B(0))-sum(p.l[1:])-p.rem
    def norm(p):return sum(p.l)+p.rem
    def side(i):
        a,x,d=[Jet({j:B(1)}) for j in unit[i:i+3]]
        w=a+W
        u=(1-w*w)*.5-d*d
        v=x-w*d
        return w,(u+v)*.5,(u-v)*.5
    w,m,n=side(0)
    v,b,c=side(3)
    T=m*b+n*c
    h=2-D+E
    for s in [1,-1]:
        M=s*(2*A-Y)
        g=s*(A-Y+C)
        t0=B('.65')
        t1=B('1.35') if s==1 else B('1.53')
        assert lo(h-M*t0)>norm(g)*t1 and lo(h-M*t1)>norm(g)*t1
        # At the negative pole the physical trace magnitude is <= 1-ww'.
        tmax=t1 if s==1 else 1-lo(w*v)
        for u in (B(0),tmax):
            assert lo(D+s*A*u)>0 and lo(D+E+s*Y*u)>norm(g)*norm(m*b).sqrt()/2
        pmin=lo(h-M*t1) if s==1 else lo(h-M*t0)
        assert lo(2*A-Y)>0
        penalty=norm(g*(m*b-n*c))**2/(4*pmin)+2*H*H*norm(R)
        u3=M*.25-s*A
        u2=.875+shift(fn)-D-h*.25
        u1=(M-g*.5)*T-s*F
        u0=F*w*v-G-h*T
        def L(a):return ((u3*a+u2)*a+u1)*a+u0
        def d(a):return (u3*3*a+2*u2)*a+u1
        poly=[L(t0),L(t0)+d(t0)*((t1-t0)/3),L(t1)-d(t1)*((t1-t0)/3),L(t1)]
        assert all(lo(p)-penalty>B(1)/100 for p in poly)
        print(s,[float(lo(p)-penalty) for p in poly])
if __name__=='__main__': check(sys.argv[1])
