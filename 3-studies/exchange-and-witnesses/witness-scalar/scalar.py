"""Common scalar solver over a finite completed binary comparison algebra.

Vectors and matrix rows are integer bit masks, low bit first. No enumeration
of witnesses, gate products or permutations. Python >= 3.9, no dependencies.
"""
from dataclasses import dataclass
from typing import Tuple, Union


def _bits(x):
    while x:
        bit = x & -x
        yield bit.bit_length() - 1
        x ^= bit


def _sum(rows, x):
    y = 0
    for i in _bits(x):
        y ^= rows[i]
    return y


def _dot(x, y):
    return bin(x & y).count("1") % 2


def _reduce(x, basis):
    coefficients = 0
    for pivot in sorted(basis, reverse=True):
        if x & (1 << pivot):
            v, mask = basis[pivot]
            x ^= v
            coefficients ^= mask
    return x, coefficients


def _basis(rows):
    basis = {}
    for i, row in enumerate(rows):
        v, mask = _reduce(row, basis)
        if v:
            basis[v.bit_length() - 1] = (v, mask ^ (1 << i))
    return basis


def _nullspace(rows, n):
    basis = _basis(rows)
    for j in range(n):
        if j not in basis:
            v = 1 << j
            for pivot in sorted(basis):
                if _dot(v, basis[pivot][0]):
                    v |= 1 << pivot
            yield v


@dataclass(frozen=True)
class Turn:
    d: int
    u: int
    v: int
    control: int
    rank: int

    def apply(self, t: int) -> int:
        """Act on a vector. The witness family is invariant under this map."""
        if not isinstance(t, int) or not 0 <= t < (1 << self.rank):
            raise ValueError("Vector is outside the chosen binary space")
        return t ^ self.u ^ (self.d * _dot(t, self.control))


@dataclass(frozen=True)
class Obstruction:
    # For each (u, mask), u is the XOR selected by mask in (d, *moves).
    # The u's form a basis for the directions silent on d and all controls.
    expansions: Tuple[Tuple[int, int], ...]


def solve(rows, d, moves=(), controls=()) -> Union[Turn, Obstruction]:
    """Find a shared scalar or certify impossibility. See Common.lean."""
    rows, moves, controls = tuple(rows), tuple(moves), tuple(controls)
    n = len(rows)
    if any(not isinstance(x, int) or not 0 <= x < (1 << n)
           for x in rows + (d,) + moves + controls):
        raise ValueError("Every input must be an n-bit integer")
    if any((row >> i) & 1 or any(not (rows[j] >> i) & 1 for j in _bits(row))
           for i, row in enumerate(rows)) or len(_basis(rows)) != n:
        raise ValueError("Comparison must be alternating, symmetric and separating")
    if not d or any(_dot(_sum(rows, d), x) for x in moves + controls):
        raise ValueError("Use an active d and gate directions perpendicular to d")
    translations = (d,) + moves
    basis = _basis(translations)
    def silent(directions):
        return _nullspace((_sum(rows, x) for x in directions), n)
    expansions = []
    for u in silent((d,) + controls):
        remainder, mask = _reduce(u, basis)
        if remainder:
            v = next(x for x in silent(translations) if _dot(_sum(rows, u), x))
            return Turn(d, u, v, _sum(rows, v), n)
        expansions.append((u, mask))
    return Obstruction(tuple(expansions))
