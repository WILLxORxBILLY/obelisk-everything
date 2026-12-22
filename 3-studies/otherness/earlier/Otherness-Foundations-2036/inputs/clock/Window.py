"""The optimal hybrid tariff at n=8. Rational enclosures throughout."""
from fractions import Fraction as F
from Check import decision
if not __debug__:
    raise RuntimeError("Turn assertions on.")

def unit_log(u):
    assert 1<=u<=2
    z=(u-1)/(u+1)
    r=sum(F(2)*z**m/m for m in range(1,50,2))
    return r,r+2*z**51/(51*(1-z*z))

L,U=unit_log(F(2))
def log2_bounds(a):
    j=a.bit_length()-1
    r,s=unit_log(F(a,2**j))
    return j+r/U,j+s/L

def deficit2(f):
    y=4*f*(1-f)
    # The binary entropy deficit is sum y^j/[2j(2j-1)] in nats.
    s=sum(y**j/(2*j*(2*j-1)) for j in range(1,7))
    return s/U,(s+y**7/(1-y))/L


def interval_text(I,precision=19):
    a,b=I
    scale=10**precision
    assert a<=b
    def fmt(m):
        return f"{m//scale}.{m%scale:0{precision}d}"
    return "["+fmt((a*scale)//1)+", "+fmt(-((-b*scale)//1))+"]"

def window(N,R):
    print("N =",N,"R =",R)
    assert decision(F(N))[0]==R
    assert decision(F(N)*10000/9999)[0]>R
    a,b=9999*10**16,10**20
    while b>a+1:
        mid=(a+b)//2
        if decision(F(N*10**20,mid))[0]>R:
            a=mid
        else:
            b=mid
    D=N+1
    betas=(F(a,10**20),F(b,10**20))
    print("minimal signal",interval_text(betas,20))
    freeF=tuple((1+N*x)/D for x in betas)
    lockedF=tuple(1-(1-x)/(1+(F(4,3)-F(D,N))*(1-x)) for x in freeF)
    for f,B0 in zip(lockedF,betas):
        y=(4*f-1)/3
        assert D//4-1+3*D//4/y==N/B0
        assert 1-y*y<F(1,3750)
    def cost(I):
        return 1-deficit2(I[0])[1],1-deficit2(I[1])[0]
    free,lock=cost(freeF),cost(lockedF)
    print("unbilled setting",interval_text(free))
    print("fixed reader",interval_text(lock))
    diff=lock[0]-free[1],lock[1]-free[0]
    assert diff[0]>0
    print("extra entropy per row",interval_text(diff,21))
    k=(D.bit_length()-1)//2
    d=2**k
    assert freeF[0]>F(4*(d-1),d*d)
    g,h=log2_bounds(d-1)
    right=k-(1-freeF[0])*d*h/(d-2),k-(1-freeF[1])*d*g/(d-2)
    for e in [free,lock]:
        A=2*(k-1)/(right[1]-e[0]),2*(k-1)/(right[0]-e[1])
        B=2/e[1],2/e[0]
        assert 2<A[0]<A[1]<B[0]
        print("switches",interval_text(A,17),interval_text(B,17))
    print("minimum free-settings alphabet",N//3)
for N,R in [(15,607),(63,10737),(255,175927)]:
    window(N,R)
print("All directed enclosures passed.")

