"""Exact singular example where both simpler relaxations fail."""
from fractions import Fraction as Q
from hashlib import sha256
import json
from math import isqrt
from pathlib import Path
import sys

def check(ok):
    if not ok:
        raise ArithmeticError("unproved bound")

data = Path(sys.argv[1]).read_bytes()
check(sha256(data).hexdigest() == "3ae8b9b4d034a4c3d174c65d71a193d951b7bd9bf43351764cf707252391144d")
tables = json.loads(data)["K"]
w, d, m = Q(1, 2), Q(0), Q(0)
s = 1+w*w
b = (1-w*w)/2
xi, U, V = b, b*b, Q(0)
check(s >= 3*b and b > 0)
N = 2**96
r = isqrt(2*N*N)
check(r*r < 2*N*N < (r+1)**2)

def enclosure(key):
    f, A = tables[key]
    v = [(2*xi)**a*d**i*w**j for a,i,j in f]
    x = y = Q(0)
    for i,j,a,c in A:
        t = v[i]*v[j]*(1 if i == j else 2)
        x += t*Q(a)
        y += t*Q(c)
    return tuple(sorted((x+y*r/N, x+y*(r+1)/N)))

(A,a),(B,h),(C,c),(D,l),(E,e),(F,f),(G,k),(R,u) = map(enclosure, "ABCDEFGR")
check(min(A,B,D,R,D+E-(a-B+c)*b/2) > 0)
p, q = 2-l+E-(2*a-B)*s, 2-D+e-(2*A-h)*s
g, j = A-h+C, a-B+c
check(min(p,g) > 0)
lo = (Q(7,8)-l-a*s)*s*s-f-k-u*xi**2
hi = (Q(7,8)-D-A*s)*s*s-F-G-R*xi**2
check(lo <= hi)
free = s*s/4+U
cubic = U*s/2
chord_upper = hi-p*s*s/3-g*s**3/27
free_upper = hi-p*free-g*cubic
eta = Q(3,8)
charge = max((g*U-eta)**2,(j*U-eta)**2)/(4*p)
cap_lower = lo-q*free-j*cubic-charge+eta*(4*b-s)/2
for name, left, right in (
    ("chord slack upper", chord_upper, -Q(5,1000)),
    ("free slack upper", free_upper, -Q(24,1000)),
    ("cap slack lower", Q(2,1000), cap_lower),
):
    check(left < right)
    print(name, left, "<", right)
