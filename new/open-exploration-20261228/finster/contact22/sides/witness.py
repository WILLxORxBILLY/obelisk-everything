"""Certify admissible matrix pairs strictly inside the two recorded boxes. Uses Arb balls."""
from fractions import Fraction as Q
from pathlib import Path
from flint import arb, arb_mat, fmpq, ctx
if not __debug__:
    raise RuntimeError("Assertions required")
ctx.prec=160
def ball(q):
    q=Q(q)
    return arb(fmpq(q.numerator,q.denominator))
def diag(a):
    return arb_mat([[v if i==j else 0 for j in range(4)] for i,v in enumerate(a)])
def slots(w,m,d):
    n=(1-w*w)/2-d*d-m
    r=ball((w+d)**2+4*n).sqrt()
    t=ball((w-d)**2+4*m).sqrt()
    u,v=ball(w+d),ball(w-d)
    a,b,c,f=(u+r)/2,(u-r)/2,(v+t)/2,(v-t)/2
    assert b<f<0<c<a
    return [a,b,c,f]
def turn(i,j,num):
    t=Q(num,1024)
    c,s=ball((1-t*t)/(1+t*t)),ball(2*t/(1+t*t))
    R=diag([1]*4)
    R[i,i]=R[j,j]=c
    R[i,j]=s
    R[j,i]=-s
    return R
def certify(tag,X,Y,s,t,h,top):
    endpoints=[ball(Q(float.fromhex(a))) for a in Path(tag+'.hex').read_text().splitlines()[1].split()]
    for i,x in enumerate(X+Y):assert endpoints[2*i]<ball(x)<endpoints[2*i+1]
    y=slots(*Y)
    R=turn(0,3,h)*turn(0,1,s)*turn(2,3,t)
    A=diag(slots(*X))*R*diag(y[2:]+y[:2])*R.transpose()
    Z,ne3,e2,ne1,one=A.charpoly().coeffs()
    assert one==1 and Z>0
    def split(p):
        q=Z/p
        assert p>q>0
        a=(-ne1*p+ne3)/(p-q)
        b=-ne1-a
        assert a*a<4*p and b*b<4*q
        return p+q+a*b-e2,2*(p.sqrt()+q.sqrt())
    lo,hi=[ball(Q(j,10**8)) for j in [top,top+1]]
    assert split(lo)[0]*split(hi)[0]<0
    _,S=split(lo.union(hi))
    assert endpoints[12]<S<endpoints[13]
    print(tag,'p bracket scaled by 1e8',top,top+1,'S',S.str(10))
q=Q(1,2**20)
certify('23_200',(Q(1,32)+q,Q(3,512)-q,-Q(3,8)-q),
        (Q(1,32)+2*q,Q(1,128)+q,-Q(3,8)-q),349,345,0,275836)
certify('3_20',(Q(1,1024),Q(1,64)+q,-Q(3,8)-q),
        (Q(1,32)+q,Q(1,256)+q,-Q(25,64)-q),338,352,35,521154)
