"""tracker #85: the direction check's verdict rule (#58 BLUR-STUDY A.1) tested on declared score tables.

Desk only: no reader call, no text. A "score table" here is a list of windows, each classed per coordinate
as fall (-1), still (0) or rise (+1), with its writer and side. These are synthetic tables written to probe
the rule; they are not a simulation of any reader and say nothing about real essays.

The rule (A.1, thresholds unchanged):
  moved   = either coordinate falls or rises; M = number of moved windows
  with    = moved and neither coordinate rises; C = count
  against = moved and either coordinate rises;  V = M - C
  NO COUNT  if M < 8
  AGAINST   if V/M >= 0.5 and a one-sided binomial test of V against 0.10 gives p <= 0.01
  WITH      if C/M >= 0.75 and a one-sided binomial test of C against 0.5 gives p <= 0.05
  UNDECIDED otherwise
A.1 does not say whether the AGAINST binomial counts V out of M (moved windows) or out of W (all windows).
Its ceiling is stated per window ("about 5% per window ... the rule's share of windows against it"), so
this draft freezes n = W; the n = M reading is run beside it to show why (table T2).

Added for #85 (reported beside the verdict, never changing it): the per-coordinate bits
  inward bit:   among windows moved on departure, falls beat rises, one-sided binomial p <= 0.05
  downward bit: the same on height
and per-side verdicts where a side has M >= 8.

Run: python3 -I records/runs/20261028-first-real-check/signtest85.py
"""
import math
import random

W_DIRECTION = 61       # distinct windows of the direction set under reading A (runs85-output.txt)
SIDES = {'defender': 43, 'opponent': 18}


def binom_sf(k, n, p):
    """P(X >= k), X ~ Binomial(n, p)."""
    if k <= 0:
        return 1.0
    return sum(math.comb(n, i) * p ** i * (1 - p) ** (n - i) for i in range(k, n + 1))


def verdict(table, against_n='W'):
    W = len(table)
    moved = [w for w in table if w['h'] != 0 or w['d'] != 0]
    M = len(moved)
    C = sum(1 for w in moved if w['h'] <= 0 and w['d'] <= 0)
    V = M - C
    if M < 8:
        return 'NO COUNT', M, C, V
    n = W if against_n == 'W' else M
    if V / M >= 0.5 and binom_sf(V, n, 0.10) <= 0.01:
        return 'AGAINST', M, C, V
    if C / M >= 0.75 and binom_sf(C, M, 0.5) <= 0.05:
        return 'WITH', M, C, V
    return 'UNDECIDED', M, C, V


def bit(table, coord):
    mv = [w[coord] for w in table if w[coord] != 0]
    falls = sum(1 for x in mv if x < 0)
    return (len(mv) > 0 and binom_sf(falls, len(mv), 0.5) <= 0.05), falls, len(mv) - falls


def mk(n, h, d, side='defender', writer='X'):
    return [{'h': h, 'd': d, 'side': side, 'writer': writer} for _ in range(n)]


def report(name, table, expect):
    vW = verdict(table, 'W')
    vM = verdict(table, 'M')
    ib, df, dr = bit(table, 'd')
    db, hf, hr = bit(table, 'h')
    ok = 'ok' if vW[0] == expect else 'UNEXPECTED'
    print(f'{name}: W={len(table)} M={vW[1]} C={vW[2]} V={vW[3]} -> {vW[0]} (n=W)  [{vM[0]} if n=M]  '
          f'inward bit {"pass" if ib else "fail"} ({df}/{dr})  downward bit {"pass" if db else "fail"} ({hf}/{hr})'
          f'  expected {expect}: {ok}')
    return vW[0] == expect


def mc(name, gen, reps=20000, seed=85085):
    rng = random.Random(seed)
    tally = {'W': {}, 'M': {}}
    for _ in range(reps):
        t = gen(rng)
        for nn in ('W', 'M'):
            v = verdict(t, nn)[0]
            tally[nn][v] = tally[nn].get(v, 0) + 1
    f = lambda d: ', '.join(f'{k} {100 * v / reps:.1f}%' for k, v in sorted(d.items()))
    print(f'{name}\n   n=W (frozen): {f(tally["W"])}\n   n=M:          {f(tally["M"])}')


def still_rule(p_cross):
    """The rule holds and every stand has landed (all windows truly still); jitter crosses t on each
    coordinate with probability p_cross each way, independently."""
    def g(rng):
        t = []
        for _ in range(W_DIRECTION):
            def c():
                u = rng.random()
                return -1 if u < p_cross else (1 if u < 2 * p_cross else 0)
            t.append({'h': c(), 'd': c(), 'side': 'x', 'writer': 'x'})
        return t
    return g


