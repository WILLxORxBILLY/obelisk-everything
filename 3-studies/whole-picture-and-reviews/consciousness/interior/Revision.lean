import Adequacy
set_option autoImplicit false
noncomputable section
namespace Interior.Revision
open Interior.Encounter Interior.Mutual Interior.Adequacy

-- Re-using a simulation and endorsing it are separate operations.
def discrepancy (p a : F) := p+a
def repeatTrial (p a : F) : Nat → F × F
  | 0 => (p,discrepancy p a)
  | n+1 => (p,discrepancy (repeatTrial p a n).1 a)

theorem steady (p a : F) (n : Nat) :
    repeatTrial p a n = (p,discrepancy p a) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [repeatTrial,ih]

theorem acknowledged (p a : F) (bad : p ≠ a) (n : Nat) :
    (repeatTrial p a n).1 = p ∧ (repeatTrial p a n).2 = 1 ∧
    (repeatTrial p a n).1 + (repeatTrial p a n).2 = a := by
  rw [steady]
  exact (by decide +kernel : ∀ i j : F, i ≠ j →
    i=i ∧ discrepancy i j = 1 ∧ i + discrepancy i j = j) p a bad

theorem binary_rule (g : F → F → F) :
    (∀ p a, g p (discrepancy p a) = a) ↔ ∀ p e, g p e = p+e := by
  have cancel : ∀ p a : F, p+(p+a) = a := by decide +kernel
  unfold discrepancy
  constructor
  · intro h p e
    simpa only [cancel] using h p (p+e)
  · intro h p a
    rw [h,cancel]

variable {V : Type} [AddCommGroup V] [Module F V]
variable (B : LinearMap.BilinForm F V) (alt : ∀ v, B v v = 0)

theorem response (m q u : V) :
    B (turn B u m) q = B m q + B m u * B u q := by
  simp only [turn,map_add B,LinearMap.add_apply,map_smul,LinearMap.smul_apply,smul_eq_mul]

include alt in
theorem same_probe (m q : V) : B (turn B q m) q = B m q := by
  rw [response,alt,mul_zero,add_zero]

theorem repair_probe (m y q u : V) (bad : B m q ≠ B y q) :
    B (turn B u m) q = B y q ↔ B m u = 1 ∧ B u q = 1 := by
  rw [response]
  exact (by decide +kernel : ∀ a b i j : F, a ≠ b →
    (a + i*j = b ↔ i=1 ∧ j=1)) _ _ _ _ bad

include alt in
theorem active_fix (m q : V) (h : B m q = 1) :
    B (turn B (m+q) m) q = 0 := by
  rw [response,map_add (B m),alt,zero_add,map_add B,LinearMap.add_apply,alt,h]
  decide +kernel

-- On the two report wires the difference itself is the unique
-- controller giving exact one-sided correction on a mismatch.
include alt in
theorem exchange (u v : V) (h : B u v = 1) :
    turn B (u+v) u = v ∧ turn B (u+v) v = u := by
  constructor
  · unfold turn
    rw [map_add (B u),alt,zero_add,h,one_smul,← add_assoc,twice,zero_add]
  · unfold turn
    rw [map_add (B v),alt,add_zero,sym B alt v u,h,one_smul,add_left_comm,twice,add_zero]

theorem unique (u v q : V) (ne : u ≠ v) (h : turn B q u = v) : q = u+v := by
  unfold turn at h
  rcases (by decide +kernel : ∀ t : F, t=0 ∨ t=1) (B u q) with e|e
  · rw [e,zero_smul,add_zero] at h
    exact (ne h).elim
  · rw [e,one_smul] at h
    rw [← h,← add_assoc,twice,zero_add]

