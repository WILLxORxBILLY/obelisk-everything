#!/usr/bin/env python3
"""Integer checks for the even Clifford Harper comparisons.

Standalone, single-threaded, standard library only.
"""

from fractions import Fraction


def popcount(k):
    return bin(k).count("1")


def h_cube(rank):
    return sum(popcount(k) for k in range(rank))


def rectangular(r, s):
    return min(2 * r * s, r * s + r + s)


def worst(rank):
    return max(rectangular(r, rank - r) for r in range(rank + 1))


def ln2_bounds(terms):
    partial = sum(Fraction(1, n * 2**n) for n in range(1, terms + 1))
    tail = Fraction(1, (terms + 1) * 2**terms)
    return partial, partial + tail


def ln1p_bounds(x, terms):
    total = Fraction(0)
    signed = x
    for k in range(1, terms + 1):
        total += signed / k
        signed = -signed * x
    nxt = signed / (terms + 1)
    if nxt > 0:
        return total, total + nxt
    return total + nxt, total


def ln1m_bounds(y, terms):
    total = sum(Fraction(y**k, k) for k in range(1, terms + 1))
    tail = Fraction(y**terms, terms) * y / (1 - y)
    return -(total + tail), -total


def log_enclosures():
    lo2, hi2 = ln2_bounds(80)
    lo5, hi5 = ln1p_bounds(Fraction(1, 4), 40)
    lo6, hi6 = ln1p_bounds(Fraction(1, 2), 60)
    lom, him = ln1m_bounds(Fraction(1, 8), 40)
    bounds = {
        5: (2 * lo2 + lo5, 2 * hi2 + hi5),
        6: (2 * lo2 + lo6, 2 * hi2 + hi6),
        7: (3 * lo2 + lom, 3 * hi2 + him),
    }
    out = {}
    for rank, (lo, hi) in bounds.items():
        out[rank] = (rank * lo / hi2, rank * hi / lo2)
    return out


def check_log_equality():
    equal = []
    for rank in range(1, 9):
        bound = worst(rank)
        assert 2**bound <= rank**rank
        if 2**bound == rank**rank:
            equal.append(rank)
        for r in range(rank + 1):
            value = rectangular(r, rank - r)
            assert 2**value <= rank**rank
    assert equal == [1, 2, 4, 8]
    print("PASS log-equality: 2^B(R) = R^R precisely at R in {1,2,4,8}")


def check_worst_splits():
    assert worst(5) == 11
    assert worst(6) == 15
    assert worst(7) == 19
    assert rectangular(2, 3) == 11 and rectangular(3, 2) == 11
    assert rectangular(3, 3) == 15
    assert rectangular(3, 4) == 19 and rectangular(4, 3) == 19
    assert 2**11 < 5**5
    assert 2**15 < 6**6
    assert 2**19 < 7**7
    print("PASS worst-splits: 11, 15, 19 and 2^11 < 5^5, 2^15 < 6^6, 2^19 < 7^7")


def check_cube():
    assert [h_cube(rank) for rank in (5, 6, 7)] == [5, 7, 9]
    assert [2 * h_cube(rank) for rank in (5, 6, 7)] == [10, 14, 18]
    for rank, edge in ((5, 10), (6, 14), (7, 18)):
        assert worst(rank) == edge + 1
    cube_equal = []
    for rank in range(1, 9):
        if worst(rank) == 2 * h_cube(rank):
            cube_equal.append(rank)
    assert cube_equal == [1, 2, 3, 4, 8]
    assert worst(3) == 4 and 2 * h_cube(3) == 4
    for rank in (1, 2, 4, 8):
        assert worst(rank) == 2 * h_cube(rank)
    print("PASS cube: 2H is 10, 14, 18 at R=5,6,7; cube match also at R=3")


def check_dyadic():
    zeros = 0
    total = 0
    for x in range(9):
        for y in range(9):
            for u in range(9):
                for v in range(9):
                    total += 1
                    left = 16 * (min(x, v) + min(u, y))
                    right = (
                        2 * (x * v + u * y)
                        + max(0, 8 * (x + y) - 2 * x * y)
                        + max(0, 8 * (u + v) - 2 * u * v)
                    )
                    slack = right - left
                    assert slack >= 0
                    if slack == 0:
                        zeros += 1
    assert total == 6561
    assert zeros == 11
    print("PASS dyadic-grid: 6561 points, slack 0 at 11 points")


