# Independent check of Lead.no_minus_is_one_lead (framework session). Words with xy = -yx and squares SQ (+1: x^2 = y^2 = 1; -1: the chain's bare pair, steps 28, 100).
# element = (sign, mask) with mask bits x=1, y=2; product sign from moving y past x.
import sys
SQ = int(sys.argv[1]) if len(sys.argv) > 1 else 1
def mul(a, b):
    s = a[0] * b[0]
    if (a[1] & 2) and (b[1] & 1): s = -s      # y (in a) before x (in b): y x = - x y
    for bit in (1, 2):
        if (a[1] & bit) and (b[1] & bit): s *= SQ   # a generator met twice gives its square
    return (s, a[1] ^ b[1])
X, Y = 'x', 'y'
kind = {X: 1, Y: 2}; lit = {X: (1, 1), Y: (1, 2)}
def K(t): return kind[t] if t in kind else K(t[0]) ^ K(t[1])
def L(t): return lit[t] if t in lit else mul(L(t[0]), L(t[1]))
lead = {(1, 3), (3, 2), (1, 2)} if SQ == 1 else {(1, 2), (2, 3), (3, 1)}   # SQ = -1: a round, x before y, y before x + y, x + y before x
seen = set(); res = {}
def there(S): return {X, Y} | set(S)
def go(S):
    if S in seen: return
    seen.add(S)
    if S:
        th = there(S)
        nominus = all(L(a) == L(b) for a in th for b in th if K(a) == K(b))
        by = all((K(u), K(v)) in lead for (u, v) in S); ag = all((K(v), K(u)) in lead for (u, v) in S)
        res[S] = (nominus, by or ag)
    if len(S) == 5: return
    th = there(S)
    for u in th:
        for v in th:
            if K(u) != K(v) and (u, v) not in S: go(S | {(u, v)})
go(frozenset())
n = len(res); nm = sum(1 for v in res.values() if v[0]); agree = all(a == b for a, b in res.values())
print('squares', SQ, '| lawful sets of 1 to 5 acts:', n, '| without a minus:', nm, '| no minus exactly when one lead:', agree)
