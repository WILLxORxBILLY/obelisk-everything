"""Statement S16: places that both trade with their neighbours and answer the surface.  tracker #226.

Agent-written 2026-11-14.  Candidate mathematics about the records' encodings; adopts nothing.

The law:   de(x)/dt = (trade between neighbouring places, rates r)  +  f_x(e(x), reading, t).

S16 (Theorem 13): on a landing whose places form rich components (the records' lattice with three bands or more,
either landing), the reading's rate of change is a function of the reading alone exactly when every answer is a
straight line in the place's own amount, f_x = g_x(reading, t) - tau_x e(x), and the reading is a state for the
trade taken together with a removal tau_x at each place.  So each classification of section 1 with removal says
which trades and which paces go together:

  flat Shadow (Theorem 2):  both ends of every stretch move by one law, and the paces are one number off the
      surface row, that number less the contact number next to it, and that number PLUS THE RATE AT WHICH THE
      STRETCH'S ENDS WOULD MEET on the surface row.  The trade itself may keep the total.
  Two points (Theorem 1b, six bands or more):  the trade of Theorem 1 and one pace for every place.

What is checked, exactly, in rational arithmetic, with answers that are not linear in the reading:
  - for such a law the reading's rate is the same at any two patterns with one reading, and equals the stated
    closed law;
  - with one pace everywhere the Shadow fails; with a second pace at one place Two points fails (n = 6);
  - an answer that curves at one place fails;
  - the space of (trades, paces) that close is the closing space with removal (this is S1b and S4 again);
  - round the axis (corollary (e)): if the trade keeps the total, has non-negative rates and keeps a ring count at
    rest, and Two points at the even split is to be closed with answering allowed, the trade is zero: n = 4, 5, 6
    for two ring counts (proved for n >= 6); for n = 3 it is false; recorded only, not a theorem of this run: for
    the flat Shadow the same holds at n = 5, 6 with those ring counts and fails at n = 4;
  - corollary (d): under the counts of S15 taken as landings, which cells are tied (n = 5);
  - two planted errors.

Run:  python -B check_trade_and_answer.py [nmax]     (default 6)
"""
import random
import sys
from fractions import Fraction as F

from exact import nullspace, matvec, matmul
from lattice import Tally, places, variables, generator, closing_space, medium, flat_shadow, two_points, law_matrix, is_state
from check_exchange import restrict, nonneg_members
from check_answer_only import components, is_single_circuit
from check_sides_apart import counts as board_counts, side as board_side
from probe_two_sides import cells as board_cells

NMAX = int(sys.argv[1]) if len(sys.argv) > 1 else 6
random.seed(20261114)


def rnd(lo=1, hi=9):
    return F(random.randint(lo, hi), random.randint(1, 5))


def shadow_trade(n, P, Q, th):
    """The rates of Theorem 2.  P[0..n-1], Q[1..n], th[0..n-2]."""
    def rate(x, lab):
        i, j = x
        if lab == 'i+':
            return P[i + 1]
        if lab == 'j-':
            return Q[j]
        if lab == 'i-':
            return Q[i + 1] + (th[j] if i == j + 1 else 0)
        return P[j] + (th[j] if i == j + 1 else 0)
    return rate


def shadow_paces(n, P, Q, th, k0, error=None):
    def tau(x):
        i, j = x
        if i == j:
            if error == 'one_pace':
                return k0
            if error == 'wrong_index':
                return k0 + P[j] + (Q[j] if j >= 1 else 0)
            return k0 + P[j] + Q[j + 1]
        if i == j + 1:
            return k0 - th[j]
        return k0
    return tau


def two_points_trade(n, p, q, th):
    """The rates of Theorem 1 at the even split.  p[0..n-2], q[1..n-1], th[0..n-2]."""
    def rate(x, lab):
        i, j = x
        if i == j:
            return 2 * p[i] if lab == 'i+' else 2 * q[j]
        if lab == 'i+':
            return p[i]
        if lab == 'j-':
            return q[j]
        if lab == 'i-':
            return q[i] + (th[j] / 2 if i == j + 1 else 0)
        return p[j] + (th[j] / 2 if i == j + 1 else 0)
    return rate


def reading_rate(n, Lam, Qtrade, tau, answers, e, curve=None):
    """Lam (Q e + f(e)) with f_x = g_x(y) - tau_x e_x (+ curve_x e_x^2), y = Lam e."""
    Pl = places(n)
    y = matvec(Lam, e)
    f = [answers[t](y) - tau(x) * e[t] + ((curve[t] * e[t] ** 2) if curve else 0) for t, x in enumerate(Pl)]
    Qe = matvec(Qtrade, e)
    return matvec(Lam, [a + b for a, b in zip(Qe, f)])


