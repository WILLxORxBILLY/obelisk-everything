"""T1, the loop's switch: numerical checks (agent-written; tracker #163).

Python standard library only. Exact rational arithmetic (fractions) where the quantity is
rational, high-precision decimals where a square root enters, and floats with bisection for tanh.
Nothing here is data; every system is declared and synthetic. Run: python3 t1_checks.py
"""
from fractions import Fraction as Fr
from decimal import Decimal as D, getcontext
import math

getcontext().prec = 60
ok = True


def check(name, cond):
    global ok
    print(("PASS " if cond else "FAIL ") + name)
    ok = ok and cond


# ---------- candidate 1: membership on a grid (the Lean proof is the real check) ----------
def h_tanh(y, g):
    return math.tanh(g * y) / y


g = 1.7
ys = [k / 50 for k in range(1, 400)]
check("tanh(γy)/y strictly decreasing on a grid", all(h_tanh(a, g) > h_tanh(b, g) for a, b in zip(ys, ys[1:])))
check("tanh(γy)/y -> γ at 0+", abs(h_tanh(1e-7, g) - g) < 1e-9)

# ---------- candidate 2: one place, exact states ----------
# saturating response: e = (K-1)/lam exactly
for lam, gam in [(Fr(1), Fr(101, 100)), (Fr(3, 2), Fr(7, 10)), (Fr(2), Fr(51, 100))]:
    e = (gam * lam - 1) / lam
    y = lam * e
    check(f"rat: e=(γλ-1)/λ is a state (γ={gam}, λ={lam})", e == gam * y / (1 + y))

# reviewer's response: s + s^2 = ε, λe = s^2; power two
for eps in [D("0.1"), D("0.01"), D("0.001")]:
    s = ((1 + 4 * eps).sqrt() - 1) / 2
    y = s * s
    check(f"root: s+s^2=ε at ε={eps}", abs(s + y - eps) < D("1e-50"))
    check(f"root: (ε-ε²)² ≤ λe ≤ ε² at ε={eps}", (eps - eps ** 2) ** 2 <= y <= eps ** 2)
    print(f"   root: λe/ε² = {y / eps ** 2:.6f}")
# reviewer's number: ε = 0.01, λ = 1 gives 9.8e-5
s = ((1 + 4 * D("0.01")).sqrt() - 1) / 2
check("root: ε=0.01 gives λe ≈ 9.8e-5", abs(s * s - D("0.0000980")) < D("1e-6"))


# tanh: m = tanh(K m), bisection
def tanh_state(K):
    lo, hi = 1e-300, 1.0
    for _ in range(200):
        mid = (lo + hi) / 2
        if math.tanh(K * mid) > mid:
            lo = mid
        else:
            hi = mid
    return (lo + hi) / 2


for K in [1.2, 1.1, 1.01, 1.001]:
    m = tanh_state(K)
    eps = K - 1
    lo_b = 3 * eps / K ** 3
    hi_b = 3 * eps / (K ** 2 * (2 - K))
    check(f"tanh: 3ε/K³ ≤ m² ≤ 3ε/(K²(2-K)) at K={K}", lo_b <= m * m <= hi_b)
    print(f"   tanh K={K}: m={m:.6f}, √(3ε)={math.sqrt(3 * eps):.6f}, m/√(3ε)={m / math.sqrt(3 * eps):.6f}")
check("tanh: K=1.01 gives m ≈ 0.17166 (reviewer)", abs(tanh_state(1.01) - 0.17166) < 1e-4)

# ---------- candidate 3: the bound below the switch, one place, exact ratio ----------
def rat_driven(gam, lam, f):
    """state of e = γ(λe+f)/(1+λe+f): λe² + (ε+f)e − γf = 0, ε = 1 − γλ"""
    eps = 1 - gam * lam
    a, b, c = lam, eps + f, -gam * f
    return (-b + (b * b - 4 * a * c).sqrt()) / (2 * a)


