import Mathlib.Algebra.BigOperators.Ring
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Finset.SymmDiff
import Mathlib.Data.Real.Basic
import Mathlib.Tactic
/-! # How much of everything is other to a region. Lean 4.15.0, Mathlib. Agent-written, Dec 30, 2026. (CHAIN step 190)
A net with finitely many places. A meaning is a set of places; two are other when they have an odd number in common. A thing that joins p and q means {p, q}. A region is a set of places A.
P p q is the weight of all things that join p and q; any weights will do, the same both ways.
1. `other_to`: a thing is other to A just when one of its ends is in A and one is not. 2. `turned`: so the turn by A changes just these.
3. `same_outside`: a region and all the rest have the same C. 4. `what_joins`: C (A + B) + C (B + D) = C B + C (A + B + D) + 2 x what joins A with D. So 5. `shares`: C B + C (A + B + D) is never more.
6. `by_steps`: on a net alike in every place, C A is the sum over all steps d of the weight of d, times the number of places of A from which d leads out.
7. `just_adds`: what A shares with B and D together, C A + C (B + D) - C (all three), is the sum of what it shares with each. -/
open Finset
namespace OtherToARegion
set_option linter.unusedSectionVars false
variable {V : Type*} [DecidableEq V]
def other (m n : Finset V) : Prop := (m ∩ n).card % 2 = 1
instance (m n : Finset V) : Decidable (other m n) := by unfold other; infer_instance
/-- the register's turn of m by a (F18): m + a if they are other, and m if not -/
def turn (a m : Finset V) : Finset V := if other m a then symmDiff m a else m
/-- **1.** -/
theorem other_to {p q : V} (ne : p ≠ q) (A : Finset V) : other {p, q} A ↔ (p ∈ A ∧ q ∉ A) ∨ (p ∉ A ∧ q ∈ A) := by
  unfold other
  by_cases hp : p ∈ A <;> by_cases hq : q ∈ A
  · have : ({p, q} : Finset V) ∩ A = {p, q} := inter_eq_left.2 (by intro x hx; rcases mem_insert.1 hx with rfl | h; exact hp; rw [mem_singleton.1 h]; exact hq)
    rw [this, card_pair ne]; simp [hp, hq]
  · have : ({p, q} : Finset V) ∩ A = {p} := by
      ext x; simp only [mem_inter, mem_insert, mem_singleton]; constructor
      · rintro ⟨rfl | rfl, h⟩; rfl; exact absurd h hq
      · rintro rfl; exact ⟨Or.inl rfl, hp⟩
    rw [this, card_singleton]; simp [hp, hq]
  · have : ({p, q} : Finset V) ∩ A = {q} := by
      ext x; simp only [mem_inter, mem_insert, mem_singleton]; constructor
      · rintro ⟨rfl | rfl, h⟩; exact absurd h hp; rfl
      · rintro rfl; exact ⟨Or.inr rfl, hq⟩
    rw [this, card_singleton]; simp [hp, hq]
  · have : ({p, q} : Finset V) ∩ A = ∅ := by
      ext x; simp only [mem_inter, mem_insert, mem_singleton, not_mem_empty, iff_false]; rintro ⟨rfl | rfl, h⟩; exact hp h; exact hq h
    rw [this]; simp [hp, hq]
/-- **2.** -/
theorem turned {p q : V} (ne : p ≠ q) {A : Finset V} (hA : A.Nonempty) : turn A {p, q} ≠ {p, q} ↔ (p ∈ A ∧ q ∉ A) ∨ (p ∉ A ∧ q ∈ A) := by
  rw [← other_to ne]; unfold turn; split_ifs with h
  · refine ⟨fun _ => h, fun _ e => ?_⟩
    have : A = ∅ := by simpa [bot_eq_empty] using symmDiff_eq_left.1 e
    exact hA.ne_empty this
  · simp [h]
/-- what joins A with B, and what is other to A -/
def join (P : V → V → ℝ) (A B : Finset V) : ℝ := ∑ p ∈ A, ∑ q ∈ B, P p q
variable [Fintype V]
def C (P : V → V → ℝ) (A : Finset V) : ℝ := join P A Aᶜ
variable {P : V → V → ℝ}
theorem join_swap (sym : ∀ p q, P p q = P q p) (A B : Finset V) : join P A B = join P B A := by unfold join; rw [sum_comm]; exact sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => sym _ _
theorem join_left {A B : Finset V} (h : Disjoint A B) (D : Finset V) : join P (A ∪ B) D = join P A D + join P B D := by unfold join; rw [sum_union h]
theorem join_right {B D : Finset V} (h : Disjoint B D) (A : Finset V) : join P A (B ∪ D) = join P A B + join P A D := by unfold join; rw [← sum_add_distrib]; exact sum_congr rfl fun _ _ => sum_union h
/-- **3.** -/
theorem same_outside (sym : ∀ p q, P p q = P q p) (A : Finset V) : C P Aᶜ = C P A := by unfold C; rw [compl_compl, join_swap sym]
/-- all outside U is W and what is outside both -/
theorem rest {U W : Finset V} (h : Disjoint U W) : Uᶜ = W ∪ (U ∪ W)ᶜ := by
  ext x; have k : x ∈ U → x ∉ W := fun a => disjoint_left.1 h a; simp only [mem_compl, mem_union]; tauto
