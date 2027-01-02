"""Replay the frozen sector test. Requires SciPy."""
from math import comb, cos, pi, sin

from scipy.integrate import solve_ivp
from scipy.optimize import brentq


def exponent(angle, strength, sector, contact, tolerance, bracket=None):
    start = 1e-4

    def mismatch(nu):
        eigenvalue = nu * (nu + 1)
        coeff = (sector * (sector + 1) / 3 - eigenvalue) / (4 * (sector + 1))
        pole = (
            start**sector * (1 + coeff * start**2),
            start ** (sector - 1) * (sector + (sector + 2) * coeff * start**2),
        )

        def ode(beta, state):
            s = sin(beta)
            value, derivative = state
            return derivative, (sector**2 / s**2 - eigenvalue) * value - cos(beta) / s * derivative

        def integrate(interval, initial):
            solution = solve_ivp(ode, interval, initial, rtol=tolerance, atol=tolerance / 1000)
            if not solution.success:
                raise RuntimeError(solution.message)
            return solution.y[:, -1]

        right_value, right_derivative = integrate((pi / 2, angle), (1, 0))
        if contact == "exterior-band":
            return right_derivative
        value, derivative = integrate((start, angle), pole)
        if contact == "delta":
            derivative += strength * value
        elif contact == "resistance":
            value += strength * derivative
        elif contact == "conductivity":
            derivative /= 1 + strength
        return value * right_derivative - derivative * right_value

    if bracket is None:
        bracket = sector - 0.03, sector + 0.03
    return brentq(mismatch, *bracket, xtol=1e-13)


def slope(angle, sector, contact):
    delta = comb(2 * sector, sector) / 4**sector * sin(angle) ** (2 * sector + 1)
    if contact == "delta":
        return delta
    contrast = -delta * sector * cos(angle) / sin(angle)
    if contact == "conductivity":
        return contrast
    return contrast * sector * cos(angle) / sin(angle)


def check_near_weld():
    for contact in ("delta", "resistance", "conductivity"):
        summaries = {c: [0., 0., 0., 0.] for c in (0.01, 0.003, 0.001)}
        for degrees in range(30, 61, 5):
            angle = degrees * pi / 180
            expected = [slope(angle, m, contact) for m in (1, 2, 3)]
            prev = None
            for m in (1, 2, 3):
                assert abs(exponent(angle, 0, m, contact, 1e-11) - m) < 2e-8
            for c, maxima in summaries.items():
                nus = [exponent(angle, c, m, contact, 1e-11) for m in (1, 2, 3)]
                repeat = [exponent(angle, c, m, contact, 1e-9) for m in (1, 2, 3)]
                shifts = [nu - m for m, nu in enumerate(nus, 1)]
                fine_diff = max(abs(a - b) for a, b in zip(nus, repeat))
                assert fine_diff < 2e-8
                relative = [abs(s / (c * e) - 1) for s, e in zip(shifts, expected)]
                assert all(s * e > 0 for s, e in zip(shifts, expected))
                d1, d2, d3 = shifts
                e1, e2, e3 = expected
                ratio_error = abs(d2 / d1 - e2 / e1)
                invariant_error = abs(d1 * d3 / d2**2 - e1 * e3 / e2**2)
                if c == 0.01:
                    prev = relative
                if c == 0.001:
                    assert all(a < b for a, b in zip(relative, prev))
                    assert max(relative) < 0.02 and max(ratio_error, invariant_error) < 0.025
                for i, value in enumerate((max(relative), ratio_error, invariant_error, fine_diff)):
                    maxima[i] = max(maxima[i], value)
        for c, maxima in summaries.items():
            parameter = "epsilon" if contact == "conductivity" else "c"
            print(contact, f"{parameter}={c}", "maxima:", " ".join(f"{v:.8g}" for v in maxima))



def check_high_contrast():
    def solve(contact, strength):
        values = [
            exponent(pi / 4, strength, 1, contact, tolerance, (0.65, 1.03))
            for tolerance in (1e-11, 1e-9)
        ]
        assert abs(values[0] - values[1]) < 2e-8
        return values[0]

    band = solve("exterior-band", 0)
    assert round(band, 6) == 0.721788
    print(f"exterior Neumann band, alpha=45, m=1: {band:.10f}")
    previous = float("inf")
    for kappa in (1, 10, 100, 1000, 10000, 1000000):
        nu = solve("conductivity", kappa - 1)
        assert band < nu < previous
        previous = nu
        print(f"conductivity kappa={kappa}: exponent {nu:.10f}, above band by {nu-band:.8g}")
    assert abs(previous - 0.721788) < 5e-6


def main():
    check_near_weld()
    check_high_contrast()


if __name__ == "__main__":
    main()
