import numpy as np, itertools
from math import pi,sqrt,cos,sin
C=np.array([[cos(k*pi/3),sin(k*pi/3)] for k in range(6)]); mv=[(1,0),(0,1),(-1,1),(-1,0),(0,-1),(1,-1)]
# the act: axis a holds both, axis c none, axis b exactly one -> axis a none, axis c both. nothing else.
V=np.array([[1.]*6]+[[1 if k==a else -1 if k==a+3 else 0 for k in range(6)] for a in range(3)])   # what an act keeps: count, and the difference on each axis
P=V.T@np.linalg.inv(V@V.T)@V
def kept(L):
    # one-thing sums phi_k(r), also changing with the beat: for each wave of an L x L ring net the largest part of V that stepping keeps in V
    tot=0; per={}
    for a,b in itertools.product(range(L),repeat=2):
        S=np.diag([np.exp(2j*pi*(a*m[0]+b*m[1])/L) for m in mv]); W=np.linalg.svd(P)[0][:,:4].astype(complex)
        while W.shape[1]:
            X=(np.eye(6)-P)@S@W; u,s,vh=np.linalg.svd(X); r=(s>1e-9).sum(); N=vh[r:].conj().T
            if N.shape[1]==W.shape[1]: break
            W=np.linalg.qr(W@N)[0] if N.shape[1] else W[:,:0]
        tot+=W.shape[1]
        if W.shape[1]: per[W.shape[1]]=per.get(W.shape[1],0)+1
    return tot,per
for L in (6,8,12): print(f"{L} x {L}: independent kept sums over single things {kept(L)[0]}; 6 L + 1 = {6*L+1}, + 4 if 3 divides L: {6*L+1+4*(L%3==0)}")
# exact run
rng=np.random.default_rng(7); L=60; n=rng.random((6,L,L))<.5; i,j=np.meshgrid(np.arange(L),np.arange(L),indexing='ij')
line=[j,i,(i+j)%L]; along=[i,j,j]; col=(i-j)%3
def sums(n,t):
    A=[np.bincount(line[a].ravel(),(n[a].astype(int)-n[a+3]).ravel(),L) for a in range(3)]
    B=[np.bincount(line[a].ravel(),((n[a].astype(int)-n[a+3])*(-1)**(along[a]+t)).ravel(),L) for a in range(3)]
    D=[int((n[k]&((col-t*s)%3==q)).sum() if False else sum((n[k]&((col-s*t)%3==q)).sum() for k in ks)) for ks,s in (((0,2,4),1),((1,3,5),-1)) for q in range(3)]
    return np.array(A),np.array(B),D
s0=sums(n,0); acts=0
for t in range(1,301):
    m=n.copy()
    for a,b,c in itertools.permutations(range(3)):
        f=n[a]&n[a+3]&(n[b]^n[b+3])&~n[c]&~n[c+3]; acts+=int(f.sum()); m[a]&=~f; m[a+3]&=~f; m[c]|=f; m[c+3]|=f
    n=np.array([np.roll(m[k],mv[k],(0,1)) for k in range(6)])
s1=sums(n,300); print("exact run 60 x 60, 300 beats, acts",acts,": each line's difference kept",(s0[0]==s1[0]).all(),"; with changing sign",(s0[1]==s1[1]).all(),"; three-colour counts",s0[2],s1[2])
# small waves
d=.5; w=2*d*d*(1-d)**2; A=np.array([[1 if k%3==a else -1 if k%3==c else 0 for k in range(6)] for a,c in ((0,1),(1,2),(2,0))],float)
for deg in (0,10,20,30,45,60,90):
    q=.05; u=np.array([cos(deg*pi/180),sin(deg*pi/180)]); ev=np.linalg.eigvals(np.diag(np.exp(-1j*q*(C@u)))@(np.eye(6)-w*A.T@A)); ev=ev[np.argsort(-abs(ev))][:4]
    so=[e for e in ev if abs(np.angle(e))>.2*q]; sl=sorted(-np.log(abs(e))/q**2 for e in ev if abs(np.angle(e))<=.2*q); print(f"wave at {deg} deg: sound speed {abs(np.angle(so[0]))/q:.4f} damping {-np.log(abs(so[0]))/q**2:.4f}; the two slow ones damp at",[round(x,4)+0. for x in sl])
# the fourth at second order: flow of the fourth from a flow of things, and push from the fourth times a flow
alt=np.array([1,-1]*3)
def state(d,b,e): return 1/(1+np.exp(np.log((1-d)/d)-C@np.array(b)-e*alt))
for d in (.25,.5):
    f=state(d,(.1,0),0); g1,g2=state(d,(.1,0),.1),state(d,(.1,0),-.1); print(f"filling {d}: flow of the fourth in a stream {(alt*f)@C[:,0]:.6f}; change of push with the fourth's sign",round(float(((g1-g2)*C[:,0]**2).sum()),6))
