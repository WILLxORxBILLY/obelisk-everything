"""Exact checks for the address-array and full block-Krylov identities."""
from fractions import Fraction as F
from itertools import product
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[2] / "arena"))
from hosts import HOSTS


def walk_profile(d, switch, down, across):
    """Enumerate v1 headings; a down step advances the landing bin."""
    profile = [F(0)] * (d + 1)
    if d == 0:
        return [down + across]
    for headings in product((0, 1), repeat=d):
        mass = down if headings[0] else across
        for a, b in zip(headings, headings[1:]):
            mass *= switch if a != b else 1 - switch
        profile[sum(headings)] += mass
    return profile


def square(value, i, j):
    return value(i, j) + value(i+1, j+1) - value(i, j+1) - value(i+1, j)


def verify_arrays(n):
    boxes = [(i, j) for j in range(n-1) for i in range(j)]
    assert len(boxes) == (n-1)*(n-2)//2
    down, across = F(2, 5), F(3, 5)
    profiles = [walk_profile(d, F(1, 3), down, across) for d in range(n)]
    assert all(sum(profile) == down + across for profile in profiles)

    def landing(i, j, b, s):
        return profiles[s][b-i] if j-i == s and i <= b <= j else 0

    def local(d, offset):
        return profiles[d][offset] if 0 <= offset <= d else 0

    for i, j in boxes:
        d = j-i
        for b, s in product(range(n), repeat=2):
            k = b-i
            expected = ((s == d)*(local(d, k) + local(d, k-1))
                        - (s == d+1)*local(d+1, k)
                        - (s == d-1)*local(d-1, k-1))
            assert square(lambda x, y: landing(x, y, b, s), i, j) == expected

        # Check the entire quadratic form of the single-link tangent by polarization.
        for a, b in product(range(n), repeat=2):
            def product_read(x, y):
                return -((x == a)-(y == a))*((x == b)-(y == b))
            def inc(x, pad):
                return (x+1 == pad)-(x == pad)
            assert square(product_read, i, j) == inc(i, a)*inc(j, b) + inc(i, b)*inc(j, a)


def verify_chain(host, *, test_feedback=False):
    sites = host.sites
    mass = [host.vol[s] for s in sites]
    index = {s: i for i, s in enumerate(sites)}
    edges = [(index[s], index[t], c) for (s, t), c in host.links.items()]

    def heat(v):
        result = [F(0)] * len(sites)
        for i, j, c in edges:
            flux = host.n**2 * c * (v[i]-v[j])
            result[i] += flux / mass[i]
            result[j] -= flux / mass[j]
        return result

    def inner(x, y):
        return sum(m*a*b for m, a, b in zip(mass, x, y))

    def coordinates(v):
        return [inner(q, v)/norm for q, norm in zip(basis, norms)]

    # Rational orthogonal columns in the mass metric avoid square roots.
    pads = (0, len(sites)-1)
    if test_feedback and edges:
        pads = edges[0][:2]  # Existing adjacent sites; take no new host or geometric fixture.
    ports = [[F(i == j)/mass[i] for i in range(len(sites))] for j in pads]
    basis, norms, levels = [], [], []
    candidates = ports
    level = 0
    while candidates:
        block = []
        for v in candidates:
            coeffs = coordinates(v)
            residual = [v[i]-sum(a*q[i] for a, q in zip(coeffs, basis)) for i in range(len(v))]
            norm = inner(residual, residual)
            if norm:
                basis.append(residual)
                norms.append(norm)
                levels.append(level)
                block.append(residual)
        candidates = [heat(q) for q in block]
        level += 1

    for j, q in enumerate(basis):
        image = heat(q)
        coeffs = coordinates(image)
        assert all(a == 0 for i, a in enumerate(coeffs) if abs(levels[i]-levels[j]) > 1)
        assert all(image[i] == sum(a*w[i] for a, w in zip(coeffs, basis))
                   for i in range(len(sites)))
    for port in ports:
        assert all(a == 0 for a, layer in zip(coordinates(port), levels) if layer > 0)

    if test_feedback:
        # Native states are temperatures. Krylov columns are orthogonal in the
        # mass metric, so a node port reads q[pad] and injects coordinates(C^-1 e).
        compressed_heat = [coordinates(heat(q)) for q in basis]
        compressed_ports = [coordinates(b) for b in ports]
        dt = F(1, 128)
        returns = {}
        for active in product((False, True), repeat=2):
            native = ports[0][:]  # common unit impulse at the first node
            reduced = compressed_ports[0][:]
            for _ in range(3):
                signals = [native[pad] for pad in pads]
                observed = [sum(z*q[pad] for z, q in zip(reduced, basis)) for pad in pads]
                assert signals == observed
                # Each enabled element draws the cube of its own observed value.
                loads = [on*y**3 for on, y in zip(active, signals)]
                reduced_loads = [on*y**3 for on, y in zip(active, observed)]
                drift = heat(native)
                native = [x-dt*(h+sum(b[i]*f for b, f in zip(ports, loads)))
                          for i, (x, h) in enumerate(zip(native, drift))]
                reduced = [z-dt*(sum(v*col[i] for v, col in zip(reduced, compressed_heat))
                                 + sum(b[i]*f for b, f in zip(compressed_ports, reduced_loads)))
                           for i, z in enumerate(reduced)]
                assert native == [sum(z*q[i] for z, q in zip(reduced, basis))
                                  for i in range(len(sites))]
            returns[active] = native[pads[1]]
        mixed = returns[True, True]-returns[True, False]-returns[False, True]+returns[False, False]
        if host.name == 'Cone3D':
            assert mixed == F(921921895881, 140737488355328)
            print('three-bin Cone3D cubic mixed return:', mixed)


def verify_node_signs():
    # Native four-node network; entries of the positive stiffness in its Lanczos basis.
    def energy(a, b):
        return sum(g*(a[i]-a[j])*(b[i]-b[j]) for i,j,g in ((0,2,3),(0,3,4),(1,3,5)))

    e0, e1 = (1,0,0,0), (0,1,0,0)
    h1, h2 = (0,0,F(-3,5),F(-4,5)), (0,0,F(4,5),F(-3,5))
    assert (energy(e0, h1), energy(e0, h2)) == (5, 0)
    assert (energy(e1, h1), energy(e1, h2), energy(h1, h2)) == (4, 3, F(72,25))


if __name__ == "__main__":
    for n in (3, 4, 8):
        verify_arrays(n)
    for make in HOSTS:
        verify_chain(make(3))
        verify_chain(make(3), test_feedback=True)
    verify_node_signs()
    print("Address arrays at 3/4/8, rational block intertwining on all eight 3-bin hosts, and signed triangle verified.")
