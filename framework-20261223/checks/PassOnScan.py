"""What is passed on from link to link, and how far does it reach? (CHAIN step 522) Agent-written, Jan 2, 2027. Proof: PassOn.lean.
Each place has a number u. Over each link h(difference) is passed on, and what the one gets the other gives. One place in the middle is a source. Far away u is 0.
1. Nets of 1, 2 and 3 directions: how deep is u at the source, as the net grows?
2. Three directions: u by distance, times the distance; and what is passed on over one link, times the square of the distance. For h(d) = d, and for h(d) = sinh(20 d) / 20, which is steeper for large differences.
3. Two sources: is u the sum of the two?
4. If all begin with 0 and pass on round after round, does it come to this rest by itself?"""
import itertools, math
import numpy as np
def places(D,R): # a box of 2R + 1 places each way, its border held at 0
    n=2*R+1; return n,(R,)*D
def comes(u,h):
    out=np.zeros_like(u)
    for d in range(u.ndim):
        a=h(np.diff(u,axis=d)); s=[slice(None)]*u.ndim; t=list(s); s[d]=slice(0,-1); t[d]=slice(1,None); out[tuple(s)]+=a; out[tuple(t)]-=a
    return out
def rest(D,R,src,h=None,dh=None,steps=9): # solve: what comes is what the source takes. Linear by conjugate gradients, others by Newton's way
    n,c=places(D,R); ins=(slice(1,-1),)*D; S=np.zeros((n,)*D)
    for p,q in src: S[p]+=q
    def solve(b,w): # sum over links of w (v_y - v_x) = b inside
        def L(v):
            full=np.zeros((n,)*D); full[ins]=v; out=np.zeros_like(full)
            for d in range(D):
                a=np.diff(full,axis=d)*w[d]; s=[slice(None)]*D; t=list(s); s[d]=slice(0,-1); t[d]=slice(1,None); out[tuple(s)]+=a; out[tuple(t)]-=a
            return -out[ins]
        x=np.zeros_like(b); r=-b.copy(); p=r.copy(); s=(r*r).sum(); z=s
        while s>1e-22*z: q=L(p); a=s/(p*q).sum(); x+=a*p; r-=a*q; t=(r*r).sum(); p=r+t/s*p; s=t
        return x
    u=np.zeros((n,)*D); one=[1.]*D; u[ins]=solve(S[ins],one)
    if h:
        for _ in range(steps): u[ins]+=solve((S-comes(u,h))[ins],[dh(np.diff(u,axis=d)) for d in range(D)])
        assert abs((comes(u,h)-S)[ins]).max()<1e-9
    return u
if __name__=='__main__':
    for D,Rs in ((1,(8,32,128)),(2,(8,32,128)),(3,(8,16,32))): print('1.',D,'direction(s) : how deep at the source, in nets that reach',Rs,'links each way',[round(float(-rest(D,R,[((R,)*D,1.)])[(R,)*D]),3) for R in Rs])
    R=32; c=(R,)*3; out={}
    for nm,h,dh in (('h(d) = d',None,None),('steeper h',lambda d: np.sinh(20*d)/20,lambda d: np.cosh(20*d))):
        u=rest(3,R,[(c,1.)],h,dh); g=(h or (lambda d:d))(np.diff(u[R:,R,R])); b=u[R+16,R,R]; print('2.',nm,': u at the source',round(float(u[c]),3),'; (distance r, - 4 pi r u, with the border taken off)',[(r,round(float(-4*math.pi*r*(u[R+r,R,R]-b)/(1-r/16)),2)) for r in (1,2,4,6,8,10)],'; (r, 4 pi r^2 times what goes over the link there)',[(r+.5,round(float(4*math.pi*(r+.5)**2*g[r]),2)) for r in (0,1,2,4,6,8,10)])
    R=16; a,b=(R-4,R,R),(R+5,R,R); u=rest(3,R,[(a,1.),(b,2.)]); v=rest(3,R,[(a,1.)])+2*rest(3,R,[(b,1.)]); print('3. two sources, one twice as strong : off the sum of the two by less than 1e-9',bool(abs(u-v).max()<1e-9))
    R=8; c=(R,)*3; u=rest(3,R,[(c,1.)]); v=np.zeros_like(u); S=np.zeros_like(u); S[c]=1; out=[]; ins=(slice(1,-1),)*3
    for t in range(1,401):
        v[ins]+=((comes(v,lambda d:d)-S)/7)[ins] # each place and its six neighbours share evenly
        if t in (1,10,50,100,400): out.append((t,round(float(abs(v-u).max()/abs(u).max()),4)))
    print('4. passed on round after round, from 0 everywhere : (round, how far from rest, as a part)',out)
