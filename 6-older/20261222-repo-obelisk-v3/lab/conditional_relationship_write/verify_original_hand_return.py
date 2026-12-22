"""Validate the deterministic coherent cycle for the resolved binary64 fixture.

Run from the repository root with PYTHONPATH=. .venv/bin/python and python-flint.
NumPy supplies candidate centers and Cholesky factors only. Arb checks residuals.
"""
import numpy as np
from flint import acb_mat, arb, ctx
from scipy.linalg import expm

from engine.coherent_bridge import conditional_relationship_protocol as protocol

ctx.prec = 192


def matrix(x):
    return acb_mat(np.array(x, dtype=complex, ndmin=2).tolist())


def vector(x):
    return matrix(np.asarray(x)[:, None])


def adj(x):
    return x.conjugate().transpose()


def norm(x):
    return sum((abs(a)**2 for a in x.entries()), arb(0)).sqrt()


def maximum(values):
    result = arb(0)
    for value in values:
        result = result.max(value)
    return result.upper()


class Tube:
    def __init__(self, arm, direction, port):
        self.s = s = arm["system"]
        self.H = arm["H"]
        self.direction = direction
        self.port_input = port
        assert s.k0 == s.k_perp == 6 and s.alpha == 1 and s.R_bg is None
        assert s.centering != "stationary_noise" and len(s.z) == 3
        self.gamma = arb(float(s.loop_coupling))
        self.last_impulse = None
        self.pi = pi = matrix(s.Pi)
        self.eye = matrix(np.eye(s.dim))
        self.pnorm = 1 + norm(pi-self.eye)
        self.drive = pi * vector(2.5*direction)
        self.port = pi * vector(port)
        self.port = self.port / norm(self.port)
        self.tap = self.eye - self.port*adj(self.port)
        h = matrix(self.H)
        self.base = pi*(6*pi + 1j*pi*((h+adj(h))/2)*pi)*pi
        self.coefs = [pi*matrix(t)*pi for t in s.templates]
        self.sizes = [norm(t) for t in self.coefs]
        self.ports = [(vector(a), vector(b)) for a,b in s.ports]
        self.portprod = maximum(norm(a)*norm(b) for a,b in self.ports)

    def force(self,z,m):
        th = [v.tanh() for v in z]
        q = [((adj(a)*m)[0,0]*((adj(b)*m)[0,0]).conjugate()).real for a,b in self.ports]
        return [v-v**3+(1-th[i]**2)*(q[i]+self.gamma*th[i-2]*th[i-1])
                for i,v in enumerate(z)]

    def euler_radius(self,z,m,rz,rm,dt):
        # Infinity norm in memory, Euclidean in mean. The signed diagonal
        # belongs inside I+dt*J. The two off-diagonal loop terms add in norm.
        M = norm(m)+rm
        rows = []
        for value in z:
            lo = (abs(value)-rz).max(0)
            hi = abs(value)+rz
            sech = 1/lo.cosh()**2
            extra = 2*sech*(abs(self.gamma)+self.portprod*M*M)
            diag = abs(1+dt*(1-3*hi**2-extra)).max(abs(1+dt*(1-3*lo**2+extra)))
            rows.append((diag+2*dt*abs(self.gamma)*sech)*rz + dt*2*self.portprod*M*sech*rm)
        return maximum(rows)

    def step(self,step,rm,rz):
        s = self.s
        dt = arb(step)
        m = vector(s.mean)
        z = [arb(float(x)) for x in s.z]
        f = self.force(z,m)
        zp = [v+dt*u for v,u in zip(z,f)]
        rp = self.euler_radius(z,m,rz,rm,dt)
        mid = [(v+w)/2 for v,w in zip(z,zp)]
        radius = (rz+rp)/2
        L = sum(t/(abs(v)-radius).max(0).cosh()**2 for t,v in zip(self.sizes,mid))
        gen = self.base
        for t,v in zip(self.coefs,mid):
            gen = gen-t*v.tanh()
        # Certify a lower bound for the Hermitian part on the whole midpoint tube.
        herm = (gen+adj(gen))/2
        proposal = np.array(herm.tolist(),dtype=complex)
        chol = matrix(np.linalg.cholesky(proposal-4.1*np.eye(s.dim)))
        assert norm(herm-arb('4.1')*self.eye-chol*adj(chol))+L*radius < arb('.1')
        # Duhamel for two accretive generators, including all support projections.
        gain = self.pnorm**3 * (-4*dt).exp()
        next_rm = gain*(rm+dt*L*radius*norm(m))
        m1 = self.pi*self.pi*((-dt*gen).exp())*self.pi*m
        f1 = self.force(zp,m1)
        z1 = [v+dt*(u+w)/2 for v,u,w in zip(z,f,f1)]
        # Heun = half identity plus half the two Euler stages.
        next_rz = (rz+self.euler_radius(zp,m1,rp,next_rm,dt))/2
        s.step(step,H=self.H)
        return ((next_rm+norm(m1-vector(s.mean))).upper(),
                (next_rz+maximum(abs(a-float(b)) for a,b in zip(z1,s.z))).upper())

    def cycle(self,rm,rz):
        s = self.s
        # The original cycle first clears any retained mean with a drive.
        m = vector(s.mean)
        clear_cost = norm(self.pi*m)+self.pnorm*rm
        after_clear = self.pi*(self.eye-self.pi)*m
        s.drive(-s.mean)
        rm = self.pnorm*norm(self.eye-self.pi)*rm+norm(after_clear-vector(s.mean))
        after = self.pi*(vector(s.mean)+self.drive)
        s.drive(2.5*self.direction)
        rm = self.pnorm*rm+norm(after-vector(s.mean))
        for _ in range(8):
            rm,rz = self.step(.02,rm,rz)
        m = vector(s.mean)
        y = arb(2).sqrt()*(complex(np.exp(-1j*PHASE))*(adj(self.port)*m)[0,0]).real
        y = y + arb(0,(arb(2).sqrt()*rm).upper())
        # Actual hand-return displacement, applied to the present mean.
        # The field after the drive is Pi (I-Pi) m.
        self.last_impulse = clear_cost+norm(self.drive)+norm(self.pi*m)+self.pnorm*rm
        returned = self.pi*(self.eye-self.pi)*m
        s.drive(-s.mean)
        rm = self.pnorm*norm(self.eye-self.pi)*rm+norm(returned-vector(s.mean))
        for _ in range(30):
            rm,rz = self.step(.05,rm,rz)
        return rm,rz,y


