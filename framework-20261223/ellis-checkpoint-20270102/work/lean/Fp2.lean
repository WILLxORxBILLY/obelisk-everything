import Mathlib
/-! # The frame, forced. Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 26, 2026.
One place = one pair of witnesses. L k acts for its first witness, R k for its second (as in Gravity.lean).
A record held by two places is read as a map F from the four directions here to the four directions there:
"the word P here and the word P' there have joint value s" is the equation P' · F · Pᵀ = s · F. -/
open Matrix
namespace Frame
variable {K : Type*} [Field K]
abbrev M (K : Type*) := Matrix (Fin 4) (Fin 4) K
def L0 : M K := !![0,-1,0,0; 1,0,0,0; 0,0,0,-1; 0,0,1,0]
def L1 : M K := !![0,0,-1,0; 0,0,0,1; 1,0,0,0; 0,-1,0,0]
def L2 : M K := !![0,0,0,-1; 0,0,-1,0; 0,1,0,0; 1,0,0,0]
def R0 : M K := !![0,-1,0,0; 1,0,0,0; 0,0,0,1; 0,0,-1,0]
def R1 : M K := !![0,0,-1,0; 0,0,0,-1; 1,0,0,0; 0,1,0,0]
def R2 : M K := !![0,0,0,-1; 0,0,1,0; 0,-1,0,0; 1,0,0,0]
theorem mul4 (a b c d e f g h i j k l m n o p a1 b1 c1 d1 e1 f1 g1 h1 i1 j1 k1 l1 m1 n1 o1 p1 : K) :
    !![a,b,c,d; e,f,g,h; i,j,k,l; m,n,o,p] * !![a1,b1,c1,d1; e1,f1,g1,h1; i1,j1,k1,l1; m1,n1,o1,p1] =
    !![a*a1+b*e1+c*i1+d*m1, a*b1+b*f1+c*j1+d*n1, a*c1+b*g1+c*k1+d*o1, a*d1+b*h1+c*l1+d*p1;
       e*a1+f*e1+g*i1+h*m1, e*b1+f*f1+g*j1+h*n1, e*c1+f*g1+g*k1+h*o1, e*d1+f*h1+g*l1+h*p1;
       i*a1+j*e1+k*i1+l*m1, i*b1+j*f1+k*j1+l*n1, i*c1+j*g1+k*k1+l*o1, i*d1+j*h1+k*l1+l*p1;
       m*a1+n*e1+o*i1+p*m1, m*b1+n*f1+o*j1+p*n1, m*c1+n*g1+o*k1+p*o1, m*d1+n*h1+o*l1+p*p1] := by
  ext x y; fin_cases x <;> fin_cases y <;> rw [Matrix.mul_apply, Fin.sum_univ_four] <;> rfl
theorem one4 : (1 : M K) = !![1,0,0,0; 0,1,0,0; 0,0,1,0; 0,0,0,1] := by
  ext x y; fin_cases x <;> fin_cases y <;> rfl
theorem add4 (a b c d e f g h i j k l m n o p a1 b1 c1 d1 e1 f1 g1 h1 i1 j1 k1 l1 m1 n1 o1 p1 : K) :
    !![a,b,c,d; e,f,g,h; i,j,k,l; m,n,o,p] + !![a1,b1,c1,d1; e1,f1,g1,h1; i1,j1,k1,l1; m1,n1,o1,p1] =
    !![a+a1,b+b1,c+c1,d+d1; e+e1,f+f1,g+g1,h+h1; i+i1,j+j1,k+k1,l+l1; m+m1,n+n1,o+o1,p+p1] := by
  ext x y; fin_cases x <;> fin_cases y <;> rfl
theorem smul4 (s a b c d e f g h i j k l m n o p : K) : s • !![a,b,c,d; e,f,g,h; i,j,k,l; m,n,o,p] = !![s*a,s*b,s*c,s*d; s*e,s*f,s*g,s*h; s*i,s*j,s*k,s*l; s*m,s*n,s*o,s*p] := by
  ext x y; fin_cases x <;> fin_cases y <;> rfl
theorem neg4 (a b c d e f g h i j k l m n o p : K) : -!![a,b,c,d; e,f,g,h; i,j,k,l; m,n,o,p] = !![-a,-b,-c,-d; -e,-f,-g,-h; -i,-j,-k,-l; -m,-n,-o,-p] := by
  ext x y; fin_cases x <;> fin_cases y <;> rfl
omit [Field K] in
theorem tr4 (a b c d e f g h i j k l m n o p : K) : !![a,b,c,d; e,f,g,h; i,j,k,l; m,n,o,p]ᵀ = !![a,e,i,m; b,f,j,n; c,g,k,o; d,h,l,p] := by
  ext x y; fin_cases x <;> fin_cases y <;> rfl

theorem half [CharZero K] {x : K} (hx : 2 * x = 0) : x = 0 := (mul_eq_zero.1 hx).resolve_left two_ne_zero
/-- **2. The frame inside a place is forced up to two numbers,** one for neither (time) and one for the other three (space). -/
theorem two_numbers [CharZero K] (E : M K) (h0 : E * T0 = T0 * E) (h1 : E * T1 = T1 * E) :
    ∃ t s : K, E = !![t,0,0,0; 0,s,0,0; 0,0,s,0; 0,0,0,s] := by
  have p := fun x y => congrFun (congrFun h0 x) y
  have q := fun x y => congrFun (congrFun h1 x) y
  have p02 := p 0 2; have p03 := p 0 3; have p12 := p 1 2; have p13 := p 1 3; have p20 := p 2 0; have p30 := p 3 0
  have p21 := p 2 1; have p31 := p 3 1; have p22 := p 2 2; have p23 := p 2 3
  have q01 := q 0 1; have q03 := q 0 3; have q10 := q 1 0; have q30 := q 3 0; have q12 := q 1 2; have q32 := q 3 2
  have q21 := q 2 1; have q23 := q 2 3; have q11 := q 1 1; have q13 := q 1 3
  simp only [Matrix.mul_apply, Fin.sum_univ_four] at p02 p03 p12 p13 p20 p30 p21 p31 p22 p23 q01 q03 q10 q30 q12 q32 q21 q23 q11 q13
  simp [T0, T1] at p02 p03 p12 p13 p20 p30 p21 p31 p22 p23 q01 q03 q10 q30 q12 q32 q21 q23 q11 q13
  sorry
end Frame
