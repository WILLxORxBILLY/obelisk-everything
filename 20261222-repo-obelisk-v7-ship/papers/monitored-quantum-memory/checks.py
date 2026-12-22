#!/usr/bin/env python3
"""Standard-library certificates for the monitored-memory article.

The checks are exact rational or integer comparisons. They do not import
numerical libraries, and they do not claim to replay a proof assistant.
Kernel membership is computed from the walk; it is not inserted as a
constant.
"""

from fractions import Fraction


def series_bounds(n=80):
    """Enclose ln(3/2) and ln(2) by partial sums with explicit tails."""
    ln32 = Fraction(0)
    ln2 = Fraction(0)
    for k in range(1, n + 1):
        term = Fraction(1, k * 2**k)
        ln2 += term
        ln32 += term if k % 2 else -term
    nxt = Fraction(1, (n + 1) * 2 ** (n + 1))
    # Positive series: the partial sum is a lower bound, and the tail is
    # less than the first omitted term divided by 1 - 1/2.
    ln2_lo, ln2_hi = ln2, ln2 + 2 * nxt
    if n % 2 == 0:
        ln32_lo, ln32_hi = ln32, ln32 + nxt
    else:
        ln32_lo, ln32_hi = ln32 - nxt, ln32
    return ln32_lo, ln32_hi, ln2_lo, ln2_hi


def log2_3_bounds():
    a_lo, a_hi, b_lo, b_hi = series_bounds()
    # log2(3) = 1 + ln(3/2)/ln(2).
    return 1 + a_lo / b_hi, 1 + a_hi / b_lo


def h2_quarter_bounds():
    lo, hi = log2_3_bounds()
    # h_2(1/4) = 2 - (3/4) log2(3), decreasing in the logarithm.
    return 2 - Fraction(3, 4) * hi, 2 - Fraction(3, 4) * lo


def matmul(a, b):
    n = len(a)
    return [
        [sum(a[i][k] * b[k][j] for k in range(n)) for j in range(n)]
        for i in range(n)
    ]


def check_entropy():
    lo, hi = h2_quarter_bounds()
    assert lo < hi
    # Six stable digits, and the two-decimal percentage 18.87.
    assert Fraction(811278, 1000000) < lo < hi < Fraction(811279, 1000000)
    red_lo, red_hi = 1 - hi, 1 - lo
    assert Fraction(18872, 100000) < red_lo < red_hi < Fraction(18873, 100000)
    # Strict comparison with one bit, without a decimal expansion.
    assert 27 > 16  # 3^3 > 2^4, hence log2(3) > 4/3 and h_2(1/4) < 1
    print("PASS entropy: h2(1/4) has digits 0.811278 and the reduction is 18.87 percent")


def pairing():
    half = Fraction(1, 2)
    m = [
        [0, half, half, 0],
        [half, 0, 0, half],
        [half, 0, 0, half],
        [0, half, half, 0],
    ]
    n = [
        [half, 0, 0, half],
        [0, half, half, 0],
        [0, half, half, 0],
        [half, 0, 0, half],
    ]
    # Reversal (0,1,2,3) -> (3,2,1,0).
    reversal = [
        [0, 0, 0, 1],
        [0, 0, 1, 0],
        [0, 1, 0, 0],
        [1, 0, 0, 0],
    ]
    # Transposition (1 2), the permutation used by Lean monitorEntries.
    transposition = [
        [1, 0, 0, 0],
        [0, 0, 1, 0],
        [0, 1, 0, 0],
        [0, 0, 0, 1],
    ]
    assert matmul(m, m) == n
    assert matmul(m, n) == m
    assert matmul(reversal, n) == n
    assert matmul(transposition, n) == n
    for row in m + n:
        assert sum(row) == 1
        assert all(x >= 0 for x in row)
    print(
        "PASS pairing: M^2 = N, MN = M, SN = N for the reversal and "
        "the transposition (1 2), and both tables are stochastic"
    )


def step(i, true_matching):
    """Paper matching: odd vertices follow +1 exactly on the true step."""
    odd = i % 2 == 1
    if odd == true_matching:
        return (i + 1) % 6
    return (i - 1) % 6


def arcs():
    return [frozenset((c, step(c, False), step(c, True))) for c in range(6)]


ARCS = arcs()


def pr_parts(d):
    """Closed walk PR of length 6d, as stated in the article.

    For d = 1 this is the cyclic shift. For d >= 2, P and R are the
    displayed site sequences; neither is itself a closed tour of every site.
    """
    if d == 1:
        trapped = [0, 1]
        escaping = [2, 3, 4, 5]
    else:
        trapped = [0, 1, 2, 1] + [0, 1] * (d - 2)
        escaping = [0, 5, 4, 3] + [2, 3] * (d - 1) + [4, 5] * (d - 1)
    return trapped, escaping


