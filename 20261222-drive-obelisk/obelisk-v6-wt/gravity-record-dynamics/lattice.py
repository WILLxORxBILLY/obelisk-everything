"""Independent finite experiment. Evolution receives luminosity and signed charge.
The closed-form exterior enters only the scoring functions. Units κ=1.
"""
from functools import lru_cache
import numpy as np
import math
I=np.eye(2,dtype=complex)
P=(I,np.array([[0,1],[1,0]]),np.array([[0,-1j],[1j,0]]),np.diag([1,-1]))
R=range(4)
def lorentz(U):
    return np.array([[np.trace(P[i]@U@P[j]@U.conj().T).real/2 for j in R] for i in R])
def K(i):
    x=np.zeros((4,4)); x[0,i]=x[i,0]=1
    return x

def shear_pack(g,h):
    y=math.sqrt(h)
    d=g[1,1]
    z=(d-1)/y
    x=(g[0,1]-z)/d
    w=(g[1,0]-y)/d
    U=lambda x: np.array([[1,x],[0,1]],complex)
    L=lambda y: np.array([[1,0],[y,1]],complex)
    W=U(x)@L(y)@U(z)@L(w)
    assert np.max(np.abs(W-g))<2e-14
    return W

def driver(v,sign,plateau=False):
    x=np.clip(v/30,0.,1.)
    u=x**3*(10-15*x+6*x*x)
    speed=x*x*(1-x)**2
    if plateau:
        y=np.clip(v/15,0.,1.)
        return 2*speed,sign*y**3*(10-15*y+6*y*y),sign*2*y*y*(1-y)**2
    return 2*speed, sign*u, sign*speed

class Mesh:
    def __init__(self,h,sign,plateau=False):
        self.plateau=plateau
        self.h=h
        self.sign=sign
    @lru_cache(None)
    def f(self,v,r):
        # Midpoint integration from flat initial data. The staggered time mesh
        # reaches every evaluation point exactly, including link midpoints.
        if v<=0: return 1.
        n=round(v*2/self.h)
        dt=v/n
        ell,q,dq=driver((np.arange(n)+.5)*dt,self.sign,self.plateau)
        flux=(ell-q*dq/r)/r**2
        assert np.min(flux)>=-1e-15
        return 1-r*dt*float(np.sum(flux))
    def f_r(self,v,r):
        h=self.h
        return (self.f(v,r+h)-self.f(v,r-h))/(2*h)
    def angular_residual(self,v,r,gain=1.):
        h=self.h
        f=self.f(v,r)
        lhs=(self.f(v,r+h)-2*f+self.f(v,r-h))/(2*h*h)+(1-f)/(r*r)
        return lhs-gain*(driver(v,self.sign,self.plateau)[1]/r**2)**2
    def potential(self,v,r):
        return driver(v,self.sign,self.plateau)[1]/r
    @lru_cache(None)
    def link(self,start,axis):
        # Backward link maps the frame at the end to that at the start.
        # All faces use this same edge and its exact inverse.
        h=self.h
        y=np.array(start,dtype=float)
        y[axis]+=h/2
        v,r,t,p=y
        f=self.f(v,r)
        a,b=(1+f)/2,(1-f)/2
        # K_j ↔ σ_j/2, J_j ↔ -i σ_j/2, with J_j x = e_j cross x.
        O=(self.f_r(v,r)*P[1]/4,0*I,(-b*P[2]-1j*a*P[3])/2,
            (np.sin(t)*(-b*P[3]+1j*a*P[2])-1j*np.cos(t)*P[1])/2)[axis]
        g=np.linalg.solve(I-h*O/2,I+h*O/2)
        phase=self.potential(v,r) if axis==0 else 0.
        return np.exp(1j*phase*h)*shear_pack(g,h)
    def face(self,y,i,j):
        a,b=np.array(y),np.array(y)
        a[i]+=self.h; b[j]+=self.h
        A=self.link(y,i)@self.link(tuple(a),j)
        B=self.link(y,j)@self.link(tuple(b),i)
        return A@np.linalg.inv(B)
    def observe(self,v,r):
        y=(float(v),float(r),math.pi/2,0.)
        f=self.f(v,r)
        a,b=(1+f)/2,(1-f)/2
        frame=np.eye(4)
        frame[:2,:2]=np.array([[a,b],[b,a]])/np.sqrt(f)
        def from_plaquette(W,area):
            return np.linalg.solve(frame,(lorentz(W)-np.eye(4))@frame)/area
        W=self.face(y,0,1)
        V=self.face(y,0,2)
        U=from_plaquette(W,self.h**2)
        T=from_plaquette(V,r*np.sqrt(f)*self.h**2)
        odd=np.angle(np.linalg.det(W))/(2*self.h**2)
        C=U@T-T@U
        # Also test all faces and a closed determinant cube, including azimuth.
        for i in R:
            for j in range(i):
                Z=self.face(y,i,j)
                assert abs(abs(np.linalg.det(Z))-1)<1e-13
                assert np.max(abs(Z@self.face(y,j,i)-I))<2e-13
        cube=1.+0j
        for i,j,k in [(0,1,2),(1,2,0),(2,0,1)]:
            yp=np.array(y)
            yp[k]+=self.h
            cube*=np.linalg.det(self.face(tuple(yp),i,j))/np.linalg.det(self.face(y,i,j))
        assert abs(cube-1)<2e-13
        return odd,U,T,C

