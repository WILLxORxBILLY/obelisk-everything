"""Compare the Lean row formulas with the actual ring-weighted host links."""
from fractions import Fraction
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from hosts import HOSTS, Cone3D, Cone3DExactArea, MatchedCylinder


def stiffness(n, host, sites, tau, sector):
    mode = {}
    residual = {}
    for site in sites:
        i, j = host.y[site], host.x[site]
        radius = i + Fraction(1, 2)
        mode[site] = radius * (j + Fraction(1, 2))
        residual[site] = n * tau * sector**2 * host.vol[site] * mode[site] / radius**2
    for (a, b), conductance in host.links.items():
        assert (a in mode) == (b in mode)
        if a not in mode:
            continue
        scale = tau if host.y[a] != host.y[b] else 1
        flow = n * scale * conductance * (mode[a] - mode[b])
        residual[a] += flow
        residual[b] -= flow
    return residual


def check(n, factory, tau):
    host = factory(n)
    interior = [s for s in host.sites if s[0] == "I"]
    assert len(interior) == n * (n + 1) // 2
    for site, actual in stiffness(n, host, interior, tau, 1).items():
        _, i, j = site
        radius = i + Fraction(1, 2)
        expected = radius**2 if j == n - 1 else 0
        if i == j:
            expected += (tau - 1) * radius**2
            if factory is Cone3DExactArea:
                expected -= tau / 12
        assert actual == expected, (n, factory, site, tau, actual, expected)


if __name__ == "__main__":
    for n in (1, 2, 4, 8, 16):
        for factory in (Cone3D, Cone3DExactArea):
            for tau in (Fraction(1), Fraction(3), Fraction(1, 3)):
                check(n, factory, tau)
    # The uncut cylinder has the same bulk rows. Its missing top, base and
    # outer faces supply the boundary corrections for the product rz.
    for n in (2, 4, 8, 16):
        host = MatchedCylinder(n)
        for (i, j), actual in stiffness(n, host, host.sites, 1, 1).items():
            radius, depth = i + Fraction(1, 2), j + Fraction(1, 2)
            expected = radius**2 * (int(j == n-1) - int(j == 0))
            if i == n-1:
                expected += n * depth
            assert actual == expected

    # The other hosts only specify scalar transport. Apply their native
    # stiffness to the same coordinate product as a control. No azimuthal
    # potential is supplied to a table, flat slice or transport-free host.
    for factory in HOSTS:
        if factory in (Cone3D, Cone3DExactArea, MatchedCylinder):
            continue
        host = factory(8)
        scalar = stiffness(8, host, host.sites, 1, 0)
        assert sum(scalar.values()) == 0
        assert any(scalar.values()) == bool(host.links)
        print(f"{host.name}: scalar control, {sum(v != 0 for v in scalar.values())} nonzero rows")
    print("All interior rows, including the axis, diagonal and base, match the rational stencil.")
