"""Checks of the language-blueprint session (T02), Dec 21 morning (my own script; reads nothing from the collection).
Sources: 5-conversations/20261222-codex-recovery-additions/new-in-3.26GB-version.zip!14-sprint30j/
Blueprint-S07-native-rate-reconstruction.md, !14-sprint30j/Blueprint-S13-archive-boundary.md and
!13-sprint30i/T02-language-memory-reconstruction.md (manual
transcriptions of the S07 screen recording; cited by line)."""
import itertools, math
from fractions import Fraction as Fr
ok_all = True
def report(name, ok):
    global ok_all; ok_all &= ok; print(f"{name}: {ok}")
# S07 lines 73 and 88 to 97: one round trip has 9 ordered combinations, 3 restore the start and each of the other
# three assignments occurs twice; from any assignment the same. So one round trip is M = (I + 2J)/9 on 4 states.
M = [[Fr(3, 9) if i == j else Fr(2, 9) for j in range(4)] for i in range(4)]
def mul(A, B): return [[sum(A[i][k] * B[k][j] for k in range(4)) for j in range(4)] for i in range(4)]
P = [[Fr(int(i == j)) for j in range(4)] for i in range(4)]
law = True
for r in range(31):
    law &= P[0][0] == (1 + Fr(3, 9**r)) / 4
    P = mul(P, M)
tab = {0: "1", 1: "0.33333333", 2: "0.25925926", 3: "0.25102881", 4: "0.25011431"}
dec = all((f"{float((1 + Fr(3, 9**r)) / 4):.8f}".rstrip('0').rstrip('.') if r else "1") == v for r, v in tab.items())
report("S07 lines 88 to 97: the 9-combination round trip gives return probability (1 + 3/9^r)/4 exactly for r = 0 to 30, and the table", law and dec)
report("S07 line 73: multiplicities 3 at the start and 2 elsewhere, so only the start is odd; 4 possible outcomes", [3, 2, 2, 2] == [9 * M[0][j] for j in range(4)] and sum([3, 2, 2, 2]) == 9)
report("S07 lines 79 and 80: M_parity(n) = n(n+1)/2 gives 1, 3, 6, 10, 15, 21, 28 and 5,050; four letters, 10 bits, 1,024 records",
       [n * (n + 1) // 2 for n in (1, 2, 3, 4, 5, 6, 7, 100)] == [1, 3, 6, 10, 15, 21, 28, 5050] and 2**10 == 1024)
prof = {1: (41, 6), 2: (317, 9), 3: (753, 10), 4: (1211, 11), 5: (1471, 11), 6: (1577, 11), 7: (1595, 11), 8: (1597, 11)}
report("S07 lines 59 to 68: minimum bits = ceil(log2(profiles)) on every row; 1,597 outcome sets need 11 bits and 129,357 joint states 17",
       all(math.ceil(math.log2(p)) == b for p, b in prof.values()) and math.ceil(math.log2(1597)) == 11 and math.ceil(math.log2(129357)) == 17)
report("S07 lines 149 to 167: 81 = 3^4 organizations, 4 x 2 x 3 = 24 hidden positions, 81 * 2^24 = 1,358,954,496 = 2^23 * 162, 3,888 = 162 * 24 checks",
       81 == 3**4 and 4 * 2 * 3 == 24 and 81 * 2**24 == 1358954496 == 2**23 * 162 and 162 * 24 == 3888)
report("S07 lines 152 to 160: the six classes of visible relationships sum to 648; T02 line 59: 402 - 81 + 1 = 322 independent loops",
       402 + 180 + 36 + 6 + 18 + 6 == 648 and 402 - 81 + 1 == 322)
# S07 lines 221 to 227: removing one 8-bit value leaves every 7-position projection complete
full = set(range(256))
def proj(S, keep): return {tuple(v >> i & 1 for i in keep) for v in S}
seven = all(proj(full - {x}, keep) == proj(full, keep) for x in (0b01010101, 0b10101010) for keep in itertools.combinations(range(8), 7))
report("S07 lines 221 to 227: with one 8-bit pattern excluded, every 7-position observation still sees all 128 patterns; only all 8 tell the routes apart",
       seven and proj(full - {0b01010101}, range(8)) != proj(full, range(8)))
# S07 lines 9 to 16 and T02 lines 24 to 29: the Force decision from the two existence questions
force = {(1, 0): "Is", (0, 1): "Isn't", (1, 1): "Both", (0, 0): "Neither"}
def F(cases, C, Q):
    Pp = any(C(x) and Q(x) for x in cases); Nn = any(C(x) and not Q(x) for x in cases)
    return force[(int(Pp), int(Nn))]
xs = range(8)
report("S07 lines 9 to 16: P = some case satisfies C and Q, N = some case satisfies C and not Q; the four pairs give Is, Isn't, Both, Neither",
       F(xs, lambda x: x < 4, lambda x: x < 6) == "Is" and F(xs, lambda x: x < 4, lambda x: x > 5) == "Isn't" and
       F(xs, lambda x: x < 4, lambda x: x % 2 == 0) == "Both" and F(xs, lambda x: x > 9, lambda x: True) == "Neither")
# Blueprint S13 G01166: the direction criterion and the four-port counts
def turn(G, i, j, n):
    return [[(G[a][b] ^ G[i][b]) if (a == j and b != j) else (G[a][b] ^ G[a][i]) if (b == j and a != j) else G[a][b]
             for b in range(n)] for a in range(n)]
def graphs(n):
    E = [(a, b) for a in range(n) for b in range(a + 1, n)]
    for m in range(2**len(E)):
        G = [[0] * n for _ in range(n)]
        for t, (a, b) in enumerate(E):
            if m >> t & 1: G[a][b] = G[b][a] = 1
        yield G
crit = True; det = True
for n in range(2, 6):
    for G in graphs(n):
        for i in range(n):
            for j in range(n):
                if i == j or not G[i][j]: continue
                crit &= (turn(G, i, j, n) == turn(G, j, i, n)) == all(G[i][k] == 0 and G[j][k] == 0 for k in range(n) if k not in (i, j))
        nxt = [turn(G, i, j, n) for i in range(n) for j in range(n) if i != j and G[i][j]]
        same = all(x == nxt[0] for x in nxt) if nxt else True
        maxdeg = max(sum(r) for r in G)
        det &= (not nxt) or (same == (maxdeg <= 1) and (maxdeg > 1 or all(x == G for x in nxt)))
four = list(graphs(4))
counts = (sum(1 for G in four if any(map(any, G))), sum(sum(map(sum, G)) // 2 for G in four))
report("Blueprint S13 G01166: on every graph with 2 to 5 ports, the two directions of a positive contact agree exactly when neither end has another positive neighbour", crit)
report("G01166: every admitted turn gives the same next graph exactly when every port has at most one positive neighbour, and then the graph is unchanged", det)
report("G01166: four ports have 63 nonempty graphs and 192 positive unordered contacts in all", counts == (63, 192))
print("PASS" if ok_all else "FAIL")
