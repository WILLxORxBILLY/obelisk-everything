"""Why signs hide the three-word difference among three vectors, and why a fourth vector at one place shows it.
Sum over signs: a place in one word -> 2; in words j,k -> 2(X + 1/X) with X the variable of x_j.x_k (P for 1,2; Q for 1,3;
R for 2,3); in all three -> 2J, J = PQR + P/QR + Q/PR + R/PQ (sign patterns whose three pair products multiply to +1).
1. The bit data: ordered triples of weight-4 words by region sizes, both codes; the difference D.
2. D after the sign sum: is it zero?  3. With a carry root at one place as a fourth vector: is it zero?  Checked against four.py."""
import numpy as np, itertools, sympy as sp
from orbits import CODES
P,Q,R,U,V,W=sp.symbols('P Q R U V W')
regs=[a for a in itertools.product((0,1),repeat=3) if any(a)]          # (in word 1, in word 2, in word 3)
def cls(W_):
    w4=[set(i for i in range(16) if w>>(15-i)&1) for w in W_ if bin(w).count('1')==4]; c={}
    for t in itertools.product(range(28),repeat=3):
        k=tuple(sum(1 for i in range(16) if all((i in w4[t[j]])==bool(a[j]) for j in range(3))) for a in regs); c[k]=c.get(k,0)+1
    return c
C={nm:cls(W_) for nm,W_ in CODES.items()}
keys=sorted(set(C['E8+E8'])|set(C['D16+'])); Dc={k:C['E8+E8'].get(k,0)-C['D16+'].get(k,0) for k in keys}; Dc={k:v for k,v in Dc.items() if v}
print('1. classes that differ: %d; the differences are %s'%(len(Dc),sorted(set(Dc.values()))))
J=P*Q*R+P/(Q*R)+Q/(P*R)+R/(P*Q)
pair={(1,1,0):P,(1,0,1):Q,(0,1,1):R}
def f(a):                       # sign sum at one place in region a, three vectors
    if sum(a)==1: return 2
    if sum(a)==2: return 2*(pair[a]+1/pair[a])
    return 2*J
three=sum(v*sp.prod([f(a)**n for a,n in zip(regs,k)]) for k,v in Dc.items())
print('2. difference after the sign sum, three vectors:',sp.simplify(sp.together(three)))
a_,b_,c_=P+1/P,Q+1/Q,R+1/R
print('   in the form 1344*2^7*(2abcJ - 2(a^2b^2+b^2c^2+c^2a^2) - 2J^2 + 8(a^2+b^2+c^2) - 32) = that difference: %s'%(sp.simplify(three-1344*2**7*(2*a_*b_*c_*J-2*(a_**2*b_**2+b_**2*c_**2+c_**2*a_**2)-2*J**2+8*(a_**2+b_**2+c_**2)-32))==0))
# a carry root 2s e_i at one place, as the fourth vector (slot 4): it adds U^(s x1_i) V^(s x2_i) W^(s x3_i) at that place (x.y/2)
def ftilde(a):
    tot=0
    idx=[j for j in range(3) if a[j]]
    for sg in itertools.product((-1,1),repeat=len(idx)):        # only the vectors that have an entry at this place
        x=[0,0,0]
        for j,v in zip(idx,sg): x[j]=v
        for s in (-1,1): tot+=P**(x[0]*x[1])*Q**(x[0]*x[2])*R**(x[1]*x[2])*U**(s*x[0])*V**(s*x[1])*W**(s*x[2])
    return tot
assert all(sp.simplify(ftilde(a).subs({U:1,V:1,W:1})-2*f(a))==0 for a in regs)
four=0
for k,v in Dc.items():
    base=sp.prod([f(a)**n for a,n in zip(regs,k)]); n0=16-sum(k)
    four+=v*(sum(n*base/f(a)*ftilde(a) for a,n in zip(regs,k) if n)+n0*2*base)
four=sp.expand(sp.together(four)*1)
print('3. difference with a carry root as fourth vector is zero: %s'%(sp.simplify(four)==0))
# check against the direct count (four.py, part k=1): the difference E8+E8 - D16+, carry in any of the 4 slots
import os; D=np.load('four.npz' if os.path.exists('four.npz') else '../27-four/four.npz'); direct=(D['E8pE8'][1]-D['D16p'][1]).reshape((5,)*6)    # axes: v1.v2, v1.v3, v1.v4, v2.v3, v2.v4, v3.v4
pred=np.zeros((5,)*6,dtype=object)
num,den=sp.fraction(sp.together(four)); poly=sp.Poly(sp.expand(num),P,Q,R,U,V,W); dden=sp.Poly(den,P,Q,R,U,V,W).monoms(); assert len(dden)==1
off=dden[0]
for mon,cf in poly.terms():
    e=[m-o for m,o in zip(mon,off)]                    # exponents of P..W; P,Q,R count x.y, U,V,W count x.y/2
    assert all(x%2==0 for x in e[:3]); ab,ac,bc=e[0]//2,e[1]//2,e[2]//2; ad,bd,cd=e[3],e[4],e[5]
    for t in ((ab,ac,ad,bc,bd,cd),(ad,bd,cd,ab,ac,bc),(ad,ab,ac,bd,cd,bc),(ab,ad,ac,bd,bc,cd)):   # carry in slot 4, 1, 2, 3
        pred[tuple(x+2 for x in t)]+=int(cf)
print('   equals the direct count difference for one carry root (all four slots), cell by cell: %s'%(pred.astype(np.int64)==direct).all())
