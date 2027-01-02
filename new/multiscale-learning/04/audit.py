"""Independent ODE using v3 port dyads. Numerical checks only. No external data."""
from circuit import U,H,b,commands,load,ramp
from engine.coherent_bridge import conditional_relationship_protocol as cp
from scipy.integrate import solve_ivp
from scipy.optimize import brentq
from pathlib import Path
import numpy as np, json
k=720000.
alpha=k/6
B=U[:,::2]
E=U[:,1::2]
S=np.array([np.outer(l,r)+np.outer(r,l) for l,r in zip(B.T,E.T)])
bare=-k*np.eye(18)-1j*H
rng=np.random.default_rng(20270103)
def read(name):return json.loads(Path(name+'.json').read_text())
def check_archive():
    dev=cp.ConstitutiveMemorySystem("A",cp._cells(),cp.PAIRS,k0=k,memory_coupling=alpha,
        port_basis="native",roughness_scale="none",reference=cp.declared_reference(window=12),
        z0=0.,loop_coupling=2.,excitation_capacity=256.)
    assert np.max(abs(cp._hamiltonian(dev)-H))<1e-9
    assert np.max(abs(np.stack([dev.port_vector(i) for i in range(6)],axis=1)-U))<1e-9
    for _ in range(64):
        z=rng.uniform(-3,3,3)
        w=rng.normal(size=18)+1j*rng.normal(size=18)
        expected=k*np.eye(18)-alpha*np.einsum('i,ijk->jk',np.tanh(z),S)
        assert np.max(abs(dev.generator(z)-expected))<1e-7
        assert np.max(abs(dev.constitutive_force(z,np.outer(w,w.conj())/alpha)-force(z,w,2)))<1e-9

def force(z,w,g):
    t=np.tanh(z)
    q=((B.T@w)*(E.T@w).conj()).real
    return z-z**3+(1-t*t)*(g*t[[1,2,0]]*t[[2,0,1]]+q)

def power(A,w):
    return (6/.83)*np.array([abs(.83*A-b@w)**2,.0315*abs(A)**2])

def integrate(state,T,drive,A=.43,g=2.,sample=False):
    def drift(t,y):
        w=y[:18]+1j*y[18:36]
        z=y[36:39]
        f=drive(t) if callable(drive) else drive
        dw=bare@w+alpha*(np.tanh(z)@(S@w))+k*(A*b+f)
        out=np.empty_like(y)
        out[:18],out[18:36],out[36:39]=dw.real,dw.imag,force(z,w,g)
        if sample:out[39]=sum(power(A,w))
        return out
    sol=solve_ivp(drift,[0,T],state,method='BDF',atol=2e-11,rtol=3e-9,dense_output=True)
    assert sol.success
    return sol.sol

def port(i,s,amp):return (B[:,i]+s*E[:,i])*(amp/np.sqrt(2))
def wire(u,v,nor=False,phase=(1,1,1),bias=18):
    if nor:return port(1,1,4.15*(u+v))*phase[0]+port(1,-1,bias)*phase[1]+port(2,1,3.25)*phase[2]
    return sum(port(i,(-1)**x,22 if x else 3.25)*phase[i] for i,x in enumerate([u,v],1))

def spice_check():
    data=np.array(read('spice')['trace'])
    state=np.r_[np.zeros(36),-1,-1,1]
    old=np.zeros(18)
    worst=np.zeros(5)
    for j,(x,y) in enumerate(commands):
        f=wire(int(x<0),int(y<0))
        for t,l,u,v in [(0,ramp,old,f),(ramp,8,f,f),(8,8+ramp,f,old),(8+ramp,9,old,old)]:
            if j==0 and t==0:u=f
            sol=integrate(state,l-t,lambda r:u+(v-u)*(r/(l-t)))
            state=sol(l-t)
            for row in data[(data[:,0]>=9*j+t)&(data[:,0]<9*j+l)]:
                p=sol(row[0]-9*j-t)
                diff=abs(np.r_[p[36:],power(.43,p[:18]+1j*p[18:36])]-row[1:6])
                worst=np.maximum(worst,diff)
    assert max(worst)<.0003,worst
    return worst.tolist()

def controls():
    out={}
    for name,bias,g,j in [('nominal',18,2,0),('unbiased',0,2,0),('decoupled',18,0,0),('cancelled',18,2,2)]:
        # Two asserted current sources with opposite phases sum to zero in the cancelled case.
        state=np.r_[np.zeros(36),1,1,1]
        y=integrate(state,8,wire(0,0,True,bias=bias),g=g)(8)
        out[name]=[j,*y[36:].tolist()]
    assert out['nominal'][1]<-1 and out['unbiased'][1]>1 and out['decoupled'][1]>0
    assert out['cancelled'][1]<-1
    return out

def sampled():
    # Never reinitialize the 39 physical coordinates. Only marks reach the finite controller.
    table=read('counter')['table']
    native=read('native')['turns']
    state=np.r_[np.zeros(36),1,-1,-1]
    results=[]
    def gate(u,v,nor):
        nonlocal state
        phase=np.exp(2j*np.pi*rng.random(4))
        A=phase[3]*.43
        sol=integrate(np.r_[state,0.],4096,wire(u,v,nor,phase),A,sample=True)
        labels=''
        level=16
        t=hazard=0.
        while 0<level<32:
            hazard+=rng.exponential()
            t=brentq(lambda r:sol(r)[39]-hazard,t,4096)
            p=sol(t)
            rates=power(A,p[:18]+1j*p[18:36])
            bit=int(rng.random()*sum(rates)>=rates[0])
            labels+=str(bit)
            if len(labels)>32:level=table[f'u{level}b{bit}']
        state=p[:39].copy()
        answer=int(level==32)
        assert sum(2*int(a)-1 for a in labels[32:])==32*answer-16
        results.append(dict(inputs=[u,v],operation='NOR' if nor else 'XOR',marks=labels,
                            decision=answer,time=round(t,4),receiver=round(state[36],6)))
        return answer
    rows=[]
    for x,y,t,_,_ in native.values():
        n=gate(1-x,1-y,True)
        d=gate(n,t,False)
        r=gate(n,d,False)
        rows.append([x,y,t,n,d,r])
    assert sorted(native.values())==sorted(row[:3]+row[4:] for row in rows)
    assert sorted(rows)==sorted(read('chain')['rows'])
    return results

if __name__=='__main__':
    check_archive()
    checks=spice_check()
    tests=controls()
    history=sampled()
    print(json.dumps(dict(errors=checks,controls=tests,history=history,
                    clicks=sum(len(r['marks']) for r in history)),indent=2))
