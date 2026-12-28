import Obelisk
import Obelisk.Readings.Continuations
import Mathlib.Data.Fintype.Card
import Mathlib.Tactic.Linarith

namespace SpanStudy
/-- A conditional parity that can be decoded from a constant read prevents coverage. -/
theorem parity_loss {X W : Type} (word : X → W) (p : X → Bool) (w : W)
    (d : {b // ∃ _ : {x // word x = w}, () = b} → Bool)
    (h : ∀ x : {x // word x = w}, d ⟨(),x,rfl⟩ = p x.val) :
    ¬ Function.Surjective (fun x => (word x,p x)) := by
  intro sur
  obtain ⟨i,hi⟩ := sur (w,true)
  obtain ⟨j,hj⟩ := sur (w,false)
  have e := (Obelisk.recovery_iff_constant_on_fibres
    (fun _ : {x // word x = w} => ()) (fun x => p x.val)).mp ⟨d,h⟩
  have eq : p i = p j := e ⟨i,congrArg Prod.fst hi⟩ ⟨j,congrArg Prod.fst hj⟩ rfl
  have a : p i = true := congrArg Prod.snd hi
  have b : p j = false := congrArg Prod.snd hj
  simp [a,b] at eq

/-- Positivity of both signed bin counts, with a single small correlation. -/
theorem safe_bin (n b c x y : ℤ) (hn : 0 < n) (hb : -n ≤ b ∧ b ≤ n)
    (hc : -n ≤ c ∧ c ≤ n) (hx : x = 2*n+b) (hy : y = 2*n+c) :
    0 < x ∧ 0 < y := by omega

/-- Two equal negative contributions erase a bin even if two others cancel. -/
theorem lost_bin (n a b c d x : ℤ)
    (ha : a = -n) (hb : b = -n) (h : c+d = 0)
    (hx : x = 2*n+a+b+c+d) : x = 0 := by omega

/-- A plane with many common successes has a short direction and large endpoints. -/
theorem plane_bound (a b c u n x y z w : ℕ)
    (h : a+b+c = 2*u) (lo : 91 ≤ a ∧ 91 ≤ b ∧ 91 ≤ c)
    (hu : u+n ≤ 462) (hn : 250 ≤ n)
    (tot : x+y+z+w = 4*n+2*u) (hi : z+w ≤ 749) :
    (a ≤ 141 ∨ b ≤ 141 ∨ c ≤ 141) ∧ (263 ≤ x ∨ 263 ≤ y) := by omega

/-- If a sign is supported on a half selection, pointwise multiplication
    by its selection sign fixes it. -/
theorem extension {X : Type} (m : X → Prop) (f g : X → ℤ)
    (yes : ∀ x, m x → f x = 1) (no : ∀ x, ¬ m x → g x = 0) :
    ∀ x, f x * g x = g x := by
  intro x
  by_cases h : m x
  · simp [yes x h]
  · simp [no x h]
open ObeliskSearch
theorem future {I P : Type} (E : I → P → Prop) (h : Irredundant E)
    (s t : P → Prop) (same : ∀ i, Hit (E i) s ↔ Hit (E i) t) :
    SameFuture E s t := (memory_iff h s t).mpr same

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms parity_loss
#print axioms safe_bin
#print axioms lost_bin
#print axioms plane_bound
#print axioms extension
#print axioms future
end SpanStudy

namespace SpanStudy
/-- Cancel the positive inlier mass in the character cover inequality. -/
theorem escape {a d p c : ℚ} (ha : 0 < a) (h : a+d = 1)
    (cover : c*a-a*a ≤ p*a*d) : c-1 ≤ (p-1)*d := by
  apply le_of_mul_le_mul_left _ ha
  nlinarith [congrArg (fun x : ℚ => a*x) h]

/-- Sign of one derivative has values -1,0,1. -/
theorem derivative (x y : ℤ) (hx : x = 1 ∨ x = -1) (hy : y = 1 ∨ y = -1) :
    2 * (x-y) ≤ (x-y)*(x-y) := by
  rcases hx with h|h <;> rcases hy with g|g <;> subst x <;> subst y <;> decide

theorem exceptional (t : ℕ) (h : 2^30 < 3150000*t) : 341 ≤ t := by omega

theorem copied_pair {X : Type} (p q : X → Bool) (h : ∀ x, p x = q x) :
    ¬ Function.Surjective (fun x => (p x,q x)) := by
  intro hs
  obtain ⟨x,hx⟩ := hs (true,false)
  have e₁ : p x = true := congrArg Prod.fst hx
  have e₂ : q x = false := congrArg Prod.snd hx
  have e := h x
  simp [e₁,e₂] at e

#print axioms escape
#print axioms derivative
#print axioms exceptional
#print axioms copied_pair
end SpanStudy
