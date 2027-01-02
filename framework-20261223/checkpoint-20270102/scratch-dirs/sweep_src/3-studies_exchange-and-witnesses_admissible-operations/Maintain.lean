import Obelisk.Recovery
import Std

namespace Maintain
variable {X Y Z D : Type}

def Recovers (r : X → Y) (t : X → Z) :=
  ∃ decode : {y // ∃ x, r x = y} → Z, ∀ x, decode ⟨r x, x, rfl⟩ = t x

-- If a symmetry leaves the observation unchanged but moves a proposed plane.
theorem moved_plane (r : X → Y) (plane : X → Z) (p q : X)
    (same : r p = r q) (moved : plane p ≠ plane q) : ¬ Recovers r plane := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  exact fun h => moved (h p q same)

-- One directed opportunity in the initial growth round.
-- g = no complementary port, d = a repeated charge silent to the candidate is visible,
-- s = the candidate has no second carrier in this star.
structure View where
  g : Bool
  d : Bool
  s : Bool

def accept (v : View) := v.g && v.d && v.s
def yes : View := ⟨true,true,true⟩
def no : View := ⟨false,true,false⟩

theorem static_failure (r : X → Y) (v : X → View) (p q : X)
    (same : r p = r q) (hp : v p = yes) (hq : v q = no) :
    ¬ Recovers r (accept ∘ v) := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  intro h
  have bad := h p q same
  simp [hp,hq,accept,yes,no] at bad

theorem repair_lower (r : X → Y) (v : X → View) (p q : X)
    (same : r p = r q) (hp : v p = yes) (hq : v q = no)
    (tag : X → Z) (ok : Recovers (fun x => (r x, tag x)) (accept ∘ v)) :
    tag p ≠ tag q := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres] at ok
  intro he
  have bad := ok p q (Prod.ext same he)
  simp [hp,hq,accept,yes,no] at bad

theorem repair_upper (r : X → Y) (v : X → View) :
    Recovers (fun x => (r x, accept (v x))) (accept ∘ v) := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  intro p q h
  exact congrArg Prod.snd h

-- T acts on the second argument. A positive trial is reversible.
theorem echo (B : D → D → Bool) (T : D → D → D)
    (back : ∀ y x, T y (T y x) = x)
    (law : ∀ y x z, B x y = true → B (T y x) z = (B x z != B y z))
    (x y z : D) (hy : B x y = true) (hz : B x z = true) :
    T y (T y x) = x ∧ (!B (T y x) z) = B y z := by
  refine ⟨back y x, ?_⟩
  rw [law y x z hy, hz]
  cases B y z <;> rfl

-- A series of individual updates of mixed carriers preserves their two options.
def steps (T : D → D) (b : D) : Nat → D
  | 0 => b
  | n + 1 => T (steps T b n)

theorem mixed_prefix (T : D → D) (b c : D) (hb : T b = c) (hc : T c = b)
    (n : Nat) : steps T b n = b ∨ steps T b n = c := by
  induction n with
  | zero => exact Or.inl rfl
  | succ n ih =>
    rw [steps]
    rcases ih with h | h
    · rw [h, hb]
      exact Or.inr rfl
    · rw [h, hc]
      exact Or.inl rfl

-- Only the two repeated charges are used to decode a mature plane.
theorem plane_recovery (r : X → Y) (heavy light : Y → D) (span : D → D → Z)
    (plane : X → Z) (spec : ∀ x, plane x = span (heavy (r x)) (light (r x))) :
    Recovers r plane := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  intro p q h
  rw [spec p, spec q, h]
end Maintain
