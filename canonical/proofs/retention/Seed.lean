import Axiom

/-! Compatibility port for the Seed interface used by the retention studies.
The guarded exchange definitions and laws are imported from the public
Exchange/Axiom.lean source. The signatures of both, onlyPair, and closed
are recorded in the historical v7 WALL.md. -/

namespace Seed

open Obelisk.One

def rule (flip : Bool) : Op Bool := fun _ _ x => if flip then !x else x

private theorem eq_of_not_anchor {a b x : Bool} (ab : a ≠ b) (xa : x ≠ a) : x = b := by
  cases a <;> cases b <;> cases x <;> simp_all

private theorem only_sample (i : Bool) {a b p : Bool} {f g : Bool → Bool}
    (ab : a ≠ b) (hp : sample (rule i) a b f g p) : p = b := by
  rcases hp with e | ⟨_, t, ta, tb, _⟩
  · exact e
  · exact False.elim (tb (eq_of_not_anchor ab ta))

theorem both (i : Bool) : Axiom (rule i) := by
  apply (axiom_iff _).mpr
  intro a b c ab ac f g hf hg p q hp hq x y z
  have cb : c = b := eq_of_not_anchor ab (Ne.symm ac)
  have pb := only_sample i ab hp
  have qb := only_sample i ab hq
  subst c p q
  rcases hf with rfl | rfl <;> rcases hg with rfl | rfl <;>
    cases i <;> cases a <;> cases b <;> cases x <;> cases y <;> cases z <;>
    simp_all [s, rule, pull, push]

inductive Term
  | left
  | right
  | act (x y z : Term)

noncomputable def eval {P : Type} (H : Op P) (a b : P) : Term → P
  | .left => a
  | .right => b
  | .act x y z => s H (eval H a b x) (eval H a b y) (eval H a b z)

theorem onlyPair {P : Type} {H : Op P} {a b : P} (h : Axiom H) (ab : a ≠ b)
    (e : P) (ae : a ≠ e) (be : b ≠ e) (x y z : P)
    (u : x = a ∨ x = b) (v : y = a ∨ y = b) (w : z = a ∨ z = b) :
    s H x y z = z := by
  have fixed := ((axiom_iff H).mp h).fixed (of_triple ab ae be)
  rcases u with xa | xb <;> rcases v with ya | yb
  · rw [xa, ya]; simp
  · rw [xa, yb]; exact (fixed a b ab z).mpr w
  · rw [xb, ya]; exact (fixed b a ab.symm z).mpr w.symm
  · rw [xb, yb]; simp

theorem closed {P : Type} {H : Op P} {a b : P} (h : Axiom H) (ab : a ≠ b)
    (t : Term) : eval H a b t = a ∨ eval H a b t = b := by
  induction t with
  | left => exact Or.inl rfl
  | right => exact Or.inr rfl
  | act x y z hx hy hz =>
    by_cases third : ∃ e, a ≠ e ∧ b ≠ e
    · obtain ⟨e, ae, be⟩ := third
      simpa only [eval, onlyPair h ab e ae be _ _ _ hx hy hz] using hz
    · have carrier (u : P) : u = a ∨ u = b := by
        by_cases ua : u = a
        · exact Or.inl ua
        by_cases ub : u = b
        · exact Or.inr ub
        exact False.elim (third ⟨u, Ne.symm ua, Ne.symm ub⟩)
      exact carrier _

end Seed

#print axioms Seed.both
#print axioms Seed.onlyPair
#print axioms Seed.closed