for K, f in [(D("0.9"), D("0.001")), (D("0.9"), D("0.1")), (D("0.999"), D("0.0001")), (D("0.999"), D("0.000001"))]:
    gam, lam = D(1), K  # g(y) = y/(1+y), T = λ = K (the reviewer's choice)
    e = rat_driven(gam, lam, f)
    eps = 1 - gam * lam
    u = gam * f / eps
    r = e / u
    check(f"ratio identity r = ε/(ε+f+λe) at K={K}, f={f}", abs(r - eps / (eps + f + lam * e)) < D("1e-40"))
    check(f"ratio bounds ε²/(ε²+(ε+K)f) ≤ r ≤ ε/(ε+f) at K={K}, f={f}",
          eps ** 2 / (eps ** 2 + (eps + K) * f) <= r <= eps / (eps + f))
    check(f"e ≤ bound at K={K}, f={f}", e <= u)
    print(f"   K={K}, f={f}: e={float(e):.5g}, bound={float(u):.5g}, ratio={float(r):.4f}, f/ε²={float(f / eps ** 2):.3g}")

# ---------- candidate 4: rates under the ADDED law de/dt = −e + g(Te+f) ----------
# one place, f = 0
for K in [Fr(1001, 1000), Fr(11, 10)]:
    eps = K - 1
    rate = 1 - 1 / K  # saturating response, exact
    check(f"rat: lit rate 1−1/K = ε/(1+ε) at K={K}", rate == eps / (1 + eps))
for K in [1.001, 1.01]:
    m = tanh_state(K)
    rate = 1 - K * (1 - m * m)
    eps = K - 1
    print(f"   tanh K={K}: rate={rate:.6g}, rate/ε={rate / eps:.4f}")
    check(f"tanh: rate/ε ≈ 2 at K={K}", abs(rate / eps - 2) < 10 * eps)
for eps in [D("0.001"), D("0.0001")]:
    s = ((1 + 4 * eps).sqrt() - 1) / 2
    K = 1 + eps
    rate = (eps - s / 2) / K  # reviewer's response: rate = −λ y h'(y) = (s/2 + s²)/K
    print(f"   root ε={eps}: rate/ε={float(rate / eps):.5f}")
    check(f"root: rate/ε ≈ 1/2 at ε={eps}", abs(rate / eps - D("0.5")) < 5 * eps + D("0.01"))
# driven at the switch, saturating response, γ = λ = 1: rate ≥ f/(λe+f) > 0
for f in [D("0.01"), D("0.0001")]:
    gam = lam = D(1)
    eps = 1 - gam * lam
    e = (-(eps + f) + ((eps + f) ** 2 + 4 * lam * gam * f).sqrt()) / (2 * lam)
    y = lam * e + f
    rate = 1 - lam * gam / (1 + y) ** 2
    check(f"driven at γλ=1, f={f}: rate={float(rate):.4g} ≥ f/(λe+f)={float(f / y):.4g} > 0", rate >= f / y > 0)


# ---------- many places: a declared symmetric T, 3 places ----------
T = [[0.0, 1.0, 1.0], [1.0, 0.0, 2.0], [1.0, 2.0, 0.0]]
n = 3


def matvec(A, x):
    return [sum(A[i][j] * x[j] for j in range(n)) for i in range(n)]


v = [1.0] * n
for _ in range(2000):
    w_ = matvec(T, v)
    s_ = math.sqrt(sum(t * t for t in w_))
    v = [t / s_ for t in w_]
lam = sum(a * b for a, b in zip(v, matvec(T, v)))
print(f"   3 places: λ={lam:.12f}, v={[round(t, 6) for t in v]}")


def fixed(gfun, gam, f, iters=200000):
    e = [1.0] * n
    for _ in range(iters):
        e = [gfun(gam, yy) for yy in [a + b for a, b in zip(matvec(T, e), f)]]
    return e


