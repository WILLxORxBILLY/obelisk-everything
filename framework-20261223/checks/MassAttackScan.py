#!/usr/bin/env python3
"""Step 280 (Maldacena session, Jan 2, 2027). An outside attack on step 374 ("A mass is a count of things that go"), at Billy's
"Attack step 374". Uses step 374's own bodies, news and law (checks/MassScan.py and what it imports); adds nothing to them.
A. Every pull in step 374's table is (2 (P1.P2)^2 - M1^2 M2^2) / (N1 N2): the two sums of each body, as one vector (P, N).
B. So M^2 = N^2 - P^2 alone is not what the law sees: bodies with the same M^2 pull differently, by how they go.
C. And what a body pulls a thing at rest with is N + P^2/N, not one count N, unless the body is at rest.
D. Why only the two sums (checks/BoundBody.lean): a balanced body that repeats itself has the news F times F over N per beat, F its two
   sums on one slice. Checked here on step 374's seven bodies; a crowd that does not repeat (two things at full speed going apart) is
   not so, and pulls as 4 where a bound pair pulls as 2.
E. The converse of law_asks_it ("each can be got from the other"): the law has five directions with no answer, four moves of points and
   one more. Balanced news of things and of links in space never meets the fifth; a balanced pull on other links can.
Prints OK lines; exits 1 on any failure. Deterministic with one thread (numpy)."""
import os, sys, itertools
os.environ.setdefault("OPENBLAS_NUM_THREADS", "1"); os.environ.setdefault("OMP_NUM_THREADS", "1")
import numpy as np
from fractions import Fraction as Fr
fails = 0
def check(c, msg):
    global fails
    if not c: fails += 1; print("FAIL", msg)
HERE = os.path.dirname(os.path.abspath(__file__)); sys.dont_write_bytecode = True; sys.path.insert(0, HERE)
src = open(os.path.join(HERE, "MassScan.py")).read().split("if __name__=='__main__':")[0]
ms = {"__name__": "mass374", "__file__": os.path.join(HERE, "MassScan.py")}; exec(src, ms)
B = ms["bodies"](); table, H, V, split, wave, balanced = ms["table"], ms["H"], ms["V"], ms["split"], ms["wave"], ms["balanced"]
S = np.diag([1, 1, 1, -1]); names = list(B)
def sums(body, period):                        # N and P per beat, as exact fractions
    T = table(body); pt = int(period[3])
    return Fr(int(T[3, 3]), pt), [Fr(int(T[3, a]), pt) for a in range(3)]
def einstein(b1, p1, b2, p2):                  # step 374's comparison form, exactly
    T1 = [[Fr(int(x), int(p1[3])) for x in row] for row in table(b1)]; T2 = [[Fr(int(x), int(p2[3])) for x in row] for row in table(b2)]
    s = [1, 1, 1, -1]
    tt = sum(s[i] * T1[i][j] * s[j] * T2[j][i] for i in range(4) for j in range(4))
    return 2 * tt - sum(s[i] * T1[i][i] for i in range(4)) * sum(s[j] * T2[j][j] for j in range(4))
def closed(n1, p1, n2, p2):
    dot = n1 * n2 - sum(a * b for a, b in zip(p1, p2)); m1 = n1 * n1 - sum(a * a for a in p1); m2 = n2 * n2 - sum(a * a for a in p2)
    return (2 * dot * dot - m1 * m2) / (n1 * n2), m1, m2, dot
# ---------------- A ----------------
rows = []
for m, n in itertools.combinations_with_replacement(names, 2):
    (b1, q1), (b2, q2) = B[m], B[n]; N1, P1 = sums(b1, q1); N2, P2 = sums(b2, q2)
    f, m1, m2, dot = closed(N1, P1, N2, P2); e = einstein(b1, q1, b2, q2)
    check(f == e, f"closed form for {m} | {n}"); rows.append((m, n, f, m1, m2, dot, N1, N2))
print(f"OK A: all {len(rows)} pulls of step 374's table are exactly (2 (P1.P2)^2 - M1^2 M2^2) / (N1 N2), with P1.P2 = N1 N2 - P1 P2 in space"
      " and M^2 = N^2 - P^2: each body enters by its two sums as one vector (P, N)")
# ---------------- B ----------------
byM = {}
for m, n, f, m1, m2, dot, N1, N2 in rows: byM.setdefault((m1, m2), set()).add(f)
spread = {k: sorted(v) for k, v in byM.items() if len(v) > 1}
light = sorted(f for m, n, f, *_ in rows if m.startswith("full") and n.startswith("full"))
check(set(light) == {0, 2, 8}, "things at full speed: pulls 0, 2, 8")
mp = {n: f for m, n, f, *_ in rows if m == "a pair that goes on by 1 in 2 beats" and n.startswith("full")}
check(mp["full speed along x"] == 1 and mp["full speed along -x"] == 9, "the going pair and a thing at full speed: 1 or 9")
print(f"OK B: M^2 does not fix the pull. Of the {len(byM)} values of (M1^2, M2^2) met, {len(spread)} come with more than one pull"
      f" (things at full speed, M = 0: pulls {', '.join(str(int(x)) for x in sorted(set(light)))} as they go alike, across or against; the going pair with a thing at full"
      f" speed: {mp['full speed along x']} along, {mp['full speed along -x']} against). Only for bodies that go alike is P1.P2 = M1 M2, and"
      " then the pull is M1^2 M2^2 / (N1 N2), step 374's '3 x 3 over N x N'")
