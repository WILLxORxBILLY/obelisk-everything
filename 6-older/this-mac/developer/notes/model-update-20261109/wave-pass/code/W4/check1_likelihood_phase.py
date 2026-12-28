"""W4 check 1. Points versus field.
(a) The log-likelihood of a point pattern depends on the field only through lambda.
(b) If lambda = |psi|^2, the phase of psi is unidentifiable from one snapshot of events,
    but identifiable through an assumed unitary dynamics (phase changes later lambda).
(c) One realization: a Hawkes process and the inhomogeneous Poisson process whose rate is the
    realized conditional intensity give the same likelihood.
Standard library only. Seed fixed."""
import math, cmath, random
random.seed(20261109)
N = 64                      # ring of sites (the compass, discretised)
th = [2*math.pi*k/N for k in range(N)]
def ll_counts(counts, lam):  # Poisson log-likelihood of counts per site, unit exposure
    return sum(c*math.log(l) - l - math.lgamma(c+1) for c, l in zip(counts, lam))
amp = [math.sqrt(5*(1+0.8*math.cos(t))) for t in th]
psiA = [a*cmath.exp(1j*0.0) for a in amp]
psiB = [a*cmath.exp(1j*3*t) for a, t in zip(amp, th)]       # same modulus, winding phase
lamA = [abs(z)**2 for z in psiA]; lamB = [abs(z)**2 for z in psiB]
def pois(l):
    L, k, p = math.exp(-l), 0, 1.0
    while True:
        p *= random.random()
        if p < L: return k
        k += 1
counts = [pois(l) for l in lamA]
print("(a,b) snapshot LL, phase 0      :", round(ll_counts(counts, lamA), 9))
print("(a,b) snapshot LL, winding phase:", round(ll_counts(counts, lamB), 9))
# unitary evolution: discrete Schrodinger on the ring, i dpsi/dt = -(psi_{k+1}+psi_{k-1}-2psi_k)
def evolve(psi, T=1.5, dt=0.001):
    for _ in range(int(T/dt)):   # RK4
        def H(p): return [-1j*(-(p[(k+1)%N]+p[k-1]-2*p[k]))*(N/(2*math.pi))**2/50 for k in range(N)]
        k1 = H(psi); k2 = H([a+dt/2*b for a, b in zip(psi, k1)])
        k3 = H([a+dt/2*b for a, b in zip(psi, k2)]); k4 = H([a+dt*b for a, b in zip(psi, k3)])
        psi = [a+dt/6*(b+2*c+2*d+e) for a, b, c, d, e in zip(psi, k1, k2, k3, k4)]
    return psi
lA1 = [abs(z)**2 for z in evolve(psiA)]; lB1 = [abs(z)**2 for z in evolve(psiB)]
print("(b) total mass conserved A, B   :", round(sum(lamA), 6), round(sum(lA1), 6), round(sum(lB1), 6))
print("(b) max |lambda_A(T)-lambda_B(T)|:", round(max(abs(a-b) for a, b in zip(lA1, lB1)), 4))
counts1 = [pois(l) for l in lA1]
print("(b) LL of later events under A, B:", round(ll_counts(counts1, lA1), 3), round(ll_counts(counts1, lB1), 3))
# (c) Hawkes on [0,T]: lambda*(t) = mu + a*sum b e^{-b(t-ti)}
mu, a, b, T = 0.5, 0.6, 1.2, 200.0
t, ev = 0.0, []
def lam_star(s): return mu + a*b*sum(math.exp(-b*(s-x)) for x in ev if x < s)
while True:                                   # Ogata thinning
    M = lam_star(t) + a*b
    t += random.expovariate(M)
    if t > T: break
    if random.random() <= lam_star(t)/M: ev.append(t)
def comp(f, T, n=40000):  # integral by midpoint on fine grid
    h = T/n; return sum(f((i+.5)*h) for i in range(n))*h
ll_hawkes = sum(math.log(lam_star(x)) for x in ev) - (mu*T + a*sum(1-math.exp(-b*(T-x)) for x in ev))
frozen = list(ev)
def lam_poisson(s): return mu + a*b*sum(math.exp(-b*(s-x)) for x in frozen if x < s)  # a fixed function of time
ll_pois = sum(math.log(lam_poisson(x)) for x in ev) - comp(lam_poisson, T)
print("(c) events:", len(ev), " LL Hawkes:", round(ll_hawkes, 4), " LL Poisson(realized rate):", round(ll_pois, 4))