PHASE = -0.0035649716638547864

if __name__ == '__main__':
    names = ('positive','negative')
    arms = {n:protocol._prepare_history(n,protocol.LOOP) for n in names}
    ind = {n:protocol._prepare_history(n,0.) for n in names}
    props = {(k,n):expm(-.02*a['G']) for k,group in [('c',arms),('i',ind)] for n,a in group.items()}
    port = next(p for a,b,p in protocol._native_ports(arms['positive']['system']) if (a,b)==(0,'f'))
    direction,_ = protocol._specific_direction(arms,ind,port,8,props)
    ys = {}
    for name in names:
        arm = arms[name]
        tube = Tube(arm,direction,port)
        s = tube.s
        written = arm['z'].copy()
        s.set_gaussian_state(np.zeros(s.dim,complex),np.zeros_like(s.P_cl))
        s.z = written.copy()
        rm = rz = arb(0)
        prefix = []
        for i in range(6):
            rm,rz,y = tube.cycle(rm,rz)
            prefix.append(y)
            if i==0:
                first = (vector(s.mean),s.z.copy(),rm,rz)
        center = (vector(s.mean),s.z.copy())
        # First check a region containing every read after the first; then
        # tighten using the validated prefix to enter a smaller one at read six.
        ys[name] = {'prefix':prefix}
        for key,mr,zr in [('wide','0.000003','0.0004'),('tail','0.0000000001','0.0000000001')]:
            R,S = arb(mr),arb(zr)
            if key=='wide':
                assert first[2]+norm(first[0]-center[0])<R
                assert first[3]+maximum(abs(arb(float(a))-float(b)) for a,b in zip(first[1],center[1]))<S
            else:
                assert rm<R and rz<S
            s.mean = np.array(center[0].tolist(),dtype=complex).ravel()
            s._set_moments(s.mean,np.zeros_like(s.P_cl))
            # _set_moments projects the center, so include the recentering error.
            s.z = center[1].copy()
            rm1,rz1,y = tube.cycle(R+norm(vector(s.mean)-center[0]),S)
            image_m = rm1+norm(vector(s.mean)-center[0])
            image_z = [rz1+abs(arb(float(a))-float(b)) for a,b in zip(s.z,center[1])]
            print(name,key,'image radii',image_m,maximum(image_z),'gap component',y,flush=True)
            assert image_m<R and maximum(image_z)<S
            disturbance = S + maximum(abs(arb(float(a))-float(b)) for a,b in zip(center[1],written))
            assert disturbance<arb('.02')
            print('disturbance ceiling',disturbance,'impulse upper',tube.last_impulse.upper(),flush=True)
            ys[name][key] = y
    for key in ['wide','tail']:
        gap = ys['positive'][key]-ys['negative'][key]
        print(key,'gap',gap.lower(),gap.upper(),flush=True)
        assert gap.lower()>0
    gap = (ys['positive']['tail']-ys['negative']['tail']).lower()
    gaps = [(a-b).lower() for a,b in zip(ys['positive']['prefix'],ys['negative']['prefix'])]
    assert all(x>0 for x in gaps)
    prefix_energy = sum(x*x for x in gaps)
    low, high = 6, 350000
    while high-low > 1:
        mid = (low+high)//2
        upper_error = ((prefix_energy+(mid-6)*gap**2).sqrt()/2).erfc()/2
        if upper_error < arb('.05'):
            high = mid
        else:
            low = mid
    print('sufficient reads', high)
    for n in sorted({high,344748}):
        error = ((sum(x*x for x in gaps)+(n-6)*gap**2).sqrt()/2).erfc()/2
        print(n,'hand-return error upper',error.upper(),flush=True)
        if n==high:
            assert error<arb('.05')
