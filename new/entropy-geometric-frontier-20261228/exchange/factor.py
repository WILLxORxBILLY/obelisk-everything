"""Exact polynomial audit for one blind binary probe. Python standard library.

Fix any nonzero bright x and dark y. Slot (i,j) means ix+jy. Divide
success and failure *separately* by the two positive charges at x and y.
This preserves every positive-ray identity. Write the rescaled slot as
Cij (wi, bj), with w1=b1=1 and C=1 on either axis. Here and below use
the sign-reflection hypothesis. The calculation never swaps the charges
of the original reader or assumes they are equally weighted.

H((1,1),(1,-1)) gives w2=b2=r. More generally doubling either axis
amount multiplies its charge by r, since x and y were independent choices.
H((1,1),(1,0)) and H((1,1),(0,1)) give A21 A11 = A12 A11 = r,
where Aij=1+1/Cij. Apply again at any x,y. Thus C21=C12=d, C11=C22=C41=c.

H((2,1),(1,-1)) gives (rd+c)/(d+c)=(w3+d)/(rd).
H((1,2),(-1,1)) gives the reciprocal equation with b3. Call w3=b3=t.
H((2,1),(1,1)) gives (rd+c)/(d+c)=(tF+1)/(rF), so F=C32=1/d.
H((2,1),(2,-2)) gives (rd+rc)/(d+rc)=r^2 c/(c+t). Check 1 fixes d=c.
Then A31 A32=r fixes e=C31=c^2/(1+c-c^2), denominator positive.
H((3,1),(1,-1)) gives (te+c)/(e+c)=(r+c)/c. Check 2 fixes c=1.
"""
from collections import defaultdict


class Poly(dict):
    """Sparse integer polynomial in c,d, keyed by exponent pairs."""

    def __add__(self, other):
        result = defaultdict(int, self)
        for key, coeff in other.items():
            result[key] += coeff
        return Poly((key, n) for key, n in result.items() if n)

    def __mul__(self, other):
        result = defaultdict(int)
        for (i, j), u in self.items():
            for (k, l), v in other.items():
                result[i + k, j + l] += u * v
        return Poly((key, n) for key, n in result.items() if n)

    def __sub__(self, other):
        return self + Poly((key, -n) for key, n in other.items())


def verify(label, actual, expected):
    if actual != expected or not actual:
        raise ArithmeticError((label, actual - expected))
    degree = max(sum(key) for key in actual)
    print(f"PASS {label}  degree {degree}, {len(actual)} nonzero coefficients, residual 0")


one = Poly({(0, 0): 1})
two, three = one + one, one + one + one
c, d = Poly({(1, 0): 1}), Poly({(0, 1): 1})

# r=R/S, t=N/M.  Multiply [(rd+rc)(c+t)-r²c(d+rc)] by S³.
R, S, K = (one + c) * (one + d), c * d, c + d
M = S * S * K
N = R * d * (R * d + c * S) - d * M
verify("S^3 residual = -(c+1)(d+1)(c-d)(c+d)(c+d+1)(2cd+c+d+1)",
       R * (c * M + N) - R * R * c * (d * S + R * c),
       (one + c) * (one + d) * (d - c) * K * (K + one) * (two * c * d + K + one))

# Set d=c.  r=P/c², t=T/(2c³), e=c²/E.  Multiply
# [c(te+c)-(r+c)(e+c)] by 2c³ E.  No division in either audit.
P, E = (one + c) * (one + c), one + c - c * c
T = P * (P + c * c) - two * c * c * c * c
verify("2c^3(1+c-c^2) residual = c^2(c-1)(c+1)(2c+1)(3c+2)",
       c * (T * c * c + two * c * c * c * c * E)
       - two * c * (P + c * c * c) * (c * c + c * E),
       c * c * (c - one) * (c + one) * (two * c + one) * (three * c + two))
print("For positive c,d and the stated ray constraints, d=c=1 and r=4.")
