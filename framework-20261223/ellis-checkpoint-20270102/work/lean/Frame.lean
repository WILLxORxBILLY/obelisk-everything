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
omit [Field K] in
theorem inj4 {a b c d e f g h i j k l m n o p a1 b1 c1 d1 e1 f1 g1 h1 i1 j1 k1 l1 m1 n1 o1 p1 : K}
    (q : !![a,b,c,d; e,f,g,h; i,j,k,l; m,n,o,p] = !![a1,b1,c1,d1; e1,f1,g1,h1; i1,j1,k1,l1; m1,n1,o1,p1]) :
    (a=a1 ∧ b=b1 ∧ c=c1 ∧ d=d1) ∧ (e=e1 ∧ f=f1 ∧ g=g1 ∧ h=h1) ∧ (i=i1 ∧ j=j1 ∧ k=k1 ∧ l=l1) ∧ (m=m1 ∧ n=n1 ∧ o=o1 ∧ p=p1) := by
  have w := fun x y => congrFun (congrFun q x) y
  exact ⟨⟨w 0 0, w 0 1, w 0 2, w 0 3⟩, ⟨w 1 0, w 1 1, w 1 2, w 1 3⟩, ⟨w 2 0, w 2 1, w 2 2, w 2 3⟩, ⟨w 3 0, w 3 1, w 3 2, w 3 3⟩⟩
omit [Field K] in
theorem entries (F : M K) : ∃ a b c d e f g h i j k l m n o p, F = !![a,b,c,d; e,f,g,h; i,j,k,l; m,n,o,p] :=
  ⟨F 0 0, F 0 1, F 0 2, F 0 3, F 1 0, F 1 1, F 1 2, F 1 3, F 2 0, F 2 1, F 2 2, F 2 3, F 3 0, F 3 1, F 3 2, F 3 3,
    by ext x y; fin_cases x <;> fin_cases y <;> rfl⟩

/-! ## 1. Inside one place. The held translation is u = the first axis (L k u = R k u for every k). -/
def u : Fin 4 → K := ![1,0,0,0]
/-- the four meanings of one witness, as words: neither, and its three acts -/
def meaning : Fin 4 → M K := ![1, L0, L1, L2]
/-- **the four directions are the four meanings of one witness, done to what is held.** Neither gives u itself. -/
theorem directions_are_meanings (k : Fin 4) : meaning k *ᵥ (u : Fin 4 → K) = Pi.single k 1 := by
  fin_cases k <;> ext i <;> fin_cases i <;>
    simp [meaning, u, L0, L1, L2, Matrix.mulVec, dotProduct, Fin.sum_univ_four, Pi.single, Function.update, Matrix.one_apply]
/-- the joint quarter turns of the two witnesses that leave the held translation alone; T k = (1 + L k)(1 - R k)/2 -/
def T0 : M K := !![1,0,0,0; 0,1,0,0; 0,0,0,-1; 0,0,1,0]
def T1 : M K := !![1,0,0,0; 0,0,0,1; 0,0,1,0; 0,-1,0,0]
def T2 : M K := !![1,0,0,0; 0,0,-1,0; 0,1,0,0; 0,0,0,1]
theorem turns_are_joint : (2 : K) • T0 = (1 + L0) * (1 + -(R0 : M K)) ∧ (2 : K) • T1 = (1 + L1) * (1 + -(R1 : M K)) ∧ (2 : K) • T2 = (1 + L2) * (1 + -(R2 : M K)) := by
  refine ⟨?_, ?_, ?_⟩ <;> simp only [T0, T1, T2, L0, L1, L2, R0, R1, R2, one4, neg4, add4, mul4, smul4] <;> norm_num
/-- **2. The frame inside a place is forced up to two numbers,** one for neither (time) and one for the other three (space). -/
theorem two_numbers [CharZero K] (E : M K) (h0 : E * T0 = T0 * E) (h1 : E * T1 = T1 * E) :
    ∃ t s : K, E = !![t,0,0,0; 0,s,0,0; 0,0,s,0; 0,0,0,s] := by
  obtain ⟨a,b,c,d,e,f,g,h,i,j,k,l,m,n,o,p,rfl⟩ := entries E
  simp only [T0, T1, mul4] at h0 h1
  obtain ⟨⟨_, _, x3, x4⟩, ⟨_, _, y3, y4⟩, ⟨z1, z2, z3, z4⟩, ⟨w1, w2, w3, w4⟩⟩ := inj4 h0
  obtain ⟨⟨_, X2, X3, X4⟩, ⟨Y1, Y2, Y3, Y4⟩, ⟨Z1, Z2, Z3, Z4⟩, ⟨W1, W2, W3, W4⟩⟩ := inj4 h1
  simp only [mul_zero, zero_mul, mul_one, one_mul, mul_neg, neg_mul, add_zero, zero_add] at *
  have two : (2 : K) ≠ 0 := two_ne_zero
  have half : ∀ x : K, 2 * x = 0 → x = 0 := fun x hx => (mul_eq_zero.1 hx).resolve_left two
  have c0 : c = 0 := half c (by linear_combination x3 - x4)
  have d0 : d = 0 := by rw [c0] at x4; first | linear_combination x3 - c0 | linear_combination -x4 | linear_combination x4
  have b0 : b = 0 := half b (by linear_combination X4 - X2)
  have g0 : g = 0 := half g (by linear_combination y3 - y4)
  have h00 : h = 0 := by linear_combination y3 - g0
  have i0 : i = 0 := half i (by linear_combination z1 - w1)
  have m0 : m = 0 := by linear_combination -z1 + i0
  have j0 : j = 0 := half j (by linear_combination z2 - w2)
  have n0 : n = 0 := by linear_combination -z2 + j0
  have e0 : e = 0 := by linear_combination Y1 + m0
  have o0 : o = 0 := by first | linear_combination -Z4 + j0 | linear_combination Z2 - j0 | linear_combination -Z2 + j0 | linear_combination W3 - g0 | linear_combination -W3 - g0
  have l0 : l = 0 := by first | linear_combination z3 + o0 | linear_combination -z3 - o0 | linear_combination z3 - o0
  refine ⟨a, f, ?_⟩
  have kp : k = p := by first | linear_combination w3 | linear_combination -w3 | linear_combination z4 | linear_combination -z4
  have fp : f = p := by first | linear_combination Y4 | linear_combination -Y4 | linear_combination W2 | linear_combination -W2
  subst b0 c0 d0 e0 g0 h00 i0 j0 l0 m0 n0 o0
  rw [kp, ← fp]
end Frame
