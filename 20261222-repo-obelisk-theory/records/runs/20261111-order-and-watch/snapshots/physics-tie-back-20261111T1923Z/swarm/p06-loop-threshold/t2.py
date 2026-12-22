"""T2: non-uniform send-back share rho(t) and interior return; threshold and pattern structure."""
import numpy as np, scipy.linalg as sl
from surfaceG import G_surface
from overlap import wbins
np.set_printoptions(precision=5,suppress=True)
rng=np.random.default_rng(20261111)

def eig_q(G,q,k=3):
    """leading eigen of q-weighted surface operator; returns values and surface patterns on supp(q)."""
    S=np.sqrt(q)[:,None]*G*np.sqrt(q)[None,:]
    vals,vecs=sl.eigh(S); idx=np.argsort(vals)[::-1][:k]
    return vals[idx],vecs[:,idx]
def nodes(vec,q):
    p=vec[q>0]; p=p[np.abs(p)>1e-10*np.abs(p).max()]; s=np.sign(p); return int(np.sum(s[1:]!=s[:-1]))
def lam1_general(B,w,G):
    """Perron value of the loop B W G (B nonnegative, not necessarily diagonal)."""
    ev=np.linalg.eigvals(B@(w[:,None]*G)); return np.max(ev.real)

N=200; t=(np.arange(N)+0.5)/N
profiles={
 'mirror rho=1':np.ones(N),
 'rho=0.5':0.5*np.ones(N),
 'rho=t (soft at base)':t,
 'rho=1-t (soft near A)':1-t,
 'step 0.2 below 1/2, 1 above':np.where(t<0.5,0.2,1.0),
 'random in [0.1,1]':rng.uniform(0.1,1,N),
 'rho=0 on band 0.4-0.6':np.where((t>0.4)&(t<0.6),0.0,1.0),
 'rho=0 below 0.3':np.where(t<0.3,0.0,1.0),
}
for kd in ['uniform','area','atten','footprint']:
    G=G_surface(N,kd); w=wbins(N,kd)
    l0,_=eig_q(G,w)
    print(f"\n=== weighting {kd}, N={N}; mirror lam1={l0[0]:.4f} ===")
    print(f"{'profile':32s} lam1/lam1_mirror  threshold x  [rho_min,rho_max]  lam2/lam1  nodes(1,2,3)  centre(p1)")
    for name,rho in profiles.items():
        q=w*rho; v,V=eig_q(G,q)
        p1=V[:,0]*np.sign(V[:,0].sum()); phi1=np.where(q>0,p1/np.sqrt(np.maximum(q,1e-300)),0)
        centre=np.sum(t*phi1*q)/np.sum(phi1*q)
        assert rho.min()*l0[0]-1e-9<=v[0]<=rho.max()*l0[0]+1e-9
        print(f"{name:32s} {v[0]/l0[0]:.4f}           {l0[0]/v[0]:.4f}       [{rho.min():.2f},{rho.max():.2f}]       {v[1]/v[0]:.4f}    {nodes(V[:,0],q)},{nodes(V[:,1],q)},{nodes(V[:,2],q)}       {centre:.4f}")
    # monotone path: absorb more and more (rho_s = 1 - s(1-rho)), lam1 must not increase
    for name in ['rho=t (soft at base)','random in [0.1,1]','rho=0 on band 0.4-0.6']:
        rho=profiles[name]; ls=[eig_q(G,w*(1-s*(1-rho)),1)[0][0] for s in np.linspace(0,1,21)]
        assert np.all(np.diff(ls)<=1e-9), name
    print("monotone check passed: lam1 never rises as the taken-in share grows (3 paths x 21 steps)")

# random-profile stress test of simplicity and nodal counts (incl. zeros in rho)
print("\n=== stress test: 2000 random piecewise-constant rho (values in [0,1], some zero) ===")
for kd in ['uniform','area','atten','footprint']:
    G=G_surface(60,kd); w=wbins(60,kd); bad=0; mingap=1
    for trial in range(2000):
        cuts=np.sort(rng.integers(1,60,rng.integers(1,8))); vals=rng.uniform(0,1,len(cuts)+1)
        vals[rng.uniform(size=len(vals))<0.25]=0.0
        if np.sum(np.repeat(vals,np.diff(np.r_[0,cuts,60]))>0)<3: continue
        rho=np.repeat(vals,np.diff(np.r_[0,cuts,60])); q=w*rho
        v,V=eig_q(G,q)
        if (nodes(V[:,0],q),nodes(V[:,1],q),nodes(V[:,2],q))!=(0,1,2) and np.sum(q>0)>=3: bad+=1
        mingap=min(mingap,1-v[1]/v[0])
    print(f"{kd:10s}: profiles violating nodal counts (0,1,2): {bad};  smallest relative gap 1-lam2/lam1: {mingap:.4f}")

