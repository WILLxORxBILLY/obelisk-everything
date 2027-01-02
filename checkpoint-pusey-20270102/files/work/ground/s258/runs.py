import numpy as np, itertools, collections, time
from link import W,sg,T,links,go,width,sq
from crowd import C,B,J,beat
t0=time.time()
# own turn at a place (step 230): one meaning once, one twice, one not at all
def own(s):
    odd=[i for i in range(3) if (s>>i&1)+(s>>i+3&1)==1]
    if len(odd)!=1: return s
    i=odd[0]; j,k=[x for x in range(3) if x!=i]; f=[z for z in (j,k) if s>>z&1]
    if len(f)!=1: return s
    z=k if f[0]==j else j; return s&((1<<i)|(1<<i+3))|(1<<z)|(1<<z+3)
OWN=np.array([own(s) for s in range(64)],np.uint8); b6=((np.arange(64)[:,None]>>np.arange(6))&1); JO=((b6[OWN]-b6).T@((b6-.5)/.25))/64
JL=[J(j) for j in range(3)]; none=[np.zeros((12,12))]*3
def lasting(L,Js,place=None):
    n=0
    for a in range(L//2):
        for b in range(L//2): k=np.linalg.solve(B,2*np.pi*np.array([a,b])/L); n+=int((abs(abs(np.linalg.eigvals(beat(k,Js,place=place)))-1)<1e-8).sum())
    return n
for L in (6,8,10,12): print('sums over single things that last, ring net %d by %d: act at a place only (step 230) %d | links only %d | both %d'%(L,L,lasting(L,none,JO),lasting(L,JL),lasting(L,JL,JO)),flush=True)
print('order of the three rows of links turning round from beat to beat, 3 beats:')
for deg in (0,15,30,45,60,90):
    k=.02*np.array([np.cos(np.radians(deg)),np.sin(np.radians(deg))]); U=beat(k,JL,(2,0,1))@beat(k,JL,(1,2,0))@beat(k,JL,(0,1,2)); z=1j*np.log(np.linalg.eigvals(U))/3; z=z[np.argsort(abs(z))][:4]; print('  %3d:'%deg,' | '.join('speed %+.4f lowered %.4f'%(a.real/.02,-a.imag/.02**2) for a in sorted(z,key=lambda a:a.real)))
# whole things
TAB=[]
for j in range(3):
    b=((np.arange(4096)[:,None]>>np.arange(12))&1); s=b@np.array([sg(i,j) for i in range(6)]*2); P=[T[j][i] for i in range(6)]; P=P+[6+z for z in P]; new=b.copy(); new[:,P]=b; TAB.append(np.where(s==0,(new<<np.arange(12)).sum(1),np.arange(4096)).astype(np.uint16))
def step(x,law,order):
    if 'place' in law: x=OWN[x]
    if 'links' in law:
        for j in order:
            for par in (0,1):
                q=np.roll(x,(-W[j][0],-W[j][1]),(-2,-1)); z=TAB[j][x.astype(np.uint16)|(q.astype(np.uint16)<<6)]; L=x.shape[-1]; m=(np.arange(L)%2==par); m=m[None,None,:] if j==2 else m[None,:,None]
                x=np.where(m,(z&63).astype(np.uint8),x); back=np.roll((z>>6).astype(np.uint8),(W[j][0],W[j][1]),(-2,-1)); mb=(~m) ; x=np.where(mb,back,x)
    y=np.zeros_like(x)
    for i in range(6): y|=np.roll(x&(1<<i),W[i],(-2,-1))
    return y
rng=np.random.default_rng(1); x=rng.integers(0,64,(1,12,12)).astype(np.uint8); st={(a,b,i) for a in range(12) for b in range(12) for i in range(6) if x[0,a,b]>>i&1}      # check the fast one against the plain one on a ring
def ringbeat(st,L):
    for j in (0,1,2):
        for par in (0,1):
            c=1 if j==2 else 0; at=collections.defaultdict(list)
            for (a,b,i) in st:
                k=(a,b); g=k if k[c]%2==par else ((a-W[j][0])%L,(b-W[j][1])%L); at[g].append((a,b,i))
            st={(a,b,T[j][i]) if sum(sg(z[2],j) for z in g)==0 else (a,b,i) for g in at.values() for a,b,i in g}
    return {((a+W[i][0])%L,(b+W[i][1])%L,i) for a,b,i in st}
same=True
for t in range(30): x=step(x,'links',(0,1,2)); st=ringbeat(st,12); same&={(a,b,i) for a in range(12) for b in range(12) for i in range(6) if x[0,a,b]>>i&1}==st
print('fast and plain runs the same, 30 beats:',same)
def ripple(L,m,law,kind,T,runs,seed,eps=.2):
    rng=np.random.default_rng(seed); k=np.linalg.solve(B,2*np.pi*np.array(m)/L); u=k/np.linalg.norm(k); e=np.array([-u[1],u[0]]) if kind=='stream' else None
    X,Y=np.meshgrid(np.arange(L),np.arange(L),indexing='ij'); cs=np.cos(2*np.pi*(m[0]*X+m[1]*Y)/L); g=C@e if kind=='stream' else np.ones(6); x=np.zeros((runs,L,L),np.uint8)
    for i in range(6): x|=((rng.random(x.shape)<.5+eps*g[i]*cs).astype(np.uint8)<<i)
    G=np.array([sum(g[i] for i in range(6) if s>>i&1) for s in range(64)]); y=[]
    for t in range(T+1):
        y.append((G[x]*cs).mean()); x=step(x,law,[(0,1,2),(1,2,0),(2,0,1)][t%3])
    return np.array(y)/y[0],np.linalg.norm(k)
for law in ('place','links','place and links'):
    for m in ((3,0),(2,-2),(1,1)):
        y,k=ripple(96,m,law,'stream',160,12,3); s,ks=ripple(96,m,law,'sound',160,12,4)
        w=np.arange(161); best=min(((np.exp(-g*w)*(np.cos(o*w)+g/o*np.sin(o*w))-s)@(np.exp(-g*w)*(np.cos(o*w)+g/o*np.sin(o*w))-s),o,g) for o in np.linspace(.5*ks,.9*ks,81) for g in np.linspace(0,.5*ks*ks,51))
        print('%s, wave %s, %.0f links long: stream left after 40, 80, 160 beats %.2f %.2f %.2f, lowered %.3f | sound speed %.3f lowered %.3f'%(law,m,2*np.pi/k,y[40],y[80],y[160],-np.log(max(y[60],1e-3))/60/k**2,best[1]/ks,best[2]/ks**2),flush=True)
print('%.0fs'%(time.time()-t0))
