"""Planar CSS quantum surface-code lift of the Obelisk bit-preserving fold.

Pure Python 3.9 stdlib (exact GF(2) linear algebra, zero dependencies).
Constructs the L x L planar surface code [[n, 1, L]] with n = L^2 + (L - 1)^2,
verifies H_X H_Z^T = 0 (mod 2), computes exact GF(2) ranks, logical qubit count k = 1,
and checks logical X_bar / Z_bar commutation with stabilizers and anti-commutation with each other.
"""
from __future__ import annotations

from dataclasses import dataclass
from typing import List, Sequence


def _gf2_dot(u: Sequence[int], v: Sequence[int]) -> int:
    total = 0
    for a, b in zip(u, v):
        total ^= (a & b)
    return total


def _gf2_rank(rows: Sequence[Sequence[int]]) -> int:
    """Exact rank over GF(2) via Gaussian elimination."""
    if not rows:
        return 0
    n_cols = len(rows[0])
    mat = [list(r) for r in rows]
    rank = 0
    for col in range(n_cols):
        pivot = None
        for r in range(rank, len(mat)):
            if mat[r][col]:
                pivot = r
                break
        if pivot is None:
            continue
        mat[rank], mat[pivot] = mat[pivot], mat[rank]
        for r in range(len(mat)):
            if r != rank and mat[r][col]:
                for c in range(col, n_cols):
                    mat[r][c] ^= mat[rank][c]
        rank += 1
    return rank


@dataclass(frozen=True)
class PlanarCSSCode:
    size: int
    n_qubits: int
    h_x: List[List[int]]
    h_z: List[List[int]]
    logical_x: List[int]
    logical_z: List[int]

    def css_commutes(self) -> bool:
        """Check H_X H_Z^T == 0 (mod 2)."""
        for rx in self.h_x:
            for rz in self.h_z:
                if _gf2_dot(rx, rz) != 0:
                    return False
        return True

    def logical_qubits(self) -> int:
        return self.n_qubits - (_gf2_rank(self.h_x) + _gf2_rank(self.h_z))

    def logical_operators_valid(self) -> bool:
        """Check X_bar commutes with H_Z, Z_bar commutes with H_X, and {X_bar, Z_bar} = 0."""
        if any(_gf2_dot(self.logical_x, rz) != 0 for rz in self.h_z):
            return False
        if any(_gf2_dot(self.logical_z, rx) != 0 for rx in self.h_x):
            return False
        return _gf2_dot(self.logical_x, self.logical_z) == 1

    @property
    def weight_x(self) -> int:
        return sum(self.logical_x)

    @property
    def weight_z(self) -> int:
        return sum(self.logical_z)


def build_planar_css_code(L: int) -> PlanarCSSCode:
    """Build standard Bravyi-Kitaev L x L planar surface code [[L^2 + (L-1)^2, 1, L]].

    Primal lattice has L rows of L horizontal edges (index h_edge(r, c), 0<=r<L, 0<=c<L)
    and (L-1) rows of (L-1) vertical edges (index v_edge(r, c), 0<=r<L-1, 0<=c<L-1).
    Wait: standard Bravyi-Kitaev planar layout:
      - Horizontal edges: L rows x L cols -> L^2 qubits: h(r, c) for r in 0..L-1, c in 0..L-1
        Wait: L rows of (L-1) edges + (L-1) rows of L edges? No, for [[L^2+(L-1)^2, 1, L]]:
        Horizontal edges sit on L horizontal rows, each having L edges? Let's use the exact
        primal/dual square patch:
          * Primal edges = L rows x L cols of 'horizontal' qubits (h(r, c), 0<=r<L, 0<=c<L) -> L^2
          * Dual edges = (L-1) rows x (L-1) cols of 'vertical' qubits (v(r, c), 0<=r<L-1, 0<=c<L-1) -> (L-1)^2
          Total n = L^2 + (L - 1)^2.
          * X-stabilizers (vertices): L rows x (L - 1) cols, indexed (r, c) with 0<=r<L, 0<=c<L-1:
            touches h(r, c), h(r, c+1), plus v(r-1, c) if r > 0, plus v(r, c) if r < L - 1.
          * Z-stabilizers (plaquettes): (L - 1) rows x L cols, indexed (r, c) with 0<=r<L-1, 0<=c<L:
            touches h(r, c), h(r+1, c), plus v(r, c-1) if c > 0, plus v(r, c) if c < L - 1.
          * Logical Z_bar: horizontal chain along row 0: { h(0, c) : 0 <= c < L } (weight L).
          * Logical X_bar: vertical co-chain along col 0: { h(r, 0) : 0 <= r < L } (weight L).
    """
    if L < 2:
        raise ValueError(f"Surface code distance L must be >= 2; got {L}")
    n_h = L * L
    n_v = (L - 1) * (L - 1)
    n_qubits = n_h + n_v

    def h_idx(r: int, c: int) -> int:
        return r * L + c

    def v_idx(r: int, c: int) -> int:
        return n_h + r * (L - 1) + c

    h_x: List[List[int]] = []
    for r in range(L):
        for c in range(L - 1):
            row = [0] * n_qubits
            row[h_idx(r, c)] = 1
            row[h_idx(r, c + 1)] = 1
            if r > 0:
                row[v_idx(r - 1, c)] = 1
            if r < L - 1:
                row[v_idx(r, c)] = 1
            h_x.append(row)

    h_z: List[List[int]] = []
    for r in range(L - 1):
        for c in range(L):
            row = [0] * n_qubits
            row[h_idx(r, c)] = 1
            row[h_idx(r + 1, c)] = 1
            if c > 0:
                row[v_idx(r, c - 1)] = 1
            if c < L - 1:
                row[v_idx(r, c)] = 1
            h_z.append(row)

    logical_z = [0] * n_qubits
    for c in range(L):
        logical_z[h_idx(0, c)] = 1

    logical_x = [0] * n_qubits
    for r in range(L):
        logical_x[h_idx(r, 0)] = 1

    return PlanarCSSCode(
        size=L,
        n_qubits=n_qubits,
        h_x=h_x,
        h_z=h_z,
        logical_x=logical_x,
        logical_z=logical_z,
    )
