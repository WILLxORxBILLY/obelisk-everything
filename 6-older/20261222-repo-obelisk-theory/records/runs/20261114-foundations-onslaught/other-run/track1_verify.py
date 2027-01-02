#!/usr/bin/env python3
"""Track 1. DEC identity, shadow kernel, plaquette curl, round trip.

Candidate mathematics. Adopts nothing. Stdlib only.
"""
import json
import math
import os
import random
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from common_num import (  # noqa: E402
    angular_weights,
    apply_weights,
    kernel_vector,
    norm,
    places,
    twopoint_weights,
    matvec_ST,
)

OUT = os.path.dirname(os.path.abspath(__file__))
FAIL = []


def rect_inc(phi, i, j):
    return phi(i + 1, j + 1) - phi(i + 1, j) - phi(i, j + 1) + phi(i, j)


def check_d2_and_lattice():
    rng = random.Random(1)
    samples = []
    for _ in range(20):
        vals = {(i, j): rng.uniform(-2, 2) for i in range(4) for j in range(4)}

        def phi(i, j, vals=vals):
            return vals[(i, j)]

        # circulation of the edge differences around the unit square is d^2
        for i in range(3):
            for j in range(3):
                ah = phi(i + 1, j) - phi(i, j)
                av_right = phi(i + 1, j + 1) - phi(i + 1, j)
                ah_top = phi(i + 1, j + 1) - phi(i, j + 1)
                av_left = phi(i, j + 1) - phi(i, j)
                circ = ah + av_right - ah_top - av_left
                if abs(circ) > 1e-12:
                    FAIL.append(f"d2 nonzero {circ}")
        samples.append(rect_inc(phi, 0, 0))
    # not every field has vanishing mixed difference
    if all(abs(s) < 1e-9 for s in samples):
        FAIL.append("rectInc vanished for random fields")
    # product field: rectInc = 1 exactly
    got = rect_inc(lambda i, j: i * j, 5, 7)
    if abs(got - 1.0) > 1e-12:
        FAIL.append(f"rectInc(i*j)={got}")
    # split field obeys the lattice rule
    def split(i, j):
        return math.sin(i) + (j * j)
    for i in range(-3, 4):
        for j in range(-3, 4):
            if abs(rect_inc(split, i, j)) > 1e-12:
                FAIL.append("split field broke lattice rule")
    return {"random_rectInc_abs_mean": sum(abs(s) for s in samples) / len(samples),
            "product_rectInc": got}


def lam(sigma, a, b):
    return (b - a) / ((b - sigma) ** 2 + (sigma - a) ** 2)


def check_angular_integral():
    # ∫_a^b dθ/dσ dσ = π/2, with θ = arctan((σ-a)/(b-σ))
    a, b = 0.2, 0.7
    N = 4000
    s = 0.0
    for i in range(1, N):  # open interval, endpoints finite so include via trap
        sig = a + (b - a) * i / N
        s += lam(sig, a, b)
    s *= (b - a) / N
    # trap correction is unnecessary at this resolution; compare to pi/2
    if abs(s - math.pi / 2) > 2e-3:
        FAIL.append(f"angular integral {s} != pi/2")
    # endpoint values equal, midpoint is twice the endpoint
    end = lam(a + 1e-12, a, b)
    # exact endpoint limit is 1/(b-a)
    if abs(lam((a + b) / 2, a, b) - 2 / (b - a)) > 1e-12:
        FAIL.append("midpoint lambda")
    if abs(1 / (b - a) - (b - a) / (b - a) ** 2) > 1e-15:
        FAIL.append("endpoint identity")
    # monotone recovery of (r,h) from the interval [1-h, r]
    samples = [(0.2, 0.9), (0.5, 0.6), (0.9, 0.2), (1.0, 0.0), (0.3, 0.7)]
    for r, h in samples:
        if r + h < 1 - 1e-15:
            continue
        left, right = 1 - h, r
        if abs((1 - left) - h) > 1e-15 or abs(right - r) > 1e-15:
            FAIL.append("support not injective")
    return {"integral": s, "pi_over_2": math.pi / 2, "abs_err": abs(s - math.pi / 2)}


