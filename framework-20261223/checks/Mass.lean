import Mathlib.LinearAlgebra.LinearIndependent
import Mathlib.LinearAlgebra.BilinearForm.Basic
import Mathlib.Data.Real.Basic
import Mathlib.Tactic
/-! # What a mass is. Lean 4.15.0, Mathlib. Agent-written, Jan 2, 2027. (CHAIN step 374)
A thing that goes by the way w in one beat goes along the link (w, 1). News: pulls on links. Balanced at a place: pulls times links, outward, add up to nothing.
1. `balanced_iff`   if each thing pulls by one on its link, the news at a place is balanced if and only if the number of things and the sum of their ways stay.
2. `along_the_link` if an act between two places gives a to the one and takes it from the other, a pull q on the link b between them balances both if and only if a is q times b.
3. `one_weight`     let a thing with the way w pull by f w. Let the news be balanced in every act of two things that keeps number and sum. Then f is one and the same for e, -e, g, -g and 0, if e and g do not lie on one line.
4. `law_asks_it`    a law that is alike both ways and does not notice moves of points has an answer only for news that is balanced. So it lets matter do nothing but such acts. -/
namespace Mass
/-- what goes out less what came in, each along its link -/
def news {W : Type*} [AddCommGroup W] (came went : List W) : W × ℤ := (went.map fun w => (w, (1 : ℤ))).sum - (came.map fun w => (w, (1 : ℤ))).sum
theorem sum_links {W : Type*} [AddCommGroup W] : ∀ l : List W, (l.map fun w => (w, (1 : ℤ))).sum = (l.sum, (l.length : ℤ))
  | [] => rfl
  | w :: l => by rw [List.map_cons, List.sum_cons, sum_links l]; ext <;> simp [add_comm]
theorem balanced_iff {W : Type*} [AddCommGroup W] (came went : List W) : news came went = 0 ↔ went.length = came.length ∧ went.sum = came.sum := by
  unfold news; rw [sum_links, sum_links, sub_eq_zero, Prod.ext_iff]; simp only [Nat.cast_inj]; exact and_comm
theorem along_the_link {W : Type*} [AddCommGroup W] (a b : W) (q : ℤ) : (a + (-q) • b = 0 ∧ -a + (-q) • (-b) = 0) ↔ a = q • b := by
  constructor
  · rintro ⟨h, _⟩; rw [neg_smul, ← sub_eq_add_neg, sub_eq_zero] at h; exact h
  · rintro rfl; constructor <;> simp
theorem one_weight {W : Type*} [AddCommGroup W] [Module ℝ W] (e g : W) (ind : LinearIndependent ℝ ![e, g]) (f : W → ℝ)
    (kept : ∀ u v u' v' : W, u + v = u' + v' → f u • (u, (1 : ℝ)) + f v • (v, (1 : ℝ)) = f u' • (u', (1 : ℝ)) + f v' • (v', (1 : ℝ))) :
    f (-e) = f e ∧ f g = f e ∧ f (-g) = f e ∧ f 0 = f e := by
  have h := kept e (-e) g (-g) (by simp); have k := kept e (-e) 0 0 (by simp)
  rw [Prod.ext_iff] at h k
  have h1 : (f e - f (-e)) • e + (-(f g - f (-g))) • g = 0 := by
    have := h.1; simp only [Prod.fst_add, Prod.smul_fst, smul_neg] at this
    have z : (f e - f (-e)) • e - (f g - f (-g)) • g = 0 := by rw [sub_smul, sub_smul]; rw [sub_eq_zero]; simpa [sub_eq_add_neg] using this
    rw [neg_smul, ← sub_eq_add_neg]; exact z
  have i := LinearIndependent.pair_iff.1 ind _ _ h1
  have h2 := h.2; have k2 := k.2
  simp only [Prod.snd_add, Prod.smul_snd, smul_eq_mul, mul_one] at h2 k2
  refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith [i.1, i.2]
theorem law_asks_it {E : Type*} [AddCommGroup E] [Module ℝ E] (L : LinearMap.BilinForm ℝ E) (sym : ∀ x y, L x y = L y x) (τ : E →ₗ[ℝ] ℝ) (m : E) (move : ∀ x, L m x = 0) (answer : ∃ s, ∀ x, L s x = τ x) : τ m = 0 := by
  obtain ⟨s, h⟩ := answer; rw [← h m, sym, move]
end Mass
#print axioms Mass.balanced_iff
#print axioms Mass.along_the_link
#print axioms Mass.one_weight
#print axioms Mass.law_asks_it
