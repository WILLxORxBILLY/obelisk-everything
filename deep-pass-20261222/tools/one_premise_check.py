"""Corrected Dec 24 after audit: the two conditions below are the writer's own, not the conditions of
gamma-logic line 56; see open-questions/ONE-PREMISE.md.
One-premise check: "an expression continues as itself", read as two conditions on what it shows.
  identity:      a repeated question remains itself -> every reading, once shown, is shown again next step
                 at least once (every run of equal readings has length >= 2);
  continuation:  some change never stops -> both readings keep coming back (on every recurring path).
Model (the overnight Beal model): the record is the last k readings; a deterministic rule g gives the next
reading from the record; the record shifts. Conditions are put only on the recurring paths (cycles), so
neither reachability, nor reversibility, nor minimum memory is assumed. Plain Python 3; prints PASS/FAIL.
Corrected Dec 28 (audit M4a-32, M4a-15): check 7 used a hard-coded word 0011, so it could not test the rule; it now
takes the futures from the rule found in check 2. Check 8 now separates one cycle through all eight states (mutual
reachability) from reaching every state from some start."""
from itertools import product
from fractions import Fraction as Fr

def cycles(k, g):
    states = list(product((0, 1), repeat=k))
    step = lambda s: s[1:] + (g[s],)
    seen, out = set(), []
    for s0 in states:
        path, s = [], s0
        while s not in path:
            path.append(s); s = step(s)
        cyc = path[path.index(s):]
        key = frozenset(cyc)
        if key not in seen:
            seen.add(key); out.append(cyc)
    return out, step

def ok_cycle(cyc):
    word = [s[-1] for s in cyc]                      # the readings shown along the cycle
    n = len(word)
    both = 0 in word and 1 in word
    runs_ok = all(word[i] == word[(i + 1) % n] or word[i] == word[(i - 1) % n] for i in range(n))
    return both and runs_ok

res = {}
for k in (1, 2, 3):
    states = list(product((0, 1), repeat=k))
    good = []
    for vals in product((0, 1), repeat=len(states)):
        g = dict(zip(states, vals))
        cs, step = cycles(k, g)
        if all(ok_cycle(c) for c in cs):
            good.append((g, cs, step))
    res[k] = good
    print('record of %d reading(s): %d of %d rules keep identity and continuation on every recurring path'
          % (k, len(good), 2 ** len(states)))

print(('PASS' if len(res[1]) == 0 else 'FAIL') + ' 1 a record of one reading cannot carry an expression')
g, cs, step = res[2][0] if len(res[2]) == 1 else (None, None, None)
ok2 = len(res[2]) == 1 and all(g[(a, b)] == 1 - a for a, b in g)
print(('PASS' if ok2 else 'FAIL') + ' 2 with two readings exactly one rule survives, next = not(first): (a,b) -> (b, not a)')
single = ok2 and len(cs) == 1 and len(cs[0]) == 4
print(('PASS' if single else 'FAIL') + ' 3 its state map is one cycle through all four pairs (with a record of exactly two readings; see check 8)')
order = [(0, 0)]
for _ in range(4):
    order.append(step(order[-1]))
print(('PASS' if order == [(0, 0), (0, 1), (1, 1), (1, 0), (0, 0)] else 'FAIL') + ' 4 the cycle is 00 -> 01 -> 11 -> 10 -> 00, the quarter turn')
# each condition alone is not enough (k = 2)
def count(cond):
    n = 0
    for vals in product((0, 1), repeat=4):
        g2 = dict(zip(list(product((0, 1), repeat=2)), vals))
        cs2, _ = cycles(2, g2)
        n += all(cond(c) for c in cs2)
    return n
only_cont = count(lambda c: 0 in [s[-1] for s in c] and 1 in [s[-1] for s in c])
def runs(c):
    w = [s[-1] for s in c]; n = len(w)
    return all(w[i] == w[(i + 1) % n] or w[i] == w[(i - 1) % n] for i in range(n))
only_id = count(runs)
print(('PASS' if only_cont > 1 and only_id > 1 else 'FAIL') +
      ' 5 each condition alone leaves more rules (continuation only: %d, identity only: %d)' % (only_cont, only_id))
