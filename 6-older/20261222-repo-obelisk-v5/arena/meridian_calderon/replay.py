"""Exact diagonal-terminal response for arena meridians."""
from itertools import combinations
import json
from fractions import Fraction as F
from pathlib import Path
import sys

ARENA = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ARENA))
import hosts


def terminals(host):
    return sorted(
        (site for site in host.sites if host.x[site] == host.y[site]),
        key=lambda site: (site[:-2], host.x[site]),
    )


def response(host, *, frequency=0, sector=0, radial_rate=1, series_change=False, reduction=None):
    ports = terminals(host)
    sites = host.sites if reduction is None else sorted({site for edge in reduction for site in edge})
    interior = [site for site in sites if site not in ports]
    order = interior + ports
    index = {site: i for i, site in enumerate(order)}
    stiffness = [[F(0) for _ in order] for _ in order]
    links = dict(host.links if reduction is None else reduction)
    if series_change:
        for site in [(host.n - 1, 0), ("E", host.n - 1, 0)]:
            if site in interior:
                corner = site
                break
        else:
            raise ValueError("no exterior corner to change")
        first, second = [edge for edge in links if corner in edge]
        a, b = links[first], links[second]
        links[first] = 2 * a
        links[second] = 1 / (1 / b + 1 / (2 * a))
    for (a, b), g in links.items():
        if radial_rate != 1 and host.y[a] != host.y[b]:
            g *= radial_rate
        i, j = index[a], index[b]
        stiffness[i][i] += g
        stiffness[j][j] += g
        stiffness[i][j] -= g
        stiffness[j][i] -= g
    for i, site in enumerate(order):
        radius_bin = host.y[site] + F(1, 2) if sector else 1
        diagonal = frequency + radial_rate * sector**2 / radius_bin**2
        if diagonal:
            stiffness[i][i] += host.vol[site] * diagonal
    for i in range(len(interior)):
        pivot = stiffness[i][i]
        assert pivot > 0, (host.name, i)
        neighbors = [j for j in range(i + 1, len(order)) if stiffness[i][j]]
        for j in neighbors:
            for k in neighbors:
                stiffness[j][k] -= stiffness[j][i] * stiffness[i][k] / pivot
    return [row[len(interior):] for row in stiffness[len(interior):]]


def check_response(host, matrix):
    assert matrix == list(map(list, zip(*matrix)))
    assert all(sum(row) == 0 for row in matrix)
    for i, a in enumerate(terminals(host)):
        for j, b in enumerate(terminals(host)):
            if i != j:
                same_sheet = a[:-2] == b[:-2]
                assert (matrix[i][j] == 0) if not same_sheet else matrix[i][j] < 0


def reduced_links(host, schedule):
    links = {tuple(sorted(edge)): weight for edge, weight in host.links.items()}
    boundary = set(terminals(host))
    for side in ("E", "I"):
        def label(pair):
            i, j = pair
            return (side, i, j) if side == "E" or i < 0 else (side, j, i)

        for move, node, adjacent in schedule:
            node = label(node)
            adjacent = [label(pair) for pair in adjacent]
            assert node not in boundary
            if move == "star":
                assert set(adjacent) == {v for edge in links if node in edge for v in edge if v != node}
                arms = {v: links.pop(tuple(sorted((node, v)))) for v in adjacent}
                total = sum(arms.values())
                for a, b in combinations(adjacent, 2):
                    edge = tuple(sorted((a, b)))
                    links[edge] = links.get(edge, F(0)) + arms[a] * arms[b] / total
            else:
                assert move == "triangle"
                assert all(node not in edge for edge in links)
                triangle = [links.pop(tuple(sorted((a, b)))) for a, b in combinations(adjacent, 2)]
                ab, ac, bc = triangle
                total = ab * ac + ab * bc + ac * bc
                for v, opposite in zip(adjacent, (bc, ac, ab)):
                    links[tuple(sorted((node, v)))] = total / opposite
    return links


