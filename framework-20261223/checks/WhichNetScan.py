"""Which net, if neighbours are not directions? (CHAIN step 646.) Agent-written, Jan 2, 2027. The Finster session's attack on steps 618 and 634: six neighbours are had in a flat world as well.
All nets here have six plain links at each place. Partners (directions that are rolled up) fill up what is left. Steps of different parts are other, so squares add.
1. The flat net of triangles, steps a, b and c = a b^-1, each two other. Then c c = - a a / (b b), and E^2 = 4 sin^2 p + 4 sin^2 q + 4 cos^2 (p - q). Is that what the table of a closed net gives? And how many ways for each place?
2. The logarithm of the ways for each place, for nets of one, two and three directions: open rows, triangles, hexagons, squares, six links, the diamond net, the net of three ties. Beside it how many ways over two links lead on (the sum of their squares). And for nets with three links: what does a fourth direction cost?
3. Can a charge be alone there? Links that lead out of all places up to r links away, for r = 0 to 30, and the sum of one over that number (AloneCosts.shells): does it grow like the logarithm of r, or does it come to an end?"""
import itertools, math, os, sys
sys.dont_write_bytecode=True; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
import numpy as np
from SameCubeScan import waves
def mid(n,d): x=2*np.pi*(np.arange(n)+.5)/n; return np.meshgrid(*[x]*d,indexing='ij')
def triangles(n): # closed net, n even: a goes one on in x, with no sign; b one on in y, with the sign of x by odd and even; c = a b^-1
    N=n*n; at=lambda x,y: (x%n)*n+y%n; a=np.zeros((N,N)); b=np.zeros((N,N))
    for x in range(n):
        for y in range(n): a[at(x+1,y),at(x,y)]=1; b[at(x,y+1),at(x,y)]=(-1)**x
    c=a@b.T; return a-a.T+b-b.T+c-c.T,a,b,c
NETS={} # name: directions, links, list of E^2 over the waves, ways over two links that lead on, steps from a place (kind, where) to its neighbours
p,=mid(4096,1); NETS['one row']=(1,2,4*np.sin(p)**2,2,lambda u:[(u[0]+1,),(u[0]-1,)])
p,q=mid(768,2); NETS['squares']=(2,4,4*np.sin(p)**2+4*np.sin(q)**2,4,lambda u:[(u[0]+s*(i==0),u[1]+s*(i==1)) for i in (0,1) for s in (1,-1)])
NETS['triangles']=(2,6,4*np.sin(p)**2+4*np.sin(q)**2+4*np.cos(p-q)**2,6,lambda u:[(u[0]+s*x,u[1]+s*y) for x,y in ((1,0),(0,1),(1,-1)) for s in (1,-1)])
NETS['hexagons']=(2,3,abs(1+np.exp(1j*p)+np.exp(1j*q))**2,6,lambda u:[(1-u[0],u[1]+s*x,u[2]+s*y) for s in (1-2*u[0],) for x,y in ((0,0),(1,0),(0,1))])
p,q,r=mid(96,3); NETS['six links']=(3,6,4*(np.sin(p)**2+np.sin(q)**2+np.sin(r)**2),6,lambda u:[tuple(u[j]+s*(i==j) for j in range(3)) for i in range(3) for s in (1,-1)])
NETS['diamond']=(3,4,abs(1+np.exp(1j*p)+np.exp(1j*q)+np.exp(1j*r))**2,12,lambda u:[(1-u[0],)+tuple(u[1+j]+s*(i==j) for j in range(3)) for s in (1-2*u[0],) for i in range(4)])
TIES=[(0,1,(0,0,0)),(0,2,(0,0,0)),(0,3,(0,0,0)),(1,2,(1,0,0)),(2,3,(0,1,0)),(3,1,(0,0,1))]
NETS['three ties']=(3,3,waves(72,[1]*6,.5)**2,6,lambda u:[(b,)+tuple(x+y for x,y in zip(u[1:],d)) for a,b,d in TIES if a==u[0]]+[(a,)+tuple(x-y for x,y in zip(u[1:],d)) for a,b,d in TIES if b==u[0]])
def out(near,start,R):
    seen={start}; Z=[start]; n=[]
    for _ in range(R): N={y for x in Z for y in near(x) if y not in seen}; n.append(sum(y not in seen for x in Z for y in near(x))); seen|=N; Z=list(N)
    return n
if __name__=='__main__':
    A,a,b,c=triangles(12); two=A@A; on=two-np.diag(np.diag(two)); print('1. triangles : each two steps other',all(np.allclose(x@y,-y@x) for x,y in ((a,b),(a,c),(b,c))),'; minus across',bool(np.allclose(A,-A.T)),'; what leads on over two links from one place',sorted(round(float(abs(v)),2) for v in on[0] if abs(v)>1e-9),'; logarithm of the ways by the table of 12 by 12',round(float(np.linalg.slogdet(np.eye(144)+A)[1]/144),4),', by the rule on the same waves',round(float(np.mean([math.log1p(4*math.sin(x)**2+4*math.sin(y)**2+4*math.cos(x-y)**2)/2 for x in 2*np.pi*(np.arange(12))/12 for y in 2*np.pi*np.arange(12)/12])),4))
    rows=[]
    for nm,(d,n,E,lead,near) in NETS.items(): rows.append((d,round(float(np.log1p(6-n+E).mean()/2),4),nm,6-n,lead))
    for d,w,nm,m,lead in sorted(rows,key=lambda x:-x[1]): print('2.',w,':',nm,'and',m,'partners,',d,'direction(s), ways over two links that lead on',lead)
    print('   the bound',round(math.log(7)/2,4))
    n=16; x=2*np.pi*(np.arange(n)+.5)/n; K=np.array(np.meshgrid(x,x,x,x,indexing='ij')).reshape(4,-1); M=np.ones((K.shape[1],3,3),complex)
    for k,(i,j) in enumerate(((1,1),(1,2),(2,1),(2,2))): M[:,i,j]=np.exp(1j*K[k])
    e=np.linalg.eigvalsh(M@M.conj().transpose(0,2,1)); x=np.linspace(-8**.5,8**.5,400001); x=(x[1:]+x[:-1])/2; w=3*np.sqrt(8-x*x)/(2*math.pi*(9-x*x))*(x[1]-x[0])
    print('   three links and 3 partners, by directions : two (hexagons)',round(float(np.log1p(3+NETS['hexagons'][2]).mean()/2),5),', three (three ties)',round(float(np.log1p(3+NETS['three ties'][2]).mean()/2),5),', four (three kinds against three, plain signs)',round(float(np.log1p(3+e).mean()/2),5),', no rings at all',round(float((w*np.log1p(3+x*x)).sum()/2),5))
    for nm,(d,n,E,lead,near) in NETS.items(): o=out(near,(0,)*(d+(nm in ('hexagons','diamond','three ties'))),31); s=np.cumsum([1/x for x in o]); print('3.',nm,': links that lead out',o[:6],'... ; sum up to 8, 16 and 31',[round(float(s[i-1]),3) for i in (8,16,31)],'; the last half adds',round(float(s[30]-s[15]),3))
