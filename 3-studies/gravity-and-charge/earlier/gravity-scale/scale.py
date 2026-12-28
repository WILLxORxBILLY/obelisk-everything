"""Refine a genuine exchange family, then audit the response in time."""
from math import pi,sqrt,sin
from fractions import Fraction as F
import numpy as np
import json

def cycle(m,mode):
    # 8 physical units of length, sites separated by 1/m. Q has one
    # comparison channel per bond. C is the compressed incidence map.
    count=8*m
    theta=2*pi*mode/count
    psi=np.exp(1j*theta*np.arange(count))/sqrt(count)
    C=lambda v:(v-np.roll(v,-1))/sqrt(2)
    adj=lambda y:(y-np.roll(y,1))/sqrt(2)
    y=C(psi)
    lam=np.vdot(y,y).real
    Kpsi=adj(y)
    assert np.linalg.norm(Kpsi-lam*psi)<1e-11
    assert np.linalg.norm(C(adj(y))-C(Kpsi))<1e-11
    # Verify the two disjoint matchings generate the same K on this state.
    total=np.zeros_like(psi)
    for shift in [0,1]:
        even=np.arange(shift,count,2)
        odd=(even+1)%count
        swapped=psi.copy()
        swapped[even]=psi[odd]
        swapped[odd]=psi[even]
        total+=(psi-swapped)/2
    assert np.linalg.norm(total-Kpsi)<1e-12
    # E/(pi*hbar), h=1/m. The state is an exact K mode.
    energy=m*lam
    # Live amplitude, recursion on the invariant pair of modes.
    phase=np.exp(-1j*pi*lam)
    u=1+0j
    b=0j
    for _ in range(m):
        u*=phase
        b=phase*b+u
    gain=np.vdot(b*y,b*y).real
    radial=gain/(4*m)
    ghat=gain/(m*energy)
    assert abs(ghat-1)<1e-10
    assert abs(energy-m*2*sin(theta/2)**2)<1e-12
    return dict(m=m,mode=mode,energy=energy,gain=gain,u4=radial,normalized_G=ghat,
                fresh=1/m,single=1/m**2,wavelength=8/mode,speed=pi*sin(theta))

def kernel(m):
    return [F(2*k-1,m*m) for k in range(1,m+1)]

def response(weight,flux,length):
    # The first nonzero release is one interval later. No future samples.
    return [sum((w*flux[t-k] for k,w in enumerate(weight,1)
                 if 0<=t-k<len(flux)),F(0)) for t in range(length)]

def audit():
    rows=[]
    print("T=1, R=4, energies in pi*hbar. Speeds in units of the adopted radial signal speed.")
    print("m   mode   energy      u4           2pi*hbar*G  reset       single       fixed-mode energy  group speed")
    for n in [2,4,8,16,32]:
        m=n*n
        r=cycle(m,n)
        steady=cycle(m,1)
        r['fixed_mode_energy']=steady['energy']
        print('%4d %3d  %.9f  %.9f   %.9f  %.9f  %.9f  %.9f  %.6f'%(
              m,n,r['energy'],r['u4'],r['normalized_G'],r['fresh'],r['single'],
              steady['energy'],r['speed']))
        rows.append(r)
    assert all(a['energy']<b['energy']<pi*pi/32 for a,b in zip(rows,rows[1:]))
    assert all(a['fixed_mode_energy']>b['fixed_mode_energy'] for a,b in zip(rows,rows[1:]))
    assert abs(rows[-1]['energy']-pi*pi/32)<2e-5
    print("Targets energy, u4:",pi*pi/32,pi*pi/128)
    print("All-mode maximum group speed pi with tick h. Fixed-mode coordinates have vanishing energy.")
    print("Mean release lag divided by T")
    for m in (1,2,4,8,16,64,256,1024):
        w=kernel(m)
        mean=sum(v*k/m for k,v in enumerate(w,1))
        assert sum(w)==1 and all(x>0 for x in w)
        assert mean==F((m+1)*(4*m-1),6*m*m)
        assert m==1 or sum(w[:m//2])==F(1,4)
        print(m,str(mean),float(mean))
    m=16
    # A rectangular flux active on ticks 0,...,31, cut off at tick 32.
    impulse=response(kernel(m),[1],m+1)
    assert impulse[0]==0 and sum(impulse[:m//2+1])==F(1,4)
    out=response(kernel(m),[1]*(2*m),4*m)
    assert sum(out)==2*m and out[m]==out[2*m]==1 and out[3*m]==0
    assert out[m//2]==F(1,4) and out[5*m//2]==F(3,4)
    print("Flux ticks t=0,8,16,32,40,48,63:",[str(out[i]) for i in [0,8,16,32,40,48,63]])
    print("Total input and output",2*m,sum(out),". At shutoff input=0, output=1.")
    # On m bins the squared transfer at harmonic frequency 2*pi/T
    # approaches 1/pi² (nonzero lag all the way to the continuum).
    n=1024
    gain=sum(float(x)*np.exp(-2j*pi*k/n) for k,x in enumerate(kernel(n),1))
    assert abs(abs(gain)-1/pi)<1e-6
    print("Harmonic modulus at 1/T",abs(gain),"target",1/pi)
    return rows

if __name__=='__main__':
    if not __debug__: raise RuntimeError('Enable assertions')
    audit()
