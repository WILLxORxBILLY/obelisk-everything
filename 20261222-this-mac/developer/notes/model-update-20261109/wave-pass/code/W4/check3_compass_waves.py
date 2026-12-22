"""W4 check 3. Waves on the compass (a ring) versus common shocks.
(a) f(x - v t) > 0 is of product form a(x) b(t) iff f is exponential: mixed second difference of log.
(b) On the ring, a separable intensity keeps the phase of its first Fourier mode fixed; a circulating
    wave advances it at the wave's angular speed (winding number = turns).
(c) Field estimated from events: sample a Cox process from each truth, smooth with a von Mises x Gaussian
    kernel, read the phase; estimate the angular speed by least squares on the unwrapped phase.
(d) Sustained turning: linear Hawkes on a 4-site loop with loop gain g decays (g<1) or explodes (g>1);
    an excitable ring (Greenberg-Hastings) carries one pulse round indefinitely at constant amplitude.
(e) Start-point test: the wave's order of quadrant peaks is the loop order from wherever it starts;
    a fixed calendar of separate shocks gives the same absolute order whatever starts it.
Standard library only. Seed fixed."""
import math, cmath, random
random.seed(20261109)
# (a)
def mixed(logf, v=0.7, h=0.05, pts=((0.3, 0.2), (1.1, -0.4), (-0.8, 1.3))):
    out = []
    for x, t in pts:
        g = lambda xx, tt: logf(xx - v*tt)
        out.append((g(x+h, t+h) - g(x+h, t-h) - g(x-h, t+h) + g(x-h, t-h))/(4*h*h))
    return max(abs(o) for o in out)
print("(a) exponential front   max|d2 log/dxdt| = %.2e" % mixed(lambda u: 0.9*u + 2))
print("(a) sech^2 pulse        max|d2 log/dxdt| = %.2e" % mixed(lambda u: math.log(1/math.cosh(u)**2)))
print("(a) logistic front      max|d2 log/dxdt| = %.2e" % mixed(lambda u: -math.log(1+math.exp(u))))
# (b),(c) ring intensities; loop order outer 0 -> input 270 -> inner 180 -> output 90: theta decreasing
kappa, A, T = 2.0, 6.0, 40.0
omega_true = -2*math.pi/20.0          # one turn per 20 time units, in the loop's direction
def wave(th, t): return A*math.exp(kappa*math.cos(th - omega_true*t))
def common(th, t): return A*math.exp(kappa*math.cos(th - 0.0))*(0.5+0.5*math.sin(2*math.pi*t/20)**2)
def sample(lam, lmax):
    ev, t = [], 0.0
    while True:
        t += random.expovariate(lmax*2*math.pi)
        if t > T: return ev
        th = random.uniform(0, 2*math.pi)
        if random.random() < lam(th, t)/lmax: ev.append((th, t))
def phase_series(ev, tb=1.5, kv=2.0, grid=None):
    grid = grid or [0.5*i for i in range(int(T/0.5)+1)]
    out = []
    for t0 in grid:
        z = sum(cmath.exp(1j*th)*math.exp(-(t-t0)**2/(2*tb*tb)) for th, t in ev)
        out.append((t0, cmath.phase(z) if abs(z) > 1e-9 else 0.0))
    return out
def unwrap(ps):
    out, off, prev = [], 0.0, None
    for t, p in ps:
        if prev is not None:
            d = p - prev
            if d > math.pi: off -= 2*math.pi
            elif d < -math.pi: off += 2*math.pi
        out.append((t, p+off)); prev = p
    return out
def slope(pts):
    n = len(pts); mx = sum(t for t, _ in pts)/n; my = sum(p for _, p in pts)/n
    return sum((t-mx)*(p-my) for t, p in pts)/sum((t-mx)**2 for t, _ in pts)
lmax = A*math.exp(kappa)
for name, lam in (("circulating wave", wave), ("common shock    ", common)):
    ev = sample(lam, lmax)
    u = unwrap(phase_series(ev))
    turns = (u[-1][1]-u[0][1])/(2*math.pi)
    print("(b,c) %s events=%4d  estimated omega=%+.4f (true %+.4f)  winding=%+.2f turns"
          % (name, len(ev), slope(u), omega_true if lam is wave else 0.0, turns))
# (d) linear Hawkes on 4-site loop: mean activity after k generations = g^k, exactly
for g in (0.8, 1.0, 1.2):
    m = [1.0, 0, 0, 0]
    for _ in range(40): m = [g*m[(i+1) % 4] for i in range(4)]  # passes activation one site round the loop
    print("(d) linear Hawkes loop gain %.1f: mass after 40 hops (10 turns) = %.3e" % (g, sum(m)))
# Greenberg-Hastings ring: states 0 rest, 1 excited, 2..r refractory; one-sided seed gives one direction
Nr, r = 40, 5
s = [0]*Nr; s[0] = 1; s[1] = 2; s[2] = 3   # excited cell with refractory tail behind it on one side
pos = []
for step in range(200):
    pos.append([i for i in range(Nr) if s[i] == 1])
    s = [1 if (s[i] == 0 and (s[i-1] == 1 or s[(i+1) % Nr] == 1)) else (0 if s[i] in (0, r) else s[i]+1) for i in range(Nr)]
print("(d) excitable ring: excited cells at steps 0,40,80,120,160,199:", [pos[k] for k in (0, 40, 80, 120, 160, 199)])
print("(d) excitable ring: number excited at every step is always 1:", all(len(p) == 1 for p in pos))
# (e) start-point invariance
loop = ["outer", "input", "inner", "output"]
def wave_order(start): i = loop.index(start); return [loop[(i+k) % 4] for k in range(4)]
calendar = ["input", "output", "outer", "inner"]      # an arbitrary fixed schedule of separate shocks
def calendar_order(start): return calendar
for st in loop:
    print("(e) start %-6s  wave: %-32s calendar: %s" % (st, "->".join(wave_order(st)), "->".join(calendar_order(st))))