def closes(n, Lam, Qtrade, tau, answers, curve=None, trials=3):
    Pl = places(n)
    ker = nullspace(Lam, len(Pl))
    for _ in range(trials):
        e = [rnd() for _ in Pl]
        base = reading_rate(n, Lam, Qtrade, tau, answers, e, curve)
        for k in ker:
            e2 = [a + b for a, b in zip(e, k)]
            if reading_rate(n, Lam, Qtrade, tau, answers, e2, curve) != base:
                return False
    return True


def make_answers(n):
    """Answers that are not linear in the reading: g_x(y) = a + b y_0 y_{n-1} + c y_1^2."""
    out = []
    for _ in places(n):
        a, b, c = rnd(), rnd(), rnd()
        out.append(lambda y, a=a, b=b, c=c: a + b * y[0] * y[-1] + c * y[1] ** 2)
    return out


def trade_at_rest_rows(n, V, pi):
    """Rows over the unknowns (rates and removal) saying that the trade alone keeps pi at rest."""
    P = places(n)
    cols = []
    for t, v in enumerate(V):
        if v[0] == 'r':
            unit = [F(0)] * len(V)
            unit[t] = F(1)
            cols.append(matvec(generator(n, V, unit), [pi[x] for x in P]))
        else:
            cols.append([F(0)] * len(P))
    return [[cols[c][r] for c in range(len(V))] for r in range(len(P))]


def trade_left_round_the_axis(n, rho, t, reading=two_points):
    """'none' when no non-zero trade with non-negative rates is left, 'some' when one is."""
    P = places(n)
    V, basis = closing_space(n, reading(n), True)               # removal allowed: the paces
    nr = sum(1 for v in V if v[0] == 'r')
    pi = {x: (rho(x[0]) if x[0] > x[1] else t * rho(x[0])) for x in P}
    sub = restrict(basis, trade_at_rest_rows(n, V, pi), len(V))
    rates = [b[:nr] for b in sub if any(b[:nr])]
    return nonneg_members(rates, nr)[0] if rates else 'none'


