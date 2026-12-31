"""Exact integer mass transport. Floats enter only after exact differencing."""
import sys,json,math
from pathlib import Path
from itertools import accumulate
sys.path.insert(0,str(Path(__file__).resolve().parent))
from orders import *
assert __debug__

def step(A):
    n=len(A)
    return [[u+v+w+x for u,v,w,x in zip(A[max(i-1,0)],A[min(i+1,n-1)],r[:1]+r[:-1],r[1:]+r[-1:])]
            for i,r in enumerate(A)]
def profile(A):
    n=len(A)//2
    return list(accumulate(sum(A[j][:j+1])+sum(A[i][j]for i in range(j))for j in range(n)))
def hits(n,D,T):
    grid=[]
    for s in [1,-1]:
        M=[[0]*n for _ in range(n)]
        for i,j,w in D:
            assert 0<=i<=j<n
            if s*w>0:M[i][j]+=s*w
        grid.append(M)
    q=sum(map(sum,grid[0]))
    assert [list(map(sum,g))for g in grid][0]==list(map(sum,grid[1]))
    assert list(map(sum,zip(*grid[0])))==list(map(sum,zip(*grid[1])))
    A,B=grid
    for t in range(1,T+1):
        A,B=step(A),step(B)
        yield profile(A),profile(B),q*4**t

def make(n,case):
    if case=='across':return [(i,n-1-j,w)for i,j,w in cycle([0,1,2],[0,1,2])]
    return [(n-1-i,n-1-j,w)for i,j,w in (four() if case=='four' else control())]
def plot(n,case):
    D=make(n,case)
    peak=0
    hbest=0
    T=n*n//2
    traces=[]
    for t,(a,b,q) in enumerate(hits(n,D,T),1):
        def h2(u,v):
            if u==v:return 0.
            f=lambda x,y:((x-y)/q/(math.sqrt(x/q)+math.sqrt(y/q)))**2
            return f(u,v)+f(q-u,q-v)
        dist=[h2(u,v)for u,v in zip(a,b)]
        g=[u-v for u,v in zip(a,b)]
        r=max(range(len(g)),key=lambda i:abs(g[i]))
        if abs(g[r])*4**(T-t)>peak:
            peak=abs(g[r])*4**(T-t)
            best=[t,r,abs(g[r])/q]
        j=max(range(len(dist)),key=dist.__getitem__)
        if dist[j]>hbest:
            hbest=dist[j];opt=[t,j,hbest]
        traces.append([t,r,float('%.9g'%(g[r]/q)),j,float('%.9g'%dist[j])])
    assert peak>0 and hbest>0
    # Keep paired adjacent ticks to show the two parities.
    return dict(D=D,peak=best,information=opt,series=[v for v in traces
        if ((v[0]-1)//2)%max(1,T//220)==0 or v[0] in (best[0],opt[0],T)])
if __name__=='__main__':
    out={}
    for n in [12,16,24,32,48,64]:
        out[n]={}
        for case,d in [('across',6),('four',8),('parity',4)]:
            z=plot(n,case)
            out[n][case]=z
            print(n,case,z['peak'][:2],round(n**d*z['peak'][2],5),round(n**(2*d)*z['information'][2],5),file=sys.stderr,flush=True)
    print(json.dumps(out,separators=(',',':')))
