import Mathlib.Algebra.Group.Units.Equiv
import Mathlib.Data.Nat.Cast.Field
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.Group.Equiv.Defs
import Mathlib.Algebra.Field.Defs

/-! Coefficient-level consequences of a signed interchange law.
No associativity, positivity, scheduling or event counts enter the support theorem.
The last section gives a separate finite character-table lemma on a central subspace. -/
set_option autoImplicit false
namespace ParticipationCenter

variable {V F : Type} [AddCommGroup V] [Field F] [CharZero F]

structure Signed (V F : Type) [AddCommGroup V] [Field F] where
  other : V → V → Bool
  self : ∀ x : V, x + x = 0
  alt : ∀ x, other x x = false
  symm : ∀ x y, other x y = other y x
  add : ∀ x y z, other x (y+z) = xor (other x y) (other x z)
  c : V → V → F
  nz : ∀ x y, c x y ≠ 0
  flip : ∀ x y, c x y = if other x y then -c y x else c y x

variable (s : Signed V F) (A : V → Prop)

def Cyclic (t : V → F) : Prop :=
  ∀ a, A a → ∀ x, s.c a x * t (a+x) = s.c x a * t (x+a)

def Silent (w : V) : Prop := ∀ a, A a → s.other a w = false

omit [CharZero F] in
theorem silent_zero : Silent s A 0 := by
  intro a _
  rw [← s.self a]
  rw [s.add, s.alt]
  rfl

theorem cyclic_iff (t : V → F) :
    Cyclic s A t ↔ ∀ w, t w ≠ 0 → Silent s A w := by
  constructor
  · intro h w hw a ha
    have e := h a ha (a+w)
    rw [add_comm (a+w) a, ← add_assoc, s.self, zero_add] at e
    by_cases hb : s.other a w = false
    · exact hb
    · have ho : s.other a w = true := by simpa using hb
      rw [s.flip a (a+w), s.add, s.alt, ho, Bool.false_xor, ite_eq_left rfl, neg_mul] at e
      have h2 : (2 : F) * (s.c (a+w) a * t w) = 0 := by
        rw [two_mul, ← neg_eq_iff_add_eq_zero]
        exact e
      exact False.elim (mul_ne_zero (show (2 : F) ≠ 0 by exact_mod_cast (show (2 : ℕ) ≠ 0 by decide)) (mul_ne_zero (s.nz _ _) hw) h2)
  · intro h a ha x
    rw [add_comm x a]
    by_cases hz : t (a+x) = 0
    · rw [hz, mul_zero, mul_zero]
    · have e := h (a+x) hz a ha
      rw [s.add, s.alt, Bool.false_xor] at e
      rw [s.flip a x, e]
      rfl

open Classical in
noncomputable def unitRead (w : V) : F := if w = 0 then 1 else 0

theorem unique_iff :
    (∀ t : V → F, t 0 = 1 → Cyclic s A t → t = unitRead) ↔
    (∀ w, Silent s A w → w = 0) := by
  classical
  constructor
  · intro h w hw
    let t := fun x : V => if x = 0 ∨ x = w then (1 : F) else 0
    have ht : Cyclic s A t := by
      apply (cyclic_iff s A _).mpr
      intro x hx
      have eq : x = 0 ∨ x = w := by
        by_contra hn
        exact hx (ite_eq_right hn)
      rcases eq with rfl | rfl
      · exact silent_zero s A
      · exact hw
    have hu := congrFun (h t (by simp [t]) ht) w
    by_contra hn
    simp [t, unitRead, hn] at hu
  · intro h t ht hc
    funext w
    by_cases hz : w = 0
    · simp [hz, ht, unitRead]
    · have hw : t w = 0 := by
        by_contra hn
        exact hz (h w ((cyclic_iff s A _).mp hc w hn))
      simp [unitRead, hz, hw]

theorem unit_cyclic : Cyclic s A unitRead := by
  classical
  apply (cyclic_iff s A _).mpr
  intro w hw
  by_cases hz : w = 0
  · rw [hz]
    exact silent_zero s A
  · exact False.elim (hw (ite_eq_right hz))

