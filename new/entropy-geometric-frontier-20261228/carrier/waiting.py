"""Exact controls for Waiting.md. Rounded atlas slopes reuse report 19."""
from fractions import Fraction as F
from math import log, log2, prod
from pathlib import Path
import json

if not __debug__:
    raise RuntimeError("assertions required")
root = Path(__file__).resolve().parent
p, r, d = F(3, 620), F(1, 2), F(1, 64)
u = 1 - p


def cauchy(h, v, x):
    # Direct rational inverse via interpolation on the weighted matrix.
    J = range(h + 1)
    b = [[p * u**(i+j) / (1+v*x**(i+j)) for j in J] for i in J]
    D = [prod(x**i - x**k for k in J if k != i) for i in J]
    A = [prod(1 + v*x**(i+k) for k in J) for i in J]
    R = prod(1-x**k for k in range(1, h+1))
    bound = A[0]**2 / (p*u**(2*h)*v**h*x**(h*(h-1))*R**4)
    for ell in J:
        inv = [(-1)**h * A[ell]*A[j] /
               (p*u**(j+ell)*(1+v*x**(j+ell))*v**h*D[j]*D[ell]) for j in J]
        assert max(map(abs, inv)) <= bound
        assert all(sum(a*y for a,y in zip(inv,row)) == int(i==ell)
                   for i,row in enumerate(b))


def polynomial(K, d):
    a = [F(1)]
    for j in range(1, K+1):
        a = [z - r**j * y for z,y in zip([F(0)] + a, a + [F(0)])]
    a = [z * prod(1+d*r**(i+j) for i in range(K)) for j,z in enumerate(a)]
    return [z/a[-1] for z in a]


def evaluate(a, x):
    y = F(0)
    for z in reversed(a):
        y = y*x + z
    return y


def enclose(a, lo, hi):
    return tuple(sum(c*(lo if (c>0)==use_lo else hi)**i for i,c in enumerate(a))
                 for use_lo in (True,False))


def check(K):
    a = polynomial(K, d)
    y = [d*r**n / (1+d*r**n) for n in range(2*K+2)]
    deriv = [j*z for j,z in enumerate(a)][1:]
    num = [sum(a[i+1+j]*y[i] for i in range(K-j)) for j in range(K)]
    weights = []
    for j in range(1,K+1):
        delta = F(1,8)*F(4,7)**(K-j)
        lo, hi = (1-delta)*r**j, (1+delta)*r**j
        sign = (-1)**(j-1)
        assert sign*evaluate(a, lo)<0<sign*evaluate(a, hi)
        for step in range(7):
            for _ in range(32):
                mid = (lo+hi)/2
                if sign*evaluate(a, mid) < 0:
                    lo = mid
                else:
                    hi = mid
            den = enclose(deriv,lo,hi)
            if den[0]*den[1] > 0:
                ratio = [x/y for x in enclose(num,lo,hi) for y in den]
                if all(F(1,2) < sign*z/d**j < F(3,2) for z in ratio):
                    weights.append((min(ratio),max(ratio)))
                    break
        else:
            raise AssertionError("insufficient root isolation")
    assert sum(b[1] for b in weights[::2]) < 1
    assert all(0 < -b[0] < a[0] for a,b in zip(weights[::2], weights[1::2]))
    pred = y[:K]
    while len(pred)<=2*K:
        pred.append(-sum(z*w for z,w in zip(a[:-1],pred[-K:])))
    err = abs(pred[2*K]-y[2*K])
    scale = d**(K+1)*r**(K*(K+1))
    assert pred[:2*K]==y[:2*K] and err
    expected = (-1)**K * scale * prod(1-r**j for j in range(1,K+1))**2
    expected /= prod(1+d*r**j for j in range(K,2*K+1)) * prod(1+d*r**j for j in range(K,2*K))
    assert y[2*K]-pred[2*K]==expected
    return dict(K=K, log2_first_error=round(log2(err),9),
                log2_scale=log2(scale), first_error=str(err))


def moments():
    for L in (3,9,42):
        z = u*r
        t0 = (d/8)*p*u**(L-1)/(1-z)
        t1 = t0*(L+z/(1-z))
        corrections = [(t1-2*t0)/p, (t0-t1)/(p*u)]
        assert max(map(abs, corrections)) < F(1,4)
        for k,t in enumerate((t0,t1)):
            assert t + sum(p*u**j*(j+1)**k*x for j,x in enumerate(corrections))==0
        assert (t1-t0)*p != 0  # adjusting t=1 alone fails


