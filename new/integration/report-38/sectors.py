"""Integer and rational spectral controls. No Hilbert spaces of order k are allocated."""
from fractions import Fraction as R
from bridge import write
from math import prod
D=256
d=32
t=R(1,D)
v=R(18495,65535)
ell=R(18495,D**2)
C=R(3,D*8)
U=R(135,D*d)
J=R(1,8)-t/d
def minimum(n,q):
    a,b=divmod(n,q)
    return R(q*a*(a-q)+b*(2*a+1-b),n*(n-1))
def by_rows(n,q):
    m,b=divmod(n,q)
    return R(sum(h*(h-2*i-1)for i,h in enumerate([m+1]*b+[m]*(q-b))),n*(n-1))
def delta(n,q=d):
    f=minimum(n,q)
    return (1-q*f)/(q-f)
def twirl():
    n=1162
    f=minimum(n,d)
    # Inner 16 by 2 split
    a=sum((1+s*f)/2*R(2+s*16,d+s) for s in [-1,1])
    e=sum((1+s*f)/2*R(16+s*2,d+s) for s in [-1,1])
    p=(t-f)/(a-f)
    g=1-p+p*e
    score=v*(f-t*g)
    assert f<t<a and 0<p<1 and score<0 and minimum(n+1,d)>t
    assert (1-p)*f+p*a==t
    return dict(order=n,f=f,a=a,e=e,p=p,g=g,score=score,nextFloor=v*(minimum(n+1,d)-t))
def bank(n,r):
    f=minimum(n,d)
    h=delta(n)
    c=1/(1-h/d)
    assert c==d*(d-f)/(d*d-1)
    # Records are [full input swap minus 1/256, symmetric input comparison, product defect].
    main=(-c*h*J,-c*h*U,c*(C-h*ell))
    if r==4:
        # Full input correction, using the identity-purifying 8 and a spectator 4.
        a=R(1,8)-t
        b=R(135,D*(d+1))
        k=R(4,1)
        assert U/J==b/a
    else:
        a=b=1-t
    high=(a,b,b*minimum(n,r))
    low=(R(1,16)-t,0,0)
    y=-main[1]/b
    z=(-main[0]-a*y)/low[0]
    mass=1+y+z
    assert y>0 and (z==0 if r==4 else z>0)
    assert main[0]+a*y+z*low[0]==main[1]+b*y==0
    m=main[2]+high[2]*y
    assert m==c*(C-h*(ell-U*minimum(n,r)))
    if r==4:assert c*h/d==y/(d+1)
    return dict(n=n,r=r,mu=f,delta=h,main=main,high=high,low=low,weights=[1/mass,y/mass,z/mass],score=m/mass)
def serial(z):
    if isinstance(z,R):return str(z)
    if isinstance(z,(tuple,list)):return [serial(x)for x in z]
    if isinstance(z,dict):return {k:serial(x) for k,x in z.items()}
    return z
def run():
    for q in [4,8,28,32]:
        vals=[minimum(n,q)for n in range(2,6401)]
        assert vals==sorted(vals)
        assert all(by_rows(n,q)==a for n,a in enumerate(vals,2))
    print('twirl',twirl())
    ends={4:6067,8:6116,28:6149}
    paths={}
    for r,n in ends.items():
        a,b=bank(n,r),bank(n+1,r)
        print('repair',r,n,a['score'],b['score'])
        assert a['score']<0<b['score']
        assert all(bank(j,r)['score']<0 for j in range(32,n+1))
        paths[str(r)]=dict(last=a,next=b)
    extra={}
    for r in range(8,29):
        a=next(j for j in range(6116,6160)if bank(j+1,r)['score']>0)
        assert bank(a,r)['score']<0
        extra[str(r)]=a
    A=R(17,4)+t
    y=A*(1-t)/(1+t)
    assert R(1,4)-t < y < R(17,4)-t
    chart=[dict(k=j,mu=minimum(j,32),s=[bank(j,r)['score'] for r in (4,8,28)])for j in range(6000,6201)]
    write('sectors',serial(dict(twirl=twirl(),two=-(1-t)*A,ends=paths,allRanks=extra,chart=chart)))
if __name__=='__main__':run()
