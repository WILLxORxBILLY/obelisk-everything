import Obelisk
import Obelisk.Readings.Continuations
import Mathlib.Tactic.Linarith
import Mathlib.Data.Fintype.Card

namespace FibreCover
/-- Degree bits at vertices 7,8,9 and the three internal triangle edges. -/
theorem coordinates (a b c d e f : Bool) :
    ((a ^^ b ^^ c) ^^ a ^^ b = c) ∧
    ((a ^^ d ^^ e) ^^ a ^^ d = e) ∧
    ((b ^^ d ^^ f) ^^ b ^^ d = f) ∧
    ((a ^^ b ^^ c) ^^ (a ^^ d ^^ e) ^^ (b ^^ d ^^ f) = (c ^^ e ^^ f)) := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> decide

/-- The two proper sums come from the same sign restricted to two halves. -/
theorem split_sums (even odd : ℤ) :
    (even + odd = 0 ∧ even - odd = 0) ↔ (even = 0 ∧ odd = 0) := by
  constructor
  · rintro ⟨a,b⟩
    constructor <;> linarith
  · rintro ⟨rfl,rfl⟩
    decide

/-- Exact lower bound after scaling a pattern count by a positive half-size. -/
theorem word_test (n size d correction : ℤ)
    (pos : 0 < d) (eq : d * n = size + correction) :
    1 ≤ n ↔ d ≤ size + correction := by
  rw [← eq]
  simpa using (mul_le_mul_iff_right₀ pos : d * 1 ≤ d * n ↔ (1 : ℤ) ≤ n).symm

/-- Cover by failure fibres, including the case of an empty candidate set. -/
theorem cover_iff {X I : Type} (valid : X → Prop) (pass : I → X → Prop) :
    (∀ x, valid x → ∃ i, ¬ pass i x) ↔ ¬ ∃ x, valid x ∧ ∀ i, pass i x := by
  constructor
  · rintro h ⟨x,hx,ok⟩
    obtain ⟨i,hi⟩ := h x hx
    exact hi (ok i)
  · intro h x hx
    by_contra hn
    apply h
    exact ⟨x,hx,fun i => Classical.byContradiction fun hi => hn ⟨i,hi⟩⟩

theorem lost_half {X Y : Type} (read : X → Y) (p : X → Bool)
    (h : ∃ d : {y // ∃ x, read x = y} → Bool, ∀ x, d ⟨read x,x,rfl⟩ = p x)
    (x : X) : ¬ ∃ z, read z = read x ∧ p z = !(p x) := by
  rintro ⟨z,hz,hp⟩
  have e := (Obelisk.recovery_iff_constant_on_fibres read p).mp h z x hz
  rw [e] at hp
  cases hpx : p x <;> simp [hpx] at hp

/-- Every word has to use a distinct evaluation class. -/
theorem capacity {X L W : Type} [Fintype L] [Fintype W]
    (label : X → L) (word : X → W)
    (same : ∀ x y, label x = label y → word x = word y)
    (cover : Function.Surjective word) : Fintype.card W ≤ Fintype.card L := by
  let pick := fun w => Classical.choose (cover w)
  have h : ∀ w, word (pick w) = w := fun w => Classical.choose_spec (cover w)
  apply Fintype.card_le_of_injective (fun w => label (pick w))
  intro u v hEq
  exact (h u).symm.trans ((same (pick u) (pick v) hEq).trans (h v))

open ObeliskSearch
theorem future {I P : Type} (E : I → P → Prop) (h : Irredundant E)
    (s t : P → Prop) (same : ∀ i, Hit (E i) s ↔ Hit (E i) t) :
    SameFuture E s t := (memory_iff h s t).mpr same

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms coordinates
#print axioms split_sums
#print axioms word_test
#print axioms cover_iff
#print axioms lost_half
#print axioms capacity
#print axioms future
end FibreCover