/-- A live subspace W and a single new actor a. -/
def enlarge (W : V → Prop) (a x : V) : Prop := W x ∨ ∃ y, W y ∧ x = a+y

omit [CharZero F] in
theorem exposed (W : V → Prop) (a r : V) (hr : W r) (hs : Silent s W r)
    (ha : s.other a r = true) (x : V) :
    (enlarge W a x ∧ Silent s (enlarge W a) x) ↔
      W x ∧ Silent s W x ∧ s.other a x = false := by
  constructor
  · rintro ⟨hx,h⟩
    have hw : W x := by
      rcases hx with hx | ⟨y,hy,rfl⟩
      · exact hx
      · have e := h r (Or.inl hr)
        rw [s.add, s.symm r a, ha, s.symm r y, hs y hy] at e
        contradiction
    have ht := h (a+x) (Or.inr ⟨x,hw,rfl⟩)
    rw [s.symm, s.add, s.alt, Bool.xor_false, s.symm] at ht
    exact ⟨hw, fun y hy => h y (Or.inl hy), ht⟩
  · rintro ⟨hx,h,hax⟩
    refine ⟨Or.inl hx, ?_⟩
    rintro y (hy | ⟨z,hz,rfl⟩)
    · exact h y hy
    · rw [s.symm, s.add, s.symm x a, hax, s.symm x z, h z hz]
      rfl

end ParticipationCenter
#print axioms ParticipationCenter.cyclic_iff
#print axioms ParticipationCenter.unique_iff
#print axioms ParticipationCenter.unit_cyclic
#print axioms ParticipationCenter.exposed

namespace ParticipationCenter

variable {R I F : Type} [AddCommGroup R] [Fintype R] [Fintype I] [Field F] [CharZero F]
open Finset

/-- No identification of R with its dual I is needed.
The table consists of distinct binary characters. -/
structure Table (R I F : Type) [AddCommGroup R] [Field F] where
  c : I → R → F
  mul : ∀ i x y, c i (x + y) = c i x * c i y
  sq : ∀ i x, c i x * c i x = 1
  sep : ∀ i j, i ≠ j → ∃ x, c i x * c j x = -1

variable (d : Table R I F)

/-- Central coefficients resulting from a sector mass vector p. -/
def moment (p : I → F) (x : R) : F := ∑ i, d.c i x * p i

omit [Fintype I] in
theorem cancel (i j : I) (ne : i ≠ j) : ∑ x, d.c i x * d.c j x = 0 := by
  obtain ⟨u,hu⟩ := d.sep i j ne
  have e := Equiv.sum_comp (Equiv.addLeft u) (fun x => d.c i x * d.c j x)
  have row (x : R) : d.c i (Equiv.addLeft u x) * d.c j (Equiv.addLeft u x) =
      -(d.c i x * d.c j x) := by
    change d.c i (u+x) * d.c j (u+x) = _
    rw [d.mul, d.mul, mul_mul_mul_comm, hu, neg_one_mul]
  simp only [row, sum_neg_distrib] at e
  have z2 : (2 : F) ≠ 0 := by exact_mod_cast (show (2 : ℕ) ≠ 0 by decide)
  apply (mul_eq_zero.mp (show (2 : F) * (∑ x, d.c i x * d.c j x) = 0 from ?_)).resolve_left z2
  rw [two_mul, ← neg_eq_iff_add_eq_zero]
  exact e

theorem recover (p : I → F) (i : I) :
    (∑ x, d.c i x * moment d p x) = Fintype.card R * p i := by
  classical
  unfold moment
  simp only [mul_sum]
  rw [sum_comm]
  have row (j : I) : (∑ x, d.c i x * (d.c j x * p j)) =
      if i = j then (Fintype.card R : F) * p j else 0 := by
    simp_rw [← mul_assoc, ← sum_mul]
    split
    · next eq => subst j; simp [d.sq]
    · next ne => rw [cancel d _ _ ne, zero_mul]
  simp_rw [row]
  exact Fintype.sum_ite_eq i _

