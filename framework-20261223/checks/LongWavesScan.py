"""In the mean the crowd of step 230 is the act of run 43, with a damping (CHAIN step 246). Agent-written, Dec 31, 2026.
1. The act of run 43 on the net of triangles: new = 2 x (mean of the six neighbours) - (the value before), step by step and wave by wave. 2. A crowd of whole things (step 230: each seat taken by chance 1/2, a little more in a bump), mean of 2,560 runs, taken over rings 2 links wide, against that act from the same bump at rest: how far off, as a part of the whole (root mean square); and with each wave made lower by exp(-0.104 k^2 t), the damping of step 230.
3. How far a wave gets till it is down to 1/e: speed / (damping x k^2), in links, for the dampings of steps 230 and 234. With a link of Planck length, for green light and for gamma rays of 10 TeV; and how short a link must be for these to come 130 million parsecs."""
import numpy as np
rng=np.random.default_rng(246); full=np.uint64(0xFFFFFFFFFFFFFFFF); D=[(1,0),(1,1),(0,1),(-1,0),(-1,-1),(0,-1)]
bits=lambda sh: rng.integers(0,2**64,sh,dtype=np.uint64)
def chance(p,depth=12):      # words whose bits are 1 with chance p, place by place
    r=np.zeros(p.shape,np.uint64); q=np.floor(p*2**depth+.5).astype(np.int64)
    for b in range(depth): u=bits(p.shape); r=np.where((q>>b)&1,r|u,r&u)
    return r
def near(F): return sum(np.roll(F,(d[1],d[0]),(0,1)) for d in D)
def crowd(F0,times,rounds):
    acc={t:np.zeros(F0.shape) for t in times}; p=.5+F0/6
    for _ in range(rounds):
        n=[chance(p) for _ in range(6)]
        for t in range(1,max(times)+1):
            two=[n[i]&n[i+3] for i in range(3)]; one=[n[i]^n[i+3] for i in range(3)]; none=[~(n[i]|n[i+3]) for i in range(3)]; g=[np.zeros(F0.shape,np.uint64) for _ in range(3)]
            for w in range(3):
                a,b=(w+1)%3,(w+2)%3; m=one[w]&((two[a]&none[b])|(two[b]&none[a])); g[a]|=m; g[b]|=m
            n=[np.roll(n[i]^g[i%3],(D[i][1],D[i][0]),(0,1)) for i in range(6)]
            if t in acc: acc[t]+=(sum(np.bitwise_count(a).astype(float) for a in n)/64-3)/rounds
    return acc
def act43(F0,times,g=1/3,damp=0.):
    """new = g x (sum of the six neighbours) - (the value before), from standing: each wave of the net swings by itself, cos w = g x (sum of cos)/2 ; with damping each gets lower by exp(-damp k^2 t)"""
    L=F0.shape[0]; q=2*np.pi*np.fft.fftfreq(L); Qj,Qi=np.meshgrid(q,q,indexing='ij'); c=g*(np.cos(Qi)+np.cos(Qj)+np.cos(Qi+Qj)); w=np.arccos(np.clip(c,-1,1)); k2=(2/3)*2*(3-(np.cos(Qi)+np.cos(Qj)+np.cos(Qi+Qj))); f=np.fft.fft2(F0)
    return {t:np.fft.ifft2(f*np.cos(w*t)*np.exp(-damp*k2*t)).real for t in times}
if __name__=='__main__':
    # the act step by step gives the same as wave by wave
    L=48; F=np.exp(-((np.arange(L)-24.)[:,None]**2+(np.arange(L)-24.)[None,:]**2)/40); a,b=F,F/3*0+near(F)/6
    for _ in range(19): a,b=b,near(b)/3-a
    print('1. the act of run 43, step by step and wave by wave differ by %.1e'%np.abs(b-act43(F,(20,))[20]).max())
    L=224; c=np.arange(L)-L//2; J,I=np.meshgrid(c,c,indexing='ij'); r=np.sqrt((I-J/2)**2+.75*J**2); ring=(r/2).astype(int); keep=r<110; cn=np.bincount(ring[keep])
    for w in (5,10,20):
        F0=1.2*np.exp(-r**2/(2*w*w)); T=(40,80); C=crowd(F0,T,40); A=act43(F0,T); B=act43(F0,T,damp=.104)
        for t in T:
            p=lambda X:np.bincount(ring[keep],X[keep])/cn; e=lambda X:np.sqrt((cn*(p(C[t])-p(X))**2).sum()/(cn*p(X)**2).sum()); noise=np.sqrt(1.5/64/40*len(cn)/(cn*p(A[t])**2).sum())
            print('2. bump %2d links wide, beat %d: crowd against run 43: off by %.3f, with the damping of step 230 too: %.3f, by chance alone %.3f'%(w,t,e(A[t]),e(B[t]),noise))
    a=lambda c,g:c/(4*np.pi**2*g); P,pc,ly=1.616e-35,3.0857e16,9.4607e15
    print('3. down to 1/e after so many links, for a wave as many links long as one squares: in a plane %.3f; three directions %.3f to %.3f; there with signs read and tuned %.3f'%(a(2**-.5,.104),a(3**-.5,.583),a(3**-.5,.419),a(3**-.5,.305)))
    for nm,lam in (('green light, 530 nm',5.3e-7),('gamma rays of 10 TeV',1.2398e-6/1e13)): d=a(3**-.5,.419)*lam**2; print('3. %s, three directions, at best without signs: with links of Planck length %.1e m = %.1e light years; to come 130 million parsecs the link must be %.1e m at most, %.0e of a Planck length'%(nm,d/P,d/P/ly,d/(130e6*pc),d/(130e6*pc)/P))
