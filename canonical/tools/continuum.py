"""Replay the Core XCVII cone calculations by exact rational arithmetic."""
import json
from fractions import Fraction as Q
from itertools import product


CENTER = Q(3, 4)
VARIANCE = Q(3, 80)
POWERS = tuple(product(range(3), repeat=2))


def height_moment(power, epsilon, low=Q(0), high=Q(1)):
    """Integrate z**power against the two-mode density times 3 z**2 dz."""
    def unweighted(exponent):
        return 3 * (high ** (exponent + 3) - low ** (exponent + 3)) / (exponent + 3)

    flat = unweighted(power)
    nodal = (
        unweighted(power + 2)
        - 2 * CENTER * unweighted(power + 1)
        + CENTER**2 * flat
    ) / VARIANCE
    return epsilon * flat + (1 - epsilon) * nodal


def cone_moment(radial_power, height_power, epsilon):
    """Integrate r**(2*radial_power) z**height_power over the weighted cone."""
    return height_moment(2 * radial_power + height_power, epsilon) / (radial_power + 1)


def covariance_max(epsilon):
    axial = height_moment(2, epsilon) - height_moment(1, epsilon)**2
    lateral = height_moment(2, epsilon) / 4
    return max(axial, lateral)


def ramp_bound(epsilon, delta):
    """Use exact outer masses and exact weak-gradient energy."""
    low, high = CENTER - delta, CENTER + delta
    left = height_moment(0, epsilon, high=low)
    right = height_moment(0, epsilon, low=high)
    slab = height_moment(0, epsilon, low, high)
    assert 0 < left and 0 < right and 0 < slab and left + right + slab == 1
    return covariance_max(epsilon) * slab / (4 * delta**2 * left * right)


def galerkin_blocks(harmonic, epsilon):
    """Return mass and gradient matrices in one cylindrical harmonic.

    Sine and cosine have the same block for positive harmonics. Their angular
    integrals share a factor 1/2, which cancels in the generalized eigenvalue.
    """
    powers = POWERS if harmonic else POWERS[1:]
    mass, energy = [], []
    for i, j in powers:
        mass_row, energy_row = [], []
        for a, b in powers:
            radial, height = i + a + harmonic, j + b
            pair_mass = cone_moment(radial, height, epsilon)
            if not harmonic:
                pair_mass -= cone_moment(i, j, epsilon) * cone_moment(a, b, epsilon)
            planar = (2 * i + harmonic) * (2 * a + harmonic) + harmonic**2
            pair_energy = planar * cone_moment(radial - 1, height, epsilon) if planar else Q(0)
            if j and b:
                pair_energy += j * b * cone_moment(radial, height - 2, epsilon)
            mass_row.append(pair_mass)
            energy_row.append(pair_energy)
        mass.append(mass_row)
        energy.append(energy_row)
    return mass, energy


def strictly_positive(matrix):
    """Check positive definiteness by exact symmetric Schur elimination."""
    matrix = [row[:] for row in matrix]
    for pivot in range(len(matrix)):
        diagonal = matrix[pivot][pivot]
        if diagonal <= 0:
            return False
        for i in range(pivot + 1, len(matrix)):
            multiplier = matrix[i][pivot] / diagonal
            for j in range(pivot + 1, len(matrix)):
                matrix[i][j] -= multiplier * matrix[pivot][j]
    return True


def finite_interval(epsilon):
    lower, upper = Q(53_196_860, 10**8), Q(53_196_863, 10**8)
    covariance = covariance_max(epsilon)

    def above(threshold, mass, energy):
        shifted = [
            [covariance * stiffness - threshold * inertia
             for stiffness, inertia in zip(energy_row, mass_row, strict=True)]
            for energy_row, mass_row in zip(energy, mass, strict=True)
        ]
        return strictly_positive(shifted)

    blocks = [galerkin_blocks(harmonic, epsilon) for harmonic in range(7)]
    assert sum(len(mass) * (1 if harmonic == 0 else 2)
               for harmonic, (mass, _) in enumerate(blocks)) == 116
    assert all(strictly_positive(mass) for mass, _ in blocks)
    assert all(above(lower, mass, energy) for mass, energy in blocks)
    assert not all(above(upper, mass, energy) for mass, energy in blocks)
    return [str(lower), str(upper)]


def pinch_control():
    # A qubit initially in |1>, with H = 0 or H = scale * Pauli-X.
    state = [[Q(0), Q(0)], [Q(0), Q(1)]]
    identity = [[Q(1), Q(0)], [Q(0), Q(1)]]
    pauli_x = [[Q(0), Q(1)], [Q(1), Q(0)]]

    def multiply(left, right):
        return [[sum(left[i][k] * right[k][j] for k in range(2))
                 for j in range(2)] for i in range(2)]

    split = [[Q(0), Q(0)], [Q(0), Q(0)]]
    for sign in (-1, 1):
        projector = [[(identity[i][j] + sign * pauli_x[i][j]) / 2
                      for j in range(2)] for i in range(2)]
        block = multiply(multiply(projector, state), projector)
        for i, j in product(range(2), repeat=2):
            split[i][j] += block[i][j]
    assert split == [[Q(1, 2), Q(0)], [Q(0), Q(1, 2)]]
    return str(Q(1, 2))


def main():
    assert height_moment(1, Q(1)) == CENTER
    assert height_moment(2, Q(1)) - CENTER**2 == VARIANCE
    epsilon, delta = Q(1, 2**40), Q(1, 2**20)
    assert all(height_moment(0, state) == 1 for state in (Q(0), epsilon, Q(1)))
    continuum_upper = ramp_bound(epsilon, delta)
    assert continuum_upper < Q(36_692, 10**10)
    print(json.dumps({
        "split_qubit_jump_over_load_times_connectivity": pinch_control(),
        "epsilon": str(epsilon),
        "continuum_kappa_upper_from_exact_ramp": float(continuum_upper),
        "finite_kappa_bracket_at_epsilon": finite_interval(epsilon),
        "finite_kappa_bracket_at_nodal_limit": finite_interval(Q(0)),
    }, indent=2))


if __name__ == "__main__":
    main()
