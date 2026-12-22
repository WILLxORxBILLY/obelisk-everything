# Off-lattice test of the direction split: reflected Brownian motion in the region depth <= radius
# (x = radius, y = depth), reflecting at the surface y = x, with drift across (-v,0), down (0,+v) or both.
import random, math
random.seed(1)
def sim(vx, vy, T=2.0, dt=1e-3, N=4000, D=1.0):
    s_tot = 0.0; nu_tot = 0.0
    sd = math.sqrt(2 * D * dt)
    for _ in range(N):
        x, y = 10.0, 10.0
        for _ in range(int(T / dt)):
            x += vx * dt + sd * random.gauss(0, 1)
            y += vy * dt + sd * random.gauss(0, 1)
            if y > x:  # reflect across the line y = x
                x, y = y, x
        s_tot += ((x + y) - 20.0) / math.sqrt(2)   # displacement along surface, + = toward rim
        nu_tot += (x - y) / math.sqrt(2)          # distance from surface
    return s_tot / N, nu_tot / N
v = 5.0
for name, vx, vy in (('none', 0, 0), ('across', -v, 0), ('down', 0, v), ('both', -v, v)):
    s, nu = sim(vx, vy)
    print(name, 'mean along-surface displacement (+ rim)', round(s, 3), 'expected tangential', round((vx + vy) / math.sqrt(2) * 2.0, 3), 'mean normal dist', round(nu, 3))
