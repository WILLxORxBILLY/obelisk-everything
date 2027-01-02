import numpy as np, itertools
from math import pi,sqrt,cos,sin
C=np.array([[cos(k*pi/3),sin(k*pi/3)] for k in range(6)]+[[0,0]])          # 0..5 go, 6 stays
ch=[((c-1)%6,(c+1)%6,c) for c in range(6)]                                  # a,b <-> c, stay
A=np.zeros((6,7))
for k,(a,b,c) in enumerate(ch): A[k,[a,b]]+=1; A[k,[c,6]]-=1
print("sums kept by the act at a place:",7-np.linalg.matrix_rank(A),"(count, two directions)")
def modes(d,ang,k,C,A,w):
    J=-w*A.T@A; n=len(C); S=np.diag(np.exp(-1j*k*(C@np.array([cos(ang),sin(ang)]))))
    ev=np.linalg.eigvals(S@(np.eye(n)+J)); ev=ev[np.argsort(-abs(ev))]; s=[e for e in ev[:4] if abs(np.angle(e))>.2*k]; return (abs(np.angle(s[0]))/k,-np.log(abs(s[0]))/k**2) if s else None
d=.25; w=d*(1-d)*(1-d)**3
for name,CC,AA,ww in (("six and one that stays",C,A,w),("square, head-on pairs",np.array([[1,0],[0,1],[-1,0],[0,-1]]),np.array([[1.,-1,1,-1]]),d*(1-d))):
    print(name,{f"{int(a*180/pi)} deg":tuple(round(x,4) for x in modes(d,a,.05,CC,AA,ww)) for a in (0,pi/12,pi/6,pi/4)},"(speed, damping)")
print("sqrt(3/7) =",round(sqrt(3/7),4),"after 120 beats:",round(120*sqrt(3/7),1))
# factor on the flow: second order of the equal-chance state with given count and small flow
def flux(u,d):
    from numpy.linalg import solve
    h=np.array([np.log((1-d)/d),0.,0.])
    for _ in range(60):
        f=1/(1+np.exp(h[0]+C@h[1:])); X=np.c_[np.ones(7),C]; r=X.T@f-np.array([7*d,7*d*u,0]); h=h+solve(X.T@((f*(1-f))[:,None]*X),r)
    P=(C*f[:,None]).T@C; return P[0,0]-P[1,1]
for d_ in (.1,.25,.5): print(f"filling {d_}: factor on the flow {flux(.01,d_)/(7*d_*1e-4):.4f}, 7(1-2d)/(12(1-d)) = {7*(1-2*d_)/(12*(1-d_)):.4f}")
# exact rule on a triangular net, L x L; staggered sums
rng=np.random.default_rng(1); L=64; st=rng.random((7,L,L))<.25; mv=[(1,0),(0,1),(-1,1),(-1,0),(0,-1),(1,-1),(0,0)]
i,j=np.meshgrid(np.arange(L),np.arange(L),indexing='ij'); lines=[(j%2,0),((i%2),1),((i+j)%2,2)]
def H(t):
    out=[]
    for par,k in lines:
        nrm=np.array([-C[k][1],C[k][0]]); out.append(round(float(sum((st[a]*(1-2*par)).sum()*(C[a]@nrm) for a in range(6))*(-1)**t),6))
    return out
def tot(): return int(st.sum()),[round(float(sum(st[a].sum()*C[a][q] for a in range(6))),6) for q in (0,1)]
h0,t0=H(0),tot()
acts=0
for t in range(1,201):
    n=st.sum(0)==2; new=st.copy()
    for a,b,c in ch:
        f=n&st[a]&st[b]; g=n&st[c]&st[6]; acts+=f.sum()+g.sum()
        for z in (a,b): new[z]=(new[z]&~f)|g
        for z in (c,6): new[z]=(new[z]&~g)|f
        
    st=np.array([np.roll(new[a],mv[a],(0,1)) for a in range(7)])
print("exact run, 200 beats, acts",acts,": count and direction kept:",tot()==t0,"; three staggered sums at start",h0,"and at the end",H(200))
# fourth power round? roots of the starts with symmetric sign
def roots(n,edges):
    G=2*np.eye(n,dtype=int)
    for a,b in edges: G[a,b]=G[b,a]=-1
    R={tuple(s*int(x) for x in np.eye(n,dtype=int)[k]) for k in range(n) for s in (1,-1)}; todo=list(R)
    while todo:
        v=np.array(todo.pop())
        for k in range(n):
            u=v.copy(); u[k]-=G[k]@v; u=tuple(int(x) for x in u)
            if u not in R: R.add(u); todo.append(u)
    return np.array(sorted(R))@np.linalg.cholesky(G).astype(float)
row=lambda n:[(i,i+1) for i in range(n-1)]; br=lambda n:row(n-1)+[(2,n-1)]
for nm,n,e in [("pair",2,row(2)),("row of 3",3,row(3)),("row of 4",4,row(4)),("one in the middle of three",4,[(0,1),(0,2),(0,3)]),("row of 4 with a branch at the third (5)",5,[(0,1),(1,2),(2,3),(2,4)]),("branch 6",6,br(6)),("branch 7",7,br(7)),("branch 8",8,br(8))]:
    R=roots(n,e); X=rng.normal(size=(2000,n)); X/=np.linalg.norm(X,axis=1)[:,None]; m2=((X@R.T)**2).sum(1); m4=((X@R.T)**4).sum(1); print(f"{nm}: {len(R)} steps in {n} directions; second power round {np.ptp(m2)<1e-8}, fourth power round {np.ptp(m4)<1e-8} (least/most {m4.min()/m4.max():.3f})")
