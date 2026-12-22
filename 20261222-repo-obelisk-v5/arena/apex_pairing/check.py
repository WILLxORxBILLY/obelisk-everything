"""Exact finite-load check of the mixed coefficient on the eight arena hosts."""
from fractions import Fraction
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from hosts import HOSTS
from write_reset.baseline import solve


def dot(x, y):
    return sum(a*b for a,b in zip(x,y))


def check(factory):
    host = factory(8)
    sites = [s for s in host.sites if len(s)==2 or s[0]=="E"]
    index = {s:i for i,s in enumerate(sites)}
    size = len(sites)
    # A unit shunt makes this algebraic check invertible even on MonotoneNull.
    stiffness = [[Fraction(i==j) for j in range(size)] for i in range(size)]
    for (a,b),g in host.links.items():
        if a in index and b in index:
            i,j = index[a],index[b]
            stiffness[i][i] += g
            stiffness[j][j] += g
            stiffness[i][j] -= g
            stiffness[j][i] -= g

    ports = {host.x[s]:index[s] for s in sites if host.x[s]==host.y[s]}
    def dipole(a,b):
        return [int(i==ports[a])-int(i==ports[b]) for i in range(size)]
    probe = dipole(6,7)
    def reading(t, links):
        loaded = [[v + t*sum(link[i]*link[j] for link in links)
                   for j,v in enumerate(row)] for i,row in enumerate(stiffness)]
        return dot(probe,solve(loaded,probe))
    empty = reading(0,())
    field = solve(stiffness,probe)
    coefficients = []
    for a,b in ((dipole(0,2),dipole(1,4)), (dipole(1,2),dipole(0,4))):
        t = Fraction(1,7)
        ga,gb = solve(stiffness,a),solve(stiffness,b)
        ha,hb = dot(a,field),dot(b,field)
        transfer = dot(a,gb)
        assert transfer==dot(b,ga)
        p,q = 1+t*dot(a,ga),1+t*dot(b,gb)
        direct = (reading(t,(a,b))-reading(t,(a,))-reading(t,(b,))+empty)/t**2
        coefficient = 2*ha*hb*transfer
        closed = (coefficient - t*transfer**2*(ha**2/p+hb**2/q))/(p*q-(t*transfer)**2)
        assert direct==closed
        coefficients.append(coefficient)
    return coefficients


if __name__ == "__main__":
    results = {factory.__name__:check(factory) for factory in HOSTS}
    assert results["Cone3D"] == results["Cone3DExactArea"]
    assert results["MonotoneNull"] == [0,0]
    print("Exact rank-two mixed return verified on every arena host with a unit shunt.")
