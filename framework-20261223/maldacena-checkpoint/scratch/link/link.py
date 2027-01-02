import numpy as np, itertools
from math import pi,sqrt,cos,sin
C=np.array([[cos(k*pi/3),sin(k*pi/3)] for k in range(6)]); mv=[(1,0),(0,1),(-1,1),(-1,0),(0,-1),(1,-1)]
# a link along row a (0,1,2) between p and p+a. Things at both ends with a part along the row (+-1/2): if these parts add up to nothing, each is turned: its part along the row changes sign. Half full, no correlations, small waves.
def linkmatrix():
    # 8 seats: at each end the four ways a+1,a+2,a+4,a+5 (parts +,-,-,+); turned: a+1<->a+2, a+4<->a+5
    part=[1,-1,-1,1]*2; tw=[1,0,3,2,5,4,7,6]; M=np.zeros((8,8)); n=0
    for s in itertools.product((0,1),repeat=8):
        x=np.array(s)-.5; ok=sum(p*b for p,b in zip(part,s))==0; y=x[tw] if ok else x; M+=np.outer(y,x); n+=1
    return M/n*4
LM=linkmatrix()
cells=[(0,0),(1,0),(0,1),(1,1)]; ix={c:i for i,c in enumerate(cells)}
def places(q):  # 2x2 cell, phases
    e1=C[0]; e2=C[1]; return lambda m:np.exp(1j*(q@(m[0]*e1+m[1]*e2)))
def act(q,a,parity):
    ph=places(q); M=np.eye(24,dtype=complex); d=mv[a]
    for c in cells:
        coord=c[0] if a==0 else c[1] if a==1 else c[1]   # position along the row, by twos
        if coord%2!=parity: continue
        o=(c[0]+d[0],c[1]+d[1]); r=(o[0]%2,o[1]%2); shift=(o[0]-r[0],o[1]-r[1]); w=ph(shift)
        seats=[(ix[c],(a+k)%6,1) for k in (1,2,4,5)]+[(ix[r],(a+k)%6,w) for k in (1,2,4,5)]
        idx=[6*p+s for p,s,_ in seats]; f=np.array([z for *_,z in seats])
        K=np.diag(1/f)@LM@np.diag(f)   # amplitudes at the other cell carry the phase
        for i in range(8):
            row=np.zeros(24,complex)
            for j in range(8): row[idx[j]]+=K[i,j]
            M[idx[i]]=row
    return M
def step(q):
    ph=places(q); S=np.zeros((24,24),complex)
    for c in cells:
        for k in range(6):
            o=(c[0]+mv[k][0],c[1]+mv[k][1]); r=(o[0]%2,o[1]%2); sh=(o[0]-r[0],o[1]-r[1]); S[6*ix[r]+k,6*ix[c]+k]=1/ph(sh)
    return S
def U(q,plan,t=0):
    M=np.eye(24,dtype=complex)
    for a,p in plan: M=act(q,a,p)@M
    return step(q)@M
def slow(M,q,beats=1):
    ev=np.linalg.eigvals(M); ev=ev[np.argsort(-abs(ev))]; k=np.linalg.norm(q); out=[]
    for e in ev[:5]: out.append((abs(np.angle(e))/k/beats,-np.log(abs(e))/k**2/beats))
    return out
plans={"each row: even and odd links, every beat":[[(a,p) for a in (0,1,2) for p in (0,1)]],"even links one beat, odd the next":[[(a,0) for a in (0,1,2)],[(a,1) for a in (0,1,2)]],"one row a beat, both":[[(a,0),(a,1)] for a in (0,1,2)],"A B C C B A":[[(a,p) for a in (0,1,2,2,1,0) for p in (0,1)]]}
for nm,pl in plans.items():
    print(nm)
    for deg in (0,15,30,60,90,120):
        q=.02*np.array([cos(deg*pi/180),sin(deg*pi/180)]); M=np.eye(24,dtype=complex)
        for p in pl: M=U(q,p)@M
        s=slow(M,q,len(pl)); so=[x for x in s if x[0]>.3][:2]; sh=[x for x in s if x[0]<=.3 and x[1]<20][:2]
        print(f"   {deg:3d} deg: sound speed {so[0][0]:.4f} damping {so[0][1]:.4f},{so[1][1]:.4f}; stream damping",[round(x[1],4) for x in sh])
