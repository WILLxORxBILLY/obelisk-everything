"""Numerical checks for hiding perfectly distinguishable states in an inclusion.

From this directory, run
    /Users/will/Developer/obelisk-v2/lab/.venv-lab/bin/python -B examples.py > examples.log

Only NumPy is required. These are finite examples, not an asymptotic proof.
M[i,a] is the multiplicity of old matrix block a in new matrix block i.
Each message is a mixture across new blocks i with at most one unnormalized
pure vector per block. Its squared norm in that block is the mixing weight.
The untouched reference is retained when comparing old restrictions.
"""

import numpy as np


TOL = 1e-11
EDGES = ((0, 1), (1, 2), (2, 0))


def check(name, mult, dims, ref, count, rows):
    """Compare reference-inclusive restrictions and every pair of row supports."""
    old = [np.zeros((count, d * ref, d * ref), complex) for d in dims]
    weights = np.zeros(count)
    overlap = 0.0
    for row, multiplicities in zip(rows, mult, strict=True):
        vectors = []
        for a, (d, copies) in enumerate(zip(dims, multiplicities, strict=True)):
            if not copies:
                continue
            # Last index is the multiplicity space, the only factor traced out.
            v = row[a].reshape(count, d * ref, copies)
            old[a] += v @ v.conj().transpose(0, 2, 1)
            vectors.append(v.reshape(count, -1))
        whole = np.concatenate(vectors, axis=1)
        gram = whole @ whole.conj().T
        weights += gram.diagonal().real
        np.fill_diagonal(gram, 0)
        overlap = max(overlap, float(np.max(np.abs(gram))))

    norm = float(np.max(np.abs(weights - 1)))
    difference = max(float(np.max(np.abs(block - block[:1]))) for block in old)
    if max(norm, difference, overlap) > TOL:
        raise AssertionError((name, norm, difference, overlap))
    print(f"{name}  ref={ref}  K={count}")
    print(f"  max errors   trace {norm:.2e}   restriction {difference:.2e}"
          f"   row inner product {overlap:.2e}")


def fourier(copies, dims, ref):
    """One new block. The first s columns of the L-point Fourier matrix suffice."""
    ranks = [min(L, d * ref) for L, d in zip(copies, dims, strict=True)]
    count = sum(L * s for L, s in zip(copies, ranks, strict=True))
    messages = np.arange(count)[:, None, None]
    row = {}
    offset = 0
    for a, (L, d, s) in enumerate(zip(copies, dims, ranks, strict=True)):
        q, p = np.indices((s, L))
        tones = offset + p * s + q
        rotations = np.exp(2j * np.pi * ((messages * tones) % count) / count)
        rectangular = np.exp(2j * np.pi * p * q / L) / np.sqrt(L)
        v = np.zeros((count, d * ref, L), complex)
        v[:, :s, :] = np.sqrt(L * s / count) * rotations * rectangular / np.sqrt(s)
        row[a] = v
        offset += L * s
    check(f"Fourier  L={copies}  d={dims}  s={ranks}",
          [copies], dims, ref, count, [row])


def triangle(assisted):
    """Each new row sees two old scalar blocks. Each old block has two incidences."""
    ref, count = (2, 4) if assisted else (1, 3)
    mult = [[int(a in edge) for a in range(3)] for edge in EDGES]
    rows = []
    for a, b in EDGES:
        row = {x: np.zeros((count, ref, 1), complex) for x in (a, b)}
        if assisted:
            # The cyclic orientation numbers the two incidences at each vertex.
            for j in range(count):
                phase, shift = divmod(j, 2)
                row[a][j, shift, 0] = 1 / np.sqrt(6)
                row[b][j, 1 - shift, 0] = (-1) ** phase / np.sqrt(6)
        else:
            # Message x visits each incident edge with probability 1/2.
            # On edge (a,b) the two messages have orthogonal conditional vectors.
            row[a][a, 0, 0], row[b][a, 0, 0] = np.sqrt(1 / 6), np.sqrt(1 / 3)
            row[a][b, 0, 0], row[b][b, 0, 0] = np.sqrt(1 / 3), -np.sqrt(1 / 6)
        rows.append(row)
    check("Triangle  rows=(12,23,31)", mult, [1, 1, 1], ref, count, rows)


if __name__ == "__main__":
    print(f"NumPy {np.__version__}   tolerance {TOL:g}")
    for params in [
        ([2, 1], [1, 2], 1),
        ([2, 1], [1, 2], 2),
        ([4, 2, 2, 1], [1, 2, 2, 4], 1),
        ([4, 2, 2, 1], [1, 2, 2, 4], 4),
        ([1, 2, 3], [1, 1, 1], 1),
        ([1, 2, 3], [1, 1, 1], 2),
        ([1, 2, 3], [1, 1, 1], 3),
        ([2, 5, 3], [3, 1, 2], 1),
        ([2, 5, 3], [3, 1, 2], 2),
        ([4, 1, 7, 2], [1, 2, 2, 3], 3),
    ]:
        fourier(*params)
    triangle(False)
    triangle(True)
    print("All checks passed.")