def reverse_check():
    # Separate rational two-mode fixture, order prefix, flagged, unflagged, dead.
    a = F(1,2)  # hit probability and miss probability
    U = [[0,F(1,8),F(1,8),F(3,4)], [0,F(1,4),F(1,4),F(1,2)],
         [0,0,F(1,2),F(1,2)], [0,0,0,1]]
    J = range(4)
    flag = a*a/8/(1-a/4)
    live = (a*a/8 + a*flag/4)/(1-a/2)
    pi = [a,flag,live,1-a-flag-live]
    g = [(F(1,2)-live)/a,F(0),F(1),F(0)]
    Q = [[a*pi[j]*U[j][i]/pi[i] for j in J] for i in J]
    f = [a/pi[0],0,0,0]
    assert all(sum(Q[i])+f[i]==1 and 0<=g[i]<=1 for i in J)
    assert sum(U[0])*a+f[0]!=1  # reversing without flow ratios fails
    for neg in (True,False):
        row = [pi[j]*(g[j] if neg else 1-g[j]) for j in J]
        assert sum(row)==F(1,2)
        for t in range(1,101):
            prob = g[0] if t==1 else F(1,4)*F(1,2)**(t-2)-F(1,8)*F(1,4)**(t-2)
            assert sum(x*y for x,y in zip(row,f))==a**t*(prob if neg else 1-prob)
            row = [sum(row[i]*Q[i][j] for i in J) for j in J]


def joint_check():
    # Logistic until an arbitrary terminal extension. Contrasts telescope
    # exactly, independently of that extension beyond the working horizon.
    sizes = [3, 4, 5]
    idx = [(i,k) for i,n in enumerate(sizes) for k in range(n)]
    matrix = []
    for i,k in idx:
        x = F(i+1,i+2)
        q = [1/(1+(i+2)*x**(t-1)) for t in range(18)]
        later = [F(3,5)]*18
        for t in reversed(range(17)):
            later[t] = p*q[t+1]+u*later[t+1]
        row = []
        for j,l in idx:
            terminal = q if i==j else later
            g = [a-b for a,b in zip(terminal,later)]
            v = sum(g[1+k+b]-u*g[2+k+b] for b in range(l,sizes[j]))
            v += (i==j)*q[1+k+sizes[j]]
            assert v == (i==j)*q[1+k+l]
            if i!=j:
                # Omitting the neutral cylinder leaves contamination.
                assert terminal[1+k+l]-u*terminal[2+k+l] != 0
            row.append(v)
        matrix.append(row)
    for k,row in enumerate(matrix):
        assert row[k] != 0
        for j in range(k+1,len(matrix)):
            c = matrix[j][k]/row[k]
            matrix[j] = [x-c*y for x,y in zip(matrix[j],row)]


joint_check()
print("Joint cylinder contrast. Exact rank 12 with blocks 3,4,5. Missing subtraction fails.")
reverse_check()
print("Fair two-mode block test, p=1/2. Reverse flows exact for both signs through t=100.")
for h in range(1,10):
    cauchy(h, d, r)
    cauchy(h, F(2), F(7,8))
print("Exact inverse and norm bound, 18 weighted Cauchy matrices")
controls = [check(K) for K in range(2,17,2)]
print("Tail r=1/2 d=1/64. Exact real root isolations and admissible paired weights")
for w in controls:
    print("K=%2d exact through n=%2d, log2 first error %.7f" %
          (w["K"],2*w["K"]-1,w["log2_first_error"]))
a,b,c = polynomial(2,F(1))
assert b*b - 4*a*c < 0
moments()
print("Negative controls pass. Nonreal pair at K=2 d=1. One correction misses bias.")
data = json.loads((root/"../signed/atlas/information.json").read_text())
assert F(data["p"])==p
curve = []
for row in data["curves"][1:]:
    w = row[-1]
    assert w["L"]==8192 and w["slope"]>0
    curve.append(dict(m=w["m"],log2_gap_per_h2=round(-4*float(p)*w["slope"]/log(2),12)))
assert curve[39]["m"]==.2
doc = dict(p=str(p), m="1/5", slope=data["curves"][40][-1]["slope"],
           log2_gap_per_h2=curve[39]["log2_gap_per_h2"], curves=curve,controls=controls,
           curves_note="Asymptotic log2(excess bits)/h². Rounded b from report 19, L=8192.",
           controls_note="Separate tail test r=1/2,d=1/64. First error at 2K. Scale d^(K+1) r^(K(K+1)).")
gamma = [4*float(p)*abs(row["slope"]) for row in data["witness"]]
normalizer = sum(g**(-.5) for g in gamma)
doc["joint"] = dict(note="Report 18 witness, rounded slopes at L=8192 from report 19.",
                    log2_gap_per_H2=round(-normalizer**(-2)/log(2),13),
                    phase_shares=[round(g**(-.5)/normalizer,10) for g in gamma])
print("Rounded joint witness limit",doc["joint"]["log2_gap_per_H2"])
(root/"waiting.json").write_text(json.dumps(doc,indent=2)+"\n")
print("Rounded limit at p=3/620 m=1/5",doc["log2_gap_per_h2"])
print("PASS")