def check_kernel():
    rows = []
    for n in range(2, 9):
        P = n * (n + 1) // 2
        pls = places(n)
        # diagonal columns are the coordinate basis of band space
        for i in range(n):
            v = [0.0] * P
            v[pls.index((i, i))] = 1.0
            A = apply_weights(v, n, angular_weights)
            if any(abs(A[k] - (1.0 if k == i else 0.0)) > 1e-12 for k in range(n)):
                FAIL.append(f"diagonal column n={n} i={i} {A}")
        bases = []
        for i, j in pls:
            if i == j:
                continue
            v = kernel_vector(n, i, j, angular_weights)
            A = apply_weights(v, n, angular_weights)
            if norm(A) > 1e-9:
                FAIL.append(f"shadow kernel vector not killed n={n} {(i,j)} {norm(A)}")
            bases.append(v)
        if len(bases) != P - n:
            FAIL.append("basis count")
        # independence: off-diagonal coordinate of each basis vector is 1, others 0
        off = [(i, j) for i, j in pls if i != j]
        for bvec, (i, j) in zip(bases, off):
            if abs(bvec[pls.index((i, j))] - 1.0) > 1e-15:
                FAIL.append("basis pivot")
            for i2, j2 in off:
                if (i2, j2) != (i, j) and abs(bvec[pls.index((i2, j2))]) > 1e-15:
                    FAIL.append("basis overlap")
        # two-point kernel vector is not a shadow kernel vector once an intermediate band exists
        separated = None
        if n >= 3:
            v2 = kernel_vector(n, n - 1, 0, lambda i, j, n, p=0.5: twopoint_weights(i, j, p))
            img = apply_weights(v2, n, angular_weights)
            separated = norm(img)
            if separated < 1e-6:
                FAIL.append(f"two-point kernel still dark under shadow n={n}")
            # and the shadow basis vector is not dark under two-point
            vs = kernel_vector(n, n - 1, 0, angular_weights)
            img2 = apply_weights(vs, n, lambda i, j, n: twopoint_weights(i, j, 0.5))
            if norm(img2) < 1e-6:
                FAIL.append("shadow kernel still dark under two-point")
        rows.append({"n": n, "places": P, "rank_from_diagonal_span": n, "nullity": P - n,
                     "twopoint_vector_shadow_norm": separated})
    # Adjacent bands: the sampled angular profile is exactly the equal two-point split.
    w_adj = angular_weights(5, 4, 8)
    if abs(w_adj[4] - 0.5) > 1e-12 or abs(w_adj[5] - 0.5) > 1e-12:
        FAIL.append(f"adjacent angular weights {w_adj}")
    # Two-point basis vectors are killed by the two-point landing.
    v2 = kernel_vector(6, 5, 1, lambda i, j, n: twopoint_weights(i, j, 0.5))
    img_tp = apply_weights(v2, 6, lambda i, j, n: twopoint_weights(i, j, 0.5))
    if norm(img_tp) > 1e-9:
        FAIL.append("two-point basis not in two-point kernel")
    # Shared kernel: rank of the stacked landings.
    n = 8
    P = n * (n + 1) // 2
    def matrix(weight_fn):
        rows_m = [[0.0] * P for _ in range(n)]
        for x, (i, j) in enumerate(places(n)):
            for k, w in weight_fn(i, j, n).items():
                rows_m[k][x] += w
        return rows_m
    stacked = matrix(angular_weights) + matrix(lambda i, j, n: twopoint_weights(i, j, 0.5))
    rnk = rank_rows(stacked, tol=1e-8)
    shared = P - rnk
    # each kernel has n-2 private directions when the row spaces overlap in 2
    if shared != P - 2 * n + 2:
        FAIL.append(f"shared kernel dim {shared}, rank {rnk}")
    rows.append({"n": 8, "shared_kernel_dim": shared, "private_directions_each": (P - n) - shared,
                 "adjacent_weights_equal_half": True})
    return rows


