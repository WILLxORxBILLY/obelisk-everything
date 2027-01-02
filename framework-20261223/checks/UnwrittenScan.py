"""Forward is away from where nothing is written (CHAIN step 574). Agent-written, Jan 2, 2027. Proof: Unwritten.lean.
The trip of step 570: a charge e = 3 goes over to another place and comes back, or it stays. Each wave of light gets its own push d from the trip, and the lights in the two ways differ by these pushes.
1. Must there be no light at the start? Four kinds of light that was told nothing: none; waves that go about already, drawn by lot; just m lumps in each wave; warm light. What is left of being at both after the trip? And is it the same when the round is run back?
2. By hand for one wave, as a table of 60 numbers of lumps: is what is left after a push what part 1 uses?
3. And if something is written at the start: take the two lights as they are after the trip, and run the round back.
4. The Finster session's world: six points that go, one that stays, and one act that reads four points, the one that stays among them. What is made, and can a record be kept?"""
import os, sys
sys.dont_write_bytecode=True; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
import itertools, math
import numpy as np
from ForGoodScan import waves, trip
from WriterScan import made, record
def pushes(n,T,a,back=False): # the push that each wave gets; back: the same trip by the round run back
    k,s,w=waves(n,True); z=(1-.5j*w)/(1+.5j*w); A=np.zeros(w.shape,complex); j=trip(T,a); ph=np.exp(-1j*k[:,None]*np.arange(a)); give=lambda t: (ph@j[:,t])[:,None,None]/np.sqrt(2*w)/(1+.5j*w)
    for t in (range(j.shape[1]) if not back else reversed(range(j.shape[1]))): A=z*A-give(t) if not back else (A+give(t))/z
    return w,A*np.sqrt((1-s[:,None,None]**2/w**2)/n**3)
def laguerre(m,x):
    a,b=np.ones_like(x),1-x
    if m==0: return a
    for i in range(1,m): a,b=b,((2*i+1-x)*b-i*a)/(i+1)
    return b
if __name__=='__main__':
    for T,a in ((4,1),(4,2)):
        for back in (False,True):
            w,d=pushes(48,T,a,back); x=abs(d)**2; none=float(np.exp(-x.sum()/2)); rng=np.random.default_rng(15); b=(rng.normal(size=d.shape)+1j*rng.normal(size=d.shape))*2; going=abs(np.exp(np.sum(-x/2+1j*np.imag(d*b.conj())))) # a push d on a wave that goes about as b turns it by a number of size 1 and takes exp(-|d|^2/2)
            full=[(m,round(float(none*np.prod(laguerre(m,x))),4)) for m in (1,3)]; warm=[(c,round(float(np.exp(-(x/np.tanh(w/(2*c))).sum()/2)),4)) for c in (.5,1,2)]
            print('1. over by',a,'link(s),',T,'rounds each,','round run back :' if back else 'round run on :  ','no light',round(none,4),'; waves that go about',round(float(going),4),'; m lumps in each wave',full,'; warm light, by how warm',warm)
    N=60; up=np.diag(np.sqrt(np.arange(1,N)),-1).astype(complex); d=.5+.3j; H=1j*(d*up-np.conj(d)*up.T); e,V=np.linalg.eigh(H); D=(V*np.exp(-1j*e))@V.conj().T; x=abs(d)**2
    print('2. one wave, m lumps, by the table and by part 1 :',[(m,round(float(abs(D[m,m])),6),round(float(abs(np.exp(-x/2)*laguerre(m,np.array([x]))[0])),6)) for m in (0,1,3,6)])
    w,d=pushes(48,4,2); k,s,_=waves(48,True); z=(1-.5j*w)/(1+.5j*w); j=trip(4,2); ph=np.exp(-1j*k[:,None]*np.arange(2)); cut=np.sqrt((1-s[:,None,None]**2/w**2)/48**3); row=[round(float(np.exp(-(abs(d)**2).sum()/2)),4)]
    for t in reversed(range(j.shape[1])): d=(d+(ph@j[:,t])[:,None,None]/np.sqrt(2*w)/(1+.5j*w)*cut)/z; row.append(round(float(np.exp(-(abs(d)**2).sum()/2)),4))
    print('3. written at the start, over by 2 links, round run back : what is left, round by round',row)
    for stay in (False,True):
        go=6 if stay else 7; S=[1<<i|1<<j for i,j in itertools.combinations(range(go),2)]+[0b1000111]; W=made(S); print('4. six that go and one that stays' if stay else '4. seven that go',': made',len(W),', a record, kept by a thing of so many points',record(W,S))
