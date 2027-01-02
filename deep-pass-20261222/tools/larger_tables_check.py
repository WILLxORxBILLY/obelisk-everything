"""Beyond 6 items: random starting otherness tables with 7 to 9 items (ranks up to 8), same method as
whole_fibre_check.py (whose functions are reused). Claim tested: whenever the reached family hangs together and has more
than 3 meanings, the shares end at equal weight. Random tables, fixed seed; fewer exact rounds (the newest-items map
then runs from there). Own code, Python 3, numpy."""
import random, sys
src = open(__file__.replace('larger_tables_check.py', 'whole_fibre_check.py')).read().split('nmax =')[0]
exec(src)
random.seed(20261226)
rows = []
for t in range(int(sys.argv[1]) if len(sys.argv) > 1 else 60):
    n = random.choice((7, 8, 9)); pr = random.choice((0.3, 0.5, 0.7))
    es = [(a, b) for a in range(n) for b in range(a + 1, n) if random.random() < pr]
    if not es: continue
    r = limit(n, es, exact_rounds=6, iters=800)
    u = abs(r['traj'][-1] - 1.0 / len(r['F'])).max() < 1e-8
    rows.append((n, len(r['F']), r['conn'], None if r['rho'] is None else round(float(r['rho']), 4), u))
tab = {}
for n, N, c, rho, u in rows:
    k = (c, N, rho); tab.setdefault(k, [0, 0]); tab[k][0] += 1; tab[k][1] += u
print('random tables, 7 to 9 items: %d' % len(rows))
print('hangs together | meanings reached | contraction ratio | tables | ending at equal weight')
for k in sorted(tab, key=lambda k: (not k[0], k[1])): print('  %-5s %4d  %-7s %4d %4d' % (k + tuple(tab[k])))
bad = [r for r in rows if r[2] and r[1] > 3 and not r[4]]
print(('PASS' if not bad else 'FAIL') + ' every random table whose reach hangs together with more than 3 meanings ends at equal weight' + ('' if not bad else ' (counterexamples: %s)' % bad[:3]))