include alt in
theorem wires (s : V) (x : Slot B s) (p a : F) :
    let u := wire B s x p
    let v := wire B s x a
    turn B (u+v) u = v ∧ turn B (u+v) v = u := by
  dsimp only
  by_cases h : p = a
  · subst a
    simp only [twice,turn,smul_zero,add_zero,and_self]
  · apply exchange B alt
    rw [compare_wire B s alt]
    exact (by decide +kernel : ∀ i j : F, i ≠ j → i+j=1) p a h

-- A corrected report and fixed observation leave no way to recover the old error.
theorem erased : ¬ Recovers (fun w : F × F => (w.2,w.2))
    (fun w => discrepancy w.1 w.2) := by
  intro h
  have e := (Obelisk.recovery_iff_constant_on_fibres _ _).mp h (0,0) (1,0) rfl
  exact (by decide : discrepancy 0 0 ≠ discrepancy 1 0) e

theorem residual {M : Type} [Fintype M] :
    (∃ save : F × F → M, Recovers (fun w => ((w.2,w.2),save w))
      (fun w => discrepancy w.1 w.2)) ↔ 2 ≤ Fintype.card M := by
  constructor
  · rintro ⟨f,h⟩
    have ne : f (0,0) ≠ f (1,0) := by
      intro e
      have k := (Obelisk.recovery_iff_constant_on_fibres _ _).mp h (0,0) (1,0) (Prod.ext rfl e)
      exact (by decide : discrepancy 0 0 ≠ discrepancy 1 0) k
    exact Fintype.one_lt_card_iff.mpr ⟨_,_,ne⟩
  · intro h
    obtain ⟨f⟩ := Function.Embedding.nonempty_of_card_le
      (show Fintype.card F ≤ Fintype.card M by simpa [F,ZMod.card] using h)
    exact ⟨fun w => f (discrepancy w.1 w.2),(Obelisk.recovery_iff_constant_on_fibres _ _).mpr
      (fun _ _ e => f.injective (congrArg Prod.snd e))⟩

#print axioms acknowledged
#print axioms binary_rule
#print axioms same_probe
#print axioms repair_probe
#print axioms active_fix
#print axioms exchange
#print axioms unique
#print axioms wires
#print axioms erased
#print axioms residual
end Interior.Revision

namespace Interior.Revision
variable {V : Type} [AddCommGroup V] [Module F V]
variable (B : LinearMap.BilinForm F V) (alt : ∀ v, B v v = 0)

include alt in
theorem silent_span (m q : V) (zero : B m q = 0) (a b : F) :
    turn B (a • m + b • q) m = m := by
  unfold turn
  rw [map_add (B m),map_smul,map_smul,alt,zero,smul_zero,smul_zero,add_zero,zero_smul,add_zero]

include alt in
theorem common_turn (m q u : V) :
    B (turn B u m) (turn B u q) = B m q := by
  rw [response,Mutual.sym B alt u (turn B u q),same_probe B alt]
  unfold turn
  rw [map_add (B m),map_smul,smul_eq_mul,mul_comm (B q u),add_assoc]
  have z : ∀ i : F, i+i=0 := by decide +kernel
  rw [z,add_zero]

-- Refuse a refuted bit, leave an unrefuted one alone.
theorem minimal_change (g : F → F → F) :
    ((∀ p, g p 0 = p) ∧ (∀ p, g p 1 ≠ p)) ↔ ∀ p e, g p e = p+e := by
  constructor
  · rintro ⟨same,diff⟩ p e
    rcases (by decide +kernel : ∀ i : F, i=0 ∨ i=1) e with h|h
    · rw [h,same,add_zero]
    · rw [h]
      exact (by decide +kernel : ∀ i j : F, i ≠ j → i=j+1) _ _ (diff p)
  · intro h
    exact ⟨fun p => by rw [h,add_zero],fun p => by
      rw [h]
      exact (by decide +kernel : ∀ i : F, i+1 ≠ i) p⟩

#print axioms silent_span
#print axioms common_turn
#print axioms minimal_change
end Interior.Revision