rat = lambda gam, y: gam * y / (1 + y)
th = lambda gam, y: math.tanh(gam * y)
for eps in [0.01, 0.001]:
    gam = (1 + eps) / lam
    e = fixed(rat, gam, [0.0] * n)
    alpha_pred = eps * sum(t * t for t in v) / (gam * lam ** 2 * sum(t ** 3 for t in v))
    ratio = [e[i] / (alpha_pred * v[i]) for i in range(n)]
    print(f"   rat, 3 places, ε={eps}: e/(α_pred v) = {[round(t, 5) for t in ratio]}")
    check(f"rat 3 places: e ≈ α v with α = ε(v·v)/(γλ²Σv³) at ε={eps}", all(abs(t - 1) < 5 * eps for t in ratio))
    # sandwich (lit_order_one) with h between γ − c2 y and γ − c1 y; for γy/(1+y): h = γ/(1+y),
    # γ − γ y ≤ h ≤ γ − γ y + γ y², so on (0, δ) take c2 = γ, c1 = γ(1 − δ)
    vmin, vmax = min(v), max(v)
    delta = 0.2
    c2, c1 = gam, gam * (1 - delta)
    s_lo = eps / lam / (c2 * lam * vmax)  # c2 λ² vmax s = γλ − 1
    s_hi = eps / lam / (c1 * lam * vmin)
    check(f"rat 3 places: sandwich s v ≤ e ≤ S v at ε={eps}",
          all(s_lo * v[i] <= e[i] <= s_hi * v[i] for i in range(n)) and lam * s_hi * vmax < delta)
for eps in [0.01, 0.001]:
    gam = (1 + eps) / lam
    e = fixed(th, gam, [0.0] * n)
    alpha_pred = math.sqrt(3 * eps * sum(t * t for t in v) / (gam ** 3 * lam ** 3 * sum(t ** 4 for t in v)))
    ratio = [e[i] / (alpha_pred * v[i]) for i in range(n)]
    print(f"   tanh, 3 places, ε={eps}: e/(α_pred v) = {[round(t, 5) for t in ratio]}")
    check(f"tanh 3 places: e ≈ α v with α² = 3ε(v·v)/(γ³λ³Σv⁴) at ε={eps}", all(abs(t - 1) < 5 * eps for t in ratio))


# Jacobian of the added law at the lit state: J = −I + diag(g'(y)) T; slowest rate
def slowest_rate(gprime, gam, e):
    y = matvec(T, e)
    J = [[(-1.0 if i == j else 0.0) + gprime(gam, y[i]) * T[i][j] for j in range(n)] for i in range(n)]
    # J has real spectrum (similar to symmetric): diag(d)^(1/2) T diag(d)^(1/2) − I
    c = 10.0
    A = [[J[i][j] + (c if i == j else 0.0) for j in range(n)] for i in range(n)]
    x = [1.0] * n
    for _ in range(20000):
        x2 = matvec(A, x)
        s_ = math.sqrt(sum(t * t for t in x2))
        x = [t / s_ for t in x2]
    top = sum(a * b for a, b in zip(x, matvec(A, x))) - c
    return -top


ratp = lambda gam, y: gam / (1 + y) ** 2
thp = lambda gam, y: gam * (1 - math.tanh(gam * y) ** 2)
for eps in [0.01, 0.001]:
    gam = (1 + eps) / lam
    r1 = slowest_rate(ratp, gam, fixed(rat, gam, [0.0] * n))
    r2 = slowest_rate(thp, gam, fixed(th, gam, [0.0] * n))
    print(f"   3 places, ε={eps}: lit rate/ε rat={r1 / eps:.4f}, tanh={r2 / eps:.4f}")
    check(f"3 places: rate multiples 1 (rat) and 2 (tanh) at ε={eps}", abs(r1 / eps - 1) < 5 * eps and abs(r2 / eps - 2) < 10 * eps)
    gam_b = (1 - eps) / lam
    r0 = slowest_rate(ratp, gam_b, [0.0] * n)
    check(f"3 places, below: rate at silence = 1 − γλ at ε={eps}", abs(r0 - eps) < 1e-9)

# bound below the switch, 3 places
gam = 0.8 / lam
f = [0.05, 0.0, 0.2]
e = fixed(rat, gam, f)
# u = (I − γT)^{-1} γ f by iteration
u = [0.0] * n
for _ in range(100000):
    u = [gam * (a + b) for a, b in zip(matvec(T, u), f)]
check("3 places: e ≤ (I − γT)^{-1} γ f entrywise", all(e[i] <= u[i] for i in range(n)))
print(f"   3 places driven: e={[round(t, 5) for t in e]}, bound={[round(t, 5) for t in u]}")

print("ALL PASS" if ok else "SOME FAILED")
