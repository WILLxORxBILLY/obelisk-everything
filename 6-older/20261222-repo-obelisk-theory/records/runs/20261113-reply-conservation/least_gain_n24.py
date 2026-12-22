# tracker #211 (workstream R). Floats only. Narrow bisection for n = 24 (store per unit of surface,
# shared-out reply, p = 1/2, kappa = lambda = 1) in the bracket [2.80, 2.82] found by lit_shape.py
# (dark from the top at 2.80, lit at 2.82). Same method as least_gain.py. Agent-written (alpha-trion).
from least_gain import state
lo, hi, und = 2.80, 2.82, 0
assert state(24, 0.5, hi, 1.0, 1.0, 'surface')[0] == 'lit'
assert state(24, 0.5, lo, 1.0, 1.0, 'surface')[0] == 'dark'
for _ in range(12):
    m = (lo + hi) / 2
    st, it = state(24, 0.5, m, 1.0, 1.0, 'surface', maxit=100000)
    if st == 'undecided': und += 1
    if st == 'lit': hi = m
    else: lo = m
    print(f"gamma {m:.6f}: {st} after {it} steps", flush=True)
print(f"n=24 least gain in ({lo:.6f}, {hi:.6f}] (undecided steps {und})")
