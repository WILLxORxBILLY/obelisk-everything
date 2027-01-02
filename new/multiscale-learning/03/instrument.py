"""The controller sees threshold bits. State telemetry is for a separate post-run audit."""
import numpy as np
from engine.coherent_bridge import conditional_relationship_protocol as cp
from pathlib import Path
import json, math

class Device:
    def __init__(self,g=2,seed=314159):
        self.s=s=cp.ConstitutiveMemorySystem("A",cp._cells(),cp.PAIRS,k0=6.,memory_coupling=1.,
            port_basis="native",roughness_scale="none",reference=cp.declared_reference(window=12),
            z0=0.,loop_coupling=g,excitation_capacity=256.)
        self.H=cp._hamiltonian(s)
        self.U=np.stack([s.port_vector(i) for i in range(6)],axis=1)
        frozen=json.loads(Path('matrices.json').read_text())
        for a,k in [(self.U,'U'),(self.H,'H')]:
            assert np.max(np.abs(a-frozen[k]))<1e-9
        s.set_gaussian_state(np.zeros(s.dim,complex),np.zeros_like(s.P_cl))
        self.rng=np.random.default_rng(seed)
        self.bitlog=[]
        self.audit=[]
    def write(self,x,y):
        s=self.s
        # Only the two local port pairs get commands. There is no receiver term.
        f=sum((1.4 if a==1 else 9.6)*(s.port_vector(i)+a*s.port_vector(i+1))
              for i,a in [(2,x),(4,y)])
        rise=[sum(math.comb(12,j) for j in range(i+1))/2048 for i in range(12)]
        for i,w in enumerate(rise+[2.]*2400+[2.-a for a in rise]):
            s.drive(((-1)**i*w)*f)
            s.step(.002,H=self.H)
        s.evolve_for(6,.04,H=self.H)
        self.audit.append(dict(input=[x,y],z=s.z.tolist(),residual=float(np.linalg.norm(s.mean)),samples=[]))
    def tap(self,amp=4.5):
        s=self.s
        s.drive(amp*(s.port_vector(0)+s.port_vector(1)))
        s.evolve_for(.11,.01,H=self.H)
        s.drive(3.035*s.native_port(1))
        # The non-null RNG requests an actual outcome. No predicted-mean field is read.
        ztap=float(s.z[0])
        raw=s.read_shot(0,0.,0.,0.,.01,H=self.H,rng=self.rng)['y']
        b=int(raw>0)
        self.bitlog.append(b)
        s.evolve_for(6,.04,H=self.H)
        self.audit[-1]['samples'].append([ztap,float(s.z[0]),float(np.linalg.norm(s.mean))])
        return b
    def stats(self):
        s=self.s
        return dict(steps=s.constitutive_steps,taps=s.telemetry.passive_port_reads,
                    impulse=s.drive_impulse,energy=s.drive_energy,delta=s.drive_delta_eta)
def decide(tap,table):
    state=10
    while 0<state<20:
        observed=tap()
        state=table[f'u{state}b{observed}']
    return int(state==20)

def operate(commands):
    table=json.loads(Path('counter.json').read_text())['table']
    d=Device()
    rows=[]
    for command in commands:
        x,y=command(rows)
        d.write(x,y)
        start=len(d.bitlog)
        result=decide(d.tap,table)
        rows.append(dict(output=result,bits=''.join(map(str,d.bitlog[start:]))))
    # The following checks see internal states only after the controller has finished.
    for a in d.audit:
        x,y=a['input']
        assert np.max(abs(np.array(a['z'])-np.array([x*y,x,y])*1.17114618371457))<1e-7
        assert a['residual']<1e-8
        for u,w,r in a['samples']:
            assert u>.1 and abs(w-x*y*1.17114618371457)<1e-7 and r<1e-8
    return rows,d.stats(),d.audit