def mixed_rule(frac_moving, p_cross):
    """The rule holds; a fraction of windows truly moves (falls on height, and on departure half the time),
    the rest are still; jitter crossings as above (a true fall is never read as a rise here)."""
    def g(rng):
        t = []
        for _ in range(W_DIRECTION):
            if rng.random() < frac_moving:
                h = -1
                d = -1 if rng.random() < 0.5 else (1 if rng.random() < p_cross else 0)
            else:
                h = -1 if rng.random() < p_cross else (1 if rng.random() < p_cross else 0)
                d = -1 if rng.random() < p_cross else (1 if rng.random() < p_cross else 0)
            t.append({'h': h, 'd': d, 'side': 'x', 'writer': 'x'})
        return t
    return g


def random_signs(p_move):
    """The rule false: each coordinate moves with probability p_move, sign random."""
    def g(rng):
        t = []
        for _ in range(W_DIRECTION):
            c = lambda: (rng.choice((-1, 1)) if rng.random() < p_move else 0)
            t.append({'h': c(), 'd': c(), 'side': 'x', 'writer': 'x'})
        return t
    return g


def arc(p_down, p_dmove):
    """Rhetorical arc (not the rule): height falls from principle to detail in a share p_down of windows,
    otherwise rises; departure moves with probability p_dmove with random sign."""
    def g(rng):
        t = []
        for _ in range(W_DIRECTION):
            h = -1 if rng.random() < p_down else 1
            d = rng.choice((-1, 1)) if rng.random() < p_dmove else 0
            t.append({'h': h, 'd': d, 'side': 'x', 'writer': 'x'})
        return t
    return g


def main():
    print('tracker #85 | signtest85.py | declared score tables; no reader, no text')
    print('A. Fixed adversarial tables (61 windows unless stated)')
    allok = True
    allok &= report('T1 all still', mk(61, 0, 0), 'NO COUNT')
    allok &= report('T1b seven perfect windows, rest still', mk(7, -1, -1) + mk(54, 0, 0), 'NO COUNT')
    # T2: the rule holds, landed stands, 3 spurious falls and 3 spurious rises: must not be AGAINST
    allok &= report('T2 rule holds, mostly still, 4 spurious rises / 4 spurious falls',
                    mk(4, 1, 0) + mk(4, -1, 0) + mk(53, 0, 0), 'UNDECIDED')
    allok &= report('T3 random signs, all moved on both coordinates (16 of each sign pair, approx.)',
                    mk(15, -1, -1) + mk(15, -1, 1) + mk(15, 1, -1) + mk(16, 1, 1), 'AGAINST')
    allok &= report('T4 every window falls on height, departure never moves (bidirectional adversary)',
                    mk(61, -1, 0), 'WITH')
    allok &= report('T5 departure falls every time, height rises every time', mk(61, 1, -1), 'AGAINST')
    allok &= report('T6 eight moved, six with: C/M = 0.75 but p = 0.145', mk(6, -1, -1) + mk(2, 1, 0) + mk(53, 0, 0),
                    'UNDECIDED')
    allok &= report('T7 eight moved, seven with', mk(7, -1, -1) + mk(1, 1, 0) + mk(53, 0, 0), 'WITH')
    # T8: defenders all with, opponents all against: pooled verdict hides a stratum
    t8 = mk(43, -1, -1, 'defender') + mk(18, 1, 1, 'opponent')
    allok &= report('T8 defenders (43) all with, opponents (18) all against: pooled', t8, 'WITH')
    for s in ('defender', 'opponent'):
        report(f'   T8 stratum {s}', [w for w in t8 if w['side'] == s],
               'WITH' if s == 'defender' else 'AGAINST')
    print('   -> T4: the frozen verdict says WITH although nothing moved inward; the inward bit fails, so the')
    print('      report must say "with our rule on height only". T8: a pooled WITH can hide an AGAINST stratum;')
    print('      per-side verdicts are printed beside it and a stratum AGAINST is reported as such.')
    print('B. Monte Carlo over declared generators (20,000 tables each, seed 85085, 61 windows)')
    mc('B1 rule holds, all landed, exact se (crossing 2.5% each way per coordinate)', still_rule(0.025))
    mc('B2 rule holds, all landed, se underestimated (crossing 5% each way)', still_rule(0.05))
    mc('B3 rule holds, all landed, se badly underestimated (crossing 10% each way)', still_rule(0.10))
    mc('B4 rule holds, 30% of windows truly moving, exact se', mixed_rule(0.30, 0.025))
    mc('B5 rule holds, 10% truly moving, se underestimated', mixed_rule(0.10, 0.05))
    mc('B6 rule false, random signs, each coordinate moves 60%', random_signs(0.6))
    mc('B7 rule false, random signs, each coordinate moves 20%', random_signs(0.2))
    mc('B8 rhetorical arc: height falls 80% (rises otherwise), departure moves 30% at random', arc(0.8, 0.3))
    mc('B9 rhetorical arc: height falls 95%, departure moves 10% at random', arc(0.95, 0.1))
    print('all fixed tables as expected' if allok else 'SOME FIXED TABLE UNEXPECTED')


if __name__ == '__main__':
    main()