# interior return
print("\n=== interior return (uniform weighting, N=200) ===")
G=G_surface(N,'uniform'); w=wbins(N,'uniform'); lm=eig_q(G,w,1)[0][0]
colmax=(w[:,None]*G).sum(0)      # sum_k w_k G_kl
print(f"mirror lam1/N^2={lm/N**2:.5f} (1/pi^2={1/np.pi**2:.5f}); passive-redistribution bound max_l sum_k w_k G_kl /N^2 = {colmax.max()/N**2:.5f} (1/8=0.125)")
print(f"largest possible threshold drop under a passive interior = {colmax.max()/lm:.4f}  (pi^2/8={np.pi**2/8:.4f})")
kstar=np.argmax(colmax); B=np.zeros((N,N)); B[kstar,:]=1.0          # absorb all, return all at the best height
print(f"attained by 'take in everything, return it all at height {t[kstar]:.3f}': lam1/lam1_mirror = {lam1_general(B,w,G)/lm:.4f}")
B=np.zeros((N,N)); B[0,:]=1.0
print(f"'take in everything, return it all at the base': lam1/lam1_mirror = {lam1_general(B,w,G)/lm:.4f}  (threshold rises)")
for rho0,gam in [(0.5,0.0),(0.5,0.5),(0.5,1.0),(0.5,1.5),(0.2,2.0)]:
    rho=rho0*np.ones(N); B=np.diag(rho+gam*(1-rho))
    print(f"local return: rho={rho0}, interior gain gamma={gam}: rho_eff={rho0+gam*(1-rho0):.2f}  lam1/lam1_mirror={lam1_general(B,w,G)/lm:.4f}")
# random passive redistributions never exceed the bound
mx=0
for trial in range(300):
    rho=rng.uniform(0,1,N); P=rng.uniform(0,1,(N,N))**rng.uniform(1,20); P/=P.sum(0)[None,:]
    P*=rng.uniform(0,1,N)[None,:]                                   # column sums <=1
    B=np.diag(rho)+P*(1-rho)[None,:]
    mx=max(mx,lam1_general(B,w,G)/lm)
print(f"300 random passive interiors: largest lam1/lam1_mirror = {mx:.4f} (bound {colmax.max()/lm:.4f})")

# two directions coupled only through the interior
print("\n=== two directions, coupled only through the interior (uniform, N=100) ===")
n=100; G=G_surface(n,'uniform'); w=wbins(n,'uniform'); Z=np.zeros((n,n))
GG=np.block([[G,Z],[Z,G]]); ww=np.r_[w,w]
for rhoA,rhoB,c in [(0.6,0.6,0.0),(0.6,0.6,0.3),(0.7,0.6,0.0),(0.7,0.6,0.3)]:
    rho=np.r_[rhoA*np.ones(n),rhoB*np.ones(n)]; gam=0.5
    I=np.eye(n); P=np.block([[(1-c)*I,c*I],[c*I,(1-c)*I]])*gam       # returns half of what it takes in; share c crosses
    B=np.diag(rho)+P*(1-rho)[None,:]
    L=B@(ww[:,None]*GG); ev,EV=np.linalg.eig(L); o=np.argsort(-ev.real); ev=ev.real[o]; EV=EV.real[:,o]
    v1=EV[:,0]; sA=np.sign(v1[:n].sum()); sB=np.sign(v1[n:].sum())
    massA=np.abs(v1[:n]).sum()/np.abs(v1).sum()
    print(f"rhoA={rhoA} rhoB={rhoB} cross={c}: lam1={ev[0]/n**2:.5f} lam2={ev[1]/n**2:.5f} (x N^-2); "
          f"leading pattern share in direction A={massA:.3f}, same sign in both={sA==sB}")