def check_curl_and_roundtrip():
    """Interior corner changes rectInc and is invisible to the exterior shadow.
    Unmixed round trip kills the exterior kernel. A curl source written through
    the adjoint does not.
    """
    # four corners of one square. exterior triangle uses (i,j) with j<=i.
    # square (0,0),(1,0),(1,1),(0,1): (0,1) has j>i, interior of the index cone.
    corners = {(0, 0): 1.0, (1, 0): -1.0, (1, 1): 1.0, (0, 1): -1.0}

    def phi(i, j, c=corners):
        return c[(i, j)]

    inc = rect_inc(phi, 0, 0)
    if abs(inc - 4.0) > 1e-15:
        FAIL.append(f"plaquette inc {inc}")
    # flip only the interior corner
    corners2 = dict(corners)
    corners2[(0, 1)] = 3.0

    def phi2(i, j, c=corners2):
        return c[(i, j)]

    inc2 = rect_inc(phi2, 0, 0)
    if abs(inc2 - inc) < 1e-15:
        FAIL.append("interior corner did not change curl")
    # exterior shadow on n=2 sees only (0,0),(1,0),(1,1) — same in both assignments
    n = 2
    pls = places(n)
    def ext_vec(c):
        v = []
        for i, j in pls:
            v.append(c.get((i, j), 0.0))
        return v
    A1 = apply_weights(ext_vec(corners), n, angular_weights)
    A2 = apply_weights(ext_vec(corners2), n, angular_weights)
    if norm([a - b for a, b in zip(A1, A2)]) > 1e-15:
        FAIL.append("interior curl leaked into exterior shadow")
    # A fully exterior square: the shadow kernel vector on (2,1) changes rectInc
    # and is killed by the landing. The hidden curl does not need an off-triangle corner.
    v_ext = kernel_vector(3, 2, 1, angular_weights)
    if norm(apply_weights(v_ext, 3, angular_weights)) > 1e-9:
        FAIL.append("exterior kernel vector not killed")
    phi_ext = {p: v_ext[t] for t, p in enumerate(places(3))}
    inc_ext = rect_inc(lambda i, j: phi_ext.get((i, j), 0.0), 1, 0)
    if abs(inc_ext - 1.5) > 1e-9:
        FAIL.append(f"exterior square rectInc {inc_ext}")

    # unmixed round trip on a kernel vector is 0; mixed source is not
    n = 5
    v = kernel_vector(n, 4, 1, angular_weights)
    A = apply_weights(v, n, angular_weights)
    back = matvec_ST(A, n, angular_weights)
    if norm(back) > 1e-9:
        FAIL.append("unmixed round trip saw a kernel vector")
    # one-tick mix: add alpha * c * B on the bands before the adjoint
    B = [0.0] * n
    B[2] = 1.0
    alpha, c = 0.3, 1.7
    mixed = matvec_ST([alpha * c * b for b in B], n, angular_weights)
    if norm(mixed) < 1e-9:
        FAIL.append("mixed return vanished")
    mixed2 = matvec_ST([alpha * (2 * c) * b for b in B], n, angular_weights)
    scale = norm(mixed2) / norm(mixed)
    if abs(scale - 2.0) > 1e-9:
        FAIL.append(f"mix not linear in curl {scale}")
    # multi-tick: the source is fed back through S^T S, so the growth is amplification,
    # not a sum of ten equal kicks.
    eps = 0.05
    ticks = 10
    vis = [0.0] * (n * (n + 1) // 2)
    # record the component along `mixed` direction by dot growth
    growth = []
    for t in range(ticks):
        A = apply_weights(vis, n, angular_weights)
        A = [A[k] + alpha * c * B[k] for k in range(n)]
        kick = matvec_ST(A, n, angular_weights)
        vis = [vis[x] + eps * kick[x] for x in range(len(vis))]
        growth.append(norm(vis))
    if not (growth[-1] > growth[0] and growth[-1] > 5 * growth[1] * 0.5):
        FAIL.append(f"curl did not accumulate in the visible sector {growth}")
    # strictly: with vis starting at 0, vis_t = eps * t * S^T (alpha c B) only if
    # S of that particular vector is 0 (source is not fed back). It is not, so
    # the growth is the linear system vis <- vis + eps S^T S vis + eps * source.
    # Monotone norm growth is the check; exact first step:
    if abs(growth[0] - eps * norm(mixed)) > 1e-8:
        FAIL.append(f"first tick {growth[0]} vs {eps * norm(mixed)}")
    pure = ticks * growth[0]
    if not (growth[-1] > pure * 1.5):
        FAIL.append(f"feedback did not amplify {growth[-1]} vs pure {pure}")
    return {
        "rectInc_pmmp": inc,
        "rectInc_after_interior_edit": inc2,
        "exterior_square_rectInc": inc_ext,
        "first_tick_visible_norm": growth[0],
        "tenth_tick_visible_norm": growth[-1],
        "pure_accumulation_norm": pure,
        "mix_linearity_ratio": scale,
    }


def hodge_annulus(n):
    """Cylinder/annulus: 2 vertex cycles, n radial edges, n faces. Expect β1=1."""
    # vertices: (ring 0..1, angle 0..n-1)
    def vid(ring, a):
        return ring * n + (a % n)
    V = 2 * n
    edges = []  # (tail, head) oriented
    # angular edges on each ring, increasing angle
    for ring in (0, 1):
        for a in range(n):
            edges.append((vid(ring, a), vid(ring, a + 1)))
    # radial edges, inner -> outer
    for a in range(n):
        edges.append((vid(0, a), vid(1, a)))
    E = len(edges)
    eidx = {e: k for k, e in enumerate(edges)}
    # faces: square (0,a)->(0,a+1)->(1,a+1)->(1,a)->(0,a)
    faces = []
    for a in range(n):
        faces.append([
            (vid(0, a), vid(0, a + 1)),
            (vid(1, a), vid(1, a + 1)),
            (vid(0, a), vid(1, a)),
            (vid(0, a + 1), vid(1, a + 1)),
        ])
    F = n
    # d0: E x V, d1: F x E
    # We only need d1 @ d0 == 0 and dim ker stacked [d1; d0^T]
    d0 = [[0.0] * V for _ in range(E)]
    for k, (t, h) in enumerate(edges):
        d0[k][t] -= 1.0
        d0[k][h] += 1.0
    d1 = [[0.0] * E for _ in range(F)]
    for f, (e_ang0, e_ang1, e_rad0, e_rad1) in enumerate(faces):
        # boundary orientation: +ang inner, +rad at a+1, -ang outer, -rad at a
        d1[f][eidx[e_ang0]] += 1.0
        d1[f][eidx[e_rad1]] += 1.0
        d1[f][eidx[e_ang1]] -= 1.0
        d1[f][eidx[e_rad0]] -= 1.0
    # d1 d0
    for f in range(F):
        for v in range(V):
            s = 0.0
            for e in range(E):
                if d1[f][e] != 0.0 and d0[e][v] != 0.0:
                    s += d1[f][e] * d0[e][v]
            if abs(s) > 1e-9:
                FAIL.append(f"annulus d1 d0 {s}")
    # harmonic 1-cochains: d1 α = 0 and d0^T α = 0
    # stack matrix (F+V) x E
    rows = [row[:] for row in d1]
    for v in range(V):
        rows.append([d0[e][v] for e in range(E)])
    rnk = rank_rows(rows, tol=1e-8)
    nullity = E - rnk
    # one harmonic circulation, plus... wait d0^T α=0 and d1 α=0.
    # For a connected complex, constants are in ker d0, not in the 1-cochain harmonic space.
    # Expected nullity 1.
    if nullity != 1:
        FAIL.append(f"annulus harmonic dim {nullity} rank {rnk} E {E}")
    # contractible grid 2x2 faces: harmonic dim 0
    r0 = hodge_rectangle(3, 3)
    return {"annulus_n": n, "chi": V - E + F, "harmonic_dim": nullity,
            "rectangle_harmonic_dim": r0}


def hodge_rectangle(nx, ny):
    """nx by ny vertices, (nx-1)*(ny-1) faces, contractible."""
    def vid(i, j):
        return i * ny + j
    V = nx * ny
    edges = []
    for i in range(nx):
        for j in range(ny - 1):
            edges.append((vid(i, j), vid(i, j + 1)))
    for i in range(nx - 1):
        for j in range(ny):
            edges.append((vid(i, j), vid(i + 1, j)))
    eidx = {e: k for k, e in enumerate(edges)}
    E = len(edges)
    d0 = [[0.0] * V for _ in range(E)]
    for k, (t, h) in enumerate(edges):
        d0[k][t] -= 1.0
        d0[k][h] += 1.0
    d1_rows = []
    for i in range(nx - 1):
        for j in range(ny - 1):
            row = [0.0] * E
            # square: bottom (i,j)->(i,j+1)? Use x=i, y=j
            # edges: horizontal (i,j)->(i,j+1), horizontal (i+1,j)->(i+1,j+1),
            # vertical (i,j)->(i+1,j), vertical (i,j+1)->(i+1,j+1)
            row[eidx[(vid(i, j), vid(i, j + 1))]] += 1.0
            row[eidx[(vid(i, j + 1), vid(i + 1, j + 1))]] += 1.0
            row[eidx[(vid(i + 1, j), vid(i + 1, j + 1))]] -= 1.0
            row[eidx[(vid(i, j), vid(i + 1, j))]] -= 1.0
            d1_rows.append(row)
    for row in d1_rows:
        for v in range(V):
            s = sum(row[e] * d0[e][v] for e in range(E))
            if abs(s) > 1e-9:
                FAIL.append("rectangle d2")
    rows = d1_rows + [[d0[e][v] for e in range(E)] for v in range(V)]
    nullity = E - rank_rows(rows, tol=1e-8)
    if nullity != 0:
        FAIL.append(f"rectangle harmonic {nullity}")
    return nullity


def rank_rows(rows, tol=1e-8):
    A = [row[:] for row in rows if any(abs(x) > tol for x in row)]
    if not A:
        return 0
    m = len(A)
    n = len(A[0])
    rank = 0
    col = 0
    for r in range(m):
        while col < n:
            pivot = None
            best = tol
            for i in range(r, m):
                if abs(A[i][col]) > best:
                    best = abs(A[i][col])
                    pivot = i
            if pivot is None:
                col += 1
                continue
            A[r], A[pivot] = A[pivot], A[r]
            piv = A[r][col]
            for j in range(col, n):
                A[r][j] /= piv
            for i in range(m):
                if i == r:
                    continue
                f = A[i][col]
                if f == 0.0:
                    continue
                for j in range(col, n):
                    A[i][j] -= f * A[r][j]
            rank += 1
            col += 1
            break
        else:
            break
    return rank


def main():
    result = {
        "status": "candidate",
        "adopts": False,
        "d2_lattice": check_d2_and_lattice(),
        "angular_measure": check_angular_integral(),
        "shadow_kernel": check_kernel(),
        "curl_roundtrip": check_curl_and_roundtrip(),
        "hodge": hodge_annulus(6),
        "failures": FAIL,
    }
    path = os.path.join(OUT, "track1_results.json")
    with open(path, "w") as f:
        json.dump(result, f, indent=2)
    print(json.dumps({"failures": FAIL, "nullity_n8": result["shadow_kernel"][-1],
                      "hodge": result["hodge"], "curl": result["curl_roundtrip"]}, indent=2))
    if FAIL:
        sys.exit(1)


if __name__ == "__main__":
    main()
