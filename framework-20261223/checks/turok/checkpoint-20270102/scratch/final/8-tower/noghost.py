"""Why the tower has no ghosts: level 2 of the open bosonic string, built from oscillators.  One negative direction: time.
Rest frame.  States that are scalars under rotations: A = a0_-2, B = a0_-1 a0_-1, C = sum_i ai_-1 ai_-1.  Conditions: L1 = L2 = 0.
[am_k, an_-l] = k delta eta,  eta = diag(-1,+1..).  alpha0^m = p^m, with p^2 = -(N-1)*2 = -2 -> p0^2 = 2 (alpha' = 1/2 units)."""
import sympy as sp
D=sp.symbols('D'); p0=sp.sqrt(2); a,b,c=sp.symbols('a b c')
# norms:  <A,A> = 2*(-1) ; <B,B> = 2*(-1)^2 ; <C,C> = 2(D-1) ; no mixing
G=sp.diag(-2,2,2*(D-1))
# L1 = a0.a1 + a_-1.a2 + ... ; dot with eta: X.Y = -X0 Y0 + sum Xi Yi.   a0^0 = p0
# L1 A = 2*(a0_-1) * [ -a0_-1^0 a_2^0 acting on a0_-2 : a_2^0 a_-2^0 = -2 ] ->  -a_-1^0 *(-2) = +2 a_-1^0
# L1 B = -p0 a_1^0 (a_-1^0)^2 = -p0*(-2) a_-1^0 = 2 p0 a_-1^0 ;  L1 C = 0 (momentum has no space part)
l1=2*a+2*p0*b
# L2 = a0.a2 + (1/2) a1.a1 ;  L2 A = -p0 a_2^0 a_-2^0 = 2 p0 ;  L2 B = -(1/2) a1^0 a1^0 (a_-1^0)^2 = -1 ;  L2 C = (1/2) 2 (D-1) = D-1
l2=2*p0*a-b+(D-1)*c
s=sp.solve([l1,l2],[a,b],dict=True)[0]; v=sp.Matrix([s[a],s[b],c]); n=sp.factor(sp.simplify((v.T*G*v)[0]/c**2))
print('allowed scalar state at level 2 has length',n,' * c^2')
for d in (4,25,26,27): print('   D=%d: length %s'%(d,sp.nsimplify(n.subs(D,d))))