def main():
    T = Tally("check_trade_and_answer")
    print("S16  trade and answer together")
    for n in range(3, NMAX + 1):
        Pl = places(n)
        answers = make_answers(n)
        # ---- flat Shadow: a trade that keeps the total, with the surface places settling faster ----
        Lam = flat_shadow(n)
        P = [rnd() for _ in range(n)]
        Q = [None] + [rnd() for _ in range(n)]
        k0 = rnd()
        for label, th in (("no contact term", [F(0)] * (n - 1)), ("with contact numbers", [F(random.randint(-2, 2), 7) for _ in range(n - 1)])):
            rate = shadow_trade(n, P, Q, th)
            Qtrade = medium(n, rate)                               # no removal: the trade keeps the total
            keeps_total = all(sum(col) == 0 for col in zip(*Qtrade))
            tau = shadow_paces(n, P, Q, th, k0)
            ok = closes(n, Lam, Qtrade, tau, answers)
            # the closed law: dS/dt = M S + sum_x g_x(S) lambda_x, M the law of the trade with removal tau
            Qrem = medium(n, rate, tau)
            M = law_matrix(Lam, Qrem)
            e = [rnd() for _ in Pl]
            y = matvec(Lam, e)
            pred = [a + sum(answers[t](y) * Lam[k][t] for t in range(len(Pl))) for k, a in enumerate(matvec(M, y))]
            law_ok = reading_rate(n, Lam, Qtrade, tau, answers, e) == pred
            want = [[(P[a] if b == a - 1 else 0) + (Q[a + 1] if b == a + 1 else 0) - ((k0 + P[a] + Q[a + 1]) if b == a else 0)
                     for b in range(n)] for a in range(n)]
            T.check(f"n={n}, flat Shadow, {label}: a trade that keeps the total, with surface places settling faster by the rate their "
                    "ends would meet, closes; the reading obeys the stated law plus what the answers supply",
                    keeps_total and ok and law_ok and M == want)
        th0 = [F(0)] * (n - 1)
        Qtrade = medium(n, shadow_trade(n, P, Q, th0))
        T.check(f"n={n}, flat Shadow: the same trade with one pace at every place does not close",
                not closes(n, Lam, Qtrade, shadow_paces(n, P, Q, th0, k0, 'one_pace'), answers))
        # ---- Two points: the trade of Theorem 1 with one pace ----
        Lam = two_points(n)
        p = [rnd() for _ in range(n - 1)] + [F(0)]
        q = [F(0)] + [rnd() for _ in range(n - 1)]
        th = [F(random.randint(-1, 2), 9) for _ in range(n - 1)]
        Qtrade = medium(n, two_points_trade(n, p, q, th))
        tau0 = rnd()
        T.check(f"n={n}, Two points: the trade of Theorem 1 with one pace for every place closes",
                closes(n, Lam, Qtrade, lambda x: tau0, answers))
        odd = Pl[len(Pl) // 2]
        if n >= 6:
            T.check(f"n={n}, Two points: the same with a second pace at the one place {odd} does not close",
                    not closes(n, Lam, Qtrade, lambda x: tau0 + (1 if x == odd else 0), answers))
        # ---- a curved answer breaks it, whatever the trade ----
        curve = [F(0)] * len(Pl)
        curve[len(Pl) // 2] = F(1, 3)
        T.check(f"n={n}, Two points: an answer that curves at one place does not close",
                not closes(n, Lam, Qtrade, lambda x: tau0, answers, curve))
        Lam = flat_shadow(n)
        Qtrade = medium(n, shadow_trade(n, P, Q, th0))
        T.check(f"n={n}, flat Shadow: an answer that curves at one place does not close",
                not closes(n, Lam, Qtrade, shadow_paces(n, P, Q, th0, k0), answers, curve))
    # ---- round the axis: with answering allowed, no trade is left (corollary (e)) ----
    ring_counts = (("the records' ring count, rho=2i+1, t=1/2", lambda i: F(2 * i + 1), F(1, 2)),
                   ("rho=(i+1)^2, t=1/3", lambda i: F((i + 1) ** 2), F(1, 3)))
    for n in range(4, NMAX + 1):
        for name, rho, t in ring_counts:
            T.check(f"n={n}, round the axis, {name}: with answering allowed, the only trade with non-negative rates that keeps the "
                    "total, keeps the count at rest and leaves Two points closed is no trade" + (" (computed; the proof needs n >= 6)" if n < 6 else ""),
                    trade_left_round_the_axis(n, rho, t) == 'none')
    T.check("n=3, round the axis: the same statement is false (a trade is left, with unequal paces)",
            trade_left_round_the_axis(3, lambda i: F(2 * i + 1), F(1, 2)) == 'some')
    # the flat Shadow round the axis: recorded, computed only (no theorem in this run)
    for n in range(5, NMAX + 1):
        for name, rho, t in ring_counts:
            T.check(f"n={n}, round the axis, flat Shadow, {name}: no trade is left either (recorded; computed, not proved)",
                    trade_left_round_the_axis(n, rho, t, flat_shadow) == 'none')
    T.check("n=4, round the axis, flat Shadow: a trade is left (recorded)",
            trade_left_round_the_axis(4, lambda i: F(2 * i + 1), F(1, 2), flat_shadow) == 'some')
    # ---- two halves that answer (corollary (d)): which cells are tied, for the counts of S15 ----
    n = 5
    C = board_cells(n)
    for name, want in (('D', "one tied group holding every cell: one pace for both halves"),
                       ('E', "each half its own tied group, surface cells tied to nothing: a pace for each half"),
                       ('F', "the outside with the surface row one tied group, the inside another: a pace for each")):
        Lam, _ = board_counts(n)[name]
        comps, _ = components(Lam, len(C))
        groups = sorted(''.join(sorted({board_side(C[t]) for t in c})) for c in comps if len(c) > 1)
        rich = all(not is_single_circuit(Lam, c) for c in comps if len(c) > 1)
        expect = {'D': ['IOS'], 'E': ['I', 'O'], 'F': ['I', 'OS']}[name]
        T.check(f"n={n}, count {name} as a landing: {want}", groups == expect and rich)
    # planted errors
    n = 4
    answers = make_answers(n)
    Lam = flat_shadow(n)
    P = [rnd() for _ in range(n)]
    Q = [None] + [rnd() for _ in range(n)]
    k0 = rnd()
    th0 = [F(0)] * (n - 1)
    Qtrade = medium(n, shadow_trade(n, P, Q, th0))
    T.planted("flat Shadow with the surface pace k0 + P_j + Q_j (wrong index)",
              closes(n, Lam, Qtrade, shadow_paces(n, P, Q, th0, k0, 'wrong_index'), answers))
    T.planted("the claim 'with trade present the paces may be anything'",
              closes(n, Lam, Qtrade, lambda x: k0 + x[0], answers))
    return 0 if T.summary() else 1


if __name__ == '__main__':
    sys.exit(main())
