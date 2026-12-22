"""Same-generator point pads using the frozen forecast and existing sector stiffnesses."""

import argparse
import csv
import math
import sys
from pathlib import Path

import numpy as np
from scipy.sparse import diags

sys.path.insert(0, str(Path(__file__).resolve().parent))
import exponents as E
from exponents_posthoc import ols, two_exp
import hosts_sector as HS


SIZES = (512, 1024, 2048)
CASES = {
    **{f"{degree}-{side}-{area}": ("cone", degree, side, area, E.CONT[(side, 1)][degree])
       for degree in (40, 45, 50) for side in ("E", "I") for area in ("half", "area")},
    "cylinder": ("cyl", 45, "E", "whole", 1.0),
    "flat": ("flat", 45, "E", "half", 4.0),
}


def solve(stiffness, diagonal, drive, ground):
    load = np.zeros(stiffness.shape[0])
    load[diagonal[drive]] = 1.0
    field, residual = E.factor(stiffness, ground)(load)
    return field[diagonal], residual


class Cylinder:
    """Separate the open rectangle in the depth-direction Neumann cosine basis."""

    def __init__(self, n):
        depths = np.arange(n)
        self.drive = n // 2
        self.radius = (depths + 0.5) / n
        self.links = np.arange(1, n) / n
        self.row_sum = np.r_[self.links, 0.0] + np.r_[0.0, self.links]
        self.depth_eigen = 4 * np.sin(np.pi * depths / (2 * n)) ** 2
        self.basis = math.sqrt(2 / n) * np.cos(np.pi / n * np.outer(depths + 0.5, depths))
        self.basis[:, 0] /= math.sqrt(2)
        self.weight = self.radius / (depths + 0.5) ** 2
        self.z = float(np.max((self.row_sum + 2 * self.radius) / self.weight))

    def sector(self, m):
        # The radial rows of each depth mode form a tridiagonal system.
        stiffness = self.row_sum[:, None] + self.radius[:, None] * self.depth_eigen
        stiffness += m * m * self.weight[:, None]
        pivots = stiffness.copy()
        load = np.zeros_like(pivots)
        load[self.drive] = self.basis[self.drive]
        if m == 0:
            load[-1] -= self.basis[-1]
        field = load.copy()
        for i, link in enumerate(self.links):
            multiplier = link / pivots[i]
            pivots[i + 1] -= link * multiplier
            field[i + 1] += multiplier * field[i]
        if m == 0:
            # Fix the zero mode's arbitrary additive constant before back substitution.
            pivots[-1, 0] = 1.0
            field[-1, 0] = 0.0
        field[-1] /= pivots[-1]
        for i in range(len(self.links) - 1, -1, -1):
            field[i] = (field[i] + self.links[i] * field[i + 1]) / pivots[i]
        residual = stiffness * field - load
        residual[1:] -= self.links[:, None] * field[:-1]
        residual[:-1] -= self.links[:, None] * field[1:]
        read = np.einsum("ij,ij->i", field, self.basis)
        if m == 0:
            read -= read[-1]
        return read, float(np.linalg.norm(residual))


def bound_differences(field, positions, drive, cutoff, z):
    """Bound the omitted Fourier sum in each adjacent difference."""
    # Each positive walk term contains distance+1 or more diagonal inverse factors.
    # Bernoulli and an integral bound sum their ratios to the cutoff mode.
    minimum_factors = 2 * (drive - positions - 1) + 1
    factor = math.pi / 2 * np.sqrt((z + cutoff**2) / minimum_factors)
    return 2 * factor * np.maximum(field[positions], field[positions + 1])


def experiment(n, case):
    kind, degree, side, area, forecast = CASES[case]
    tau = E.TAU[degree]
    drive = n // 2
    positions = np.arange(n // 64, n // 8)
    if kind == "cyl":
        cylinder = Cylinder(n)
        sector = cylinder.sector
        z = cylinder.z
    else:
        sheet = HS.sheet(n, 0.0, tau, kind, side)
        stiffness = sheet["K"]
        diagonal = sheet["diag"]
        mass = sheet["vol"]
        radius = sheet["i"] + 0.5
        if area == "area":
            offset = 2 if side == "E" else 1
            mass[diagonal] = (3 * np.arange(n) + offset) / (6 * n)
        weight = tau * mass / radius**2
        z = float(np.max(stiffness.diagonal() / weight))
        diagonal_weight = diags(weight, format="csr")

        def sector(m):
            if m == 0:
                return solve(stiffness, diagonal, drive, diagonal[-1])
            return solve(stiffness + m**2 * diagonal_weight, diagonal, drive, None)

    total, max_residual = sector(0)
    cutoff, tail = 0, 0.0
    if kind != "flat":
        for cutoff in range(1, 25):
            field, residual = sector(cutoff)
            max_residual = max(max_residual, residual)
            total += 2 * field
            if cutoff < 4:
                continue
            tail_bound = bound_differences(field, positions, drive, cutoff, z)
            retained = np.abs(total[positions + 1] - total[positions])
            tail = float(np.max(np.divide(tail_bound, retained, out=np.full_like(retained, np.inf),
                                          where=retained > 0)))
            if tail <= 0.0005:
                break

    differences = total[positions + 1] - total[positions]
    row = [case, n, forecast, cutoff, f"{tail:.8g}", f"{max_residual:.8g}"]
    if tail > 0.0005:
        return row + ["", "", "", "truncation unresolved"]
    if not (np.all(differences > 0) or np.all(differences < 0)):
        return row + ["", "", "", "mixed sign"]
    initial = ols(total, n // 64, n // 32)
    first, second, _, fit_error = two_exp(total, n, initial)
    grade = "in band" if abs(first - forecast) <= 0.05 * forecast else "out of band"
    return row + [f"{first:.8f}", f"{second:.8f}", f"{fit_error:.8g}", grade]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--case", choices=CASES, action="append")
    parser.add_argument("--size", type=int, choices=SIZES, action="append")
    options = parser.parse_args()
    writer = csv.writer(sys.stdout, lineterminator="\n")
    writer.writerow(["case", "bins", "forecast", "cutoff", "tail_fraction_bound", "linear_residual",
                     "leading_fit", "second_fit", "fit_rms", "band"])
    for n in options.size or SIZES:
        for case in options.case or CASES:
            writer.writerow(experiment(n, case))
            sys.stdout.flush()


if __name__ == "__main__":
    main()
