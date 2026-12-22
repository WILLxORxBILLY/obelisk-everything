import Threshold
import Family
import Bounds
import OddLoop

/-! Link the cutoff to Obelisk's four actual truth tables and occurrence test. -/
set_option autoImplicit false
namespace CriticalApplication
open Occurrence StaticComposition Linked Endpoint
open ObeliskV6.Cocycles.Z2xZ2

/-- Five simultaneous neighbor inequalities. The selected joins have centers
B and D. No edge between the two outside endpoints of either join is given. -/
def cycle {A : Type} (a b c d e : A) : Prop :=
  a ≠ b ∧ b ≠ c ∧ c ≠ d ∧ d ≠ e ∧ e ≠ a

theorem linked_five {A : Type} {a b c d e : A} (h : cycle a b c d e) :
    (a ≠ b ∧ b ≠ c ∧ a ≠ c) ∨ (c ≠ d ∧ d ≠ e ∧ c ≠ e) := by
  obtain ⟨ab,bc,cd,de,ea⟩ := h
  by_cases ac : a = c
  · exact .inr ⟨cd,de,fun ce => ea (ac.trans ce).symm⟩
  · exact .inl ⟨ab,bc,ac⟩

theorem either_alone :
    (∃ a b c d e : ℕ, cycle a b c d e ∧ a = c) ∧
    (∃ a b c d e : ℕ, cycle a b c d e ∧ c = e) := by
  exact ⟨⟨0,1,0,1,2,by unfold cycle; decide⟩,
         ⟨2,1,0,1,0,by unfold cycle; decide⟩⟩

/-- The quotient test at four names gives an actual three-rule witness
*if* the listed linked triples are records. The two hypotheses on S
are only needed to infer every ordered report pair. -/
theorem all_joins {V : Type} {D : V → V → Prop} {J : V → V → V → Prop}
    {S : Family} (paths : Paths D J) (impossible : ¬ Fits (contracted D J) 2)
    {f : V → Rule} (ok : Proper D f) (linked : ∀ x y z, J x y z → S (f x) (f y) (f z))
    (base : covers S) (sym : neutral S) (p q : G) : present S p q := by
  have size : Fintype.card Rule = 2^2 := by decide
  let e := Fintype.equivFinOfCardEq size
  have witness : Witness J f := by
    by_contra none
    obtain ⟨g,h⟩ := (avoid paths Rule).mp ⟨f,ok,none⟩
    exact impossible ⟨fun x => e (g x),fun x y a => e.injective.ne (h x y a)⟩
  obtain ⟨x,y,z,t,a,b,c⟩ := witness
  apply (one_bit base sym p q).mpr
  refine .inr ⟨f x,f y,f z,linked _ _ _ t,?_⟩
  rintro (r|r|r)
  · exact a r
  · exact b r
  · exact c r

/-- Four pairwise distinct labels, plus only five other inequalities.
    x and y are not required to differ. The queried join is (x,c,y). -/
def six {A : Type} (a b c d x y : A) : Prop :=
  a ≠ b ∧ a ≠ c ∧ a ≠ d ∧ b ≠ c ∧ b ≠ d ∧ c ≠ d ∧
  x ≠ b ∧ x ≠ c ∧ x ≠ d ∧ y ≠ a ∧ y ≠ c

instance {A : Type} [DecidableEq A] (a b c d x y : A) :
    Decidable (six a b c d x y) := by unfold six; infer_instance

theorem two_bits : six (0 : Fin 4) 1 2 3 0 1 ∧
    ∀ a b c d x y : Fin 4, six a b c d x y → x ≠ c ∧ c ≠ y ∧ x ≠ y := by
  constructor
  · decide
  · intro a b c d x y h
    unfold six at h
    omega

theorem three_bits : six (0 : Fin 8) 1 2 3 4 4 := by decide

theorem counts (z : ℕ) :
    StaticCounts.Fits 96 83 83 83 z ↔ 57 ≤ z ∧ z ≤ 83 ∧ z % 2 = 1 := by
  rw [StaticCounts.sharp]
  omega

end CriticalApplication
#print axioms CriticalApplication.linked_five
#print axioms CriticalApplication.either_alone
#print axioms CriticalApplication.all_joins
#print axioms CriticalApplication.two_bits
#print axioms CriticalApplication.three_bits
#print axioms CriticalApplication.counts
