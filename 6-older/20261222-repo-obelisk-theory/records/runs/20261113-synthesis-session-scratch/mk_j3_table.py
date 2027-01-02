"""Regenerate every Join 3 number used in the write-up into one evidence file. Scratch, candidate only."""
import long3, math
from concurrent.futures import ThreadPoolExecutor
cases = []
def add(tag, n, ca, cd, E0, sch, gc=-1.0, tend=1e6): cases.append((tag, n, ca, cd, E0, sch, gc, tend))
for n in (6, 12, 24):
    add("no pull", n, 0, 0, 50, 0)
    for sch, nm in ((0, "as written"), (1, "fitted")):
        add(f"speed 24 balanced 1:1 {nm}", n, 6, 6, 50, sch)
        add(f"speed 24 tilt 2:1 {nm}", n, 6, 3, 50, sch)
        add(f"speed 24 across only {nm}", n, 6, 0, 50, sch)
        add(f"speed 6 balanced 1:1 {nm}", n, 1.5, 1.5, 50, sch)
        add(f"speed 6 across only {nm}", n, 1.5, 0, 50, sch)
    add("speed 24 tilt 4:3 fitted", n, 6, 4.5, 50, 1)
    add("speed 24 tilt 4:1 fitted", n, 6, 1.5, 50, 1)
    add("speed 24 down-tilt 1:2 fitted", n, 3, 6, 50, 1)
    add("speed 24 down only fitted", n, 0, 6, 50, 1)
    add("speed 240 across only as written", n, 60, 0, 50, 0)
    add("speed 240 across only fitted", n, 60, 0, 50, 1)
for E0 in (0.5, 5, 50, 500, 5000):
    add(f"start scan across only fitted speed 24, start {E0:g}", 12, 6, 0, E0, 1)
    add(f"start scan tilt 2:1 fitted speed 24, start {E0:g}", 12, 6, 3, E0, 1)
for E0 in (5, 500):
    add(f"speed 240 across only as written, start {E0:g}", 6, 60, 0, E0, 0)
for c in (3, 12):
    for n in (12, 24): add(f"speed {4*c:g} across only fitted", n, c, 0, 50, 1)
def job(c):
    tag, n, ca, cd, E0, sch, gc, tend = c
    rows, cross = long3.run(n, ca, cd, E0, sch, tend, 4.0, gc)
    last = rows[-1]; r5 = min(rows, key=lambda r: abs(math.log(r['t']/5.0)))
    U0 = E0*(1.0/3.0 - 1.0/(12.0*n*n))
    return (f"{tag:55s} n={n:2d} start={E0:g} U0={U0:.4g} | t90={cross['t0.9']:.5g} t50={cross['t0.5']:.5g} t10={cross['t0.1']:.5g} | "
            f"S*t={last['S']*last['t']:.4f} at t={last['t']:.3g} (S={last['S']:.4g}) | at t={r5['t']:.3g}: S={r5['S']:.4f} share near A={r5['PA']:.4f} Mc={r5['Mc']:.4f}")
with ThreadPoolExecutor(max_workers=8) as ex:
    with open("j3_table.txt", "w") as f:
        for line in ex.map(job, cases):
            f.write(line + "\n"); f.flush()
# always-on check against the closed formula
with open("j3_table.txt", "a") as f:
    for (n, c, tend) in ((12, 1.5, 1e6), (24, 1.5, 1e6)):
        Q = int(math.ceil(math.log(1 + 0.08*n*3.0e5)/math.log(1.08)))
        rows, cross = long3.run(n, c, 0.0, 50.0, 1, tend, 4.0, 4.0, Q=Q, perdec=2, t0out=1.0)
        G = 4*c; VB = (2*math.exp(G) - G*G - 2*G - 2)/G**3
        f.write(f"always-on across only fitted G={G:g} n={n}: S*t={rows[-1]['S']*rows[-1]['t']:.4f} at t={rows[-1]['t']:.3g}; closed formula V_B/2={VB/2:.4f}\n")
print("done")
