import cmath, math, random
random.seed(1)
def c(): return complex(random.uniform(-2,2),random.uniform(-2,2))
# --- wave checks
k=1.7; w=2.3
for trial in range(5):
    A,B=c(),c(); xi=random.uniform(0,3)
    psi=A*cmath.exp(-1j*k*xi)+B*cmath.exp(1j*k*xi)
    dpsi=1j*k*(-A*cmath.exp(-1j*k*xi)+B*cmath.exp(1j*k*xi))
    pin=0.5*(psi+(1j/k)*dpsi); pout=0.5*(psi-(1j/k)*dpsi)
    assert abs(pin-A*cmath.exp(-1j*k*xi))<1e-12 and abs(pout-B*cmath.exp(1j*k*xi))<1e-12
    J=(psi.conjugate()*dpsi).imag
    assert abs(J-k*(abs(pout)**2-abs(pin)**2))<1e-12
    XY=dpsi/psi; X,Y=XY.real,XY.imag
    assert abs(J-abs(psi)**2*Y)<1e-12
    jin,jout=k*abs(pin)**2,k*abs(pout)**2
    R=pout/pin
    r1=(jin-jout)/(jin+jout); r2=-2*k*Y/(k*k+X*X+Y*Y); r3=(1-abs(R)**2)/(1+abs(R)**2)
    assert abs(r1-r2)<1e-12 and abs(r1-r3)<1e-12
    # surface condition equivalence
    assert abs((1+R)*dpsi-(-1j*k*(1-R)*psi))<1e-10
# direction of travel: phase of A e^{-ik xi - i w m} constant along xi = -(w/k) m -> moves toward -xi (toward cone)
print("travel speed of A-part along xi:", -w/k)
# real-field energy flux S = -c^2 u_t u_x averaged vs Im(psi* psi_x)
cc=w/k; A,B=c(),c(); xi=0.4; N=4000; S=0
for i in range(N):
    m=2*math.pi/w*i/N
    f=lambda x: (A*cmath.exp(-1j*k*x)+B*cmath.exp(1j*k*x))*cmath.exp(-1j*w*m)
    h=1e-6
    ux=((f(xi+h)-f(xi-h))/(2*h)).real
    ut=(-1j*w*f(xi)).real
    S+=-cc*cc*ut*ux/N
psi=A*cmath.exp(-1j*k*xi)+B*cmath.exp(1j*k*xi); dpsi=1j*k*(-A*cmath.exp(-1j*k*xi)+B*cmath.exp(1j*k*xi))
print("avg energy flux", S, " (c^2 w/2) Im:", cc*cc*w/2*(psi.conjugate()*dpsi).imag)
# incoherent own: psi_out = R psi_in + O e^{i phi}, average over phi
A=c(); R=0.6*cmath.exp(0.7j); O=0.9; xi=0.0
rat=[];jin_s=jout_s=0
for i in range(2000):
    ph=2*math.pi*i/2000
    pin=A; pout=R*A+O*cmath.exp(1j*ph)
    jin_s+=k*abs(pin)**2/2000; jout_s+=k*abs(pout)**2/2000
    psi=pin+pout; dpsi=1j*k*(-pin+pout); XY=dpsi/psi
    rat.append(-2*k*XY.imag/(k*k+abs(XY)**2))
print("own incoherent: averaged ratio", (jin_s-jout_s)/(jin_s+jout_s), " (1-|R|^2)/(1+|R|^2)=",(1-abs(R)**2)/(1+abs(R)**2), " mean of pointwise -2kY/..:", sum(rat)/len(rat))
print("|A|^2=",abs(A)**2,"(1-rho)I - own =", k*((1-abs(R)**2)*abs(A)**2-O**2))