theorem outside {U W : Finset V} (h : U ⊆ W) : Disjoint U Wᶜ := disjoint_left.2 fun _ hx k => (mem_compl.1 k) (h hx)
/-- **4.** -/
theorem what_joins (sym : ∀ p q, P p q = P q p) {A B D : Finset V} (h1 : Disjoint A B) (h2 : Disjoint B D) (h3 : Disjoint A D) :
    C P (A ∪ B) + C P (B ∪ D) = C P B + C P (A ∪ B ∪ D) + 2 * join P A D := by
  have eA : Disjoint A (A ∪ B ∪ D)ᶜ := outside (subset_union_left.trans subset_union_left)
  have eB : Disjoint B (A ∪ B ∪ D)ᶜ := outside (subset_union_right.trans subset_union_left)
  have eD : Disjoint D (A ∪ B ∪ D)ᶜ := outside subset_union_right
  have d4 : Disjoint (A ∪ B) D := disjoint_union_left.2 ⟨h3, h2⟩
  have c1 : (A ∪ B)ᶜ = D ∪ (A ∪ B ∪ D)ᶜ := rest d4
  have c2 : (B ∪ D)ᶜ = A ∪ (A ∪ B ∪ D)ᶜ := by
    have := rest (show Disjoint (B ∪ D) A from disjoint_union_left.2 ⟨h1.symm, h3.symm⟩); rwa [show B ∪ D ∪ A = A ∪ B ∪ D by rw [union_comm, union_assoc]] at this
  have c3 : Bᶜ = A ∪ (D ∪ (A ∪ B ∪ D)ᶜ) := by
    have := rest (show Disjoint B (A ∪ D) from disjoint_union_right.2 ⟨h1.symm, h2⟩); rwa [show B ∪ (A ∪ D) = A ∪ B ∪ D by rw [← union_assoc, union_comm B A], union_assoc] at this
  have d3 : Disjoint A (D ∪ (A ∪ B ∪ D)ᶜ) := disjoint_union_right.2 ⟨h3, eA⟩
  obtain ⟨E, hE⟩ : ∃ E, E = (A ∪ B ∪ D)ᶜ := ⟨_, rfl⟩
  rw [← hE] at eA eB eD c1 c2 c3 d3
  have k1 : C P (A ∪ B) = join P A D + join P A E + (join P B D + join P B E) := by unfold C; rw [c1, join_left h1, join_right eD, join_right eD]
  have k2 : C P (B ∪ D) = join P B A + join P B E + (join P D A + join P D E) := by unfold C; rw [c2, join_left h2, join_right eA, join_right eA]
  have k3 : C P B = join P B A + (join P B D + join P B E) := by unfold C; rw [c3, join_right d3, join_right eD]
  have k4 : C P (A ∪ B ∪ D) = join P A E + join P B E + join P D E := by unfold C; rw [← hE, join_left d4, join_left h1]
  rw [k1, k2, k3, k4, join_swap sym D A]; ring
/-- what two regions share: C A + C B - C (A + B) -/
def shared (P : V → V → ℝ) (A B : Finset V) : ℝ := C P A + C P B - C P (A ∪ B)
/-- it is twice what joins them -/
theorem shared_is (sym : ∀ p q, P p q = P q p) {A B : Finset V} (h : Disjoint A B) : shared P A B = 2 * join P A B := by
  have := what_joins sym (disjoint_empty_right A) (disjoint_empty_left B) h
  have z : C P (∅ : Finset V) = 0 := by unfold C join; simp
  simp only [union_empty, empty_union, z] at this; unfold shared; linarith
/-- **7. It just adds up:** what A shares with B and D together is what it shares with each. Nothing in it but pairs. -/
theorem just_adds (sym : ∀ p q, P p q = P q p) {A B D : Finset V} (h1 : Disjoint A B) (h2 : Disjoint B D) (h3 : Disjoint A D) : shared P A (B ∪ D) = shared P A B + shared P A D := by
  rw [shared_is sym (disjoint_union_right.2 ⟨h1, h3⟩), shared_is sym h1, shared_is sym h3, join_right h2]; ring
/-- **5.** -/
theorem shares (sym : ∀ p q, P p q = P q p) (pos : ∀ p q, 0 ≤ P p q) {A B D : Finset V} (h1 : Disjoint A B) (h2 : Disjoint B D) (h3 : Disjoint A D) :
    C P B + C P (A ∪ B ∪ D) ≤ C P (A ∪ B) + C P (B ∪ D) := by
  rw [what_joins sym h1 h2 h3]; have : 0 ≤ join P A D := sum_nonneg fun _ _ => sum_nonneg fun _ _ => pos _ _; linarith
/-- **6.** -/
theorem by_steps {G : Type*} [AddCommGroup G] [Fintype G] [DecidableEq G] (W : G → ℝ) (A : Finset G) : C (fun p q => W (q - p)) A = ∑ d, W d * ((A.filter fun p => p + d ∉ A).card : ℝ) := by
  unfold C join
  have : ∀ p ∈ A, ∑ q ∈ Aᶜ, W (q - p) = ∑ d, if p + d ∉ A then W d else 0 := fun p _ => by
    rw [← sum_filter]; refine sum_nbij' (fun q => q - p) (fun d => p + d) ?_ ?_ ?_ ?_ ?_ <;> intro x hx <;> simp_all
  rw [sum_congr rfl this, sum_comm]; refine sum_congr rfl fun d _ => ?_
  rw [← sum_filter, sum_const, nsmul_eq_mul, mul_comm]
end OtherToARegion
#print axioms OtherToARegion.other_to
#print axioms OtherToARegion.turned
#print axioms OtherToARegion.same_outside
#print axioms OtherToARegion.what_joins
#print axioms OtherToARegion.shares
#print axioms OtherToARegion.by_steps
#print axioms OtherToARegion.just_adds