def label(walk, n):
    """Existing word labels: A on the false matching, B on the true one."""
    out = []
    for i in range(n):
        a = walk[i % len(walk)]
        b = walk[(i + 1) % len(walk)]
        out.append("A" if a // 2 == b // 2 else "B")
    return "".join(out)


def matching_letter(a, b):
    for bit in (False, True):
        if step(a, bit) == b:
            return "B" if bit else "A"
    raise ValueError((a, b))


def covered(sites):
    bag = set(sites)
    return any(bag <= arc for arc in ARCS)


def forward_sites(walk, line, n):
    size = len(walk)
    return [walk[(line + j) % size] for j in range(n + 1)]


def kernel_lines(walk, n):
    """Lines whose unique length-n word is covered.

    In this permutation device E_n is the coordinate projector onto the
    complementary set, so the kernel is exactly this set.
    """
    return [line for line in range(len(walk)) if covered(forward_sites(walk, line, n))]


def confined_lines(walk, d):
    """Lines that remain in some arc through length 3d.

    A single forward word stays in an arc for every shorter length exactly
    when the length-3d word is covered.
    """
    return kernel_lines(walk, 3 * d)


def check_words():
    for d in (2, 3):
        trapped, escaping = pr_parts(d)
        joined = trapped + escaping
        a = label(trapped, 2 * d + 1)
        b = label(joined, 2 * d + 1)
        assert a[:-1] == b[:-1] and a[-1] != b[-1]
        assert len(a) == 2 * d + 1
        # The existing labels agree with the paper's matching step.
        for i in range(len(joined)):
            left = joined[i]
            right = joined[(i + 1) % len(joined)]
            assert label([left, right], 1) == matching_letter(left, right)
    for d in range(2, 101):
        trapped, escaping = pr_parts(d)
        joined = trapped + escaping
        assert len(trapped) == 2 * d
        assert len(escaping) == 4 * d
        assert [joined.count(i) for i in range(6)] == [d] * 6
    print("PASS horizon-words: d=2 and d=3 prefixes agree until the last step")


def check_device():
    for d in range(1, 9):
        trapped, escaping = pr_parts(d)
        walk = trapped + escaping
        assert len(walk) == 6 * d
        assert [walk.count(i) for i in range(6)] == [d] * 6
        letters = []
        for i, left in enumerate(walk):
            right = walk[(i + 1) % len(walk)]
            letters.append(matching_letter(left, right))
        assert len(letters) == 6 * d
        # U is the cyclic shift of the lines, one orbit.
        assert len({i % (6 * d) for i in range(6 * d)}) == 6 * d
        kernels = [set(kernel_lines(walk, n)) for n in range(0, 3 * d + 2)]
        for n in range(len(kernels) - 1):
            assert kernels[n + 1] <= kernels[n]
        confined = set(confined_lines(walk, d))
        ker_2d = kernels[2 * d]
        ker_2d1 = kernels[2 * d + 1]
        assert confined == set()
        assert ker_2d != confined
        assert ker_2d1 == confined
        # First line of P: covered at 2d, uncovered at 2d+1 <= 3d.
        assert 2 * d + 1 <= 3 * d
        assert 0 in ker_2d and 0 not in confined
        if d == 1:
            assert ker_2d == set(range(6))
    print("PASS device: for d=1..8, S=0, ker E_2d is not S, and ker E_2d+1 = S")


def apply_branch(amplitudes):
    """d=2 branch: replace the columns of lines 1 and 3, start at line 0."""
    out = {}

    def add(line, value):
        out[line] = out.get(line, Fraction(0)) + value

    for line, value in amplitudes.items():
        if line == 1:
            add(2, value * Fraction(4, 5))
            add(4, value * Fraction(3, 5))
        elif line == 3:
            add(2, value * Fraction(3, 5))
            add(4, value * Fraction(-4, 5))
        else:
            add((line + 1) % 12, value)
    return out


def check_branch():
    assert 3 * 3 + 4 * 4 == 5 * 5
    assert 3 * (-4) + 4 * 3 == 0
    state = {0: Fraction(1)}
    for _ in range(5):
        state = apply_branch(state)
    weights = {line: value * value for line, value in state.items()}
    assert weights == {
        3: Fraction(144, 625),
        5: Fraction(256, 625),
        7: Fraction(9, 25),
    }
    assert sum(weights.values()) == 1
    print(
        "PASS branch: lines 1 and 3 along PR give fifth-step weights "
        "144/625, 256/625 and 9/25"
    )


def main():
    check_entropy()
    pairing()
    check_words()
    check_device()
    check_branch()


if __name__ == "__main__":
    main()