# ---------------- C ----------------
rest = {n: f for m, n, f, *_ in rows if m == "a thing at rest"}
ok = True
for n in names:
    N, P = sums(*B[n]); ok &= rest[n] == N + sum(a * a for a in P) / N
check(ok, "pull on a thing at rest = N + P^2 / N")
print("OK C: what a body pulls a thing at rest with is N + P^2/N: N for a body at rest (1, 2, 4), 5/2 for the going pair (N = 2, P = 1),"
      " 2 for a thing at full speed. So 'what it pulls with is one count' holds for bodies at rest only, and 'all bodies fall alike' from"
      " it is shown for slow bodies only")
# ---------------- D ----------------
def round_news_check(body, period):
    """Sum of pull b b over one round = F times p, F = sum of pull b over the links that cross into the next round (BoundBody.round_news)"""
    p = np.array(period); T = sum(q * np.outer(b, b) for x, b, q in body)
    F = np.zeros(4)
    for x, b, q in body:
        e = np.add(x, b); c = int(np.floor(e[3] / p[3])); F += c * q * np.array(b)
    return np.array_equal(T, np.outer(F, p)), F, T
okD = True
for n in names:
    b, p = B[n]; same, F, T = round_news_check(b, p)
    okD &= same and balanced(b, p)
    N = F[3]; okD &= np.allclose(T / p[3] * N, np.outer(F, F))                  # BoundBody.bound_news
check(okD, "bound bodies: round news F p and news per beat F F / N")
apart = [((0, 0, 0, 0), (1, 0, 0, 1), 1), ((0, 0, 0, 0), (-1, 0, 0, 1), 1)]   # two things at full speed going apart, one beat
Ta = sum(q * np.outer(b, b) for x, b, q in apart); Tr = np.diag([0, 0, 0, 1])
pull_apart = 2 * np.trace(Ta @ S @ Tr @ S) - np.trace(Ta @ S) * np.trace(Tr @ S)
check(pull_apart == 4 and rest["a pair to and fro along x"] == 2, "free pair pulls 4, bound pair 2")
print("OK D: each of step 374's seven bodies is balanced and repeats itself, and its news over one round is F times p, with F its two sums"
      " on one slice (BoundBody.round_news); so its news per beat is F F / N (bound_news), and the pull is a function of the two sums alone"
      " (pull_of_sums). A crowd that does not repeat is not so: two things at full speed going apart (N = 2, P = 0) pull a thing at rest"
      f" with {int(pull_apart)}, the bound pair to and fro with 2. So the two sums are all the law sees of a bound body, and more than that"
      " of an unbound crowd")
# ---------------- E ----------------
def vec(b, k):
    t = np.zeros(15, complex)
    for i, y, q in split((0, 0, 0, 0), b): t[i] += q * np.exp(-1j * (np.array(y) @ k))
    return t
et = (0, 0, 0, 1); things = [et] + [tuple(int(v) for v in np.add(np.array(s) * np.eye(4, dtype=int)[a], et)) for a in range(3) for s in (1, -1)]
space = [b for b in V if b[3] == 0]
rng = np.random.default_rng(280); dims = set(); worst_phys = 0; worst_any = 1
for _ in range(6):
    k = rng.normal(size=4); k *= 0.3 / np.linalg.norm(k); h = H(k)
    u, s, w = np.linalg.svd(h); null = w.conj().T[:, s < 1e-9 * s[0]]; dims.add(null.shape[1])
    G = np.array([[np.array(b) @ S @ np.eye(4)[m] * (np.exp(1j * (np.array(b) @ k)) - 1) for b in V] for m in range(4)]).T
    check(np.allclose(h @ G, 0), "the four moves of points are directions with no answer")
    Q, _ = np.linalg.qr(G); rest_ = null - Q @ (Q.conj().T @ null); n5 = np.linalg.svd(rest_)[0][:, 0]
    for links, tag in ((things + space, "phys"), (list(V), "any")):
        Pm = np.array([vec(b, k) for b in links]).T; _, sc, vc = np.linalg.svd(G.T @ Pm); bal = Pm @ vc.conj().T[:, (sc > 1e-9).sum():]
        ov = max(abs(n5 @ bal[:, j]) / np.linalg.norm(bal[:, j]) for j in range(bal.shape[1]))
        if tag == "phys": worst_phys = max(worst_phys, ov)
        else: worst_any = min(worst_any, ov)
check(dims == {5}, "five directions with no answer"); check(worst_phys < 1e-10, "balanced news of things and space links meets no fifth direction")
check(worst_any > 0.1, "some balanced pull on other links does")
print(f"OK E: at 6 random wave numbers the law has {dims.pop()} directions with no answer: the four moves of points and one more."
      f" Balanced news made of things and of links in space never meets the fifth (largest overlap {worst_phys:.0e}), so for it an answer"
      f" exists; a balanced pull on other links can meet it (overlap at least {worst_any:.2f}), and then there is none. So 'each can be got"
      " from the other' needs step 374's premise that things pull only on their own links, with links in space between")
print("ALL OK" if fails == 0 else f"{fails} FAILURES"); sys.exit(1 if fails else 0)
