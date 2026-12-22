"""Exact checks of the sealed heat pad maps. Only the two calibration depths are sampled."""
from fractions import Fraction as F
from itertools import product
import json
from folding_forecast import DEFAULT_REPO, REVISION as REV, load_host_source

ns, host_sha256 = load_host_source(DEFAULT_REPO)
OLD = (F(3,8),F(1,2))


def moments(host, fractions, keep, split):
    sites = [u for u in host.sites if u[0] in keep]
    mass = {u:host.vol[u]/host.n**2 for u in sites}
    edges = [(a,b,c) for (a,b),c in host.links.items() if a in mass and b in mass]
    assert all(a[0] == b[0] for a,b,_ in edges)
    # A uniform areal heater on a full azimuthal ring has radial surface
    # weights proportional to radius. This profile is for verification only.
    q = []
    for depth,eta in zip(OLD, fractions):
        rings = [k for k in range(host.n) if abs(F(2*k+1,2*host.n)-depth)<F(1,16)]
        weights = {k:F(2*k+1,sum(2*j+1 for j in rings)) for k in rings}
        assert sum(weights.values())==1
        q.append({u:weights.get(u[1],0)*(eta if u[0]=="I" else 1-eta)
                  if u[1]==u[2] else F() for u in sites})
    output = []
    for p in range(2):
        start = {u:w/mass[u] for u,w in q[p].items()}
        rows = []
        for j in range(5):
            rows.append([sum(q[s][u]*start[u] for u in sites) for s in range(2)])
            result = dict.fromkeys(sites,F())
            for a,b,c in edges:
                flux = c*(start[b]-start[a])
                result[a] += flux/mass[a]
                result[b] -= flux/mass[b]
            start = result
        output.append(rows)
    if not split:
        return output
    totals = {s:sum(v for u,v in mass.items() if u[0]==s) for s in keep}
    return output,totals


def gram_test(ve,vi):
    def val(a,b):
        return (1-a)*(1-b)/ve+a*b/vi
    count = 0
    for a,b in product([F(0),F(1,8),F(1,3),F(3,5),F(1)], repeat=2):
        x = [a,b]
        rx,tx = [F(7,3),F(5,2)], [F(3,4),F(9,7)]
        h = [[rx[i]*val(x[i],x[j])*tx[j] for j in range(2)] for i in range(2)]
        det = h[0][0]*h[1][1]-h[0][1]*h[1][0]
        assert det == rx[0]*rx[1]*tx[0]*tx[1]*(a-b)**2/(ve*vi)
        j = det/(h[0][0]*h[1][1])
        assert (j>0)==(a!=b)
        center = vi/(ve+vi)
        assert val(a,b)==val(2*center-a,2*center-b)
        count += 1
    return count


def main():
    checked=[]
    for n in (16,32):
        for name in ("Cone3D","Cone3DExactArea"):
            host=ns[name](n)
            all_sides,V=moments(host,(F(0),F(0)),("E","I"),True)
            ext=moments(host,(F(0),F(0)),("E",),False)
            assert all_sides==ext
            # Exact finite-time coefficients are quadratic in reciprocal contact.
            etas=(F(1,5),F(3,7))
            mix=moments(host,etas,("E","I"),False)
            interior=moments(host,(F(1),F(1)),("I",),False)
            for p,q,k in product(range(2),range(2),range(5)):
                assert mix[p][k][q] == ((1-etas[p])*(1-etas[q])*ext[p][k][q]
                                          +etas[p]*etas[q]*interior[p][k][q])
            checked.append(dict(n=n,convention=name,fraction_pairs=gram_test(V["E"],V["I"]),
                                time_derivatives_checked=[0,1,2,3,4],
                                exterior_only_matches=True))
    print(json.dumps(dict(revision=REV,host_sha256=host_sha256,
                          depths=[str(d) for d in OLD],checked=checked),indent=2))


if __name__ == "__main__":
    main()