def check_embedding(n, links, encoding):
    rotation = {tuple(v): [tuple(w) for w in neighbors] for v, neighbors in encoding}
    hub = (-1, -1)
    ports = [(i, i) for i in range(n)]
    order = rotation[hub]
    assert len(order) == n and set(order) == set(ports)
    assert all((b[0] - a[0]) % n == (order[1][0] - order[0][0]) % n
               for a, b in zip(order, order[1:] + order[:1]))
    assert (order[1][0] - order[0][0]) % n in {1, n - 1}
    edges = {tuple(sorted((a[1:], b[1:]))) for a, b in links if a[0] == "E"}
    edges.update(tuple(sorted((hub, v))) for v in ports)
    directed = {(a, b) for a, b in edges} | {(b, a) for a, b in edges}
    assert directed == {(a, b) for a, neighbors in rotation.items() for b in neighbors}
    assert all(len(neighbors) == len(set(neighbors)) for neighbors in rotation.values())
    reached = {hub}
    pending = [hub]
    while pending:
        a = pending.pop()
        for b in rotation[a]:
            if b not in reached:
                reached.add(b)
                pending.append(b)
    assert reached == rotation.keys()
    remaining = directed.copy()
    faces = 0
    while remaining:
        start = next(iter(remaining))
        a, b = start
        while (a, b) in remaining:
            remaining.remove((a, b))
            neighbors = rotation[b]
            a, b = b, neighbors[(neighbors.index(a) + 1) % len(neighbors)]
        assert (a, b) == start
        faces += 1
    assert len(rotation) - len(edges) + faces == 2


def determinant(matrix):
    rows = [row[:] for row in matrix]
    result = F(1)
    for i in range(len(rows)):
        pivot = next((j for j in range(i, len(rows)) if rows[j][i]), None)
        if pivot is None:
            return F(0)
        if pivot != i:
            rows[pivot], rows[i] = rows[i], rows[pivot]
            result = -result
        value = rows[i][i]
        result *= value
        for j in range(i + 1, len(rows)):
            scale = rows[j][i] / value
            for k in range(i + 1, len(rows)):
                rows[j][k] -= scale * rows[i][k]
    return result


def positive_circular_minors(matrix):
    count = 0
    for k in range(1, len(matrix) // 2 + 1):
        for indices in combinations(range(len(matrix)), 2 * k):
            for shift in range(k):
                rotated = indices[shift:] + indices[:shift]
                rows, cols = rotated[:k], rotated[k:][::-1]
                assert (-1)**k * determinant([[matrix[i][j] for j in cols] for i in rows]) > 0
                count += 1
    return count


def run(n):
    for build in hosts.HOSTS:
        host = build(n)
        if host.name == "MonotoneNull":
            assert not host.links
            continue
        check_response(host, response(host))
    half, area = hosts.Cone3D(n), hosts.Cone3DExactArea(n)
    flat, cylinder = hosts.FlatMeridian(n), hosts.MatchedCylinder(n)
    e = response(half)
    f = response(flat)
    c = response(cylinder)
    for host in (half, area, flat, cylinder):
        dc = response(host)
        assert dc == response(host, series_change=True)
        assert response(host, frequency=1) != response(host, frequency=1, series_change=True)
    assert e == response(area)
    assert response(half, frequency=1) != response(area, frequency=1)
    assert response(half, sector=1) != response(area, sector=1)
    assert f[0][1] == f[n - 1][n - 2]
    assert e[0][1] != e[n - 1][n - 2]
    assert all(e[i][j] + e[n + i][n + j] == c[i][j] for i in range(n) for j in range(n))
    assert c[0][n - 1] < 0
    schedule = json.loads(Path(__file__).with_name("reductions.json").read_text())[str(n)]
    embedding = json.loads(Path(__file__).with_name("embeddings.json").read_text())[str(n)]
    for host in (half, area, flat):
        reduced = reduced_links(host, schedule)
        assert len(reduced) == n * (n - 1)
        assert response(host, reduction=reduced) == response(host)
        check_embedding(n, reduced, embedding)
    count = positive_circular_minors(c)
    print(f"n={n}: {len(schedule)} moves per sealed sheet leave {n * (n - 1) // 2} edges; "
          f"open-cylinder response has {count} positive circular minors")
    # These exact rates bracket .70409 and 1.42028. Monotonicity in rate is proved separately.
    lo, hi = response(half, radial_rate=F(3, 4)), response(half, radial_rate=F(5, 4))
    assert lo[0][0] < e[0][0] < hi[0][0]
    print(f"n={n}: DC split-sheet cone near/far conductance ratio = {e[0][1] / e[n - 1][n - 2]}")
    print(f"n={n}: flat ratio 1; split-cone and open-cylinder pooled DC equal; open-cylinder end coupling {c[0][n - 1]}")
    print(f"n={n}: area conventions tie at DC, separate at s=1 and m=1; series witness ties at DC and separates at s=1")


if __name__ == "__main__":
    for n in (4, 8):
        run(n)