# three readings: more than one rule survives, so the size of the record matters
words = sorted({''.join(str(s[-1]) for s in c) for g3, cs3, _ in res[3] for c in cs3})
print('  record of 3 readings, recurring words that survive:', words[:12])
# 6. weights. (Corrected Dec 28, audit L1 script note: the earlier version set the law to 1/4 each and then read it
#    back, which could not fail.) Now the stationary laws of the step are solved exactly over all four states:
#    the test passes only if there is exactly one, it is uniform, and under it one reading leaves the next evenly split.
#    "Given two readings the next is forced" holds by construction (the rule is a function of the pair); not a test.
st2 = list(product((0, 1), repeat=2))
idx = {s: i for i, s in enumerate(st2)}
A = [[Fr(0)] * 4 for _ in range(5)]                  # rows: (P^T - I) pi = 0, then sum(pi) = 1
for s in st2:
    A[idx[step(s)]][idx[s]] += 1
    A[idx[s]][idx[s]] -= 1
A[4] = [Fr(1)] * 4
rhs = [Fr(0)] * 4 + [Fr(1)]
M = [row[:] + [r] for row, r in zip(A, rhs)]
piv, r = [], 0
for c in range(4):
    k = next((i for i in range(r, 5) if M[i][c] != 0), None)
    if k is None:
        continue
    M[r], M[k] = M[k], M[r]
    M[r] = [v / M[r][c] for v in M[r]]
    for i in range(5):
        if i != r and M[i][c] != 0:
            M[i] = [a - M[i][c] * b for a, b in zip(M[i], M[r])]
    piv.append(c); r += 1
unique = len(piv) == 4 and all(M[i][4] == 0 for i in range(r, 5))
law = {s: M[piv.index(idx[s])][4] for s in st2} if unique else {}
uniform = unique and all(v == Fr(1, 4) for v in law.values())
p_same = (sum(p for s, p in law.items() if step(s)[-1] == s[-1]) / sum(law.values())) if unique else None
print(('PASS' if uniform and p_same == Fr(1, 2) else 'FAIL') + ' 6 solved exactly: the step has one stationary law, it is uniform, and given one reading the next is the same with chance %s (evenly split); given two it is forced by construction' % p_same)
# 7. state as future-equivalence (F22). (Corrected Dec 28, audit M4a-32: the word was hard-coded as 0011, so the
#    check could not fail and did not test the rule.) Now the rule found in check 2 generates the futures: from each
#    state of its cycle, the next 8 readings. Four different futures mean the state is the pair.
def future(s, n=8):
    out = []
    for _ in range(n):
        s = step(s); out.append(s[-1])
    return tuple(out)
futures = {future(s) for s in cs[0]} if single else set()
w = ''.join(str(s[-1]) for s in cs[0]) if single else ''
print(('PASS' if single and len(futures) == 4 else 'FAIL') + ' 7 the rule of check 2 shows the word %s, repeated; its four states have four different futures (F22 state, which F22 itself calls the minimal machine)' % w)

# 8. (added after audit; corrected Dec 28, audit M4a-15) with three readings, no surviving rule is reversible or has
#    one cycle through all eight states (mutual reachability). Two of the 12 still reach every state from some start,
#    through a path that runs into a shorter cycle. Mutual reachability and reversibility in check 3 come from the
#    record size, not the conditions.
st3 = list(product((0, 1), repeat=3)); rev3 = cyc3 = reach3 = 0
def orbit(s, stp):
    seen = set()
    while s not in seen:
        seen.add(s); s = stp(s)
    return seen
for g3, cs3, step3 in res[3]:
    rev3 += len({step3(s) for s in st3}) == 8
    cyc3 += any(len(c) == 8 for c in cs3)
    reach3 += any(len(orbit(s, step3)) == 8 for s in st3)
print(('PASS' if rev3 == 0 and cyc3 == 0 and reach3 == 2 and len(res[3]) == 12 else 'FAIL') + ' 8 three readings: 12 rules survive, %d reversible, %d with one cycle through all eight states; %d reach every state from some start, through a path into a shorter cycle' % (rev3, cyc3, reach3))
# 9. (added after audit) the 0011 law fails the weight theorem's window test
from fractions import Fraction as Fr2
w4 = [0, 0, 1, 1]
Fw = lambda x: Fr2(sum(all(w4[(i + j) % 4] == x[j] for j in range(len(x))) for i in range(4)), 4)
emitted = set()
for x in product((0, 1), repeat=6):
    if Fw(x):
        emitted.add(tuple(x[2 * i] for i in range(3) if x[2 * i] != x[2 * i + 1]))
zero = sorted(''.join(map(str, e)) for e in emitted if e and Fw(e) == 0)
print(('PASS' if zero else 'FAIL') + ' 9 the 0011 law is not reproduced by the pair reader: at three pairs it emits %s, which it gives weight 0' % zero)