/-- e multiplies each character by the new actor's sign on R.
The detected moments vanish exactly when paired masses agree. -/
theorem balance (p : I → F) (e : I ≃ I) (seen : R → Bool)
    (twist : ∀ i x, d.c (e i) x = if seen x then -d.c i x else d.c i x) :
    (∀ x, seen x = true → moment d p x = 0) ↔ ∀ i, p (e i) = p i := by
  constructor
  · intro hz i
    have hn : (Fintype.card R : F) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
    apply mul_left_cancel₀ hn
    rw [← recover d, ← recover d]
    apply sum_congr rfl
    intro x _
    rw [twist]
    split
    · next h => rw [hz x h, mul_zero, mul_zero]
    · rfl
  · intro hp x hx
    have h := Equiv.sum_comp e (fun i => d.c i x * p i)
    simp only [twist, hx, ite_true, hp, neg_mul, sum_neg_distrib] at h
    have z2 : (2 : F) ≠ 0 := by exact_mod_cast (show (2 : ℕ) ≠ 0 by decide)
    apply (mul_eq_zero.mp (show (2 : F) * moment d p x = 0 from ?_)).resolve_left z2
    rw [two_mul, ← neg_eq_iff_add_eq_zero]
    exact h

end ParticipationCenter
#print axioms ParticipationCenter.cancel
#print axioms ParticipationCenter.recover
#print axioms ParticipationCenter.balance

namespace ParticipationCenter
variable {V F : Type} [AddCommGroup V] [Field F] [CharZero F]
  (s : Signed V F) (W L : V → Prop)

def OnWords (t : V → F) : Prop :=
  ∀ a, W a → ∀ x, W x → s.c a x * t (a+x) = s.c x a * t (x+a)

/-- Coefficient cyclicity tested only inside the live subspace. -/
theorem internal_iff (closed : ∀ a x, W a → W x → W (a+x)) (t : V → F) :
    OnWords s W t ↔ ∀ w, W w → t w ≠ 0 → Silent s W w := by
  classical
  let u := fun x => if W x then t x else 0
  constructor
  · intro h w hw hn
    have hu : Cyclic s W u := by
      intro a ha x
      by_cases hwx : W (a+x)
      · have hx := closed a (a+x) ha hwx
        rw [← add_assoc, s.self, zero_add] at hx
        simpa only [u, ite_eq_left hwx, ite_eq_left (closed x a hx ha)] using h a ha x hx
      · rw [add_comm x a]
        simp [u, hwx]
    apply (cyclic_iff s W u).mp hu w
    simpa [u, hw] using hn
  · intro h a ha x hx
    rw [add_comm x a]
    by_cases hz : t (a+x) = 0
    · rw [hz, mul_zero, mul_zero]
    · have e := h (a+x) (closed a x ha hx) hz a ha
      rw [s.add, s.alt, Bool.false_xor] at e
      rw [s.flip a x, e]
      rfl

/-- Existence of a cyclic extension of scalar coefficients. Positivity of
the zero extension in the unitary algebra is a separate coset argument. -/
theorem extend_iff (closed : ∀ a x, W a → W x → W (a+x))
    (large : ∀ a x, L a → L x → L (a+x)) (sub : ∀ x, W x → L x)
    (t : V → F) (old : OnWords s W t) :
    (∃ u, OnWords s L u ∧ ∀ x, W x → u x = t x) ↔
      ∀ w, W w → Silent s W w → ¬Silent s L w → t w = 0 := by
  classical
  constructor
  · rintro ⟨u,hu,h⟩ w hw _ hn
    by_contra nz
    apply hn
    apply (internal_iff s L large u).mp hu w (sub w hw)
    rw [h w hw]
    exact nz
  · intro h
    refine ⟨fun x => if W x then t x else 0, ?_, fun x hx => ite_eq_left hx⟩
    apply (internal_iff s L large _).mpr
    intro w _ hw
    by_cases hW : W w
    · rw [ite_eq_left hW] at hw
      by_contra hn
      exact hw (h w hW ((internal_iff s W closed t).mp old w hW hw) hn)
    · exact False.elim (hw (ite_eq_right hW))
end ParticipationCenter
#print axioms ParticipationCenter.internal_iff
#print axioms ParticipationCenter.extend_iff
