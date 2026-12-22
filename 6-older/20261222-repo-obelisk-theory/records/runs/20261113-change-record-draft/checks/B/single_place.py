# tracker #213: finding-3 counterexample, exact computation of the Lean definitions
# TheWall.fold: surface place (i,i) kept; place {i,j}, i != j, halved onto (i,j) and (j,i).
# sharedInfo P = sum P log(P / (row*col/grand)), with 0 log 0 = 0 (Real.log 0 = 0).
import math
n = 3
def fold(v):  # v: dict {(i,j) with i<=j: amount}
    P = {(a,b): 0.0 for a in range(n) for b in range(n)}
    for (i,j), m in v.items():
        if i == j: P[(i,i)] += m
        else: P[(i,j)] += m/2; P[(j,i)] += m/2
    return P
def shared(P):
    row = [sum(P[(a,b)] for b in range(n)) for a in range(n)]
    col = [sum(P[(a,b)] for a in range(n)) for b in range(n)]
    g = sum(row)
    return sum(p*math.log(p/(row[a]*col[b]/g)) for (a,b),p in P.items() if p > 0)
def plain_link(v):  # mutual information between the two cells of a place, weighted by amount
    g = sum(v.values()); r = {}; c = {}
    for (i,j),m in v.items(): r[i] = r.get(i,0)+m; c[j] = c.get(j,0)+m
    return sum(m/g*math.log((m/g)/((r[i]/g)*(c[j]/g))) for (i,j),m in v.items() if m > 0)
for m in (1.0, 5.0):
    v = {(0,2): m}   # one place off the surface: cells 0 and 2
    print("amount", m, "hidden", shared(fold(v)), "per unit", shared(fold(v))/m, "log 2", math.log(2), "plain link", plain_link(v))
v = {(1,1): 1.0}
print("one surface place: hidden", shared(fold(v)))
