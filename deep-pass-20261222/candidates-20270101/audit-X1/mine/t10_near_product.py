import numpy as np
from scipy.linalg import expm
from fermi import ratio_thmA
rng = np.random.default_rng(31)
def J0(M):
    G = np.zeros((2*M,2*M))
    for k in range(M): G[2*k,2*k+1] = 1; G[2*k+1,2*k] = -1
    return G
def gm2(G, mA, mB):
    N = 2*(mA+mB); return -0.5*np.log(ratio_thmA(G[:N,:N], mA, mB))
for (mA,mB,mC) in [(1,1,1),(2,1,1),(2,2,1),(2,2,2),(3,2,2),(3,3,3)]:
    M = mA+mB+mC; G0 = J0(M); worst = np.inf; neg = 0; exps = []
    for k in range(400):
        H = rng.normal(size=(2*M,2*M)); H = H - H.T; H /= np.linalg.norm(H)
        vals = []
        for th in (0.02, 0.04, 0.08):
            O = expm(th*H); G = O @ G0 @ O.T; vals.append(gm2(G, mA, mB))
        vals = np.array(vals)
        if vals.min() < -1e-15: neg += 1
        worst = min(worst, (vals/np.array([0.02,0.04,0.08])**4).min())
        if vals[0] > 1e-16 and vals[1] > 1e-16: exps.append(np.log(vals[1]/vals[0])/np.log(2))
    print('(%d,%d,%d): 400 random directions from the local-vacuum product state: negatives %d; min GM2/theta^4 = %.3e; median scaling exponent %.2f' % (mA,mB,mC,neg,worst,np.median(exps)))
