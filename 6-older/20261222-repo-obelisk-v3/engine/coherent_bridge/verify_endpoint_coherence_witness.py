"""Certify the prescribed witness with one interior level of v and coherence at endpoints.

Run with .venv/bin/python engine/coherent_bridge/verify_endpoint_coherence_witness.py.
See three-level-witness.md for the convex reduction to four weighted coordinates.
"""

from flint import fmpz_mpoly_ctx

from verify_three_level_witness import conjugate, scale, unit_interval


def certify():
    ring = fmpz_mpoly_ctx.get(("k", "m", "t", "s", "e", "z"))
    k, mass_v, t, s, mass_u, z = ring.gens()
    zero = 0*k
    one = zero + 1
    h2 = t*(1+t)
    r = 1+2*t

    def gap_factors(x):
        return (1+h2*(1+x)**2)*(1+h2*(1-x)**2)

    ds = gap_factors(s)
    dz = gap_factors(z)
    denominator = r*r*ds*dz
    weights = [one, one, mass_v, mass_u]

    # Pairs represent real + i h imag. Weighting the last two coordinates
    # by their squared amplitudes keeps square roots out of the calculation.
    def weighted_dot(row, column):
        real = imag = zero
        for weight, (a, b), (c, d) in zip(weights, row, column):
            real += weight*(a*c - h2*b*d)
            imag += weight*(a*d + b*c)
        return real, imag

    levels = [-one, one, s, z]
    v = [k, -one, one, zero]
    u = [one, k, zero, one]
    nv = 1+k*k+mass_v
    nu = 1+k*k+mass_u
    matrix = []
    for i, x in enumerate(levels):
        row = []
        for j, y in enumerate(levels):
            source = nv*u[i]*u[j] - nu*v[i]*v[j]
            if not source:
                row.append((zero, zero))
                continue
            gap = x-y
            kernel_scale, rem = divmod(denominator, 1+h2*gap**2)
            assert not rem
            row.append(scale(kernel_scale*source, (one, -gap)))
        matrix.append(row)

    # matrix acts as denominator*nu*nv*X. The pullback is scaled by r^2*ds.
    d = 1+t
    left = (d+2*h2, r)
    delta_real = 1+h2-h2*s*s
    interior = (d*delta_real+2*h2*s*s, s*(delta_real-2*d))
    pullback = [scale(ds*k, left), scale(-ds, conjugate(left)),
                scale(r*r, interior), (zero, zero)]
    phi = [weighted_dot(row, pullback) for row in matrix]
    shift = r*ds*dz*nu*nv
    shifted = []
    for row, (real, imag) in zip(matrix, phi):
        a, b = weighted_dot(row, phi)
        shifted.append((a+shift*real, b+shift*imag))
    real, imag = weighted_dot([conjugate(y) for y in phi], shifted)
    assert not imag
    reduced, rem = divmod(-real, h2*r**6*ds**3*dz**2)
    assert not rem
    assert reduced.degrees() == (14, 4, 14, 8, 3, 4)

    # k,t range over [0,1] and s,z over [-1,1]. Map each interval to
    # the nonnegative half-line and clear its positive denominator.
    chart = reduced.compose(k, mass_v, t, 2*s-1, mass_u, 2*z-1)
    for axis in (0, 2, 3, 5):
        chart = unit_interval(chart, axis)
    chart *= (1+mass_v)**2*(1+s)**2
    assert len(chart) == 344850
    assert all(coefficient > 0 for _, coefficient in chart.terms())
    return len(chart)


if __name__ == "__main__":
    print(f"{certify()} positive integer coefficients")
