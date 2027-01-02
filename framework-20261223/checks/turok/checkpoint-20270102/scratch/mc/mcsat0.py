"""Search for an XOR-AND circuit with k AND gates for a Boolean function of N inputs (truth table tt), with pysat.
Same encoding as find_circuits.py (Maldacena), plus: clause order and variable ids shuffled by SEED (to run diverse copies),
a choice of solver, a wall-clock limit, and symmetry breaking that is sound: the two inputs of each AND gate are ordered
(A's selector word <= B's, compared as bits), and each gate i >= 1 uses gate i-1 in some input or in the output (otherwise
gates could be reordered; we only require that the last gate is used by the output, which every minimal circuit can satisfy).
Usage: mcsat.py NAME N TT K SEED SOLVER SECONDS OUT.json.  Prints SAT (with the circuit checked by evaluation), UNSAT, or UNKNOWN."""
import sys, json, random, time, threading
from pysat.formula import IDPool
from pysat.solvers import Solver
name, N, tt, k, seed, sname, secs, out = sys.argv[1], int(sys.argv[2]), int(sys.argv[3]), int(sys.argv[4]), int(sys.argv[5]), sys.argv[6], float(sys.argv[7]), sys.argv[8]
FIXL = 0
FIXG = [tuple(int(t) for t in p.split(':')) for p in sys.argv[9].split(',')] if len(sys.argv) > 9 and sys.argv[9] else []   # fixed first gates: gate i = (form a) AND (form b), a sound restriction
rng = random.Random(seed); R = 1 << N; pool = IDPool(); cl = []
# shuffle variable creation order by pre-allocating selector ids in random order
sel = [('c', ('A', i)) for i in range(k)] + [('c', ('B', i)) for i in range(k)] + [('c', ('O',))]
for i in range(k):
    for nm in ('A', 'B'):
        sel += [('s', (nm, i), 'x', j) for j in range(N)] + [('s', (nm, i), 'g', g) for g in range(i)]
sel += [('s', ('O',), 'x', j) for j in range(N)] + [('s', ('O',), 'g', g) for g in range(k)]
rng.shuffle(sel)
for s in sel: pool.id(s)
v = lambda *a: pool.id(a)
def xor_chain(terms, outl):
    lits = [t for t in terms]; rng.shuffle(lits)
    cur = lits[0]
    for l in lits[1:]:
        n = pool.id(('x', len(cl), cur, l))
        cl.extend([[-n, cur, l], [-n, -cur, -l], [n, -cur, l], [n, cur, -l]]); cur = n
    cl.extend([[-outl, cur], [outl, -cur]])
def lin(nm, i, r):
    terms = [v('c', nm)]
    for j in range(N):
        if (r >> j) & 1: terms.append(v('s', nm, 'x', j))
    for g in range(i):
        p = pool.id(('p', nm, g, r)); s = v('s', nm, 'g', g); gv = v('g', g, r)
        cl.extend([[-p, s], [-p, gv], [p, -s, -gv]]); terms.append(p)
    return terms
for r in range(R):
    for i in range(k):
        a = pool.id(('a', i, r)); b = pool.id(('b', i, r)); gv = v('g', i, r)
        xor_chain(lin(('A', i), i, r), a); xor_chain(lin(('B', i), i, r), b)
        cl.extend([[-gv, a], [-gv, b], [gv, -a, -b]])
    o = pool.id(('o', r)); xor_chain(lin(('O',), k, r), o)
    cl.append([o] if (tt >> r) & 1 else [-o])
# symmetry breaking: the output uses the last gate (a minimal circuit uses every gate; renumber so the last is used by O)
cl.append([v('s', ('O',), 'g', k - 1)])
# each gate's two inputs are not the same selector word: A != B is implied by minimality; order A <= B lexicographically
for i in range(len(FIXG), k - (1 if FIXL else 0)):
    wa = [v('c', ('A', i))] + [v('s', ('A', i), 'x', j) for j in range(N)] + [v('s', ('A', i), 'g', g) for g in range(i)]
    wb = [v('c', ('B', i))] + [v('s', ('B', i), 'x', j) for j in range(N)] + [v('s', ('B', i), 'g', g) for g in range(i)]
    # lex a <= b: eq_t = a_t == b_t for all earlier positions; at first difference a=0,b=1
    prev = None
    for t, (x, y) in enumerate(zip(wa, wb)):
        # if all earlier equal then not (x=1, y=0)
        if prev is None: cl.append([-x, y])
        else: cl.append([-prev, -x, y])
        e = pool.id(('eq', i, t)); cl.extend([[-e, -x, y], [-e, x, -y], [e, x, y], [e, -x, -y]])
        if prev is None: prev = e
        else:
            n = pool.id(('pe', i, t)); cl.extend([[-n, prev], [-n, e], [n, -prev, -e]]); prev = n
for i, (fa, fb) in enumerate(FIXG):
    for nm, fm in (('A', fa), ('B', fb)):
        cl.append([-v('c', (nm, i))])
        for j in range(N): cl.append([v('s', (nm, i), 'x', j)] if fm >> j & 1 else [-v('s', (nm, i), 'x', j)])
        for g in range(i): cl.append([-v('s', (nm, i), 'g', g)])
if FIXL:
    i = k - 1
    cl.append([-v('c', ('A', i))])
    for j in range(N): cl.append([v('s', ('A', i), 'x', j)] if FIXL >> j & 1 else [-v('s', ('A', i), 'x', j)])
    for g in range(i): cl.append([-v('s', ('A', i), 'g', g)])
    # drop the lex order for this gate (A is fixed now); the lex clauses stay sound only if B may be below A, so remove them:
# sound: a gate (A + c1)(B + c2) = AB + c2 A + c1 B + c1 c2 differs from AB by affine terms, which later gates and the output
# absorb (they take affine combinations), so every gate input may have constant 0
for i in range(k):
    cl.append([-v('c', ('A', i))]); cl.append([-v('c', ('B', i))])
rng.shuffle(cl)
t0 = time.time(); res = None
with Solver(name=sname, bootstrap_with=cl) as s:
    timer = threading.Timer(secs, s.interrupt); timer.start()
    res = s.solve_limited(expect_interrupt=True); timer.cancel()
    m = set(l for l in s.get_model() if l > 0) if res else None
dt = time.time() - t0
if res is None: print(name, k, 'UNKNOWN', round(dt), sname, seed); sys.exit(0)
if res is False: print(name, k, 'UNSAT', round(dt), sname, seed); json.dump({'name': name, 'k': k, 'result': 'UNSAT', 'solver': sname, 'seed': seed, 'secs': dt}, open(out, 'w')); sys.exit(0)
get = lambda nm, i: (int(v('c', nm) in m), [j for j in range(N) if v('s', nm, 'x', j) in m], [g for g in range(i) if v('s', nm, 'g', g) in m])
circ = [(get(('A', i), i), get(('B', i), i)) for i in range(k)]; O = get(('O',), k)
for r in range(R):
    gv = []
    ev = lambda L: (L[0] + sum((r >> j) & 1 for j in L[1]) + sum(gv[g] for g in L[2])) & 1
    for A, B in circ: gv.append(ev(A) & ev(B))
    assert ev(O) == (tt >> r) & 1
json.dump({'name': name, 'N': N, 'tt': str(tt), 'k': k, 'circuit': circ, 'out': O, 'solver': sname, 'seed': seed, 'secs': dt}, open(out, 'w'))
print(name, k, 'SAT', round(dt), sname, seed, 'checked on all', R, 'inputs')
