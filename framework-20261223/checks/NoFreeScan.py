"""Does light that grows with the distance hold its charges for good? (CHAIN step 586.) Agent-written, Jan 2, 2027. Proof for the one end: NoFree.lean.
Two kinds of light, each with a count k = 1/g^2: the angle of step 510 (one charge), and the names of two alike of step 582. Wanted is the state of least cost with two charges held R links apart, and what it costs. To find it, the table of one short while is used again and again, as a weight and not as a turn: what is left after many times is the state of least cost. That is a way to count and says nothing about time. It makes a closed net of four directions, 10 places each way, and lots are drawn on it with the weight exp(-cost).
On the two long sides of a frame each link is taken at its mean, with all others as they are: that is exact, and has less stray.
From frames of R by T links: what one link more costs, at R = 2, 3 and 4. If the two can get free it goes to nothing, as 1/R^2 or faster. If they are held for good it stays. What stays is taken from R = 3 and 4, less a part that falls off as it does for the angle with k = 1.5, where all is free.
First, on the small net of step 562: a charge that goes round one square leaves the mark of a lump that goes round, and nothing else. So things make light go round squares even if light has no count of its own (the Lincoln session's question).
The lots are fixed, but a processor of another kind may round otherwise and then draw others. The numbers then differ by about what is given as stray."""
import math, os, sys
sys.dont_write_bytecode=True; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from multiprocessing import Pool
import numpy as np
from BothAtOnceScan import along, at, LINKS, RINGS
L=10
def mul(p,q): a,b,c,d=p; e,f,g,h=q; return np.array([a*e-b*f-c*g-d*h,a*f+b*e+c*h-d*g,a*g-b*h+c*e+d*f,a*h+b*g-c*f+d*e])
def con(p): return np.array([p[0],-p[1],-p[2],-p[3]])
def up(p,d,s=1): return np.roll(p,-s,d+1)
par=np.indices((L,)*4).sum(0)%2==0
def around(U,d): # what closes the squares on the links in direction d
    S=np.zeros((4,)+(L,)*4)
    for e in range(4):
        if e!=d: S+=mul(mul(up(U[e],d),con(up(U[d],e))),con(U[e])); x=up(U[e],e,-1); S+=mul(mul(con(up(x,d)),con(up(U[d],e,-1))),x)
    return S
def draw(a,rng): # a0 with weight sqrt(1 - a0^2) exp(a a0)
    out=np.empty(a.shape); left=np.arange(a.size)
    while left.size: r=rng.random((4,left.size)); l=-(np.log(1-r[0])+np.cos(2*np.pi*r[1])**2*np.log(1-r[2]))/(2*a[left]); ok=r[3]**2<=1-l; out[left[ok]]=1-2*l[ok]; left=left[~ok]
    return out
def ratio(a,v): # the mean of a link that is drawn with the weight exp(a cos): I_(v+1)(a) / I_v(a), as a chain of fractions
    x=np.zeros_like(a)
    for i in range(60,0,-1): x=1/(2*(v+i)/a+x)
    return x
def sweep(U,beta,rng,lots):
    for d in range(4):
        for m in (par,~par):
            S=around(U,d)[:,m]; k=np.sqrt((S**2).sum(0)); V=S/k
            if lots: a=draw(beta*k,rng); c=2*rng.random(a.size)-1; f=2*np.pi*rng.random(a.size); r=np.sqrt(1-a*a); s=np.sqrt(1-c*c); X=np.array([a,r*s*np.cos(f),r*s*np.sin(f),r*c]); new=mul(X,con(V))
            else: new=mul(mul(con(V),con(U[d][:,m])),con(V)) # a mirror that keeps the cost
            U[d][:,m]=new/np.sqrt((new**2).sum(0))
SIZES=((1,2),(2,2),(2,3),(3,3),(3,4),(4,4)) # T, R : the long sides, at their mean, are T links long and R >= 2 links apart
def frames(U,beta):
    def lines(U):
        line=[[U[d]] for d in range(4)]
        for d in range(4):
            for r in range(1,4): line[d].append(mul(line[d][-1],up(U[d],d,r)))
        return line
    M=[]
    for d in range(4): S=around(U,d); k=np.sqrt((S**2).sum(0)); M.append(con(S)/k*ratio(beta*k,1))
    line,mean=lines(U),lines(M); W={(1,1):np.mean([mul(mul(U[d],up(U[e],d)),con(mul(U[e],up(U[d],e))))[0].mean() for d in range(4) for e in range(d)])}
    for T,R in SIZES: W[T,R]=np.mean([mul(mul(line[d][R-1],up(mean[e][T-1],d,R)),con(mul(mean[e][T-1],up(line[d][R-1],e,T))))[0].mean() for d in range(4) for e in range(4) if d!=e])
    return W
