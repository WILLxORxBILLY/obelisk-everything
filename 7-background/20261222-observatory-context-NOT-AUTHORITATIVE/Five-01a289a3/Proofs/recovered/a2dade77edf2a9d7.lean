import Cohen
import RepoBridge

/-! A finite verifier, the exact classification of binary repairs, and a
direct application to the comparison algebra of the v6 reciprocity study. -/
set_option autoImplicit false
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
  simp [verify, List.all_eq_true, allX, fibre, imp_iff_not_or]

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
    by_contra ne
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

open Response
variable {W : Type} (B : Algebra W)
def record (s : List W) (a : W) : {k // k ∈ s} → Bool := fun k => B.test k.val a

theorem repair_cell (s : List W) (x : W)
    (span : ∀ t, B.InSpan (x :: s) t) (essential : ¬ B.InSpan s x) :
    (¬ Recovers (record B s) id) ∧
    Recovers (augment (record B s) (B.test x)) id ∧
    (∀ p : W → Bool, Recovers (augment (record B s) p) id ↔
      Recovers (record B s) (fun a => xor (p a) (B.test x a))) := by
  have good : Recovers (augment (record B s) (B.test x)) id := by
    rw [faithful]
    intro a b e
    apply B.spanning_sep span
    intro t ht
    rcases List.mem_cons.mp ht with rfl | h
    · exact congrArg Prod.snd e
    · exact congrFun (show record B s a = record B s b from congrArg Prod.fst e) ⟨t,h⟩
  refine ⟨?_,good, binary_repair _ _ good⟩
  obtain ⟨u,hu,edge,_⟩ := B.unique_dual span essential
  have zero (t : W) : B.test t (B.join u u) = false := by
    rw [B.sym, B.law]
    simp
  intro h
  have eq : record B s u = record B s (B.join u u) :=
    funext fun k => (hu _ k.property).trans (zero k.val).symm
  have bad := (faithful _).mp h eq
  have contra := congrArg (B.test x) bad
  rw [edge,zero] at contra
  contradiction

/-- Keeping all permitted future words automatically gives a deterministic
update on the reachable records, whenever each continuation is admissible. -/
theorem continuation (f : X → Z) (step : X → A → X) (a : A) :
    Recovers (fun x w => f (List.foldl step x w))
      (fun x w => f (List.foldl step (step x a) w)) := by
  apply (fibre _ _).mpr
  intro x y h
  exact funext fun w => congrFun h (a :: w)

#print axioms audit
#print axioms audit_failure
#print axioms improve
#print axioms binary_repair
#print axioms irreducible_bit
#print axioms repair_cell
#print axioms continuation
#print axioms Response.Algebra.missing_cell
#print axioms fibre
#print axioms faithful
#print axioms probe_minimal
#print axioms parity_same
end Obeliskal
