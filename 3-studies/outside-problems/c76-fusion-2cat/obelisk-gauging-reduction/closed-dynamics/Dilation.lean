import Obelisk.Recovery
import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Analysis.Real.Sqrt

namespace Dilation
-- Independent orthogonal directions: dark input, vacuum, storage.
-- A real orthogonal matrix extends complex linearly, with the same inverse.
abbrev V := ℝ × ℝ × ℝ
def rot (s b : ℝ) (v : V) : V :=
  (v.1,s*v.2.1-b*v.2.2,b*v.2.1+s*v.2.2)
def energy (a e f : ℝ) (v : V) := (a*v.1,e*v.2.1,f*v.2.2)
def square (v : V) := v.1^2+v.2.1^2+v.2.2^2
theorem inverse (s b : ℝ) (h : s^2+b^2=1) (v : V) :
    rot s (-b) (rot s b v) = v := by
  rcases v with ⟨x,y,z⟩
  simp only [rot,Prod.mk.injEq,true_and]
  constructor
  · calc
      _ = (s^2+b^2)*y := by ring
      _ = y := by rw [h,one_mul]
  · calc
      _ = (s^2+b^2)*z := by ring
      _ = z := by rw [h,one_mul]
theorem unitary (s b : ℝ) (h : s^2+b^2=1) (v : V) :
    square (rot s b v) = square v := by
  calc
    _ = v.1^2 + (s^2+b^2)*(v.2.1^2+v.2.2^2) := by unfold square rot; ring
    _ = square v := by rw [h]; unfold square; ring
theorem energyCriterion (a e f s b : ℝ) :
    (∀ v, energy a e f (rot s b v) = rot s b (energy a e f v)) ↔
    b=0 ∨ e=f := by
  constructor
  · intro h
    have k := congrArg (fun x : V => x.2.2) (h (0,1,0))
    simp [energy,rot] at k
    by_cases g : b=0
    · exact Or.inl g
    · right; exact mul_left_cancel₀ g (by rw [mul_comm b f,k])
  · rintro (rfl|rfl) v <;> simp [rot,energy] <;> constructor <;> ring
theorem noRoom (s : ℝ) (p : 0 ≤ s) (q : s < 1) :
    ¬ ∀ v : ℝ, (s*v)^2 = v^2 := by
  intro u
  have e := u 1
  nlinarith
theorem minimum (a e f s : ℝ) (p : 0 ≤ s) (q : s < 1) :
    (∃ b, s^2+b^2=1 ∧ (∀ v, energy a e f (rot s b v) = rot s b (energy a e f v)) ∧
      ∀ x y, rot s b (x,y,0) = (x,s*y,b*y)) ↔ e=f := by
  constructor
  · rintro ⟨b,h,j,_⟩
    rcases (energyCriterion _ _ _ _ _).mp j with rfl|g
    · nlinarith
    · exact g
  · intro g
    refine ⟨Real.sqrt (1-s^2),?_,(energyCriterion _ _ _ _ _).mpr (Or.inr g),?_⟩
    · rw [Real.sq_sqrt (by nlinarith)]; ring
    · intro x y; simp [rot]
-- Matrix entries of [H,P] for the uniform 8-wire-label projector.
theorem slot (E : Fin 8 → ℝ) :
    (∀ i j, E i * (1/8) = (1/8) * E j) ↔ (∀ i j, E i=E j) := by
  constructor
  · intro h i j; linarith [h i j]
  · intro h i j; rw [h i j,mul_comm]
theorem realChoice (s : ℝ) (h : s^2=1) : s=1 ∨ s= -1 := by
  have a : (s-1)*(s+1)=0 := by nlinarith
  rcases mul_eq_zero.mp a with k|k
  · left; linarith
  · right; linarith
theorem contrast (s : ℝ) (h : s^2=1) :
    (1-s)^8 / 2^37 = (if s=1 then 0 else 1/2^29) := by
  rcases realChoice _ h with rfl|rfl <;> norm_num

-- Cayley-Hamilton recurrence on the nonvacuum two-dimensional blocks.
def Rec (x : Nat → ℂ) (t : ℂ) (d : Nat) :=
  ∀ n, x (n+d+d) + x n = t*x (n+d)
