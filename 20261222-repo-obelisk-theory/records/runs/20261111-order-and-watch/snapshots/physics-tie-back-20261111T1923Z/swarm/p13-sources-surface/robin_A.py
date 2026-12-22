"""Partial-current boundary condition for the diffusion approximation (as written in
Li et al. arXiv 2411.11887 eqs S.13-S.16, citing Contini et al. 1997):
 phi - 2 A D n.grad(phi) = 0,  A = (1 + 3 int_0^{pi/2} R(th) cos^2 th sin th dth)/(1 - 2 int_0^{pi/2} R(th) cos th sin th dth)
R(th) = unpolarised Fresnel reflectance seen from inside a medium of index n into index 1.
A = 1 for no internal reflection; A grows as the boundary reflects more (extrapolation length 2AD grows).
"""
import numpy as np
def fresnel(th,n):   # from medium n to medium 1
    s=n*np.sin(th); R=np.ones_like(th)
    ok=s<1; ct=np.sqrt(1-s[ok]**2); ci=np.cos(th[ok])
    rs=((n*ci-ct)/(n*ci+ct))**2; rp=((n*ct-ci)/(n*ct+ci))**2
    R[ok]=0.5*(rs+rp); return R
th=np.linspace(0,np.pi/2,200001)
for n in [1.0,1.33,1.4,1.5,2.0]:
    R=fresnel(th,n)
    I1=np.trapezoid(R*np.cos(th)*np.sin(th),th); I2=np.trapezoid(R*np.cos(th)**2*np.sin(th),th)
    A=(1+3*I2)/(1-2*I1)
    print(f"n={n}: hemispheric internal reflectance 2*I1={2*I1:.4f}, A={A:.4f}")
