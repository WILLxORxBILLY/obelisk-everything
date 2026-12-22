"""Exact determinant phase and Hermitian transport from the archived link equations."""

from dataclasses import dataclass
from fractions import Fraction

from .algebra import require
from .boundary import Invalid
from .encodings import RATIONAL, number
from .orthogonal import array
from .snapshot import schema


@dataclass(frozen=True)
class Gaussian:
    real: Fraction
    imag: Fraction = Fraction(0)

    def __add__(self, other):
        return Gaussian(self.real + other.real, self.imag + other.imag)

    def __sub__(self, other):
        return Gaussian(self.real - other.real, self.imag - other.imag)

    def __mul__(self, other):
        return Gaussian(
            self.real * other.real - self.imag * other.imag, self.real * other.imag + self.imag * other.real
        )

    def conjugate(self):
        return Gaussian(self.real, -self.imag)

    def norm_squared(self):
        return self.real * self.real + self.imag * self.imag

    def __truediv__(self, other):
        q = self * other.conjugate()
        s = other.norm_squared()
        return Gaussian(q.real / s, q.imag / s)


ZERO = Gaussian(Fraction(0))
ONE = Gaussian(Fraction(1))
IDENTITY = ((ONE, ZERO), (ZERO, ONE))


def product(a, b):
    return tuple(tuple(a[i][0] * b[0][j] + a[i][1] * b[1][j] for j in range(2)) for i in range(2))


def determinant(m):
    return m[0][0] * m[1][1] - m[0][1] * m[1][0]


def dagger(m):
    return tuple(tuple(m[j][i].conjugate() for j in range(2)) for i in range(2))


def dual(m):
    d = determinant(m)
    if d == ZERO:
        raise Invalid("Determinant-phase transport requires nonsingular links.")
    return tuple(tuple(a / d for a in row) for row in m)


def matrix(values):
    return tuple(tuple(Gaussian(*(number(v) for v in x)) for x in row) for row in values)


def public(value):
    return [str(value.real), str(value.imag)]


def show(m):
    for entry in (v for row in m for v in row):
        if (
            max(
                entry.real.numerator.bit_length(),
                entry.real.denominator.bit_length(),
                entry.imag.numerator.bit_length(),
                entry.imag.denominator.bit_length(),
            )
            > 3072
        ):
            raise Invalid("Exact link coefficients exceeded the output limit.")
    return [list(map(public, row)) for row in m]


def fold(data):
    links = list(map(matrix, data["links"]))
    if data.get("unit_determinant_modulus", False) and any(determinant(w).norm_squared() != 1 for w in links):
        raise Invalid("Each link must have a determinant of unit modulus.")
    initial = matrix(data["record"]) if "record" in data else IDENTITY
    if initial != dagger(initial):
        raise Invalid("The input record must be Hermitian.")
    current = dual_current = reverse = IDENTITY
    for link in links:
        current = product(link, current)
        dual_current = product(dual(link), dual_current)
        reverse = product(reverse, link)
        require(dual(current) == dual_current)
        show(current)
    phase = determinant(current)
    require(dual(dual_current) == current and determinant(reverse) == phase)
    observed = product(product(current, initial), dagger(current))
    d_observed = product(product(dual_current, initial), dagger(dual_current))
    require(observed == dagger(observed) and d_observed == dagger(d_observed))
    if phase.norm_squared() == 1:
        require(d_observed == observed and determinant(dual_current) == phase.conjugate())
    return {
        "product": show(current),
        "dual_product": show(dual_current),
        "determinant": public(phase),
        "alternating_pair_multiplier": public(phase),
        "reverse_product": show(reverse),
        "record": show(observed),
        "dual_record": show(d_observed),
        "record_equal_under_duality": observed == d_observed,
        "scope": "Archived two-component complex-link identities. Links act in listed time order. A physical detector or field law takes additional inputs.",
    }


ENTRY = array(RATIONAL, 2, 2)
MATRIX = array(array(ENTRY, 2, 2), 2, 2)
TOOLS = {
    "core_link_transport": (
        "Compose arbitrary invertible Gaussian-rational links. Compute determinant phase, dual and exact Hermitian transport in both orders.",
        schema(
            {"links": array(MATRIX, 24), "record": MATRIX, "unit_determinant_modulus": {"type": "boolean"}},
            "links",
        ),
        fold,
    )
}
