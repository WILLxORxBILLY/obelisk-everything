"""Second solver. Read the charged netlist as R, C and channel elements.
Use ms, kOhm, mA, uF. Include leakage and independently perturbed parts.
"""
import json
import numpy as np
from scipy.integrate import solve_ivp
from pathlib import Path
from itertools import product

def value(s):
    if s.endswith('meg'):return float(s[:-3])*1e6
    return float(s.rstrip('kpun'))*{'k':1e3,'p':1e-12,'u':1e-6,'n':1e-9}.get(s[-1],1)
def check(x,y,t,seed):
    rng=np.random.default_rng(seed)
    rows=[l.split() for l in Path("Coast.cir").read_text().split('.control')[0].splitlines()[1:] if l[0]!='.']
    names=sorted({j for r in rows for j in r[1:3]}-{'0'})
    size=len(names)
    ind={n:i for i,n in enumerate(names)}
    z=np.zeros(size)
    C=np.zeros((size,size))
    G=np.zeros_like(C)
    edges=[]
    def outer(a,b):
        u=np.zeros(size)
        u[ind[a]]=1
        if b!='0':u[ind[b]]=-1
        return np.outer(u,u)
    for r in rows:
        label,a,b=r[:3]
        if label.startswith('M'):
            assert r[3:5]==['0','0']
            edges.append([ind[a],ind[b]])
        elif label.startswith('R'):
            v=value(r[3])/1e3
            if label.startswith('Rload'):v=rng.uniform(42,52)
            elif a not in ['tank','supply'] and label[1:].lower()==a:v*=rng.uniform(.985,1.015)
            G+=outer(a,b)/v
        elif label.startswith('C'):
            v=value(r[3])*1e6
            if label.startswith('Cload'):v=rng.uniform(.0001,.000123)
            if label.startswith('Cx'):v=rng.uniform(.10,.15)*1e-6
            if len(r)>4:z[ind[a]]=float(r[4].split('=')[1])
            C+=outer(a,b)*v
        else:raise ValueError(label)
    for key,active in [('x',x),('y',y),('q',t)]:
        for i in range(2):z[ind[key+str(i)]]=3.35*int(i==active)
    # A 1 GΩ shunt on every node plus 100 kΩ on the finite tank.
    G+=np.eye(size)*1e-6+outer('tank','0')/100
    assert np.linalg.eigvalsh(G).min()>0 and np.linalg.eigvalsh(C).min()>0
    inv=np.linalg.inv(C)
    out,gate=np.array(edges).T
    assert len(edges)==110
    beta=rng.uniform(1,2.1,len(edges))
    threshold=rng.uniform(1,1.2,len(edges))
    def flow(time,w,jac=False):
        u=w[:size]
        v=u[out]
        over=np.maximum(0,u[gate]-np.minimum(0,v)-threshold)
        s=np.minimum(abs(v),over)
        current=beta*s*(over-.5*s)*(1+.012*abs(v))*np.sign(v)
        loss=G@u+np.bincount(out,current,minlength=size)
        if jac:
            outjac=np.zeros((size+1,size+1))
            J=G.copy()
            np.add.at(J,(out,gate),beta*s*(1+.012*abs(v))*np.sign(v))
            np.add.at(J,(out,out),beta*((over-s+(v<0)*s)*(1+.012*abs(v))+.012*s*(over-.5*s)))
            outjac[:-1,:-1]=-inv@J
            outjac[-1,:-1]=loss+u@J
            return outjac
        return np.r_[-inv@loss,u@loss]
    def energy(u):return .5*u@C@u
    sol=solve_ivp(flow,(0,100),np.r_[z,0.],method='BDF',jac=lambda t,u:flow(t,u,True),atol=1e-9,rtol=1e-8,
                  t_eval=[1,10,95,100],max_step=.4)
    assert sol.success
    n=x*y
    for col,truth in zip(sol.y.T,[[n,None,None],[n,n^t,None],[n,n^t,t],[n,n^t,t]]):
        for pos,b in zip('ndr',truth):
            for j in range(2):
                vu=col[ind[pos+str(j)]]
                assert vu>2.4 if b==j else vu<.45
    delta=energy(z)-energy(sol.y[:-1,-1])
    loss=sol.y[-1,-1]
    assert abs(delta-loss)<.001 and loss>0
    return dict(word=[x,y,t],initial_uJ=energy(z),spent_uJ=delta,integral_uJ=loss,residual_uJ=delta-loss)
if __name__=='__main__':
    print(json.dumps([check(*w,sec+7501) for sec,w in enumerate(product(range(2),repeat=3))],indent=2))
