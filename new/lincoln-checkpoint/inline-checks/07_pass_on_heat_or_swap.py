# Step 522's passing on, h = c * (u_y - u_x), on an 8x8 torus: all links at once, and one link at a time.
import numpy as np
rng=np.random.default_rng(1)
def links2d(L):
    idx=lambda r,c:(r%L)*L+c%L
    return [(idx(r,c),idx(r,c+1)) for r in range(L) for c in range(L)]+[(idx(r,c),idx(r+1,c)) for r in range(L) for c in range(L)]
L=8; E=links2d(L); N=L*L; u0=rng.normal(size=N); u0-=u0.mean()
for c in (1.0,0.5,0.25,0.2):
    u=u0.copy()
    for t in range(200):
        du=np.zeros(N)
        for a,b in E: f=c*(u[b]-u[a]); du[a]+=f; du[b]-=f
        u=u+du
        if not np.isfinite(u).all() or np.abs(u).max()>1e12: break
    print('all links at once, weight %.2f: spread after %d rounds = %.3g (start %.3g)'%(c,t+1,u.std(),u0.std()))
for c in (1.0,0.5):
    u=u0.copy()
    for t in range(200):
        for a,b in E: f=c*(u[b]-u[a]); u[a]+=f; u[b]-=f
    print('one link at a time, weight %.2f: spread after 200 rounds = %.3g; values are a reordering of the start: %s'%(c,u.std(),np.allclose(np.sort(u),np.sort(u0))))
# OUTPUT (as printed):
# all links at once, weight 1.00: spread after 16 rounds = 2.22e+12 (start 0.855)
# all links at once, weight 0.50: spread after 28 rounds = 9.45e+11 (start 0.855)
# all links at once, weight 0.25: spread after 200 rounds = 0.0395 (start 0.855)
# all links at once, weight 0.20: spread after 200 rounds = 1.69e-12 (start 0.855)
# one link at a time, weight 1.00: spread after 200 rounds = 0.855; values are a reordering of the start: True
# one link at a time, weight 0.50: spread after 200 rounds = 4.31e-34; values are a reordering of the start: False
