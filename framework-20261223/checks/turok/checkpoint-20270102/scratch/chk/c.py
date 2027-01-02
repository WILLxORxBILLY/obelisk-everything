# CPT vacuum: i psi' = (gamma tau sz + k sx) psi ; Bogoliubov sin^2(lambda) and mass
import numpy as np
from scipy.integrate import solve_ivp,quad
def beta2(k,T=40.):
    H=lambda t:np.array([[t,k],[k,-t]],complex)
    def ev(t,s):
        w,v=np.linalg.eigh(H(t));return v[:,1] if s>0 else v[:,0]
    y=solve_ivp(lambda t,y:-1j*(H(t)@y),(-T,T),ev(-T,1),rtol=1e-9,atol=1e-11).y[:,-1]
    return abs(np.vdot(ev(T,-1),y))**2
for k in (.2,.5,.8): print('k/sqrt(gamma)=',k,'numeric |beta|^2',round(beta2(k),5),' exp(-pi k^2)=',round(np.exp(-np.pi*k*k),5))
# n=sin^2(lambda/2)=(1-sqrt(1-e^{-pi x^2}))/2 ; delta=4n(1-n)=sin^2 lambda
n=lambda x:(1-np.sqrt(max(0,1-np.exp(-np.pi*x*x))))/2
I=quad(lambda x:4*np.pi*x*x*n(x),0,8)[0]
g=106.75;mpl=4.2e18
# ndm a^3 = 2 (2pi)^-3 I gamma^{3/2}; gamma=(m/mpl) sqrt(rho1); s=(2pi^2/45) g T^3, rho=(pi^2/30) g T^4
ratio=(np.pi**2/30*g)**.75/(2*np.pi**2/45*g)   # rho^{3/4}/s
target=9.7e-48/2.3e-38
m=(target*(2*np.pi)**3/(2*I*ratio))**(2/5)*mpl**(3/5)
print('I=',I,' m_dm = %.2e GeV (paper: 4.8e8)'%m)
