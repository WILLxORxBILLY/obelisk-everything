"""Outward bounds for the two contact strips in the spectral sum."""
from contact import *
from itertools import product
def cover(a,b,n):
    for i in range(n):
        yield (a+(b-a)*i/n).union(a+(b-a)*(i+1)/n)
def prove(fn):
    eps=shift(fn)
    coeff=[truncate(p) for n,p in sorted(read(fn))]
    for splits in ([4] if eps<0 else [5]):
        assert (W+H)**2+1<B("1.53")
        assert (W-H)**2+1>B("1.35")
        proof=[B(1)]*3
        seen=[0]*3
        def certify(j,val):
            assert val>0
            proof[j]=proof[j].min(val.lower())
            seen[j]+=1
        grid=list(product(cover(-H,H,splits),cover(B(0),H,splits),cover(-H,H,splits)))
        def side(y):
            a,x,d=y
            w=a+W
            u=(1-w*w)/2-d*d
            z=x-w*d
            return ((u+z)/2,(u-z)/2)
        def check(u,v):
            def bound(p):
                c=p.c[ZERO]+sum(p.c[i]*x for i,x in zip(unit,u+v))
                return c+B(0,sum(p.l[2:])+p.rem)
            A,Y,C,D,E,F,G,R=map(bound,coeff)
            m,n=side(u)
            b,c=side(v)
            top=m*b
            bot=n*c
            z=top*bot
            rho=top.sqrt()
            lower=z.sqrt().sqrt()
            assert all(j>0 for j in (m,n,b,c)) and 4*lower<B(".65")
            T=top+bot
            for s in [1,-1]:
                g=s*(A-Y+C)
                M=s*(2*A-Y)
                h=2-D+E
                S=B(0).union(B('1.53') if s>0 else B('.65'))
                P=h-M*S
                if not (R>0 and D+s*A*S>0 and D+E+s*Y*S-abs(g)*rho/2>0
                        and P>abs(g)*S and 4*rho+abs(g)*top/P<B('1.35')):
                    return 1
                def free(t):
                    return ((B('1.75')+2*eps-2*D-h/2)*t+(M*3/4-3*s*A)*t*t
                          -s*F+(M-g/2)*T-M*(g*(top-bot)/(2*(h-M*t)))**2)
                if s>0:
                    for t in cover(B('1.35'),B('1.53'),12):
                        certify(0,-free(t))
                for t in cover(4*lower.lower(),B('.65'),24):
                    certify(1,free(t))
                    e=(6*z.sqrt()).union(t*t*3/8)
                    r=lower.union(rho.min((t-z/rho**3)/3))
                    grad=(B('1.75')+2*eps-2*D)*t-3*s*A*t*t-s*F+M*e-2*r*(h-M*t)-g*r*r
                    certify(2,grad)
        for i,u in enumerate(grid):
            bad=next((k for v in grid[i:] if (k:=check(u,v))),0)
            if bad:break
        if not bad:
            print('both slope strips and sign conditions passed',len(grid)*(len(grid)+1)//2,'boxes')
            print("slices high free, low free, low doubled",*seen)
            for v in proof:assert v>B(1)/2**20
            print("lower margins in millionths",*[int((v*10**6).lower().floor().unique_fmpz()) for v in proof])
            return
        print('refine',splits,bad)
    raise AssertionError
if __name__=='__main__': prove(sys.argv[1])
