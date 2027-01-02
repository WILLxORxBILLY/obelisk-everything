"""Actual v3 replay. Full field reclamp before each archived step, one live device."""
from engine.coherent_bridge import conditional_relationship_protocol as cp
import numpy as np, json
from scipy.linalg import expm,expm_frechet
from scipy.integrate import solve_ivp
from scipy.optimize import minimize_scalar
from scipy.special import ndtr
from bounds import freeze

def envelope(g):
    def F(x):return (x-x**3)*np.cosh(x)**2
    def q(x):
        b=np.arctanh(np.sqrt(max(F(x),0)/g))
        return g*np.tanh(x)*np.tanh(b)-F(b)
    t=np.linspace(0,1,1001)
    i=max(range(len(t)),key=lambda k:q(t[k]))
    best=minimize_scalar(lambda x:-q(x),bounds=(max(0,t[i]-.002),min(1,t[i]+.002)),method='bounded',
                         options={'xatol':1e-12})
    return float(-best.fun)

def ideal(g,Q):
    def ode(t,x):
        a,b=x
        u,v=np.tanh(x)
        return [a-a**3+g*(1-u*u)*v*v,b-b**3+(1-v*v)*(Q+g*u*v)]
    t=np.linspace(0,25,251)
    r=solve_ivp(ode,[0,25],[-1,0],t_eval=t,rtol=1e-10,atol=1e-12,method='DOP853')
    assert r.success
    return [g,Q,*np.round(r.y[0],8)]

def device(g,commands,reset=False):
    s=cp.ConstitutiveMemorySystem("A",cp._cells(),cp.PAIRS,k0=6.,memory_coupling=1.,
        port_basis="native",roughness_scale="none",reference=cp.declared_reference(window=12),
        z0=0.,loop_coupling=g,excitation_capacity=256.)
    m=np.zeros(s.dim,complex)
    P=np.zeros_like(s.P_cl)
    s.set_gaussian_state(m,P)
    H=cp._hamiltonian(s)
    A=-s._drift_generator(np.zeros(3),H)
    v=s.dual_probe(0,1)
    bf=s.ports[0][1]
    D=np.vdot(bf,expm_frechet(.03*A,.03*s.templates[0],compute_expm=False)@v)
    phase=np.angle(D)
    base=(np.vdot(bf,expm(.03*A)@v)*np.exp(-1j*phase)).real
    rows=[]
    def totals():return np.array([s.drive_impulse,s.drive_energy,s.drive_delta_eta])
    def views():
        r=s.readout()
        return [r[k]['value'] for k in ('L2','L3','D')]
    for op in commands:
        x,y=op(rows) if callable(op) else op
        target=np.sqrt(8.)*np.array([[0.,0.],[1.,x],[1.,y]])
        f=s.clamp_correction(target)
        before=totals()
        signal=[]
        q=[]
        for i in range(830):
            s.drive(f-s.mean)
            if i==0:
                loaded=views()
                assert np.allclose(s.coactivity(),[0,8*x,8*y],atol=1e-10)
            s.step(.005,H=H)
            q.append(s.coactivity()*np.array([1,x,y]))
            if i%10==9:signal.append(s.z[0])
        assert np.max(np.abs(np.array(q)[:,0]))<.05
        assert np.min(np.array(q)[:,1:])>5 and np.max(np.array(q)[:,1:])<10
        s.return_to_reference(m,P,0,.005,H=H)
        assert s.eta<1e-18
        s.evolve_for(.3,.03,H=H)
        quiet=views()
        assert quiet[1] is None and s.eta<1e-18
        if reset:s.z[:]=0  # separate destructive control only
        z=s.z.copy()
        shot=s.read_shot(0,1,.03,0,.03,H=H,phase=phase)
        r=shot['y_pred']/np.sqrt(2)-base
        probe=views()
        s.return_to_reference(m,P,0,.005,H=H)
        assert s.eta<1e-18
        if g==2 and not reset:
            assert min(s.z*[x*y,x,y])>.8 and r*x*y>.007
        rows.append(dict(inputs=[x,y],z=z.tolist(),read=r,output=int(r<0),
                         peak_leak=float(np.max(np.abs(np.array(q)[:,0]))),
                         nominal_mistake=ndtr(-2*x*y*r),variance=shot['predictive_var'],
                         after=s.z.tolist(),impulse_energy_delta=(totals()-before).tolist(),
                         views=[loaded,quiet,probe],trace=signal))
    return rows

if __name__=='__main__':
    archive=json.load(open('matrices.json'))
    for k,w in freeze().items():assert np.allclose(archive[k],w,atol=1e-10,rtol=1e-10)
    schedule=[(1,1),(-1,1),(-1,-1),(1,-1)]
    strong=device(2,schedule)
    weak=device(.2,schedule)
    assert weak[1]['output']==0
    independent=device(0,schedule)
    reset=device(2,schedule,True)
    assert max(abs(r['read']) for r in reset)<1e-8
    ideal_curves=[ideal(.2,8),ideal(.7,8),ideal(.7,12),ideal(.8,8)]
    assert [np.sign(x[-1]) for x in ideal_curves]==[-1,-1,1,1]
    print(json.dumps(dict(strong=strong,weak=weak,independent=independent,reset=reset,
        ideal=ideal_curves,boundary=[[g,envelope(g)] for g in np.linspace(.566,.8,118)]),
        indent=2,allow_nan=False))
