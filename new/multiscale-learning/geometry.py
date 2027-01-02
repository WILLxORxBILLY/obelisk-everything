"""Declared split-pulse experiment, archived protocol replay and moving-frame witness."""
import json
import numpy as np
from numpy.linalg import norm
from scipy.linalg import expm
from engine.coherent_bridge import code_interface as ci
from engine.coherent_bridge import conditional_relationship_protocol as cp
from engine.coherent_bridge.constitutive_memory import ConstitutiveMemorySystem, loop_product_force
from engine.coherent_bridge.l3_mpc import motion_factor

def sector(p,u,gamma=.2,reset=False):
    # Extension: two triangular pulses of the installed force, not engine.step.
    s = ConstitutiveMemorySystem('A',cp._cells(),cp.PAIRS,k0=6.,memory_coupling=1.,
        port_basis='native',roughness_scale='none',reference=cp.declared_reference(window=12),
        z0=0.,loop_coupling=gamma,excitation_capacity=64.)
    s.set_gaussian_state(np.zeros(s.dim,complex),np.zeros_like(s.P_cl))
    targets = [[0,0],[1,(-1)**p],[1,(-1)**u]]
    f = s.clamp_correction(targets)
    def read():
        r = s.readout()
        return [r[k]['value'] for k in ('L2','L3','D')]
    s.drive(f)
    loaded = read()
    assert np.allclose(s.coactivity(),[0,(-1)**p,(-1)**u],atol=1e-10)
    # Forward memory kick on the two active pairs. Inverse will evaluate at z=0 again.
    q = s.force_decomposition(z=np.zeros(3))['field_induced']
    s.z[1:] += q[1:]
    s.drive(-f)
    quiet = read()
    assert s.eta < 1e-18 and quiet[1] is None
    def loop():
        return loop_product_force(np.array([0.,*s.z[1:]]),gamma)[0]
    assert abs(loop()-s.constitutive_force(s.z,s.R)[0])<1e-10
    s.z[0] += loop()
    if reset:
        s.z[:] = 0
    assert np.allclose(s.generator(),s.generator().conj().T)
    # Zero and unit port targets on a common probe. Subtract the empty-apparatus drift.
    probe = s.clamp_correction([[1,0],[0,0],[0,0]])
    s.drive(probe)
    signal = np.vdot(s.ports[0][1], (s.generator(np.zeros(3))-s.generator()) @ s.mean).real
    ideal = 0 if reset else (-1)**(p^u)*np.tanh(gamma*np.tanh(1.)**2)
    assert abs(signal-ideal)<1e-10
    probe_view = read()
    s.drive(-probe)
    stored = list(s.z)
    if not reset:
        s.z[0] -= loop()
        s.drive(f)
        s.z[1:] -= s.force_decomposition(z=np.zeros(3))['field_induced'][1:]
        s.drive(-f)
        assert norm(s.z)+norm(s.mean)<1e-10
    return dict(p=p,u=u,write=loaded,quiet=quiet,probe=probe_view,z=stored,signal=signal,
                write_norm=norm(f),probe_norm=norm(probe),total_impulse=s.drive_impulse,
                dimension=s.dim,capacity=s.excitation_capacity)


def path():
    # A two-mode frame rotating into two unused interior modes. Exact propagator
    # in rotating coordinates compared with independent code-interface residuals.
    speed = .8
    I = np.eye(2)
    O = np.zeros((2,2))
    S = np.diag([.7,1.3])
    H = np.array([[.2,.4],[.4,-.1]])
    b = np.vstack((S,O))
    db = np.vstack((O,speed*S))
    W = ci.polar_parts(b)['W']
    omega = np.zeros((6,6))
    omega[:4,:4] = np.block([[O,-speed*I],[speed*I,O]])
    a = np.array([1.,0.])
    records = []
    for correction in (0.,.5,1.):
        K0 = ci.moving_frame_generator(b,db,H,False)
        K = K0 + correction*(ci.moving_frame_generator(b,db,H)-K0)
        defect = norm(K@W-W@H-1j*omega@W,2)
        assert abs(defect-(1-correction)*speed/np.sqrt(2))<1e-12
        for t in np.linspace(0,3,61):
            # independently reconstruct B and the frame at time t
            rot = expm(t*omega)
            bt,dbt = rot[:4,:4]@b,rot[:4,:4]@db
            wt = ci.polar_parts(bt)['W']
            k0 = ci.moving_frame_generator(bt,dbt,H,False)
            kt = k0 + correction*(ci.moving_frame_generator(bt,dbt,H)-k0)
            assert norm(kt-rot@K@rot.T)<1e-10
            ideal = wt@expm(-1j*t*H)@a
            actual = rot@expm(t*(-1j*K-omega))@W@a
            error = norm(actual-ideal)
            read = abs(abs(actual[2])**2-abs(ideal[2])**2)
            assert read<=error+1e-11 and error<=defect*t+1e-11
            records.append([correction,t,error,read,defect*t])
    try:
        ci.polar_parts(np.ones((3,2)))
        raise AssertionError("singular frame accepted")
    except ValueError:
        pass
    return records


def run():
    rho = np.ones((2,2))*.5
    motion = [motion_factor(rho,np.diag([0.,gap])) for gap in (0.,1e-6)]
    assert np.allclose(motion,[0,.5])
    archived = cp.run_protocol()
    keys = ['coupled_reading_gap','independent_reading_gap','reset_reading_gap',
            'coupled_homodyne_gap','preparation_impulse','confusion_probability']
    assert .02048<archived[keys[0]]<.02050 and abs(archived[keys[2]])<1e-10
    return dict(archived={k:archived[k] for k in keys}, motion=motion,
                sectors=[sector(p,u) for p in range(2) for u in range(2)],
                controls=[sector(0,0,gamma=0),sector(0,0,reset=True)],
                frame_columns=['connection','time','amplitude','effect','bound'],frames=path())

if __name__=='__main__':
    print(json.dumps(run(),indent=2,allow_nan=False))
