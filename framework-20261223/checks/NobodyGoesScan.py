"""Where the ways are most, nobody goes (CHAIN step 630). Agent-written, Jan 2, 2027. Proof: NobodyGoes.lean.
Nets in which the links of each point count 3 (the sum of the squares of its row), as in step 626.
1. What a net has less than the bound, for each point (the logarithm of its ways), beside what two steps in a row that lead on make: the sum over all other points of the square of the ways over two links, divided by 4 (1 + 3)^2. For nets of places in d = 1 to 6 directions, the net of three ties, the small cube, and the four kinds.
2. Is it straight on that costs? In the net of six links the only points two links away with something left are the six straight on. Counted on a closed net of 6 places each way.
3. How far does a thing get? The mean distance in links after 3, 6, 12 and 24 rounds: small cube, and the net of six links with 96 places each way."""
import itertools, math, os, sys
sys.dont_write_bytecode=True; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
import numpy as np
from SameCubeScan import closed
K=3; top=math.log(1+K)/2
def places(n,d): # closed net of n places in d directions, each link of square K / 2 d, with the signs of a winning ring
    N=n**d; X=np.array(list(itertools.product(range(n),repeat=d))); at=X@(n**np.arange(d)[::-1]); A=np.zeros((N,N)); g=math.sqrt(K/(2*d))
    for i in range(d): Y=X.copy(); Y[:,i]=(Y[:,i]+1)%n; s=(-1.)**X[:,:i].sum(1); b=Y@(n**np.arange(d)[::-1]); A[at,b]+=g*s; A[b,at]-=g*s
    return A,X
def less(d,m): x=np.sin(2*np.pi*(np.arange(m)+.5)/m)**2; e=sum(np.meshgrid(*[x]*d,indexing='ij')); return top-float(np.log1p(2*K/d*e).mean()/2)
def cube():
    A=np.zeros((8,8))
    for u in range(8):
        for b in range(3):
            if not u>>b&1: s=(-1)**bin(u&((1<<b)-1)).count('1'); A[u,u|1<<b]=s; A[u|1<<b,u]=-s
    return A
two=lambda A: float(((A@A-np.diag(np.diag(A@A)))[0]**2).sum())
if __name__=='__main__':
    rows=[('places in %d directions'%d,less(d,m),2*d*(K/(2*d))**2) for d,m in ((1,4096),(2,512),(3,64),(4,24),(5,12),(6,8))]
    L=closed(6,[1]); rows+=[('three ties',top-np.linalg.slogdet(np.eye(len(L))+L)[1]/len(L),two(L)),('small cube',top-np.linalg.slogdet(np.eye(8)+cube())[1]/8,two(cube()))]; Q=np.array([[0,1,1,1],[-1,0,-1,1],[-1,1,0,-1],[-1,-1,1,0.]]); rows.append(('four kinds',top-np.linalg.slogdet(np.eye(4)+Q)[1]/4,two(Q)))
    print('1. (net, less than the bound for each point, what leads on over two links, the same over 4 (1 + 3)^2)',[(a,round(abs(float(b)),4),round(c,3),round(c/(4*(1+K)**2),4)) for a,b,c in rows])
    A,X=places(6,3); W=A@A; on=[tuple(int(v) for v in X[j]) for j in np.nonzero(abs(W[0])>1e-9)[0] if j]; print('2. six links : points two links away from (0, 0, 0) with something left',sorted(on),', each with',round(float(abs(W[0][abs(W[0])>1e-9][1:]).max()),3),'; two links away in all',len({tuple(int(v) for v in X[j]) for j in np.nonzero((A!=0).astype(int)[0]@(A!=0).astype(int))[0] if j}))
    C=cube(); R=np.linalg.solve(np.eye(8)-C,np.eye(8)+C); D=np.array([bin(j).count('1') for j in range(8)]); out=[]
    for t in (3,6,12,24): P=np.linalg.matrix_power(R,t)[0]**2; out.append((t,round(float(P@D),3)))
    n=96; k=2*np.pi*np.arange(n)/n; s=[np.sin(k)[:,None,None],np.sin(k)[None,:,None],np.sin(k)[None,None,:]]; g=math.sqrt(K/6); E=2*g*np.sqrt(sum(x*x for x in s)); th=2*np.arctan(E); a=np.minimum(np.arange(n),n-np.arange(n)); far=a[:,None,None]+a[None,:,None]+a[None,None,:]; res=[]
    for t in (3,6,12,24): # a round is a part that stays and a part along the three steps, which are two and two other: squares add
        P=np.fft.ifftn(np.cos(t*th)).real**2; f=np.where(E>1e-12,np.sin(t*th)/np.where(E>1e-12,E,1),2*t); P=P+sum(abs(np.fft.ifftn(f*2*g*x))**2 for x in s); res.append((t,round(float((P*far).sum()/P.sum()),2)))
    print('3. (rounds, mean distance in links) : small cube',out,'; six links',res)
