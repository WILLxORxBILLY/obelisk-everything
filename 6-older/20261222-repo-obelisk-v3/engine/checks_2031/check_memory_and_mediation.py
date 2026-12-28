"""Finite memory/mediation examples; exact algebra and a converged scalar ODE check."""

from fractions import Fraction as F
import math


def rank(matrix):
    a = [list(map(F, row)) for row in matrix]
    pivot_row = 0
    for col in range(len(a[0])):
        pivot = next((i for i in range(pivot_row, len(a)) if a[i][col]), None)
        if pivot is None:
            continue
        a[pivot_row], a[pivot] = a[pivot], a[pivot_row]
        scale = a[pivot_row][col]
        a[pivot_row] = [x / scale for x in a[pivot_row]]
        for i in range(len(a)):
            if i != pivot_row:
                scale = a[i][col]
                a[i] = [x-scale*y for x, y in zip(a[i], a[pivot_row])]
        pivot_row += 1
        if pivot_row == len(a):
            break
    return pivot_row


def multiply(a, b):
    return [[sum(x*y for x, y in zip(row, col)) for col in zip(*b)] for row in a]


def identity(n):
    return [[F(i == j) for j in range(n)] for i in range(n)]


def scalar_flow(initial, drive, duration, step):
    # k0=2, alpha=1, clamped product q1*q2=drive; unit hidden mobility.
    def velocity(z):
        return z-z**3 + drive/math.cosh(z)**2

    steps = round(duration/step)
    dt = duration/steps
    z = initial
    for _ in range(steps):
        a = velocity(z)
        b = velocity(z+dt*a/2)
        c = velocity(z+dt*b/2)
        d = velocity(z+dt*c)
        z += dt*(a+2*b+2*c+d)/6
    return z


def main():
    # Symmetric contraction reflection blocks, including endpoints requiring no hidden partner.
    pairs = [(F(1), F(0)), (F(-1), F(0)), (F(0), F(1)),
             (F(3, 5), F(4, 5)), (F(-3, 5), F(4, 5)),
             (F(5, 13), F(12, 13))]
    for k, s in pairs:
        r = [[k, s], [s, -k]]
        assert multiply(r, r) == identity(2)
        for x in (F(-3), F(0), F(2, 7)):
            written = multiply(r, [[x], [F(0)]])
            assert written[0][0] == k*x
            reference = [[k*x], [F(0)]]
            contrast = multiply(r, written)[0][0] - multiply(r, reference)[0][0]
            assert contrast == (1-k*k)*x
    defects = [1-k*k for k, _ in pairs]
    for tolerance in (F(0), F(1, 4), F(16, 25), F(1)):
        retained = [d for d in defects if d > tolerance]
        discarded = [d for d in defects if d <= tolerance]
        assert max(discarded, default=0) <= tolerance
        assert all(d > tolerance for d in retained)

    # A nonsymmetric expressed block also has the claimed linear involutive completion.
    q = [[F(0), F(2)], [F(0), F(0)]]
    q2 = multiply(q, q)
    d = [[F(i == j)-q2[i][j] for j in range(2)] for i in range(2)]
    r = [q[i]+identity(2)[i] for i in range(2)] + [d[i]+[-x for x in q[i]] for i in range(2)]
    assert rank(d) == 2 and multiply(r, r) == identity(4)

    # Same integrated memory and covariance, arbitrarily many distinguishable decay modes.
    curves = []
    for m in range(1, 5):
        rates = [F(1, i+2) for i in range(m)]  # exp(-lambda_i * delta)
        weights = [F(1, m)] * m
        assert sum(weights) == 1
        covariance = F(1)/(F(2)-sum(weights))
        assert covariance == 1
        increments = [sum(w*(1-r)*r**j for w, r in zip(weights, rates)) for j in range(12)]
        curves.append(increments[0])
        for p in range(1, 6):
            hankel = [[increments[j+k] for k in range(p)] for j in range(p)]
            assert rank(hankel) == min(p, m)
    assert len(set(curves)) == 4

    # Sufficient scalar write threshold, followed by the same signed cross-response read.
    eta = 1/math.cosh(1)**2 - 2/(3*math.sqrt(3))
    assert eta > 0 and 30 > 1/eta
    for j in range(1001):
        z = -1+j/1000
        assert z-z**3+1/math.cosh(z)**2 >= eta-1e-14
    results = []
    for step in (0.01, 0.005):
        forward = scalar_flow(-1, 1, 30, step)
        reverse = scalar_flow(1, -1, 30, step)
        assert forward > 0 > reverse
        positive = scalar_flow(forward, 0, 10, step)
        negative = scalar_flow(reverse, 0, 10, step)
        assert abs(positive-1) < 1e-7 and abs(negative+1) < 1e-7
        assert math.tanh(positive) > 0 > math.tanh(negative)
        results.append((forward, reverse, positive, negative))
    assert max(abs(a-b) for a, b in zip(*results)) < 1e-7
    print('PASS: exact reflection echoes and nonsymmetric completion; '
          '20 exact Hankel ranks with identical static covariance; '
          'write threshold and forward/reverse basin retention at two step sizes.')


if __name__ == '__main__':
    main()
