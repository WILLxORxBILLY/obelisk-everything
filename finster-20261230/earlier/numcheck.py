"""Independent numerical check of FREE.md. No Lean needed. Needs numpy and torch. About a minute.
1. L from the eigenvalues of xy equals the two-cosine formula, any radii.
2. Search for a lower action with radii free (kappa = 1/7, 0.155, 1/6).
3. Where the bound stops: kappa above 1/6."""
import numpy as np
rng=np.random.default_rng(5)
def inv(b): g=np.linalg.qr(rng.normal(size=(b,4,4))+1j*rng.normal(size=(b,4,4)))[0]; return g@np.diag([1,1,-1,-1])@g.conj().transpose(0,2,1)
b=20000; U,V=inv(b),inv(b); s,r=1+rng.exponential(1.5,(2,b)); E=np.eye(4)
l=np.abs(np.linalg.eigvals((E+np.sqrt(s)[:,None,None]*U)@(E+np.sqrt(r)[:,None,None]*V)))
UV=U@V; t=np.einsum('bii->b',UV).real; q=np.einsum('bij,bji->b',UV,UV).real; C=t/2; Q=(q+4)/4; d=np.sqrt(np.maximum(2*Q-C*C,0)); a,c=(C+d)/2,(C-d)/2
m=np.sqrt((s-1)*(r-1)); z=np.sqrt(s*r); u=np.maximum(abs(1+z*a),m); v=np.maximum(abs(1+z*c),m)
for k in (1/7,1/6): print('1. largest difference',np.abs((l**2).sum(1)-(.25-k)*l.sum(1)**2-(4*(u*u+v*v)-4*m*m-(1-4*k)*(u+v)**2)).max())
def words(k): return 3.2+28.8*k, 4.8+19.2*k
import torch, math
torch.set_default_dtype(torch.float64); torch.manual_seed(3)
def search(k,n,B=128,it=600):
    F=torch.randn(B,n,4,2,2); r=torch.where(torch.arange(B)[:,None]%2==0,1.0,1.5)+.3*torch.randn(B,n); w=torch.zeros(B,n)
    for p in (F,r,w): p.requires_grad_(True)
    o=torch.optim.Adam([F,r,w],lr=.05)
    for i in range(it):
        for g in o.param_groups: g['lr']=.03*(1+math.cos(math.pi*i/it))+1e-4
        X=torch.view_as_complex(F); q,_=torch.linalg.qr(X); U=2*q@q.mH-torch.eye(4); s=1+r**2; W=torch.softmax(w,-1)
        UV=torch.einsum('bijk,blkm->biljm',U,U); C=torch.einsum('biljj->bil',UV).real/2; T=torch.einsum('biljm,bilmj->bil',UV,UV).real; Q=(T+4)/4
        d=torch.sqrt(torch.relu(2*Q-C*C)+1e-14); z=torch.sqrt(s[:,:,None]*s[:,None,:]); M=r[:,:,None]**2*r[:,None,:]**2
        # u^2+v^2 and u+v from squares, safe at the kink
        t1,t2=1+z*(C+d)/2,1+z*(C-d)/2; u=torch.sqrt(torch.maximum(t1**2,M)+1e-14); v=torch.sqrt(torch.maximum(t2**2,M)+1e-14)
        L=4*(u*u+v*v)-4*M-(1-4*k)*(u+v)**2; f=torch.einsum('bi,bj,bij->b',W,W,L); o.zero_grad(); f.sum().backward(); o.step()
    f,W,s=f.detach(),W.detach(),s.detach(); i=int(f.argmin()); keep=W[i]>1e-3; return float(f[i]),sorted(round(float(x),3) for x in s[i][keep])
for k in (1/7,.155,1/6):
    res=min(search(k,n) for n in (10,13)); print(f'2. kappa {k:.4f}: lowest action found {res[0]:.5f}; proved bound {words(k)[0]:.5f}; radius^2 of its points {res[1]}',flush=True)
G=[np.kron(a,b) for a,b in ((np.array([[0,1],[1,0]]),np.eye(2)),(np.diag([1,-1]),np.eye(2)),(np.array([[0,-1j],[1j,0]]),np.array([[0,1],[1,0]])),(np.array([[0,-1j],[1j,0]]),np.array([[0,-1j],[1j,0]])),(np.array([[0,-1j],[1j,0]]),np.diag([1,-1])))]
def wact(s,k):
    x=[E+e*s**.5*g for g in G for e in (1,-1)]; L=0
    for a_ in x:
        for b_ in x: l=np.abs(np.linalg.eigvals(a_@b_)); L+=((l**2).sum()-(.25-k)*l.sum()**2)/100
    return L
for k in (1/7,1/6,.18): print(f'3. kappa {k:.4f}: ten words at radius^2 = 2: {wact(2,k):.4f}, at radius^2 = 1: {wact(1,k):.4f}')
