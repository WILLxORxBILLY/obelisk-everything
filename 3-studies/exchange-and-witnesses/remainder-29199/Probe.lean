import Obelisk
import Mathlib.Order.ModularLattice
namespace Remainder
variable {L : Type} [Lattice L]

theorem forced (f : L → L → L) (left : ∀ a b, a ≤ f a b)
    (right : ∀ a b, b ≤ f a b) (same : ∀ a, f a a = a)
    (mono : ∀ a b c d, a ≤ c → b ≤ d → f a b ≤ f c d) (a b : L) :
    f a b = a ⊔ b := by
  apply le_antisymm _ (sup_le (left a b) (right a b))
  exact (mono a b (a ⊔ b) (a ⊔ b) le_sup_left le_sup_right).trans (same _).le

theorem safe {x z : L} (h : x < z) :
    (∀ t, x ≤ t → t ≤ z → t = x ∨ t = z) ↔
    ∀ y, x ⊔ y ≠ z ⊔ y → x ⊓ y = z ⊓ y := by
  constructor
  · intro c y diff
    rcases c (x ⊔ z ⊓ y) le_sup_left (sup_le h.le inf_le_left) with e|e
    · exact le_antisymm (inf_le_inf_right _ h.le)
        (le_inf (le_sup_right.trans e.le) inf_le_right)
    · exfalso
      apply diff
      exact le_antisymm (sup_le_sup_right h.le _)
        (sup_le (e.ge.trans (sup_le_sup_left inf_le_right x)) le_sup_right)
  · intro c t a b
    by_cases e : t = z
    · exact Or.inr e
    left
    have d : x ⊔ t ≠ z ⊔ t := by rwa [sup_eq_right.mpr a, sup_eq_left.mpr b]
    simpa [inf_eq_left.mpr a, inf_eq_right.mpr b, eq_comm] using c t d

theorem cancel_iff : IsModularLattice L ↔
    ∀ x z y : L, x ≤ z → x ⊔ y = z ⊔ y → x ⊓ y = z ⊓ y → x = z := by
  constructor
  · intro inst x z y h j m
    exact eq_of_le_of_inf_le_of_le_sup h (m.ge.trans inf_le_left) (le_sup_left.trans j.ge)
  · intro c
    constructor
    intro x y z h
    have r : x ⊔ (y ⊓ z) ≤ (x ⊔ y) ⊓ z :=
      le_inf (sup_le_sup_left inf_le_left _) (sup_le h inf_le_right)
    apply le_of_eq
    symm
    apply c _ _ y r
    · exact le_antisymm (sup_le_sup_right r _)
        (sup_le (inf_le_left.trans (sup_le_sup_right le_sup_left _)) le_sup_right)
    · exact le_antisymm (inf_le_inf_right _ r)
        (le_inf ((le_inf inf_le_right (inf_le_left.trans inf_le_right)).trans le_sup_right) inf_le_right)

