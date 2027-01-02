"""Report 210. Exact incidences, a contact matrix control and rational bounds."""
from fractions import Fraction as Q
from itertools import combinations
from collections import Counter

if not __debug__:
    raise RuntimeError("Run with Python assertions enabled")

V = [i for i in range(32) if i.bit_count() % 2 == 0]
B = []
for j in range(5):
    for bit in (0, 1):
        A = [i for i in V if (i >> j) & 1 == bit]
        assert len(A) == 8
        B.extend(combinations(A, 7))
E = [e for e in combinations(V, 2) if (e[0] ^ e[1]).bit_count() == 2]
assert len(B) == len(set(B)) == len(E) == 80
assert Counter(i for b in B for i in b) == {i:35 for i in V}
m = Counter(e for b in B for e in combinations(b, 2))
assert all(m[e] == (18 if e in E else 6) for e in combinations(V, 2))
print("80 blocks of seven, 35 incidences per vertex, 18 per edge, 6 per nonedge")

# Exact fourth-power controls. Diagonal similarity removes sqrt(q).
def scale(a, X):
    return [[a*x for x in r] for r in X]

def add(X, Y):
    return [[x+y for x,y in zip(r,s)] for r,s in zip(X,Y)]

def mul(X, Y):
    return [[sum(a*b for a,b in zip(r,c)) for c in zip(*Y)] for r in X]

def sq(X):
    return mul(X, X)

def tr(X):
    return sum(r[i] for i,r in enumerate(X))

def top(X):
    return [r[2:] for r in X[:2]]

def sub(X,Y):
    return add(X,scale(-1,Y))

def tangent(u):
    a,b,c,d,e,f,g,h,k = u
    return [[a,b,d,e],[b,c,f,g],[q*d,q*f,h,k],[q*e,q*g,k,-a-c-h]]

q = Q(3,2)
I = [[int(i == j) for j in range(4)] for i in range(4)]
X = [[0,0,1,0],[0,0,0,1],[q,0,2,0],[0,q,0,2]]
Y = [[2,0,1,0],[0,2,0,1],[q,0,0,0],[0,q,0,0]]
N = sub(mul(X,Y),scale(q,I))
assert sq(N) == scale(0,I)
n = off = cancel = 0
for i in range(1,21):
    R = tangent([((i+1)*a*a+3*i*a+7)%17-8 for a in range(9)])
    for j in range(1,8):
        v = [((j+3)*a*a+2*i*a+4)%13-6 for a in range(9)]
        if j == 1:
            v[7],v[8],v[2] = -R[0][0],-R[0][1],R[0][0]+R[1][1]-v[0]
        S = tangent(v)
        A = add([r[:2] for r in R[:2]], [r[2:] for r in S[2:]])
        E1 = add(mul(R,Y),mul(X,S))
        assert top(E1) == A
        t = Q(1,10**10)
        Z = mul(add(X,scale(t,R)), add(Y,scale(t,S)))
        H = sub(Z,mul(X,Y))
        G = sub(Z,scale(q,I))
        assert H == add(scale(t,E1),scale(t*t,mul(R,S)))
        cubic = tr(mul(N,mul(H,sq(H))))
        leading = 8*q*q*tr(sq(top(H)))
        actual = tr(sq(sq(G)))/4
        assert actual == leading + cubic + tr(sq(sq(H)))/4
        n += 1
        off += cubic != 0
        if j == 1:
            assert not any(map(any,A))
            cancel += (cubic != 0 and leading != 0)
assert off > 0 and cancel > 0
print(f"exact rational fourth powers {n}, cubic block required {off}, "
      f"nonzero cubic and return terms with zero compression {cancel}")

# Rounding all numerical constants outwards, with decimal strings parsed in QQ.
a = q+1
rho,theta,beta = Q(18,35),Q(67,150),Q(7,50)
u = Q("1.225")
x = Q("2.582")
assert u**2 >= q and (x-1)**2 >= a
assert Q("1.73")**2 * q*q >= x*x
eps = Q(1,10**6)
assert (Q("7.31")-2*eps)**2 >= 8*x*x
assert Q("7.31")*(Q(".007")+4*u) < 37 and 37*eps < Q(".007")**2
assert (Q("2.237")-eps/2)**2 >= 2*a
assert 2*Q("2.237")**2 < 11
assert 3/Q("2.98")+2*37*eps/Q("2.98")**2 < Q("1.02")
assert Q("1.005") > 2-3/Q("3.014")
assert (rho-theta)==Q(71,1050)
assert 4*q*Q(".007")/(q-Q(".007"))**2 < Q(".02")
assert theta/2 > beta*rho
assert rho-theta-(theta/2-beta*theta)*Q(".02") > Q(".06")
assert (1-beta)*rho-theta/2 < Q(".45") and theta < Q(".45")
assert Q(".45")*Q("1.005")*37 < 17
assert 1-beta+beta*Q("1.02") < Q("1.01") < 17*Q(".06")
assert 17*Q(".06") >= Q("1.02")
assert (8*q*2)**2*8*q < 84**2 and 8*q*8==96
assert (4*3*Q("7.31")**2)**2*2*q < 1120**2
assert 84+1120*u < 1500 and Q("2.829")**2 > 8
assert 96+1120*Q("2.829")+Q("7.31")**4 < 6300
assert 18*Q(".48")**2 > 4 and 36*90 > 1500 and 18*90**2 > 1500*90+6300
assert Q(".48")*17 < 10 and Q(".48")*11+90 < 100
print("root radius, AM–GM, retained payments, fourth-power and compression bounds PASS")

D = Q(5,10**8)
p,lo = Q(".063"),Q(".062")
assert 12*Q(4,10**9) <= D
assert (4+2*beta*q)**2*a < 8**2
assert (2*beta*q)**2*a < 1 and 1+4*q*theta < 8
assert q*(2*a/q**2+Q("1.73")**2)<8 and 8*q+2*a==17
assert 6*x**2*Q("1.58") < 65
assert x+Q(".4")<3 and Q(".4")*Q("1.73")<1
assert 200*5**3/(1-5*eps)<30000
assert Q("1.01")*37*rho+1 < 22 and Q("1.01")*37 < 40
assert 320*D<1 and 176<Q(5*4*9)
assert lo<Q(1,16)-5*D and Q(1,16)+5*D<p
assert 256*25+1040*5+2080*D*25+60000*p<20000
assert 2*Q("1.58")*11*9*p**2<2
assert q+x**2<9
assert Q(2027,9375)>Q(".01")*17 and Q(1557,100)>Q(".01")*1296
assert Q("1.12")**2*Q(".8")>1 and Q("52.01")*Q("1.12") < 60
assert 317**2 > 10*100**2
assert 2*lo**2 > Q(".0076")
assert p/Q(".94")<Q(".07")
assert Q(20,9)*Q(".07")**2*40*17 < 8
marginH = Q(".01")-(360*317+20000)*D-600000*D*D
marginS = Q(".0076")-(3400*3+3600+8)*D
assert min(marginH,marginS) > Q(".003")
assert beta-Q(".6")*theta == -Q(".128")
assert Q("1.5")*theta == Q(".67")
print("margins H",marginH,"S",marginS,"endpoint radial quadratic",beta-Q(".6")*theta)
