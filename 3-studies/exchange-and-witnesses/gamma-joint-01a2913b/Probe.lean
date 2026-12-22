import Obelisk
import Obelisk.Readings.Reciprocity
set_option autoImplicit false
namespace Joint
def step (p : Bool × Bool) := (p.1 ^^ p.2, p.1)
theorem period (p : Bool × Bool) : step (step (step p)) = p := by
  rcases p with ⟨u,v⟩
  cases u <;> cases v <;> rfl
theorem fixed (p : Bool × Bool) : step p = p ↔ p = (false,false) := by
  rcases p with ⟨u,v⟩
  cases u <;> cases v <;> decide +kernel
variable {P : Type}
-- The following interface states the local degree consequences of the three guards.
-- Outside exclusive receivers with a further neighbor have residual degree at
-- least deg(receiver) - 2. All degrees are taken before the first crossing.
structure Data (P : Type) where
  edge : P → P → Prop
  deg : P → Nat
  openPair : P → P → Prop
  noLoop : ∀ i, ¬ edge i i
  symm : ∀ i j, edge i j → edge j i
  high : ∀ a x, openPair a x → 3 ≤ deg a
  adjacent : ∀ a x, openPair a x → edge a x
  mark : ∀ a x, openPair a x → ∃ w, deg w = 2 ∧ edge w x ∧ edge w a
  two : ∀ w x a b, deg w = 2 → a ≠ x → b ≠ x → edge w x → edge w a → edge w b → a = b
  four : ∀ x a b w t, edge x a → edge x b → edge x w → edge x t →
    a ≠ b → a ≠ w → a ≠ t → b ≠ w → b ≠ t → w ≠ t → 4 ≤ deg x
  last : ∀ a x t, openPair a x → edge t x → ¬ edge t a → deg t = 2 → deg x ≤ 3
variable (D : Data P)
theorem unique {a b x : P} (ha : D.openPair a x) (hb : D.openPair b x) : a = b := by
  by_cases h : a = b
  · exact h
  have ax := D.adjacent a x ha
  have bx := D.adjacent b x hb
  have an : a ≠ x := by intro z; exact D.noLoop x (z ▸ ax)
  have bn : b ≠ x := by intro z; exact D.noLoop x (z ▸ bx)
  obtain ⟨w,r,wx,wa⟩ := D.mark a x ha
  obtain ⟨t,s,tx,tb⟩ := D.mark b x hb
  have nt : ¬D.edge t a := fun ta => h (D.two t x a b s an bn tx ta tb)
  have wt : w ≠ t := by intro z; exact nt (z ▸ wa)
  have da := D.high a x ha
  have db := D.high b x hb
  have small := D.last a x t ha tx nt s
  have big := D.four x a b w t (D.symm _ _ ax) (D.symm _ _ bx)
    (D.symm _ _ wx) (D.symm _ _ tx) h
    (by intro e; rw [e] at da; omega) (by intro e; rw [e] at da; omega)
    (by intro e; rw [e] at db; omega) (by intro e; rw [e] at db; omega) wt
  omega
theorem recover (x : P) :
    Obelisk.Readings.Reciprocity.Arrow.Rec
      (fun _ : {a // D.openPair a x} => x) (fun a => a.val) := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro a b _
  exact unique D a.property b.property
-- A strict demand order with no chosen weights.
theorem least {I : Type} (d : P → I → Nat) (a b : P)
    (ha : ∀ q, a ≠ q → ∃ i, d a i < d q i) (hb : ∀ q i, d b i ≤ d q i) : a = b := by
  by_cases h : a = b
  · exact h
  obtain ⟨i,t⟩ := ha b h
  exact False.elim (Nat.not_lt.mpr (hb a i) t)
theorem lower (required actual existing extra : Nat)
    (sat : required ≤ actual) (bound : actual ≤ existing + extra) :
    required - existing ≤ extra := by omega
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms period
#print axioms fixed
#print axioms unique
#print axioms recover
#print axioms least
#print axioms lower
end Joint
