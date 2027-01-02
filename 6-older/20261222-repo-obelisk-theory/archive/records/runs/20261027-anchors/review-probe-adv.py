import sys, os, math
sys.dont_write_bytecode = True
RUN = sys.argv[1]; sys.path.insert(0, RUN)
import anchors77 as A
pl = A.placements()
orig = A.dist_fn
# Adversarial: reader squeezes the anchors (short provision texts) by fa, the writers' passages by fs.
def run(fa, fs, sigma, m, k):
    def df(name):
        if name == "ADV_S": return (lambda d: fs*d), (lambda d: fs)
        return orig(name)
    A.dist_fn = df
    # C4 path reads anchors through identity; emulate anchors read through fa by scaling the declared places:
    # reading fa*x at declared x is the same as a reader with g=fa on anchors.
    c = dict(arm="ADV", reader="G", par=sigma, dist="ADV_S", layout="wide", m=m, k=k)
    # run_cell reads anchors via g (=stands' squeeze) unless arm C4; patch: use arm C4 (identity) and pre-scale positions
    hs, ds = A.anchor_positions("wide", m)
    old = A.anchor_positions
    A.anchor_positions = lambda lay, mm: (hs, ds)
    c["arm"] = "C4"
    # identity on anchors -> reads ~ ds + noise; we want fa*ds: emulate by declaring targets ds/fa (same OLS slope b = fa)
    A.C5_F = None
    r = A.run_cell(dict(c), pl, reps=4000, noise_prefix="rev77")
    A.anchor_positions = old; A.dist_fn = orig
    return r
# direct analytic + simple MC without hacks
import random
def mc(fa, fs, sigma, m, k, reps=4000):
    hs, ds = A.anchor_positions("wide", m); rng = random.Random("rev77adv")
    rhos=[]; rej=0
    for _ in range(reps):
        yd=[[fa*x+rng.gauss(0,sigma) for _ in range(k)] for x in ds]
        yh=[[x+rng.gauss(0,sigma) for _ in range(k)] for x in hs]
        ad,bd,pd,_=A.ols(ds,yd); ah,bh,ph,_=A.ols(hs,yh)
        rhos.append(fs*bh/bd); rej += pd < A.ALPHA
    rhos.sort(); return rhos[len(rhos)//2], rej/reps
for fa, fs in ((1.0,0.9),(0.9,1.0),(0.95,0.9),(0.9,0.9)):
    med, rej = mc(fa, fs, 0.01, 2, 3)
    print(f"anchors x{fa}, passages x{fs}, G0.01 m2 k3: median rho {med:.4f}; anchors' slope test rejects b=1 in {rej:.3f}")
