"""Fixed-pattern transfer from an equilibrium-balanced source, at pinned revision 48e62f5."""
import json
import math
import numpy as np
from scipy.linalg import eigh
from scipy.sparse import eye
from scipy.special import ive
import folding_forecast as base

TIMES = np.array([1/128, 1/64, 1/32, 1/16])

def run(host, frozen=None):
    n = host.n
    radius = np.array([host.y[s] + 0.5 for s in host.sites]) / n
    depth = np.array([host.x[s] + 0.5 for s in host.sites]) / n
    gen, root, exit_rate = base.symmetric_heat(host)
    mass = root**2
    a, b = np.cos(np.pi*radius), np.cos(np.pi*depth)
    U, V = a+b, a*b
    detector = np.cos(2*np.pi*radius)*np.cos(2*np.pi*depth)
    if frozen is None:
        parts = np.array([[s[0] == side for s in host.sites] for side in ("E","I")])
        weights = parts * mass
        c, d = np.linalg.solve(np.column_stack((weights @ V, weights.sum(axis=1))), -(weights @ U))
        assert np.linalg.norm(weights @ (U+c*V+d)) < 5e-15
    else:
        c, d = frozen
    src = root*(U+c*V+d)
    src /= np.linalg.norm(src)
    obs = root*detector
    obs /= np.linalg.norm(obs)
    assert abs(src @ obs) < 1e-12
    z = TIMES * exit_rate
    orders = []
    for zi in z:
        k = 1
        while math.log(2)+math.hypot(zi,k)-zi-k*math.asinh(k/zi)>math.log(1e-13):
            k+=1
        orders.append(k)
    k = np.arange(max(orders)+1)
    coeff = 2*ive(k[:,None], z)
    coeff[0] /= 2
    coeff[k[:,None] > orders] = 0
    A = eye(len(src), format='csr') + gen / exit_rate
    prev, cur = src, A @ src
    moments = np.zeros(len(k))
    moments[:2] = obs @ prev, obs @ cur
    for j in range(2,len(k)):
        prev, cur = cur, 2*(A @ cur)-prev
        moments[j] = obs @ cur
    y = moments @ coeff
    if n == 16:
        lam, vec = eigh(gen.toarray())
        assert np.max(abs(y-np.exp(np.outer(TIMES,lam)) @ ((vec.T@src)*(vec.T@obs)))) < 1e-11
    return (c,d), y.tolist()

if __name__ == "__main__":
    hosts, checksum = base.load_host_source(base.DEFAULT_REPO)
    output = {"base":base.REVISION,"host_sha256":checksum,"times":TIMES.tolist(),"meshes":{}}
    for n in (16,32,64,128):
        cone = hosts["Cone3D"](n)
        params,y = run(cone)
        flat = hosts["FlatMeridian"](n)
        for edge in flat.links:
            if edge[0][0] == "E":
                flat.links[edge] *= 2
        comp = {name:run(h,params)[1] for name,h in
                (("flat_two_rate",flat),("cylinder",hosts["MatchedCylinder"](n)))}
        assert max(abs(v) for row in comp.values() for v in row)<1e-10
        output["meshes"][n] = dict(coefficients=params,cone=y,**comp)
    print(json.dumps(output,indent=2))