def check_rate():
    partial = sum(Fraction(1, n * 2**n) for n in range(1, 7))
    assert partial == Fraction(1327, 1920)
    lower = sum(Fraction(1, 400 + k) for k in range(1, 401))
    assert lower > Fraction(1327, 1920)
    assert Fraction(5120, 1327) < 4
    assert 8 * 1920 * 1327 == 3 * 1327 * 5120
    assert 5120 < 4 * 1327
    print("PASS rate: ln 2 > 1327/1920 and 8/(3 ln 2) < 5120/1327 < 4")


def check_ball():
    assert 20 * 40 < 40972801
    assert 6399**2 + 160**2 == 6401**2
    assert 6401**2 == 40972801
    assert 4 * 1600 < 6401
    assert 4 * 6401**3 > 400
    print("PASS ball: radius 20/40972801 < 1/40, and the offset excludes the pair")


def check_enclosures():
    targets = {
        5: (Fraction("11.60964047"), Fraction("11.60964048")),
        6: (Fraction("15.50977500"), Fraction("15.50977501")),
        7: (Fraction("19.65148445"), Fraction("19.65148446")),
    }
    found = log_enclosures()
    for rank, (lo, hi) in targets.items():
        left, right = found[rank]
        assert lo <= left < right <= hi
    print("PASS enclosures: 5, 6, 7 logarithms lie in the stated intervals")


def check_four_cube():
    from itertools import combinations

    def weight(index):
        return bin(index).count("1")

    def signed(left, right):
        return 2 * int(weight(left ^ right) == 1) - 1

    even = [index for index in range(16) if weight(index) % 2 == 0]
    odd = [index for index in range(16) if weight(index) % 2 == 1]

    def signature(block, opposite):
        weights = sorted(
            (sum(signed(left, right) for left in block) for right in opposite),
            reverse=True,
        )
        return tuple(sum(weights[:length]) for length in range(9))

    def canon(row_flag, column_flag):
        row = [0, 3, 5, 9 if row_flag == 0 else 6]
        column = [1, 2, 4, 8 if column_flag == 0 else 7]
        frame_a = row + [15 - index for index in reversed(row)]
        frame_b = column + [15 - index for index in reversed(column)]
        return [
            [
                sum(
                    signed(left, right)
                    for left in frame_a[:rank]
                    for right in frame_b[:length]
                )
                for length in range(9)
            ]
            for rank in range(9)
        ]

    table = {1: (1, 2, 3, 4), 2: (2, 4, 4, 4), 3: (3, 4, 5, 6)}
    maxima = {rank: [0, 0, 0, 0] for rank in table}
    count = 0
    rank4 = []
    attained = set()
    for source, opposite in ((even, odd), (odd, even)):
        for rank in range(9):
            for block in combinations(source, rank):
                count += 1
                pref = signature(block, opposite)
                if rank in table:
                    for column in range(4):
                        maxima[rank][column] = max(
                            maxima[rank][column], pref[column + 1]
                        )
                if rank == 4 and source is even:
                    rank4.append(pref)
                    attained.add(pref[1:5])
    assert count == 512
    for rank, row in table.items():
        assert tuple(maxima[rank]) == row
    type0 = (4, 4, 4, 4)
    type1 = (2, 4, 6, 8)
    profiles = [tuple(canon(flag, flag)[4][1:5]) for flag in (0, 1)]
    assert profiles == [type0, type1]
    assert type0 in attained and type1 in attained
    assert all(
        any(
            all(left <= right for left, right in zip(row, canon(flag, flag)[4]))
            for flag in (0, 1)
        )
        for row in rank4
    )
    print("PASS four-cube: 512 subsets, prefix table, both rank-4 types")


def check_seven_excess():
    caps = (
        (Fraction(11287, 400), 28),
        (Fraction(80477, 2500), 32),
        (Fraction(164223, 5000), Fraction(65, 2)),
        (Fraction(37363, 1000), 37),
        (Fraction(417891, 10000), Fraction(83, 2)),
        (Fraction(211799, 5000), 42),
        (Fraction(473113, 10000), 47),
        (Fraction(521163, 10000), 52),
        (Fraction(52791, 1000), Fraction(105, 2)),
    )
    assert len(caps) == 9
    for cap, target in caps:
        excess = cap - target
        assert excess > 0
        assert excess < Fraction(3, 8)
    print("PASS seven-excess: nine caps exceed their targets by less than 3/8")


def main():
    check_log_equality()
    check_worst_splits()
    check_cube()
    check_dyadic()
    check_rate()
    check_ball()
    check_enclosures()
    check_four_cube()
    check_seven_excess()


if __name__ == "__main__":
    main()