theorem double (x : Nat → ℂ) (t : ℂ) (d : Nat) (h : Rec x t d) :
    Rec x (t^2-2) (d+d) := by
  intro n
  have a := h n
  have b := h (n+d)
  have c := h (n+d+d)
  simp only [← Nat.add_assoc]
  calc
    _ = (x (n+d+d+d+d)+x (n+d+d)) + (x (n+d+d)+x n) - 2*x (n+d+d) := by ring
    _ = _ := by rw [a,c]; rw [show t*x (n+d+d+d) + t*x (n+d) = t*(x (n+d+d+d)+x (n+d)) by ring,b]; ring
theorem revival (x : Nat → ℂ) (t : ℂ) (h : Rec x t 1)
    (r : t^4-4*t^2+1=0) (n : Nat) : x (n+24)=x n := by
  have a : Rec x 1 4 := by
    have e : (t^2-2)^2-2 = 1 := by
      calc
        _ = (t^4-4*t^2+1)+1 := by ring
        _ = _ := by rw [r,zero_add]
    have g := double _ _ _ (double _ _ _ h)
    rw [e] at g
    exact g
  have b : ∀ i, x (i+12) = -x i := by
    intro i
    have d : x (i+8)+x i=x (i+4) := by simpa using a i
    have c : x (i+12)+x (i+4)=x (i+8) := by simpa using a (i+4)
    rw [← d] at c
    apply add_right_cancel (b := x (i+8) + x i)
    rw [c]; ring
  rw [show n+24=n+12+12 by omega,b,b,neg_neg]
theorem mixing (l : ℝ) (lo : 945/1000 < l) (hi : l < 946/1000) :
    1/5 < 4*l*(1-l) := by nlinarith
-- Four `angle/4` rotations compose with the same leakage phase.
theorem iterate (c s : ℝ) (v : V) :
    rot c s (rot c s v) = rot (c^2-s^2) (2*c*s) v := by
  simp [rot]; constructor <;> ring

-- Arbitrary extra eigenspaces. norm2 is the squared length of the
-- leakage column. Conservation forces its support to lie at e.
theorem storage {ι : Type} (s e : ℝ) (p : 0 ≤ s) (q : s < 1)
    (E : ι → ℝ) (u : ι → ℂ) (norm2 : (ι → ℂ) → ℝ)
    (h0 : norm2 0 = 0) (col : s^2 + norm2 u = 1)
    (intertwine : ∀ i, ((E i : ℂ) - (e : ℂ))*u i=0) :
    ∃ i, E i=e ∧ u i ≠ 0 := by
  by_contra h
  have hu : u=0 := by
    funext i
    by_cases k : u i = 0
    · exact k
    have m := sub_eq_zero.mp ((mul_eq_zero.mp (intertwine i)).resolve_right k)
    exact (h ⟨i,Complex.ofReal_injective m,k⟩).elim
  rw [hu,h0] at col
  nlinarith
-- The passive branch of a channel with a returned, unchanged ancilla
-- cannot shrink one unit vector, irrespective of how many times it is used.
theorem cleanReturn (s : ℝ) (p : 0 ≤ s) (h : s^2 = 1) : s=1 := by nlinarith
theorem phaseWindow (l : ℝ) (lo : 945/1000 < l) (hi : l < 946/1000)
    (y : ℝ) (a : 0 ≤ y) (b : y ≤ 1/5) :
    ∃ x : ℝ, 0 ≤ x ∧ x ≤ 1 ∧ 4*l*(1-l)*x=y := by
  have g := mixing _ lo hi
  have u : 0 < 4*l*(1-l) := by linarith
  refine ⟨y/(4*l*(1-l)),div_nonneg a u.le,?_,?_⟩
  · exact (div_le_one u).mpr (by linarith)
  · exact mul_div_cancel₀ _ u.ne'
end Dilation
-- Axiom audit
#print axioms Dilation.inverse
#print axioms Dilation.unitary
#print axioms Dilation.energyCriterion
#print axioms Dilation.noRoom
#print axioms Dilation.minimum
#print axioms Dilation.slot
#print axioms Dilation.realChoice
#print axioms Dilation.contrast
#print axioms Dilation.double
#print axioms Dilation.revival
#print axioms Dilation.mixing
#print axioms Dilation.iterate
#print axioms Dilation.storage
#print axioms Dilation.cleanReturn
#print axioms Dilation.phaseWindow
