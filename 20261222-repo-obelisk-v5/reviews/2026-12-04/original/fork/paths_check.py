import numpy as np
from fractions import Fraction as F
from scipy import integrate
rng = np.random.default_rng(0)

print("== 1. a cell's square: equal areas, volumes differ by pi d^3/3")
for (x, y) in [(1/3, 2/3), (0.2, 0.9), (4/12, 7/12), (0.0, 1.0)]:
    d = y - x
    # coordinates: depth z in [x,y], radius rho in [x,y]; exterior half rho>=z, interior half rho<=z
    ext_area = integrate.dblquad(lambda rho, z: 1.0, x, y, lambda z: z, lambda z: y)[0]
    int_area = integrate.dblquad(lambda rho, z: 1.0, x, y, lambda z: x, lambda z: z)[0]
    ext_vol = 2*np.pi*integrate.dblquad(lambda rho, z: rho, x, y, lambda z: z, lambda z: y)[0]
    int_vol = 2*np.pi*integrate.dblquad(lambda rho, z: rho, x, y, lambda z: x, lambda z: z)[0]
    print(f" x={x:.4f} y={y:.4f} d={d:.4f} areas {ext_area:.6f} {int_area:.6f} (d^2/2={d*d/2:.6f})"
          f" vol diff {ext_vol-int_vol:.6f} pi d^3/3 {np.pi*d**3/3:.6f} ratio ext/int {ext_vol/int_vol if int_vol>0 else float('inf'):.4f}")

print("== 1b. general slope k: rectangle sides a and a/k, volume difference pi a^3/(3k)")
for k in [0.5, 1.0, 2.0]:
    xd, yr = 0.3, 0.8   # depth of cell, radius of cell; cone radius = k*depth
    a = yr - k*xd
    ext = 2*np.pi*integrate.dblquad(lambda rho, z: rho, xd, yr/k, lambda z: k*z, lambda z: yr)[0]
    inn = 2*np.pi*integrate.dblquad(lambda rho, z: rho, xd, yr/k, lambda z: k*xd, lambda z: k*z)[0]
    print(f" k={k} a={a:.3f} diff {ext-inn:.6f} formula {np.pi*a**3/(3*k):.6f}")

print("== 2. mean side, area, 'little cone' on the two preparations")
def stats(cells, depths):
    ds = [depths[j-1]-depths[i-1] for i, j in cells]
    n = len(ds)
    return sum(ds)/n, sum(d*d for d in ds)/n, sum(d**3 for d in ds)/n
three = [F(1,3), F(2,3), F(1)]
four = [F(4,12), F(5,12), F(6,12), F(7,12)]
for name, depths, I, II in [("3-bin", three, [(1,2),(2,3)], [(1,3),(2,2)]),
                            ("4-bin", four, [(1,3),(2,4)], [(1,4),(2,3)])]:
    print(" ", name, "I  mean d, d^2, d^3:", *stats(I, depths))
    print(" ", name, "II mean d, d^2, d^3:", *stats(II, depths))

print("== 3. entropy cost of the mirror and the rapidity")
# uniform over exterior volume: density prop. to y on 0<x<=y<=1
N = 4_000_000
y = rng.random(N)**(1/3)            # marginal of y prop. to y^2
x = y*rng.random(N)                 # x uniform on (0,y)
print("  E[ln(y/x)] uniform exterior volume:", np.log(y/x).mean(), "(exact 1)")
tau = (y-x)/(y+x)
print("  check ln(y/x) = 2 artanh(d/(x+y)): max err", np.abs(np.log(y/x)-2*np.arctanh(tau)).max())
print("  KL(mirror image of uniform exterior || uniform interior) =", np.log(y/x).mean()-np.log(2), "(exact 1 - ln 2 =", 1-np.log(2), ")")
# uniform over interior volume: density prop. to radius x_r on radius<=depth; as mirror coordinates (X=radius, Y=depth)
Y = rng.random(N)**(1/3); X = Y*np.sqrt(rng.random(N))
print("  E[ln(depth/radius)] uniform interior volume:", np.log(Y/X).mean(), "(exact 1/2)")

print("== 4. the field u = (r cos theta) * depth: harmonic, and flux-free on the cone only at 45 degrees")
import sympy as sp
X_, Y_, Z_ = sp.symbols('X Y Z', real=True)
u = X_*Z_
print("  Laplacian:", sp.simplify(sp.diff(u, X_, 2)+sp.diff(u, Y_, 2)+sp.diff(u, Z_, 2)))
al, z, th = sp.symbols('alpha z theta', positive=True)
# cone r = z tan(alpha); outward normal in (r,z): (cos a, -sin a)
r = z*sp.tan(al)
ur = z*sp.cos(th); uz = r*sp.cos(th)
flux = sp.simplify(ur*sp.cos(al) - uz*sp.sin(al))
print("  normal derivative on cone of half-angle alpha:", sp.simplify(flux), " -> at 45deg:", sp.simplify(flux.subs(al, sp.pi/4)))
for deg in (30, 45, 60):
    print("   ", deg, float(flux.subs({al: sp.rad(deg), z: 1, th: 0})))

print("== 5. turn round the surface: 2 pi sin(alpha); deficit; interior solid angle")
for deg in (30, 45, 60):
    a = np.radians(deg)
    print(f"  {deg}: turn {np.degrees(2*np.pi*np.sin(a)):.4f} deg, deficit {np.degrees(2*np.pi*(1-np.sin(a))):.4f} deg = {2*np.pi*(1-np.sin(a)):.6f} rad, interior solid angle {2*np.pi*(1-np.cos(a)):.6f} sr, surface wave orders m/sin = {1/np.sin(a):.6f} m")
