"""Replay Core XCVIII directly on the sealed triangle using integer masses."""
import argparse
import json
import math
from fractions import Fraction


def sealed_tick(mass):
    """Evolve by I + sealedL/4, multiplying the common denominator by four."""
    size = len(mass)

    def temperature(low, high):
        return mass[low][high] * (2 if low == high else 1)

    stepped = [[0] * size for _ in range(size)]
    for low, row in enumerate(mass):
        for high in range(low, size):
            neighbors = []
            if low > 0:
                neighbors.append((low - 1, high))
            if high + 1 < size:
                neighbors.append((low, high + 1))
            if low < high:
                neighbors.extend(((low + 1, high), (low, high - 1)))
            flux = sum(temperature(a, b) for a, b in neighbors)
            flux -= len(neighbors) * temperature(low, high)
            stepped[low][high] = 4 * row[high] + flux
    return stepped


def endpoints(mass):
    """Return the min and max CDF numerators at each installed or free cut."""
    low_marginal = list(map(sum, mass))
    high_marginal = [sum(column) for column in zip(*mass)]
    low_cdf, high_cdf = [], []
    low_total = high_total = 0
    for a, b in zip(low_marginal[:-1], high_marginal[:-1]):
        low_total += a
        high_total += b
        low_cdf.append(low_total)
        high_cdf.append(high_total)
    return low_cdf, high_cdf


def chi_square_coefficient(bins, deadline, cut):
    probability = Fraction((cut + 1) ** 2, bins**2)
    shift_per_alpha = Fraction(math.comb(deadline, cut), 4**deadline)
    return shift_per_alpha**2 / (probability * (1 - probability))


def verify(bins):
    deadline = bins - 2
    reference = [[int(low <= high) + int(low < high) for high in range(bins)]
                 for low in range(bins)]
    assert sealed_tick(reference) == [[4 * mass for mass in row] for row in reference]
    alternative = [row[:] for row in reference]
    for low, high, offset in (
        (0, deadline, 1), (1, deadline + 1, 1),
        (0, deadline + 1, -1), (1, deadline, -1),
    ):
        alternative[low][high] += offset
    reference_min, reference_max = endpoints(reference)
    assert endpoints(alternative) == (reference_min, reference_max)
    assert reference_max == [(cut + 1) ** 2 for cut in range(bins - 1)]
    for tick in range(deadline + 1):
        assert all(mass >= 0 for row in alternative for mass in row)
        assert sum(map(sum, alternative)) == bins**2 * 4**tick
        actual_min, actual_max = endpoints(alternative)
        for cut in range(bins - 1):
            shift = math.comb(deadline, cut) if tick == deadline else 0
            assert actual_max[cut] == reference_max[cut] * 4**tick + shift
            assert actual_min[cut] == reference_min[cut] * 4**tick - shift
            assert reference_min[cut] + reference_max[deadline - cut] == bins**2
        if tick < deadline:
            alternative = sealed_tick(alternative)

    coefficients = [chi_square_coefficient(bins, deadline, cut) for cut in range(bins - 1)]
    central = deadline // 2
    peak = max(coefficients)
    assert [cut for cut, value in enumerate(coefficients) if value == peak] == [central]
    assert central < bins // 2  # The original installed taps include this cut.
    for i in range(deadline):
        x = i + 2
        ratio = Fraction((bins - x) * (bins - x + 1) * (bins + x - 1), x**2 * (bins + x))
        assert coefficients[i + 1] / coefficients[i] == ratio
    return [bins, deadline, central, float(peak * deadline * 4**deadline)]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--max-bins", type=int, default=40)
    args = parser.parse_args()
    if args.max_bins < 4:
        parser.error("the last bin count must be at least four")
    rows = [verify(bins) for bins in range(4, args.max_bins + 1)]
    assert rows[0][2] == 1
    assert Fraction(math.comb(2, 1), 4**2) == Fraction(1, 8)
    print(json.dumps({
        "bin_counts_checked": len(rows),
        "earlier_max_and_min_cuts_agree": True,
        "first_and_last": [rows[0], rows[-1]],
        "asymptotic_normalized_chi_square": 32 / (3 * math.pi),
    }, indent=2))


if __name__ == "__main__":
    main()