def names(arg):
    k,seed,rounds=arg; beta=4*k; rng=np.random.default_rng(seed); U=np.zeros((4,4)+(L,)*4); U[:,0]=1; rows=[]
    for t in range(rounds):
        sweep(U,beta,rng,True); sweep(U,beta,rng,False)
        if t>=rounds//5 and t%3==0: rows.append(frames(U,beta))
    return rows
def angle(arg): # the same for one angle: a lot, kept or not by its weight, and a mirror
    k,seed,rounds=arg; rng=np.random.default_rng(seed); A=np.zeros((4,)+(L,)*4); rows=[]; rl=lambda p,d,s=1: np.roll(p,-s,d); w=1.2/math.sqrt(k)
    def close(d): return sum(np.exp(1j*(rl(A[e],d)-rl(A[d],e)-A[e]))+np.exp(1j*(-rl(rl(A[e],e,-1),d)-rl(A[d],e,-1)+rl(A[e],e,-1))) for e in range(4) if e!=d)
    for t in range(rounds):
        for d in range(4):
            for m in (par,~par):
                S=close(d); s=np.angle(S); h=abs(S)
                for _ in range(3): B=A[d]+w*(2*rng.random(A[d].shape)-1); ok=m&(rng.random(A[d].shape)<np.exp(np.minimum(0,k*h*(np.cos(B+s)-np.cos(A[d]+s))))); A[d]=np.where(ok,B,A[d])
                A[d]=np.where(m,-2*s-A[d],A[d])
        if t>=rounds//5 and t%3==0:
            u=np.exp(1j*A); m=[]
            for d in range(4): S=close(d); h=abs(S); m.append(S.conj()/h*ratio(k*h,0))
            def lines(u):
                line=[[u[d]] for d in range(4)]
                for d in range(4):
                    for r in range(1,4): line[d].append(line[d][-1]*rl(u[d],d,r))
                return line
            line,mean=lines(u),lines(m); W={(1,1):np.mean([(u[d]*rl(u[e],d)*(u[e]*rl(u[d],e)).conj()).real.mean() for d in range(4) for e in range(d)])}
            for T,R in SIZES: W[T,R]=np.mean([(line[d][R-1]*rl(mean[e][T-1],d,R)*(mean[e][T-1]*rl(line[d][R-1],e,T)).conj()).real.mean() for d in range(4) for e in range(4) if d!=e])
            rows.append(W)
    return rows
def cost(rows): # what one link more costs, at R = 2, 3, 4, and how sure: from ten parts, each left out once
    f=lambda rs: [(lambda W: -math.log(W[R,R]*W[R-1,R-1]/W[R-1,R]**2) if min(W[R,R],W[R-1,R-1],W[R-1,R])>0 else float('nan'))({x:np.mean([r[x] for r in rs]) for x in rs[0]}) for R in (2,3,4)]
    n=len(rows)//10; J=np.array([f(rows[:i*n]+rows[(i+1)*n:]) for i in range(10)]); return f(rows),list(np.sqrt(9*J.var(0)))
def job(x): return names(x[1:]) if x[0]=='names' else angle(x[1:])
if __name__=='__main__':
    c=[at[0,0],at[1,0],at[1,1],at[0,1]]; l=np.zeros(len(LINKS),int)
    for a,b in zip(c,c[1:]+c[:1]): i,g=along(b,a); l[i]+=g
    print('a charge that goes round a square leaves just a lump that goes round it :',bool((abs(l)==abs(RINGS[0])).all() and abs(l@RINGS[0])==4))
    N=int(sys.argv[1]) if len(sys.argv)>1 else 240
    J=[('names',k,i,N) for i,k in enumerate((.575,.6,.625))]+[('angle',k,9+i,2*N) for i,k in enumerate((.95,1.1,1.5))]
    with Pool(4) as p: R=p.map(job,J,chunksize=1)
    C=[cost(r) for r in R]; fall=C[-1][0][2]/C[-1][0][1]; keep=[]
    for (nm,k,_,_),(c,e),r in zip(J,C,R):
        st=(c[2]-fall*c[1])/(1-fall); es=math.hypot(e[2],fall*e[1])/(1-fall); keep.append(st); print(nm,', count k =',k,': mean of one square',round(float(np.mean([x[1,1] for x in r])),3),'; what one link more costs at 2, 3, 4 links',[round(x,3) for x in c],'give or take',[round(float(x),3) for x in e],'; the last over the one before',round(c[2]/c[1],2),'; what stays',round(st,3),'give or take',round(es,3))
    a=[x**-.5 for x in keep[:3]]; b=11/(12*math.pi**2); print('names : length 1 / sqrt(what stays) in links',[round(x,1) for x in a],'; longer by',[round(y/x,2) for x,y in zip(a,a[1:])],'for each 0.025 of k, by hand from step 582',round(math.exp(.025/b),2)); print('so for k = 1, from the last one and by hand, about',round(a[2]*math.exp(.375/b),-1),'links, where the first correction alone has',round(math.exp(1/b),-3))
