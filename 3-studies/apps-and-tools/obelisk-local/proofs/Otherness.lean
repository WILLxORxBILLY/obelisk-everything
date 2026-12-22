import Obelisk.Recovery
/- Standalone extraction from Cohen.lean and Otherness.lean.
   The table audit only needs Obelisk.Recovery and Lean core. -/
set_option autoImplicit false
namespace Forcing
variable {X Y Z : Type}
def Recovers (r : X → Y) (t : X → Z) : Prop :=
  ∃ decode : {y // ∃ x, r x = y} → Z, ∀ x, decode ⟨r x, x, rfl⟩ = t x
end Forcing
namespace Obeliskal
open Forcing
variable {X Y Z A : Type}

theorem fibre (r : X → Y) (q : X → Z) :
    Recovers r q ↔ ∀ a b, r a = r b → q a = q b :=
  Obelisk.recovery_iff_constant_on_fibres r q

def verify [DecidableEq Y] [DecidableEq Z] (xs : List X) (r : X → Y) (q : X → Z) : Bool :=
  xs.all fun a => xs.all fun b => decide (r a = r b → q a = q b)

theorem audit [DecidableEq Y] [DecidableEq Z] (xs : List X) (allX : ∀ x, x ∈ xs)
    (r : X → Y) (q : X → Z) : verify xs r q = true ↔ Recovers r q := by
  simp [verify, List.all_eq_true, allX, fibre]
  constructor
  · exact fun h a b e => (h a b).resolve_left (fun n => n e)
  · intro h a b
    by_cases e : r a = r b
    · exact Or.inr (h a b e)
    · exact Or.inl e

theorem audit_failure [DecidableEq Y] [DecidableEq Z] (xs : List X) (allX : ∀ x, x ∈ xs)
    (r : X → Y) (q : X → Z) :
    verify xs r q = false ↔ ∃ a b, r a = r b ∧ q a ≠ q b := by
  rw [← Bool.not_eq_true, audit xs allX, fibre]
  simp

def augment (r : X → Y) (q : X → A) := fun a => (r a,q a)

theorem faithful (r : X → Y) :
    Recovers r id ↔ Function.Injective r := by
  rw [fibre]
  exact ⟨fun h _ _ => h _ _, fun h _ _ e => h e⟩

theorem improve (r : X → Y) (q : X → A) (t : X → Z) :
    Recovers (augment r q) t ↔ ∀ a b, r a = r b → t a ≠ t b → q a ≠ q b := by
  rw [fibre]
  constructor
  · exact fun h a b e hne eq => hne (h a b (Prod.ext e eq))
  · intro h a b eq
    apply Classical.byContradiction
    intro ne
    exact h a b (congrArg Prod.fst eq) ne (congrArg Prod.snd eq)

theorem probe_minimal (r : X → Y) (q : X → A) (t : X → Z) (h : Recovers (augment r q) t)
    {a b : X} (same : r a = r b) (diff : t a ≠ t b) : q a ≠ q b :=
  (improve r q t).mp h a b same diff

private theorem parity_same (u v a b : Bool) (e : u = v ↔ a = b) :
    xor u a = xor v b := by
  cases u <;> cases v <;> cases a <;> cases b <;> first | rfl | simp at e

/-- On every fibre on which one bit completes a description, any other complete
bit is the first one, up to a relabeling chosen from the old record alone. -/
theorem binary_repair (r : X → Y) (q : X → Bool) (faith : Recovers (augment r q) id)
    (p : X → Bool) :
    Recovers (augment r p) id ↔ Recovers r (fun a => xor (p a) (q a)) := by
  rw [faithful] at faith
  rw [faithful, fibre]
  constructor
  · intro hp a b e
    apply parity_same
    exact ⟨fun z => congrArg q (hp (show augment r p a = augment r p b from Prod.ext e z)),
      fun z => congrArg p (faith (show augment r q a = augment r q b from Prod.ext e z))⟩
  · intro h a b he
    have e : r a = r b := congrArg Prod.fst he
    have u : p a = p b := congrArg Prod.snd he
    apply faith
    apply Prod.ext e
    change q a = q b
    have hh : xor (p a) (q a) = xor (p b) (q b) := h a b e
    rw [u] at hh
    cases c : p b <;> rw [c] at hh <;> simpa using hh

/-- Quantified over all functions, without a linearity assumption. -/
theorem irreducible_bit (r : X → Y) (q : X → Bool) (faith : Recovers (augment r q) id)
    (missing : ¬ Recovers r id) :
    (¬ ∃ p : X → Unit, Recovers (augment r p) id) ∧
    (∀ p : X → Bool, Recovers (augment r p) id ↔
    ∃ offset : {y // ∃ a, r a = y} → Bool,
      ∀ a, p a = xor (offset ⟨r a,a,rfl⟩) (q a)) := by
  constructor
  · rintro ⟨p,h⟩
    apply missing
    rw [faithful] at h ⊢
    exact fun _ _ e => h (Prod.ext e (Subsingleton.elim _ _))
  · intro p
    rw [binary_repair r q faith p]
    constructor
    · rintro ⟨f,h⟩
      refine ⟨f,fun a => ?_⟩
      have hf := h a
      dsimp only at hf
      rw [hf]
      cases q a <;> simp
    · rintro ⟨f,h⟩
      refine ⟨f,fun a => ?_⟩
      have hf := h a
      dsimp only
      rw [hf]
      cases q a <;> simp

#print axioms audit
#print axioms audit_failure
#print axioms improve
#print axioms binary_repair
end Obeliskal
