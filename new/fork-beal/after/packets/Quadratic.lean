import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Tactic.Linarith

set_option autoImplicit false
namespace PacketQuadratic

def sign (b : Bool) : ℤ := if b then -1 else 1

-- The pair x,y in xy + Ax + By + C disappears in one step.
theorem pair (a b c : Bool) :
    sign c + sign (a ^^ c) + sign (b ^^ c) + sign (true ^^ a ^^ b ^^ c)
    = 2 * sign ((a && b) ^^ c) := by decide +revert

-- One coordinate of character orthogonality.
theorem cancel (c : Bool) : sign c + sign (!c) = 0 := by decide +revert

open Polynomial
variable {K : Type} [Field K] [DecidableEq K] [Fintype K]

def weight (p : K[X]) : ℕ :=
  (Finset.univ.filter (fun i => p.eval i = 0)).card

theorem zeroWeight : weight (0 : K[X]) = Fintype.card K := by simp [weight]

theorem bound (p : K[X]) (hn : p ≠ 0) : weight p ≤ p.natDegree := by
  apply card_le_degree_of_subset_roots
  intro x h
  exact (mem_roots hn).mpr (Finset.mem_filter.mp h).2

theorem leaf (p : K[X]) (h : p.natDegree < Fintype.card K) :
    weight p / Fintype.card K = if p = 0 then 1 else 0 := by
  by_cases hp : p = 0
  · subst p
    rw [zeroWeight, Nat.div_self (Fintype.card_pos), ite_eq_left rfl]
  · rw [ite_eq_right hp, Nat.div_eq_of_lt ((bound p hp).trans_lt h)]

theorem consistent (x y Q : ℕ) : x / Q + y / Q ≤ (x + y) / Q :=
  Nat.div_add_div_le_add_div

theorem clip {L R x y z : ℕ} (h : x + y ≤ z) :
    min x L + min y R ≤ min z (L+R) := by omega

theorem slack {Z U e m Q : ℕ} (pos : 0<Q)
    (lower : Z*Q ≤ U) (upper : U ≤ Z*Q + e*m) :
    Z ≤ U / Q ∧ U / Q ≤ Z + e*m / Q := by
  constructor
  · exact (Nat.le_div_iff_mul_le pos).mpr lower
  · have r := Nat.div_le_div_right (c:=Q) upper
    rw [Nat.add_comm (Z*Q), Nat.add_mul_div_right _ _ pos, Nat.add_comm (_ / Q) Z] at r
    exact r

-- Words from last bit to first. Recursive form allows independent triangular
-- masks in the two children. A degree d polynomial in triangular coordinates
-- has this form by grouping the terms containing the last transformed bit.
abbrev Answer := List Bool → Bool
def Skew : ℕ → ℕ → Answer → Prop
  | 0, _, _ => True
  | _ + 1, 0, f => ∃ c, ∀ w, f w = c
  | n + 1, d + 1, f => ∃ a b mask : Answer,
      Skew n (d+1) a ∧ Skew n d b ∧
      ∀ x w, f (x::w) = (a w ^^ ((x ^^ mask w) && b w))

def ones (w : List Bool) := w.count true

theorem triangular (n d : ℕ) (f : Answer) (h : Skew n d f)
    (z : ∀ w, w.length = n → ones w ≤ d → f w = false) :
    ∀ w, w.length = n → f w = false := by
  induction n generalizing d f with
  | zero =>
    intro w hw
    cases w with
    | nil => exact z [] rfl (Nat.zero_le d)
    | cons => simp at hw
  | succ n ih =>
    cases d with
    | zero =>
      rw [Skew] at h
      obtain ⟨c,hc⟩ := h
      have hc' := z (List.replicate (n+1) false) (by simp) (by simp [ones,List.count_replicate])
      intro w _
      rw [hc w, ← hc (List.replicate (n+1) false), hc']
    | succ d =>
      rw [Skew] at h
      obtain ⟨a,b,m,ha,hb,dec⟩ := h
      have B : ∀ w : List Bool, w.length=n → b w=false := by
        apply ih d b hb
        intro w hw ow
        have s := z (false::w) (by simp [hw]) (by simp [ones] at ow ⊢; omega)
        have t := z (true::w) (by simp [hw]) (by simp [ones] at ow ⊢; omega)
        rw [dec] at s t
        cases hp : b w <;> cases hx : m w <;> cases hy : a w <;>
          simp_all only [Bool.and_true, Bool.and_false,
            Bool.xor_false, Bool.xor_true, Bool.not_true, Bool.not_false,
            Bool.true_eq_false]
      have A : ∀ w : List Bool, w.length=n → a w=false := by
        apply ih (d+1) a ha
        intro w hw ow
        have s := z (false::w) (by simp [hw]) (by simpa [ones] using ow)
        simpa [dec,B w hw] using s
      intro w hw
      cases w with
      | nil => simp at hw
      | cons x w =>
        have hn : w.length=n := by simpa using hw
        simp [dec,A w hn,B w hn]

#print axioms pair
#print axioms cancel
#print axioms zeroWeight
#print axioms bound
#print axioms leaf
#print axioms consistent
#print axioms clip
#print axioms slack
#print axioms triangular
end PacketQuadratic
