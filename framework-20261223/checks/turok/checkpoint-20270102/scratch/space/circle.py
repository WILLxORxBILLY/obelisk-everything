"""One hidden circle of size R.  What do the counts say about R?"""
import numpy as np
from collections import Counter
osc=[1]+[0]*60
for k in range(1,61):
    for _ in range(24):
        for j in range(k,61): osc[j]+=osc[j-k]
def states(R,E,N=60):                             # number of states with p_L^2+N_L-1 = p_R^2+N_R-1 = m^2 <= E  (24 oscillators each side, momentum in one circle)
    t=0
    for n in range(-N,N+1):
        for w in range(-N,N+1):
            L=((n/R+w*R)/2)**2; Q=((n/R-w*R)/2)**2
            for NL in range(0,int(E+1-L+1e-9)+1 if E+1-L>=-1e-9 else 0):
                NR=NL+n*w
                if 0<=NR<=60: t+=osc[NL]*osc[NR]
    return t
def massless(R): return sum(osc[NL]*osc[NL+n*w] for n in range(-4,5) for w in range(-4,5) for NL in range(3) if 0<=NL+n*w<=5 and abs(((n/R+w*R)/2)**2+NL-1)<1e-9)
print('1. massless states:  '+'   '.join('R=%.3g: %d'%(R,massless(R)) for R in (.5,.8,1/1.3,.99,1,1.01,1.3,1.5,2)))
print('   bits above the ordinary 576:  R=1: %.4f'%np.log2(massless(1)/576))
print('2. how well can counting tell sizes apart?  states up to mass^2 = E, divided by the count for R=1')
for E in (0.01,1.01,2.01,4.01,8.01,16.01,30.01): b=states(1.,E); print('   E=%5.1f  R=1: %.3e (%.1f bits)  '%(E,b,np.log2(float(b)))+'  '.join('R=%.3g: %+.1e'%(R,states(R,E)/b-1) for R in (1/1.3,1.3,2.)))
# 2b. the same question for smooth averages: weigh every state by exp(-2 pi t m^2)
from donut import circle as Zc
print('2b. smooth averages (t small = hot = many states):')
for t in (1.,.5,.25,.12,.06): b=Zc(1.,1j*t); print('   t=%.2f  '%t+'  '.join('R=%.3g: %+.0e'%(R,abs(Zc(R,1j*t)/b)-1) for R in (1/1.3,1.3,2.)))
# 3. loop energy when nothing else depends on R:  integral over donut shapes of sqrt(t2) sum = (pi/3)(R+1/R)
def I(R):
    g,w=np.polynomial.legendre.leggauss(60); s=0; x=(g+1)/4; wx=w/4                  # tau1 in 0..1/2, doubled
    n,v=np.meshgrid(np.arange(-40,41),np.arange(-40,41)); 
    for a,wa in zip(x,wx):
        y0=np.sqrt(1-a*a); r=(g+1)/2; y=y0/r**2; wy=w*y0/r**3                              # tau2 from y0 to infinity
        for yy,ww in zip(y,wy): s+=2*wa*ww/yy**2*np.sqrt(yy)*(np.exp(-np.pi*yy*((n/R)**2+(v*R)**2))*np.cos(2*np.pi*a*n*v)).sum()
    return s
print('3. loop energy from the donut against (pi/3)(R+1/R):',[(R,round(I(R),6),round(np.pi/3*(R+1/R),6)) for R in (.7,1.,1.6,2.5)])