theorem decode {Z : Type} (f : L × L → Z)
    (down : ∀ a b, f (a,b) = f (a ⊓ b,a ⊓ b)) :
    let read := fun p : L × L => p.1 ⊓ p.2
    ∃ d : {v // ∃ p, read p = v} → Z, ∀ p, d ⟨read p,p,rfl⟩ = f p := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  rintro ⟨a,b⟩ ⟨c,d⟩ (e : a ⊓ b = c ⊓ d)
  rw [down a b, down c d, e]

#print axioms forced
#print axioms safe
#print axioms cancel_iff
#print axioms decode
end Remainder

namespace Remainder
variable {L : Type} [Lattice L]
theorem contexts {x z w : L} (h : x ≤ w) (h' : x ≤ z) :
    (∀ y, x ⊔ y ≠ z ⊔ y → x ⊔ y ≠ w ⊔ y) ↔ z ≤ w := by
  constructor
  · intro f
    have e : x ⊔ w = z ⊔ w := by
      by_contra d
      exact f w d (by rw [sup_eq_right.mpr h, sup_idem])
    exact le_sup_left.trans (e.ge.trans (sup_eq_right.mpr h).le)
  · intro l y d e
    exact d (le_antisymm (sup_le_sup_right h' _) ((sup_le_sup_right l _).trans e.ge))

def Elementary (x z : L) := x < z ∧ ∀ t, x ≤ t → t ≤ z → t = x ∨ t = z

variable [WellFoundedLT L] [WellFoundedGT L] [IsModularLattice L]
theorem descend {Z : Type} (g : L → Z) (y : L)
    (step : ∀ x z, Elementary x z → x ⊔ y ≠ z ⊔ y → g x = g z)
    (z : L) : g z = g (z ⊓ y) := by
  induction z using WellFounded.induction (show WellFounded ((· < ·) : L → L → Prop) from wellFounded_lt) with
  | h z ih =>
    rcases (inf_le_left : z ⊓ y ≤ z).eq_or_lt with e|l
    · exact congrArg g e.symm
    obtain ⟨x, ⟨m,n⟩, top⟩ := wellFounded_gt.has_min {t | z ⊓ y ≤ t ∧ t < z}
      ⟨z ⊓ y, le_rfl, l⟩
    have edge : Elementary x z := by
      refine ⟨n, ?_⟩
      intro t a b
      rcases a.eq_or_lt with r|r
      · exact Or.inl r.symm
      rcases b.eq_or_lt with s|s
      · exact Or.inr s
      exact (top t ⟨m.trans a,s⟩ r).elim
    have same : x ⊓ y = z ⊓ y := le_antisymm (inf_le_inf_right _ n.le) (le_inf m inf_le_right)
    have diff : x ⊔ y ≠ z ⊔ y := fun e =>
      n.ne (cancel_iff.mp inferInstance x z y n.le e same)
    exact (step x z edge diff).symm.trans ((ih x n).trans (congrArg g same))

theorem complete {Z : Type} (f : L × L → Z)
    (step : ∀ x z y, Elementary x z → x ⊔ y ≠ z ⊔ y →
      f (x,y) = f (z,y) ∧ f (y,x) = f (y,z)) :
    let read := fun p : L × L => p.1 ⊓ p.2
    ∃ d : {v // ∃ p, read p = v} → Z, ∀ p, d ⟨read p,p,rfl⟩ = f p := by
  apply decode
  intro a b
  have e := descend (fun u => f (u,b)) b (fun x z h d => (step x z b h d).1) a
  have k := descend (fun u => f (a ⊓ b,u)) (a ⊓ b) (fun x z h d => (step x z _ h d).2) b
  rw [inf_eq_right.mpr (inf_le_right : a ⊓ b ≤ b)] at k
  exact e.trans k
#print axioms contexts
#print axioms descend
#print axioms complete
end Remainder

namespace Remainder
theorem positivity_sum (A B : Type) :
    Nonempty (Sum A B) ↔ Nonempty A ∨ Nonempty B := by
  constructor
  · rintro ⟨a|b⟩
    · exact Or.inl ⟨a⟩
    · exact Or.inr ⟨b⟩
  · intro h
    exact h.elim (Nonempty.map Sum.inl) (Nonempty.map Sum.inr)
theorem positivity_product (A B : Type) :
    Nonempty (A × B) ↔ Nonempty A ∧ Nonempty B := by
  constructor
  · rintro ⟨a,b⟩
    exact ⟨⟨a⟩,⟨b⟩⟩
  · rintro ⟨⟨a⟩,⟨b⟩⟩
    exact ⟨(a,b)⟩

variable {L : Type} [Lattice L]
theorem union_read (a b t : L) :
    ¬ a ⊔ b ≤ t ↔ (¬ a ≤ t) ∨ (¬ b ≤ t) := by
  classical
  rw [sup_le_iff, not_and_or]

theorem no_further (L : Type) [Nonempty L] [Subsingleton L] :
    ¬ ∃ x y : L, x ≠ y := by
  rintro ⟨x,y,h⟩
  exact h (Subsingleton.elim _ _)
#print axioms positivity_sum
#print axioms positivity_product
#print axioms union_read
#print axioms no_further
end Remainder
