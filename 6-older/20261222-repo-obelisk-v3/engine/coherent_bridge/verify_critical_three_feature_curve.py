"""Exact polynomial and endpoint-frame checks for the critical completion curve."""

from critical_quartic_completion import (
    Poly,
    R,
    add,
    completion,
    defect,
    feature,
    inner,
    inv,
    mul,
    nodes,
    norm,
    overlap,
    scale,
    star,
    sub,
    weighted_sum,
)
from verify_critical_arbitrary_three_energy import action, tail
from verify_critical_three_joint_completion import check_exact

KAPPA = R(11, 2700)


def curve_polynomials():
    Y = Poly([0, 1])
    full = (Poly([1]), Poly([]))
    for node in nodes:
        full = mul(full, (1, Y-node))
    tail_num = (Poly([1]), Poly([]))
    for node in nodes:
        tail_num = mul(tail_num, (0, Y-node))
    filter_num = []
    for i in range(len(nodes)):
        product = (Poly([1]), Poly([]))
        for j, node in enumerate(nodes):
            if j != i:
                product = mul(product, (int(j > i), Y-node))
        filter_num.append(product)
    return full, tail_num, filter_num


def numerator(filter_num, vector):
    result = (Poly([]), Poly([]))
    for qi, vi in zip(filter_num, vector):
        result = add(result, mul(qi, vi))
    return result


def check_case(levels, masses, gamma, Y, *, check_schur=False):
    margin, F9, F, _ = check_exact(levels, masses, gamma, Y)
    cols = list(map(feature, levels))
    K = [[inner(fi, fj) for fj in cols] for fi in cols]
    c = list(map(overlap, levels))
    amin = [norm(gi)/bi for gi, bi in zip(gamma, masses)]
    chi = sum(amin)
    r = 1-chi
    lc = list(map(mul, gamma, c))
    ell = action(K, lc)
    m = action(K, list(map(scale, c, masses)))
    j = weighted_sum(cols, [add(sub(scale(li, ai), mul(gi, mi)), scale(lci, R(2, 3)))
                            for li, ai, gi, mi, lci in zip(ell, amin, gamma, m, lc)])
    l = weighted_sum(cols, lc)
    ends = list(map(feature, (R(-1), R(1))))
    q = weighted_sum(ends, [(R(1, 2), R(1, 4)), (R(1, 2), -R(1, 4))])
    e = weighted_sum(ends, [(R(1), 0), (-R(1, 3), R(2, 3))])
    assert inner(q, q) == (1, 0) and inner(e, e) == (R(4, 3), 0) and inner(q, e) == (0, 0)
    assert defect(Y, R(1), R(0), (0, 0)) == R(4, 3)*norm(overlap(Y))-R(4, 9)

    fq = feature(Y)
    qy, ey = inner(fq, q), inner(fq, e)
    end_tail = mul(mul((0, Y+1), inv((1, Y+1))), mul((0, Y-1), inv((1, Y-1))))
    tau = tail(Y)
    H = norm(end_tail)-norm(tau)
    assert norm(qy)+R(3, 4)*norm(ey) == 1-norm(end_tail)
    per = [sub(z, vi) for z, vi in zip(fq, weighted_sum([q, e], [star(qy), scale(star(ey), R(3, 4))]))]
    assert inner(per, per) == (H, 0) and H >= 0
    assert inner(q, per) == inner(e, per) == (0, 0)
    l_end, j_end = [inner(fq, weighted_sum([q, e], [inner(q, v), scale(inner(e, v), R(3, 4))]))
                    for v in (l, j)]
    aY, bY = inner(fq, l), inner(fq, j)
    assert sub(aY, l_end) == inner(per, l) and sub(bY, j_end) == inner(per, j)

    P, T, nums = curve_polynomials()
    D = norm(P)
    A, B, C_e = [numerator(nums, v) for v in (l, j, e)]
    N_t = chi*D+r*norm(T)
    t = chi+r*norm(tau)
    assert t == N_t(Y)/D(Y)
    C = margin-r*(t*norm(aY)-2*mul(star(aY), bY)[0]-KAPPA*norm(ey)/2)
    assert t*margin == t*C+r*norm(sub(scale(aY, t), bY))-r*norm(bY)-KAPPA*r*t*norm(ey)/2

    # Check the lifted degree-54 identity as an equality of polynomials and retain t=0.
    H36 = completion([(*data, *gi) for data, gi in zip(zip(levels, masses), gamma)])
    mixed = mul(star(A), B)[0]
    assert H36 == C*D**2+r*(N_t*norm(A)-2*D*mixed-KAPPA*D*norm(C_e)/2)
    H54 = (C*N_t*D**2+r*norm(sub(scale(A, N_t), scale(B, D)))
           -r*D**2*norm(B)-KAPPA*r*N_t*D*norm(C_e)/2)
    assert H54 == N_t*H36
    if not t:
        assert not chi and aY == bY == (0, 0)
        assert margin == C-KAPPA*norm(ey)/2
    if not r:
        assert margin == C
    if check_schur:
        def perpendicular(v):
            projection = weighted_sum([q, e], [inner(q, v), scale(inner(e, v), R(3, 4))])
            return list(map(sub, v, projection))

        lp, jp = perpendicular(l), perpendicular(j)
        q_bound = (t+1)*inner(lp, lp)[0]+inner(jp, jp)[0]
        z = weighted_sum([lp, jp], [sub(scale(star(l_end), t), star(j_end)),
                                    scale(star(l_end), -1)])
        M_end = C+r*(t*norm(l_end)-2*mul(star(l_end), j_end)[0]-KAPPA*norm(ey)/2)
        multiplier = R(1, 100)
        pivot = multiplier-r*q_bound
        assert pivot > 0
        assert (M_end-multiplier*H)*pivot > r*r*inner(z, z)[0]
    return margin, F9, F


