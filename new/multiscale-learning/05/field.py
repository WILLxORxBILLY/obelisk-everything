"""Co-rotating solve using the historical dyads, including a reciprocal finite RC load."""
import json
from pathlib import Path
import numpy as np
from engine.coherent_bridge import conditional_relationship_protocol as cp
from scipy.integrate import solve_ivp
data=json.loads(Path('matrices.json').read_text())
U,H=(np.array(data[n]) for n in ['U','H'])
I=np.eye(18)
C=U@np.kron(np.eye(3),np.array([[1,1],[1,-1]])/np.sqrt(2))
A=6*I+1j*(H-510*I)
G=C.T@np.linalg.solve(A,C)
L,R=U[:,::2],U[:,1::2]
def dyad(w,t):
    return L@(t*(R.T@w))+R@(t*(L.T@w))
def force(w,z):
    t=np.tanh(z)
    return z-z**3+(1-t*t)*(2*t[[1,2,0]]*t[[2,0,1]]+((L.T@w)*(R.T@w).conj()).real)
def verify():
    s=cp.ConstitutiveMemorySystem("A",cp._cells(),cp.PAIRS,k0=6.,memory_coupling=1.,
        port_basis="native",roughness_scale="none",reference=cp.declared_reference(window=12),
        z0=0.,loop_coupling=2.,excitation_capacity=256.)
    assert np.max(abs(cp._hamiltonian(s)-H))<1e-9
    assert np.max(abs(np.stack([s.port_vector(i) for i in range(6)],axis=1)-U))<1e-9
    rng=np.random.default_rng(501)
    for _ in range(32):
        z=rng.uniform(-4,4,3)
        w=rng.normal(size=18)+1j*rng.normal(size=18)
        assert max(abs(s.generator(z)@w-6*w+dyad(w,np.tanh(z))))<1e-8
        assert max(abs(s.constitutive_force(z,np.outer(w,w.conj()))-force(w,z)))<1e-9
def command(kind,x,y):
    if kind=='AND':return np.array([0,0,5,3.2*(x+y),4,0])
    return np.array([0,0,4*(1-x),4*x,4*(1-y),4*y])
def env(t):
    if t<16:return .5-.5*np.cos(np.pi*t/16)
    if t<32:return 1
    if t<48:return .5+.5*np.cos(np.pi*(t-32)/16)
    return 0
def simulate():
    rng=np.random.default_rng(505)
    st=np.r_[np.zeros(36),1.,-1.,1.,-1.]
    rows=[]
    for kind in ['AND','XOR']:
        for x,y in [(1,1),(0,1),(1,0),(0,0)]:
            y0=command(kind,x,y)
            # Every used channel may have a different static phase and gain.
            a=y0/np.diag(G)*np.exp(2j*np.pi*rng.random(6))*rng.uniform(.99,1.01,6)
            F=C@a
            def drift(t,u):
                w=u[:18]+1j*u[18:36]
                z=u[36:39]
                v=u[39]
                dw=-A@w+dyad(w,np.tanh(z))+env(t)*F
                dz=force(w,z)
                dz[0]+=.004*(v-z[0])
                res=np.empty_like(u)
                res[:18],res[18:36],res[36:39],res[39]=dw.real,dw.imag,dz,z[0]-v
                return res
            grid=np.arange(0,561)/10
            sol=solve_ivp(drift,(0,56),st,t_eval=grid,method='BDF',atol=1e-8,rtol=1e-7)
            assert sol.success
            st=sol.y[:,-1]
            sign=(-1)**(x*y if kind=='AND' else x^y)
            assert min(sol.y[36,320:]*sign)>1.1 and min(sol.y[39,360:]*sign)>.96
            trace=np.column_stack([grid,sol.y[36:].T,np.linalg.norm(sol.y[:36],axis=0)])
            rows.append(dict(op=kind,x=x,y=y,answer=int(st[-1]<0),
                             drive=float(np.linalg.norm(F)),trace=trace[::2].round(5).tolist()))
    return rows
if __name__=='__main__':
    verify()
    print(json.dumps(simulate(),separators=(',',':')))