def evaluate():
    print('κ = 1. Columns are raw outputs at v = 36 and r = 10 for the positive pulse.')
    print('h          odd field    radial       transverse   commutator12   max angular residual')
    errs=[]
    for h in (1/4,1/8,1/16,1/32,1/64):
        tests=[]
        for sign in (1,-1,0):
            mesh=Mesh(h,sign)
            residual=max(abs(mesh.angular_residual(v,r)) for v in (9,15,25,36) for r in (10,20))
            for r in (10,20):
                E,U,T,C=mesh.observe(36,r)
                # Forecasts for a final unit mass. No target values enter Mesh.
                A=2/r**3-1.5*sign**2/r**4
                B=-1/r**3+.5*sign**2/r**4
                assert abs(mesh.f(36,r)-(1-2/r+.5*sign**2/r**2))<4*h**3*1e-6
                if sign==1 and r==10:
                    tests.append(np.array([E,U[0,1],T[0,2],C[1,2]]))
                    print('%-10g %.9f  %.9f  %.9f  %.10e  %.4e'%
                       (h,E,U[0,1],T[0,2],C[1,2],residual))
                    errs.append((abs(E-1/r**2),np.max(abs(U-A*K(1))),
                                np.max(abs(T-B*K(2))),abs(C[1,2]-A*B),residual))
                if sign==-1 and r==10:
                    assert np.max(abs(tests[0]-[-E,U[0,1],T[0,2],C[1,2]]))<2e-11
                assert abs(E-sign/r**2)<1.1*h/r**3
                assert abs(U[0,1]-A)<4*h/r**4
                assert abs(T[0,2]-B)<3*h/r**4
                assert abs(C[1,2]-A*B)<15*h/r**7
            pre=mesh.observe(-1,10)
            assert max(abs(pre[0]),*(np.max(abs(x)) for x in pre[1:]))<1e-10
        mesh.link.cache_clear()
        mesh.f.cache_clear()
    print('forecast   .010000000  .001850000  -.000950000  -1.7575000000e-06  0')
    ratios=np.array(errs[0])/np.array(errs[-1])
    assert np.min(ratios)>10.
    print('Absolute error reduction factors:',np.round(ratios,2))
    print('Checked ± and neutral pulses, two radii, flat control, 6 faces, reversal and determinant closure')
    print('Unequal gains at v=15,r=10. Predicted angular residual limit −0.000025.')
    for h in (.25,1/16,1/64):
        mesh=Mesh(h,1)
        residual=mesh.angular_residual(15,10,gain=2)
        print('h =',h,'residual',residual)
        assert abs(residual+2.5e-5)<2e-5*h*h
    # Second history. Charge finishes changing at v=15 although energy keeps entering.
    for sign in (-1,1):
        mesh=Mesh(1/64,sign,True)
        assert driver(25,sign,True)[2]==0 and driver(25,sign,True)[0]>0
        assert driver(10,sign,True)[2]!=0
        rset=(10,14,20)
        plateau=np.array([-r*(mesh.f(25,r)-mesh.f(15,r)) for r in rset])
        assert np.ptp(plateau)<2e-8
        residual=max(abs(mesh.angular_residual(t,r)) for r in rset for t in (10,15,25))
        assert residual<8e-9
        print('Constant-charge stage sign',sign,'at radii',rset,'−r Δf',plateau,'angular err',residual)
    mesh.f.cache_clear()
    mesh.link.cache_clear()
if __name__=='__main__':
    evaluate()
