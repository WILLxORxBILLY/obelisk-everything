"""Share of a wave that bounces off a smooth boundary, as a function of contrast and sharpness. Standard result (smooth step);
checked here by integrating the wave equation directly. Scratch.
psi'' + k(x)^2 psi = 0,  k^2(x) = k1^2 + (k2^2 - k1^2)/(1 + exp(-alpha x));  outside wavenumber k1, inside k2."""
import cmath, math
def R_formula(k1, k2, alpha):
    if alpha == float('inf'): return ((k1-k2)/(k1+k2))**2
    a = math.pi*(k1-k2)/alpha; b = math.pi*(k1+k2)/alpha
    if b > 300: return math.exp(2*(abs(a) - b))
    return (math.sinh(a)/math.sinh(b))**2
def R_numeric(k1, k2, alpha, L=None, n=40000):
    L = L or max(40.0/alpha, 10.0)
    k2f = lambda x: k1*k1 + (k2*k2 - k1*k1)/(1.0 + math.exp(-alpha*x)) if -alpha*x < 700 else k1*k1
    # start far inside with a pure transmitted wave exp(i k2 x), integrate back to far outside (RK4 on psi, psi')
    x = L; h = -2.0*L/n
    psi = cmath.exp(1j*k2*x); dpsi = 1j*k2*psi
    def f(x, p, q): return q, -k2f(x)*p
    for _ in range(n):
        a1, b1 = f(x, psi, dpsi)
        a2, b2 = f(x + h/2, psi + h/2*a1, dpsi + h/2*b1)
        a3, b3 = f(x + h/2, psi + h/2*a2, dpsi + h/2*b2)
        a4, b4 = f(x + h, psi + h*a3, dpsi + h*b3)
        psi += h/6*(a1 + 2*a2 + 2*a3 + a4); dpsi += h/6*(b1 + 2*b2 + 2*b3 + b4); x += h
    # outside: psi = A e^{i k1 x} + B e^{-i k1 x}
    A = 0.5*(psi + dpsi/(1j*k1))*cmath.exp(-1j*k1*x); B = 0.5*(psi - dpsi/(1j*k1))*cmath.exp(1j*k1*x)
    T = (k2/k1)/abs(A)**2
    return abs(B/A)**2, T
print("check of the closed formula against direct integration (k1 = 1 outside, k2 inside):")
for k2 in (2.0, 3.0, 0.5):
    for alpha in (50.0, 8.0, 3.0, 1.5):
        rn, tn = R_numeric(1.0, k2, alpha)
        print(f"  inside/outside = {k2:g}, alpha = {alpha:5.1f}: bounced {rn:.6f} (integration) {R_formula(1.0, k2, alpha):.6f} (formula); bounced + entered = {rn + tn:.6f}")
print("\nshare bounced, by contrast (inside wave number / outside) and edge width (the distance over which the change goes from 10% to 90%,")
print("in outside wavelengths):")
k1 = 2*math.pi   # outside wavelength = 1
widths = (0.0, 0.05, 0.1, 0.25, 0.5, 1.0)
print("   contrast   " + "  ".join(f"width {w:4.2f}" for w in widths))
for c in (1.5, 2.0, 3.0, 5.0, 10.0):
    row = []
    for w in widths:
        alpha = float('inf') if w == 0 else math.log(81.0)/w
        row.append(R_formula(k1, c*k1, alpha))
    print(f"   {c:5.1f}     " + "  ".join(f"{100*r:9.4f}%" for r in row))