def verify_bounds():
    assert 2*R(107, 900)**2-R(2, 81)-KAPPA*R(38, 45) == R(167, 1215000)
    assert -R(4, 27)+KAPPA*R(28, 15) < 0
    wide = R(1, 25000000)
    narrow = R(1, 10**9)
    assert R(19, 20)*(1+wide/R(3, 10)) < R(24, 25)
    assert R(19, 20)*(1+29*narrow/R(3, 10)) < R(24, 25)
    assert R(1, 100000)-(115+30*KAPPA)*wide > R(1, 200000)
    assert R(1, 100000)-(3345+612*KAPPA)*narrow > R(1, 200000)
    assert R(1, 4)-7*narrow > R(1, 5)


def run():
    levels = [R(2, 3), R(7, 10), R(3, 4)]
    masses = [R(1, 3)]*3
    gamma = [(R(3, 20), 0), (0, 0), (R(-3, 20), 0)]
    M, F9, F = check_case(levels, masses, gamma, R(-2, 3))
    assert R(1, 40000) < F9-F < R(1, 38000) and M > R(2, 5) and F < 0
    levels = [R(-49, 50), R(-1, 4), R(49, 50)]
    masses = [R(9, 32), R(7, 16), R(9, 32)]
    d = [levels[2]-levels[1], levels[0]-levels[2], levels[1]-levels[0]]
    for sign in (1, -1):
        gamma = [(gi, sign*R(7, 100)*di) for gi, di in
                 zip([R(263, 1000), R(128, 1000), R(-391, 1000)], d)]
        for Y in (*levels, R(-1), R(0), R(1), R(1, 7)):
            check_case(levels, masses, gamma, Y, check_schur=(sign == 1 and Y == R(1, 7)))
    assert check_case(levels, masses, [(0, 0)]*3, R(0))[0] > R(167, 1215000)
    check_case(levels, [R(1, 3), R(1, 6), R(1, 2)],
               [(R(1, 3), 0), (R(1, 6), 0), (R(-1, 2), 0)], R(1))
    eps = R(1, 10**9)
    bmid = R(3, 4)+eps/100
    check_case([eps-1, R(0), 1-eps], [(1-bmid)/2, bmid, (1-bmid)/2],
               [(R(1, 10), 0), (0, 0), (R(-1, 10), 0)], R(0))
    verify_bounds()
    print("Exact completion polynomials, endpoint frame, zero sets and certificate constants passed.")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled.")
    run()
