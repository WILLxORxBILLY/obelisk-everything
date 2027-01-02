"""Stdlib numerics for the foundations checks. Adopts nothing."""
import math


def places(n):
    return [(i, j) for i in range(n) for j in range(i + 1)]


def place_index(n):
    return {p: k for k, p in enumerate(places(n))}


def sig(k, n):
    return (k + 0.5) / n


def angular_weights(i, j, n):
    """Normalized dθ/dσ samples on bands j..i. On the cone, a unit mass."""
    if i == j:
        return {i: 1.0}
    a = sig(j, n)
    b = sig(i, n)
    raw = {}
    for k in range(j, i + 1):
        s = sig(k, n)
        raw[k] = (b - a) / ((b - s) ** 2 + (s - a) ** 2)
    tot = sum(raw.values())
    return {k: v / tot for k, v in raw.items()}


def twopoint_weights(i, j, p=0.5):
    if i == j:
        return {i: 1.0}
    out = {i: 0.0, j: 0.0}
    out[i] = out[i] + p
    out[j] = out[j] + (1.0 - p)
    return out


def apply_weights(v, n, weight_fn):
    acc = [0.0] * n
    pls = places(n)
    for x, (i, j) in enumerate(pls):
        if v[x] == 0.0:
            continue
        for k, w in weight_fn(i, j, n).items():
            acc[k] += w * v[x]
    return acc


def kernel_vector(n, i, j, weight_fn):
    """1 on place (i,j), minus the landing profile on the diagonal places."""
    idx = place_index(n)
    v = [0.0] * len(idx)
    v[idx[(i, j)]] = 1.0
    for k, w in weight_fn(i, j, n).items():
        v[idx[(k, k)]] -= w
    return v


def dot(a, b):
    return sum(x * y for x, y in zip(a, b))


def norm(a):
    return math.sqrt(dot(a, a))


def matvec_ST(A, n, weight_fn):
    """Adjoint of the landing: place-vector from a band-vector."""
    pls = places(n)
    out = [0.0] * len(pls)
    for x, (i, j) in enumerate(pls):
        s = 0.0
        wts = weight_fn(i, j, n)
        for k, w in wts.items():
            s += w * A[k]
        out[x] = s
    return out


def power_largest(n, weight_fn, iters=80):
    """Largest eigenvalue of S S^T (n by n) by power iteration on band space."""
    v = [1.0 / math.sqrt(n)] * n
    lam = 0.0
    for _ in range(iters):
        # S^T v is a place vector; S of that is S S^T v
        places_v = matvec_ST(v, n, weight_fn)
        w = apply_weights(places_v, n, weight_fn)
        nw = norm(w)
        if nw == 0.0:
            return 0.0
        v = [x / nw for x in w]
        lam = nw
    return lam


def assert_close(name, got, want, tol, failures):
    if abs(got - want) > tol:
        failures.append(f"{name}: got {got} want {want} tol {tol}")


def simpson(xs, ys):
    n = len(xs) - 1
    if n < 2 or n % 2:
        # trap fallback
        s = 0.0
        for i in range(n):
            s += 0.5 * (ys[i] + ys[i + 1]) * (xs[i + 1] - xs[i])
        return s
    h = (xs[-1] - xs[0]) / n
    # require uniform
    s = ys[0] + ys[-1]
    for i in range(1, n):
        s += ys[i] * (4 if i % 2 else 2)
    return s * h / 3.0
