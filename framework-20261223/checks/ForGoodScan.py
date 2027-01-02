"""What light takes along stays told (CHAIN step 570). Agent-written, Jan 2, 2027. Proof: ForGood.lean.
Light by the round of step 526, in lumps (step 562): each of its waves k has one number. A charge e = 3 is at one place. In the one way it stays, in the other it goes over to another place and comes back. After that the charge is at the same place in both ways, and only the light can tell them apart. M is the mean number of lumps by which the two lights differ, and what is left of being at both is exp(-M/2).
1. Over by one link and back by it, in T rounds each. How much is left?  Also over by 2 and by 4 links.
2. Does it come undone? And who can still find out: how much of the difference is less than 8 links away after some rounds?
3. When does the light come by at places d links away, along a line of the net and aslant? (the Ellis session's test: far as the measure of a length)"""
import numpy as np
e=3
def waves(n,half): # all waves of a net of n places each way; half a step off for a net without end
    k=2*np.pi*(np.arange(n)+(.5 if half else 0))/n; k=np.where(k>np.pi,k-2*np.pi,k); s=2*np.sin(k/2); w=np.sqrt(s[:,None,None]**2+s[None,:,None]**2+s[None,None,:]**2); return k,s,w
def trip(T,a): # what goes over each of the a links in each round, over and back. The charge lies on two neighbours while it is between them
    x=a*np.sin(np.pi*np.arange(T+1)/(2*T))**2; x=np.concatenate([x,x[::-1][1:]]); on=np.array([np.clip(x-i,0,1) for i in range(a)]); return e*np.diff(on,axis=1)
def given(n,half,T,a): # the number of each wave after the trip, for the part of the links along the first line that is square to the wave: to be taken times sqrt(1 - s^2 / w^2)
    k,s,w=waves(n,half); ok=w>0; W=np.where(ok,w,1); z=(1-.5j*W)/(1+.5j*W); A=np.zeros(w.shape,complex); j=trip(T,a); ph=np.exp(-1j*k[:,None]*np.arange(a)) # one link after the other
    for t in range(j.shape[1]): A=z*A-(ph@j[:,t])[:,None,None]/np.sqrt(2*W)/(1+.5j*W)
    return k,s,W,ok,z,A
def lumps(n,T,a): k,s,W,ok,z,A=given(n,True,T,a); return float(((1-s[:,None,None]**2/W**2)*abs(A)**2).mean())
if __name__=='__main__':
    for a in (1,2,4):
        out=[]
        for T in (1,2,4,8,16): M=lumps(64,T,a); out.append((T,round(M,4),round(float(np.exp(-M/2)),4)))
        print('1. over by',a,'link(s) and back : (rounds for each, lumps by which the lights differ, what is left of being at both)',out,'; M times T^2 at the end',round(out[-1][1]*256,2),'and before',round(out[-2][1]*64,2))
    u=(np.arange(4000000)+.5)*1e-4; print('   for long waves, with no net, one sum gives M times T^2 = ',round(float(e*e*np.pi**2/6*(u*np.sin(u)**2/(np.pi**2-u*u)**2).sum()*1e-4),2),'for 1 link')
    print('   the same with fewer waves (48 for 64) for 1 link, T = 4 and 16 :',[round(lumps(48,T,1),4) for T in (4,16)])
    n=96; k,s,W,ok,z,A=given(n,False,4,1); A=np.where(ok,A,0); S=s[:,None,None]; cut=1-S**2/W**2; M0=float((cut*abs(A)**2).mean()); x=np.minimum(np.arange(n),n-np.arange(n)); r=np.sqrt(x[:,None,None]**2+x[None,:,None]**2+x[None,None,:]**2)
    h=np.exp(.5j*k); half=[h[:,None,None],h[None,:,None],h[None,None,:]]; kap=[S+0*W,s[None,:,None]+0*W,s[None,None,:]+0*W]
    def links(B): # numbers on the links in the three ways, as they are at each place: the real part of what the waves give, square to the wave
        out=[]
        for i in range(3): v=((i==0)-kap[i]*S/W**2)*half[i]*half[0].conj(); out.append(np.fft.ifftn(v*B*np.sqrt(2*W)).real)
        return out
    def squares(B): # what is round the squares has the same size, a quarter turn off: the size of both together is taken from the waves as they are
        out=[]
        for i in range(3): v=((i==0)-kap[i]*S/W**2)*half[i]*half[0].conj(); out.append(np.fft.ifftn(v*B*np.sqrt(2*W)).imag)
        return out
    row=[]; B=A.copy()
    far={(0,12,0):[], (0,18,0):[], (0,24,0):[], (0,30,0):[], (0,15,0):[], (0,9,12):[], (0,20,0):[], (0,12,16):[], (0,25,0):[], (0,15,20):[], (0,7,24):[], (0,18,24):[]}
    for t in range(0,41):
        L=links(B); E=sum(v*v for v in L)
        for p in far: far[p].append(E[p])
        if t in (0,5,10,20,40): Q=E+sum(v*v for v in squares(B)); row.append((t,round(float((cut*abs(B)**2).mean()),4),round(float(Q[r<8].sum()/Q.sum()),4)))
        B=z*B
    print('2. over by 1 link and back, 4 rounds each : (rounds after it is back, lumps by which the lights differ, share of the difference less than 8 links away)',row)
    def top(v): i=int(np.argmax(v)); a,b,c=(v[i-1],v[i],v[i+1]) if 0<i<len(v)-1 else (0,1,0); return i+(a-c)/(2*(a-2*b+c)) if 0<i<len(v)-1 else float(i)
    print('3. (place, its distance by Pythagoras, round in which most light is there)',[(p,round(float(np.hypot(p[1],p[2])),1),round(float(top(v)),1)) for p,v in far.items()],'; rounds for one link more, from 12 to 30 links :',round(float((top(far[0,30,0])-top(far[0,12,0]))/18),2))
