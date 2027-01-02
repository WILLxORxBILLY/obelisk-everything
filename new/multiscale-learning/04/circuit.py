"""Continuous electrical realization and independent ngspice transient. One unit = one second."""
from pathlib import Path
import json, subprocess, tempfile
import numpy as np

raw=json.loads(Path('matrices.json').read_text())
U,H=(np.array(raw[name]) for name in ['U','H'])
C=U@np.kron(np.eye(3),np.array([[1,1],[1,-1]])/np.sqrt(2))
b=U[:,1]/np.linalg.norm(U[:,1])
commands=[(1,1),(-1,1),(-1,-1),(1,-1)]
ramp=1e-5

def load(j,cmd):
    return (3.25 if j%2==0 else 22.) if cmd[j//2-1]==(-1)**j else 0.

def pwl(j):
    out=[(0,load(j,commands[0]))]
    for i,c in enumerate(commands):
        t=9*i+8
        out.extend([(t,load(j,c)),(t+ramp,0)])
        if i<3:out.extend([(t+1,0),(t+1+ramp,load(j,commands[i+1]))])
    return out

def weighted(a,v):
    return '('+'+'.join(f'({x:.16g})*v({y})' for x,y in zip(a,v) if x!=0)+')' if np.any(a) else '(0)'

def generate():
    lines=['Obelisk IV - open port DC memory, scaled voltages',
           '* 36 field capacitors at w/10, 3 memory capacitors at z, 1uF each',
           '* Initial state (-1,-1,1). No reset between the four writes.',
           '.options method=gear maxord=2 reltol=2e-7 abstol=1e-13 vntol=1e-9 itl4=200',
           'Vprobe probe 0 0.43']
    for j in range(2,6):
        pts=' '.join(f'{t:.6f} {u:g}' for t,u in pwl(j))
        lines.append(f'Vd{j} d{j} 0 PWL({pts})')
    for p,q,sign in [('x','y',1),('y','x',-1)]:
        for j in range(6):
            lines.append(f'B{p}s{j} {p}s{j} 0 V='+weighted(C[:,j],[p+str(i) for i in range(18)]))
            drive=f'v(d{j})/10' if p=='x' and j>=2 else '0'
            lines.append(f'B{p}z{j} {p}z{j} 0 V={drive}+({(-1)**j})*tanh(v(z{j//2}))*v({p}s{j})/6')
        for i in range(18):
            name=f'{p}{i}'
            lines.extend([f'C{name} {name} 0 1u ic=0',f'R{name} {name} 0 1.388888888888889'])
            F=weighted(C[i],[p+'z'+str(j) for j in range(6)])
            if p=='x':F+=f'+({b[i]:.16g})*v(probe)/10'
            # The off-diagonal transconductances are skew across the two quadratures.
            lines.append(f'B{name} 0 {name} I=0.72*({F})')
            for j,h in enumerate(H[i]):
                if h!=0:lines.append(f'G{name}h{j} 0 {name} {q}{j} 0 {sign*h*1e-6:.16g}')
    for j in range(3):
        z=f'v(z{j})'
        prod=f'2*tanh(v(z{(j+1)%3}))*tanh(v(z{(j+2)%3}))'
        terms='+'.join(f'({(-1)**i})*v({p}s{i})*v({p}s{i})' for p in 'xy' for i in [2*j,2*j+1])
        lines.append(f'Cz{j} z{j} 0 1u ic={[-1,-1,1][j]}')
        lines.append(f'Bz{j} 0 z{j} I=1u*({z}-{z}*{z}*{z}+(1-tanh({z})*tanh({z}))*({prod}+50*({terms})))')
    for p in 'xy':
        lines.append(f'Bpick{p} pick{p} 0 V=10*'+weighted(b,[p+str(i) for i in range(18)]))
    lines.append('Bpow0 pow0 0 V=(6/0.83)*((v(pickx)-0.83*v(probe))^2+v(picky)^2)')
    lines.append('Bpow1 pow1 0 V=(6/0.83)*0.0315*v(probe)^2')
    lines.extend(['Bdelta delta 0 V=v(pow0)-v(pow1)', '.control','set noaskquit','set numdgt=13',
                  'set wr_singlescale','tran 0.001 36 0 0.001 uic',
                  'wrdata transient.dat v(z0) v(z1) v(z2) v(pow0) v(pow1) v(delta)',
                  'quit','.endc','.end'])
    Path('Memory.cir').write_text('\n'.join(lines)+'\n')

def run():
    generate()
    with tempfile.TemporaryDirectory() as d:
        proc=subprocess.run(['ngspice','-n','-b',str(Path('Memory.cir').resolve())],cwd=d,capture_output=True,text=True)
        if proc.returncode or not Path(d,'transient.dat').exists():raise RuntimeError((proc.stdout+proc.stderr)[-1200:])
        a=np.loadtxt(Path(d,'transient.dat'))
    assert a[-1,0]>35.999 and np.isfinite(a).all() and np.max(abs(a[:,1:4]))<3
    times=np.arange(1,3601)/100
    z=np.column_stack([times]+[np.interp(times,a[:,0],u) for u in a[:,1:].T])
    for i,(x,y) in enumerate(commands):
        tail=z[(z[:,0]>=9*i+8.01)&(z[:,0]<=9*i+8.98)]
        assert np.min(tail[:,1:4]*np.array([x*y,x,y]))>.94
        assert np.min(tail[:,6]*x*y)>.03
    return z

if __name__=='__main__':
    z=run()
    print(json.dumps(dict(trace=z[::5].round(8).tolist(),columns='seconds a b c power0 power1 difference'.split()),separators=(',',':')))
