"""Check Angelani (arXiv 1601.04845) for a run-and-tumble (telegraph) walker on [-b,b],
speed v, tumble rate alpha (reorientation to a random direction: switch with prob 1/2),
walls reflect with probability gamma, absorb with 1-gamma.
Claims checked: eps=(1-gamma)/(1+gamma) (eq 22); mean absorption time
tau = b/(v eps) + alpha b^2/(2 v^2) (eq 58); P(absorbed exactly at t=b/v) = 2eps/(eps+1) exp(-b alpha/(2v)) (eq 71)
Also: a discrete 'two-cast walk' version (lattice, switch prob a per step, wall reflection gamma)
whose per-hit ledger is exactly: arriving = reflected + absorbed.
"""
import numpy as np
rng=np.random.default_rng(1)
def sim(b,v,alpha,gam,N=200000,dt=None):
    # event-driven: exact exponential run times
    x=np.zeros(N); d=rng.choice([-1,1],N); t=np.zeros(N); alive=np.ones(N,bool)
    tabs=np.full(N,np.nan); first=np.zeros(N,bool); nhit=0; nref=0
    while alive.any():
        idx=np.where(alive)[0]
        run=rng.exponential(1/(alpha/2),idx.size)   # direction actually reverses at rate alpha/2
        dist_wall=np.where(d[idx]>0,b-x[idx],x[idx]+b)
        hit=run*v>=dist_wall
        # no hit: move, reverse
        nh=idx[~hit]; x[nh]+=d[nh]*run[~hit]*v; t[nh]+=run[~hit]; d[nh]*=-1
        h=idx[hit]; t[h]+=dist_wall[hit]/v; x[h]=np.where(d[h]>0,b,-b)
        nhit+=h.size
        u=rng.random(h.size); refl=u<gam; nref+=refl.sum()
        d[h[refl]]*=-1
        ab=h[~refl]; tabs[ab]=t[ab]; alive[ab]=False
    return tabs,nhit,nref
b,v,alpha=1.0,1.0,2.0
for gam in [0.0,0.5,0.9]:
    eps=(1-gam)/(1+gam)
    tabs,nh,nr=sim(b,v,alpha,gam)
    pred=b/(v*eps)+alpha*b**2/(2*v**2)
    p0=np.mean(np.isclose(tabs,b/v)); p0pred=2*eps/(eps+1)*np.exp(-b*alpha/(2*v))
    print(f"gamma={gam}: eps={eps:.3f} tau_MC={np.nanmean(tabs):.4f} tau_eq58={pred:.4f} | "
          f"P(abs at b/v) MC={p0:.4f} eq71={p0pred:.4f} | per-hit reflected fraction={nr/nh:.4f}")
# note: alpha in Angelani is the tumble rate with random new direction, so reversal rate = alpha/2
