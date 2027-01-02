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

/-- **5. A record is a map.** Two places hold L k · L' k = 1 and R k · R' k = 1 for k = 0, 1: every tie goes across. -/
theorem comm_all (F : M K) [CharZero K] (h0 : F * L0 = L0 * F) (h1 : F * L1 = L1 * F) (g0 : F * R0 = R0 * F) (g1 : F * R1 = R1 * F) :
    F = F 0 0 • (1 : M K) := by
  have p := fun x y => congrFun (congrFun h0 x) y
  have q := fun x y => congrFun (congrFun h1 x) y
  have r := fun x y => congrFun (congrFun g0 x) y
  have s := fun x y => congrFun (congrFun g1 x) y
  have p00 := p 0 0; have r00 := r 0 0; have p01 := p 0 1; have r01 := r 0 1
  simp only [Matrix.mul_apply, Fin.sum_univ_four] at p00 r00 p01 r01
  simp [L0, R0] at p00 r00 p01 r01
  sorry
end Frame
