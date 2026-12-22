"""Exact geometry of a place's cone of emittance on the 45-degree surface. Scratch; readings of Will's sentences are mine.
Meridional half-plane: y = distance from the centre line, z = depth below A. Surface: z = y. Outside: z < y. Inside the cone: z > y.
A place P = (y0, z0) outside, within reach (y0 <= 1). Across cast lands at C = (z0, z0); down cast lands at D = (y0, y0)."""
import math, random

def hit(y0, z0, th):
    """ray from P at angle th from 'straight across (inward)' toward 'straight down'; returns surface radius s where it lands"""
    d = y0 - z0; t = d/(math.sin(th) + math.cos(th)); return y0 - t*math.cos(th)

# 1. lit stretch, landing law, peak factor
y0, z0 = 0.8, 0.3; d = y0 - z0
print("place", (y0, z0), "departure", d)
print(" across cast lands at radius", hit(y0, z0, 0.0), " down cast lands at radius", hit(y0, z0, math.pi/2), " stretch length", math.sqrt(2)*d)
# landing density for emission even in angle: (2/pi) d / ((y0-s)^2 + (s-z0)^2); check by sampling
N = 400000; bins = [0]*10; random.seed(1)
for _ in range(N):
    s = hit(y0, z0, random.random()*math.pi/2); bins[min(9, int((s - z0)/d*10))] += 1
pred = []
for b in range(10):
    lo = z0 + d*b/10; hi = z0 + d*(b+1)/10
    F = lambda s: (2/math.pi)*math.atan((2*(s - z0)/d - 1)) # antiderivative of the density
    pred.append(F(hi) - F(lo))
print(" share landing in each tenth of the stretch (sampled | formula):")
print("  " + " ".join(f"{bins[b]/N:.4f}|{pred[b]:.4f}" for b in range(10)))
print(" density at the nearest point of the surface over density at either end:", 1/((0.5)**2 + (0.5)**2) / 1.0)

# 2. reflection at the surface swaps down and across; image of a place
def reflect(v):  # mirror in the line z = y: swap components
    return (v[1], v[0])
print("reflect straight down (0,1) ->", reflect((0, 1)), " (straight outward)")
print("reflect straight across inward (-1,0) ->", reflect((-1, 0)), " (straight up)")
print("mirror twin of place (0.8, 0.3) is", (0.3, 0.8), "(inside the cone, since depth > distance)")
print("volume per 2pi: outside within reach", 1/3, " inside the cone", 1/6)

# 3. what a uniformly lit outside puts on the surface, per unit of true surface, three landing rules
def quad2(f, a, b, c, dd, n=400):
    # midpoint rule on [a,b]x[c,dd]
    hx = (b-a)/n; hy = (dd-c)/n; tot = 0.0
    for i in range(n):
        x = a + (i+0.5)*hx
        for j in range(n):
            tot += f(x, c + (j+0.5)*hy)
    return tot*hx*hy
E = 1.0
def a_twopoint(s): return E*(1 + s*s)/(4*math.sqrt(2)*s)
def a_angle(s, n=500):
    f = lambda y, z: y*(y - z)/((y - s)**2 + (s - z)**2)
    return (2*E/(math.pi*math.sqrt(2)*s))*quad2(f, s, 1.0, 0.0, s, n)
def a_area(s, n=500):
    f = lambda y, z: y/(y*y - z*z)
    return math.sqrt(2)*E*quad2(f, s, 1.0, 0.0, s, n)
print("\narrival per unit of surface at distance s from the centre line (outside lit evenly, E = 1 per unit count):")
print("   s      all on the two cast points   cone, even in angle   cone, even over the lit patch")
for s in (0.01, 0.02, 0.05, 0.1, 0.2, 0.4, 0.6, 0.8, 0.95):
    print(f"  {s:5.2f}   {a_twopoint(s):12.3f}               {a_angle(s):8.4f}              {a_area(s):8.4f}")
# conservation: integral of a(s) * sqrt2 * s ds over the surface = total emitted = E/3
def total(a, n=200):
    h = 1.0/n; return sum(a((i+0.5)*h)*math.sqrt(2)*(i+0.5)*h*h for i in range(n))
print("total landing on the surface (should be 1/3 = 0.3333): two points", round(total(a_twopoint), 4),
      " even in angle", round(total(lambda s: a_angle(s, 160), 100), 4), " even over patch", round(total(lambda s: a_area(s, 160), 100), 4))
print("limit at A for 'even in angle' (sqrt2/pi):", math.sqrt(2)/math.pi)
