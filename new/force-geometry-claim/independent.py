"""Independent checks of the native banks. Does not call the interpreter."""
from fractions import Fraction as F
from math import gcd


def rank2_pair(x, y):
    return ((x & 1) & ((y >> 1) & 1)) ^ (((x >> 1) & 1) & (y & 1))


def rank2_turn(actor, x):
    return x ^ (actor if rank2_pair(actor, x) else 0)


def collision(record, target):
    seen = {}
    for i, (r, t) in enumerate(zip(record, target)):
        key = tuple(r) if isinstance(r, list) else r
        if key in seen and target[seen[key]] != t:
            return [seen[key], i]
        seen.setdefault(key, i)
    return None


def fibre_status(record, fibre, target):
    values = [
        t
        for r, t in zip(record, target)
        if (tuple(r) if isinstance(r, list) else r) == fibre
    ]
    if not values:
        return "infeasible"
    if all(v == values[0] for v in values):
        return values[0]
    return "free"


def is_cell(r, h):
    return 0 <= h < 1 and (1 - h) <= r <= 1


def on_iface(r, h):
    return 0 <= h < 1 and r == 1 - h


def interior(r, h):
    return 0 <= h < 1 and 0 <= r < 1 - h


def bracket(p, q):
    return p[0] * q[1] - p[1] * q[0]


def from_ports(p, q):
    if bracket(p, q) == 0:
        raise ValueError("idle line")
    return (
        -(p[0] * q[1] + q[0] * p[1]),
        2 * p[0] * q[0],
        -(2 * p[1] * q[1]),
    )


def tl_sq(t):
    a, b, c = t
    return a * a + b * c


def tl_comm(t, u):
    a, b, c = t
    d, e, f = u
    return (b * f - c * e, 2 * (a * e - b * d), 2 * (c * d - a * f))


def tr_mul(t, u):
    a, b, c = t
    d, e, f = u
    return 2 * a * d + b * f + c * e


def witness(c_line, a_line, b_line):
    n = tl_comm(a_line, b_line)
    omega = tr_mul(c_line, n)
    sq = tl_sq(tl_comm(c_line, n))
    return omega, sq, sq == 0


def contraction_invariant(phi, scales, depths):
    for c in scales:
        for d in depths:
            if phi(c * d) != c * phi(d):
                return False
    return True


