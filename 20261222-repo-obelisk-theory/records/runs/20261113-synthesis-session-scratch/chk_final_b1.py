import sys, time
sys.path.insert(0, '/private/tmp/claude-501/-Users-will-Developer-obelisk/6594689d-5c8a-40be-a9cc-7d0156db8cfa/scratchpad')
from chk_final_engine import Model

def half_time(n, theta, h, Rmax=6):
    m = Model(n, Rmax, 3, gamma=4, kappa=36 / n**2, lam=27 / n**2, mu=0.0, theta=theta)
    u, s = m.even_start(50)
    U0 = m.U(u); target = U0 / 2
    t = 0.0; prev = m.Ucore(u)
    while True:
        u2, s2 = m.step(u, s, h)
        c = m.Ucore(u2)
        if c <= target:
            # cubic-ish: linear interpolation within the step (step in t is h/n^2)
            frac = (prev - target) / (prev - c)
            return (t + frac * h) / n**2
        u, s, prev = u2, s2, c; t += h

if __name__ == '__main__':
    n = int(sys.argv[1]); h = float(sys.argv[2])
    t0 = time.time()
    a = half_time(n, 60 / n, h); b = half_time(n, 0.0, h)
    print(n, h, 'pull %.5f nopull %.5f ratio %.4f  (%.0fs)' % (a, b, a / b, time.time() - t0), flush=True)
