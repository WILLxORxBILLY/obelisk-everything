import numpy as np
from scipy.integrate import solve_ivp
rng=np.random.default_rng(7)
def herm(x): return x.reshape(2,2)
worst=1
for trial in range(12):
    A=[rng.normal(size=(2,2))+1j*rng.normal(size=(2,2)) for _ in range(6)]
    c=rng.normal(size=4); C0=np.array([[1,0],[0,0]],complex)  # rank-one arrival
    def rhs(t,y):
        J=(y[:4]+1j*y[4:]).reshape(2,2); J=(J+J.conj().T)/2
        tr=np.trace(J).real
        T=A[0]*(1+np.sin(3*t)+J[0,1]*5)          # depends on J
        K=A[1]*(J[0,0]-J[1,1])*3+A[2]*np.cos(t)
        B1=A[3]*(1+10*J[1,0]); B2=A[4]*tr
        C=C0*(1+np.cos(5*t))**2
        d=T@C@T.conj().T-(K@J+J@K.conj().T)
        for B in (B1,B2):
            d+=B@J@B.conj().T-0.5*(B.conj().T@B@J+J@B.conj().T@B)
        d=d.reshape(-1); return np.concatenate([d.real,d.imag])
    def big(t,y): return 1e4-np.abs(y).max()
    big.terminal=True
    v=rng.normal(size=2)+1j*rng.normal(size=2); v/=np.linalg.norm(v)
    J0=np.outer(v,v.conj())*0.3   # start on the cone's side
    y0=J0.reshape(-1); y0=np.concatenate([y0.real,y0.imag])
    s=solve_ivp(rhs,(0,0.6),y0,method="LSODA",rtol=1e-9,atol=1e-12,events=big)
    print(trial, s.status, s.t[-1], flush=True)
    for k in range(s.y.shape[1]):
        J=(s.y[:4,k]+1j*s.y[4:,k]).reshape(2,2); J=(J+J.conj().T)/2
        m=np.linalg.eigvalsh(J)[0]/max(1e-300,np.trace(J).real)
        worst=min(worst,m)
print("worst min-eig/trace over 40 adversarial runs:",worst)