def check():
    profiles = [0, 1, 2, 3]
    r_a = [rank2_pair(1, x) for x in profiles]
    r_b = [rank2_pair(2, x) for x in profiles]
    v_both = [a & b for a, b in zip(r_a, r_b)]
    assert r_a == [0, 0, 1, 1]
    assert r_b == [0, 1, 0, 1]
    assert collision(r_a, v_both) == [2, 3]
    assert fibre_status(r_a, 1, v_both) == "free"
    assert fibre_status(r_a, 0, v_both) == 0
    assert collision(list(zip(r_a, r_b)), v_both) is None

    assert rank2_turn(1, 0) == 0
    assert rank2_turn(1, 1) == 1
    assert rank2_turn(1, 2) == 3
    assert rank2_turn(1, 3) == 2
    ab = rank2_turn(2, rank2_turn(1, 1))
    ba = rank2_turn(1, rank2_turn(2, 1))
    assert ab == 3 and ba == 2
    assert rank2_pair(2, ab) == 1
    assert rank2_pair(2, ba) == 0

    twins = [0, 0, 1, 1, 2, 2, 3, 3]
    native = list(zip([rank2_pair(1, x) for x in twins], [rank2_pair(2, x) for x in twins]))
    native_code = [0, 0, 1, 1, 2, 2, 3, 3]
    labels = [1, 0, 1, 0, 1, 0, 1, 0]
    assert collision(native, labels) == [0, 1]
    assert collision(native_code, labels) == [0, 1]
    for fibre in range(4):
        assert fibre_status(native_code, fibre, labels) == "free"

    chart = [
        (F(3, 4), F(1, 2)),
        (F(1, 2), F(1, 2)),
        (F(1, 2), F(1, 4)),
        (F(0), F(1, 2)),
        (F(1), F(1, 2)),
        (F(1), F(0)),
        (F(5, 4), F(1, 2)),
        (F(1, 2), F(3, 4)),
    ]
    cells = [int(is_cell(r, h)) for r, h in chart]
    ifaces = [int(on_iface(r, h)) for r, h in chart]
    ints = [int(interior(r, h)) for r, h in chart]
    assert cells == [1, 1, 0, 0, 1, 1, 0, 1]
    assert ifaces == [0, 1, 0, 0, 0, 1, 0, 0]
    assert ints == [0, 0, 1, 1, 0, 0, 0, 0]
    coords = []
    for r, h in chart:
        rq, hq = int(r * 4), int(h * 4)
        coords.append(tuple([(rq >> i) & 1 for i in range(3)] + [(hq >> i) & 1 for i in range(3)]))
    assert collision(coords, cells) is None
    assert collision(coords, ifaces) is None
    assert collision(coords, ints) is None

    paired_cells = [1, 0, 1, 0, 1, 0, 1, 0]
    paired_iface = [0, 0, 1, 0, 0, 0, 1, 0]
    paired_int = [0, 1, 0, 1, 0, 0, 0, 1]
    named = [
        (F(3, 4), F(1, 2)),
        (F(1, 2), F(1, 4)),
        (F(1, 2), F(1, 2)),
        (F(0), F(1, 2)),
        (F(1), F(1, 2)),
        (F(5, 4), F(1, 2)),
        (F(1), F(0)),
        (F(1, 4), F(1, 2)),
    ]
    assert [int(is_cell(r, h)) for r, h in named] == paired_cells
    assert [int(on_iface(r, h)) for r, h in named] == paired_iface
    assert [int(interior(r, h)) for r, h in named] == paired_int
    assert collision(native, paired_cells) == [0, 1]
    assert fibre_status(native_code, 0, paired_iface) == 0
    assert fibre_status(native_code, 1, paired_iface) == "free"
    assert fibre_status(native_code, 0, paired_int) == "free"

    originals = twins
    issued = [0, 1, 0, 1, 0, 1, 0, 1]
    current = []
    for i, x in enumerate(originals):
        current.append(rank2_turn(1, x) if issued[i] else x)
    o_a = [rank2_pair(1, x) for x in originals]
    o_b = [rank2_pair(2, x) for x in originals]
    c_a = [rank2_pair(1, x) for x in current]
    c_b = [rank2_pair(2, x) for x in current]
    assert collision(list(zip(o_a, o_b)), issued) == [0, 1]
    assert fibre_status([0, 0, 1, 1, 2, 2, 3, 3], 0, issued) == "free"
    moved = [a ^ b for a, b in zip(o_b, c_b)]
    assert fibre_status(moved, 1, issued) == 1
    assert fibre_status(moved, 0, issued) == "free"

    A, B, C, S = (1, 0), (0, 1), (1, 1), (1, -1)
    e_ac, e_cb, e_cs, e_ba = from_ports(A, C), from_ports(C, B), from_ports(C, S), from_ports(B, A)
    star = witness(e_cs, e_ac, e_cb)
    tri = witness(e_ba, e_ac, e_cb)
    assert star == (0, 0, True)
    assert tri[0] == 8 and tri[1] == 64 and tri[2] is False

    ports = {"A": A, "B": B, "C": C, "S": S}
    line_sq = {}
    for p, pv in ports.items():
        for q, qv in ports.items():
            if p == q:
                continue
            sq = tl_sq(from_ports(pv, qv))
            assert sq > 0
            line_sq[p + q] = sq
    stars = 0
    on_port = 0
    off_port = 0
    for Q in ports:
        for P in ports:
            if P == Q:
                continue
            for R in ports:
                if R in (P, Q):
                    continue
                X = next(x for x in ports if x not in (P, Q, R))
                left, right = from_ports(ports[P], ports[Q]), from_ports(ports[Q], ports[R])
                attached = witness(from_ports(ports[Q], ports[X]), left, right)
                missed = witness(from_ports(ports[P], ports[R]), left, right)
                assert attached[1] == 0 and attached[2] is True
                assert missed[1] > 0 and missed[2] is False
                stars += 1
                on_port += 1
                off_port += 1
    assert stars == 24

    disjoint_signs = {"pos": 0, "neg": 0, "zero": 0}
    interior_pairs = 0
    exterior_pairs = 0
    names = list(ports)
    line_map = {}
    end_map = {}
    for p, pv in ports.items():
        for q, qv in ports.items():
            if p == q:
                continue
            line_map[p + q] = from_ports(pv, qv)
            end_map[p + q] = {p, q}
    for a, ta in line_map.items():
        for b, tb in line_map.items():
            if end_map[a] & end_map[b]:
                continue
            sq_n = tl_sq(tl_comm(ta, tb))
            if sq_n < 0:
                interior_pairs += 1
            elif sq_n > 0:
                exterior_pairs += 1
            pair_signs = set()
            for c, tc in line_map.items():
                sq_w = witness(tc, ta, tb)[1]
                pair_signs.add(sq_w)
                if sq_w < 0:
                    disjoint_signs["neg"] += 1
                elif sq_w == 0:
                    disjoint_signs["zero"] += 1
                else:
                    disjoint_signs["pos"] += 1
            if sq_n < 0:
                assert all(s > 0 for s in pair_signs)
            if sq_n > 0:
                assert any(s < 0 for s in pair_signs)
    assert interior_pairs == 8
    assert exterior_pairs == 16
    assert disjoint_signs == {"pos": 160, "neg": 128, "zero": 0}

    def canon_port(p):
        u, v = p
        g = gcd(abs(u), abs(v))
        u, v = u // g, v // g
        if v < 0 or (v == 0 and u < 0):
            u, v = -u, -v
        return (u, v)

    generated = {canon_port(p) for p in ((1, 0), (0, 1), (1, 1), (1, -1))}
    frontier = list(generated)
    for _ in range(4):
        nxt = []
        for u, v in frontier:
            for q in ((u + v, v), (u - v, v), (-v, u)):
                c = canon_port(q)
                if c not in generated and max(abs(c[0]), abs(c[1])) <= 4:
                    generated.add(c)
                    nxt.append(c)
        frontier = nxt
    assert len(generated) == 22
    assert (2, 1) in generated
    generated_line_sq = {}
    for p in generated:
        if p == (1, 0):
            continue
        sq = tl_sq(from_ports((1, 0), p))
        assert sq > 0
        generated_line_sq[p] = sq

    scales = [F(1, 4), F(1, 2), F(3, 4), F(1)]
    depths = [F(1, 4), F(1, 2), F(3, 4), F(1)]
    assert contraction_invariant(lambda d: d, scales, depths)
    assert not contraction_invariant(lambda d: d * d, scales, depths)

    return {
        "four_case_collision": [2, 3],
        "turn_order_ab_ba": [ab, ba],
        "twin_collision": [0, 1],
        "chart_cells": cells,
        "paired_cell_collision": [0, 1],
        "occurrence_collision": [0, 1],
        "witness_star": list(star[:2]) + [1],
        "witness_triangle": [tri[0], tri[1], 0],
        "cone_line_sq": line_sq,
        "cone_stars": stars,
        "cone_boundary_witnesses": on_port,
        "cone_exterior_witnesses": off_port,
        "interior_pairs": interior_pairs,
        "exterior_disjoint_pairs": exterior_pairs,
        "disjoint_witness_signs": disjoint_signs,
        "generated_ports": len(generated),
        "generated_line_sq": {f"{u},{v}": sq for (u, v), sq in generated_line_sq.items()},
        "ray_contraction_invariant": True,
        "bent_contraction_invariant": False,
    }


if __name__ == "__main__":
    print(check())
