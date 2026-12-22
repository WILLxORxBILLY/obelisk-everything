"""Exact pilot for the mirror-memory lane. Uses the sealed finite heat operator."""
from pathlib import Path
import sys
from collections import defaultdict
from fractions import Fraction as F

def leakage(host, verify_addresses=False):
    # Rows of L on fiber-constant observables in the sealed reversible heat law.
    fibers = {s: tuple(sorted((host.x[s], host.y[s]))) for s in host.sites}
    rows = {s: defaultdict(F) for s in host.sites}
    for (u, v), c in host.links.items():
        for a,b in ((u,v),(v,u)):
            rate = c/host.vol[a]
            rows[a][fibers[b]] += rate
            rows[a][fibers[a]] -= rate
    first, pivots = {}, {}
    for site, fiber in fibers.items():
        if fiber not in first:
            first[fiber] = rows[site]
            continue
        row = rows[site].copy()
        for j,w in first[fiber].items():
            row[j] -= w
        row = {j:w for j,w in row.items() if w}
        while row:
            j = min(row)
            w = row[j]
            if j not in pivots:
                pivots[j] = {k:v/w for k,v in row.items()}
                break
            for k,v in pivots[j].items():
                row[k] = row.get(k,0)-w*v
                if not row[k]:
                    del row[k]
    if verify_addresses:
        for target in ((0,1), (host.n-2,host.n-1)):
            weight, total = defaultdict(F), defaultdict(F)
            for s, k in fibers.items():
                weight[k] += host.vol[s]
                total[k] += host.vol[s]*rows[s][target]
            mean = {k:total[k]/v for k,v in weight.items()}
            visible = sum(weight[k]*v*v for k,v in mean.items())
            hidden = sum(host.vol[s]*(rows[s][target]-mean[k])**2 for s,k in fibers.items())
            print(host.name, target, hidden/visible if visible else 'dark')
    return len(first), len(pivots)

if __name__ == '__main__':
    sys.path.insert(0, str(Path(__file__).resolve().parents[2] / 'arena'))
    from hosts import HOSTS, FlatMeridian

    for make in HOSTS:
        print(make(4).name, [leakage(make(n)) for n in (4,8,16,32)])
        leakage(make(4), verify_addresses=True)

    flat = FlatMeridian(4)
    flat.name = 'TwoRateFlat'
    for edge in flat.links:
        if edge[0][0] == 'E':
            flat.links[edge] *= 2
    print(flat.name, leakage(flat, verify_addresses=True))
