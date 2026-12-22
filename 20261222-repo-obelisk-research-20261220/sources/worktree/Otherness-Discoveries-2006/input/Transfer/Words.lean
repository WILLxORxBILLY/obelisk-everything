import Shears
import Counter
import Mathlib.Algebra.Group.Prod

/-!
Ordered words of signed records. Each letter gives a pair of reversible
programs. Only the two central coordinates can retain information about
order once the signed multiplicities are fixed.
-/
namespace Obelisk.Transfer.Words
open Obelisk.Grouping Obelisk.Grouping.Orbit Obelisk.Transfer.Shears
open Obelisk.Grouping.Bags (Bag)

abbrev Word := List Atom

def positive : Basis → Form × Form
  | .a => (v, 1)
  | .b => (1, v)
  | .s => (u, u)
  | .t => (u, u⁻¹)

def letter (p : Atom) := if p.2 then (positive p.1)⁻¹ else positive p.1

theorem reversal (p : Atom) : letter (C p) = (letter p)⁻¹ := by
  obtain ⟨i,k⟩ := p
  cases k <;> simp [letter, C]

def run : Word → Form × Form
  | [] => 1
  | p :: w => letter p * run w

def bag : Word → Bag
  | [] => 0
  | p :: w => Bags.record p + bag w

theorem run_append (w z : Word) : run (w ++ z) = run w * run z := by
  induction w with
  | nil => simp [run]
  | cons p w ih => simp [run, ih, mul_assoc]

theorem bag_append (w z : Word) : bag (w ++ z) = bag w + bag z := by
  induction w with
  | nil => simp [bag]
  | cons p w ih => simp [bag, ih, add_assoc]

private def pair (x : Bag) (c d : ℤ) : Form × Form :=
  (⟨x 2 + x 3, x 0, c⟩, ⟨x 2 - x 3, x 1, d⟩)

private theorem single (p : Atom) : letter p = pair (Bags.record p) 0 0 := by
  obtain ⟨i,k⟩ := p
  cases i <;> cases k <;> rfl

private theorem merge (x y : Bag) (c d e f : ℤ) :
    pair x c d * pair y e f =
      pair (x+y) (c + e + (x 2 + x 3) * y 0) (d + f + (x 2 - x 3) * y 1) := by
  simp [pair, mul_def]
  constructor <;> ring

theorem channels (w : Word) : ∃ c d : ℤ,
    run w = (⟨bag w 2 + bag w 3, bag w 0, c⟩, ⟨bag w 2 - bag w 3, bag w 1, d⟩) := by
  change ∃ c d, run w = pair (bag w) c d
  induction w with
  | nil => exact ⟨0, 0, rfl⟩
  | cons p w ih =>
    obtain ⟨e,f,h⟩ := ih
    rw [run, single, h, merge, bag]
    exact ⟨_, _, rfl⟩

theorem copies (i : Basis) (n : ℤ) : ∃ w : Word, bag w = n • Bags.unit i := by
  induction n using Int.induction_on with
  | zero => exact ⟨[], by simp [bag]⟩
  | succ n ih =>
    obtain ⟨w, h⟩ := ih
    refine ⟨(i,false) :: w, ?_⟩
    rw [bag, h, add_zsmul, one_zsmul, add_comm]
    rfl
  | pred n ih =>
    obtain ⟨w, h⟩ := ih
    refine ⟨(i,true) :: w, ?_⟩
    rw [bag, h, sub_zsmul, one_zsmul, add_comm]
    rfl

theorem surjective : Function.Surjective bag := by
  intro x
  obtain ⟨a,ha⟩ := copies .a (x 0)
  obtain ⟨b,hb⟩ := copies .b (x 1)
  obtain ⟨s,hs⟩ := copies .s (x 2)
  obtain ⟨t,ht⟩ := copies .t (x 3)
  refine ⟨a ++ b ++ s ++ t, ?_⟩
  rw [bag_append, bag_append, bag_append, ha, hb, hs, ht]
  funext j
  fin_cases j <;> simp [Bags.unit, Bags.a, Bags.b, Bags.s, Bags.t]

/-- Compose the two commutator operations on the same pair of indices. -/
def compareWords (w z : Word) : Form :=
  K (run w).1 (run z).1 * K (run w).2 (run z).2

theorem comparison (w z : Word) :
    compareWords w z = central (Bags.B (bag w) (bag z)) := by
  obtain ⟨c,d,h⟩ := channels w
  obtain ⟨e,f,k⟩ := channels z
  simp [compareWords, h, k, Shears.commutator, central, mul_def, Bags.B, H]
  ring

def interaction (w z : Word) : ℤ := (compareWords w z).c

theorem interaction_eq (w z : Word) : interaction w z = Bags.B (bag w) (bag z) := by
  rw [interaction, comparison]
  rfl

/-- Four single letters suffice to read the entire signed bag. -/
theorem four (w z : Word) :
    (∀ i : Basis, interaction w [rep i] = interaction z [rep i]) ↔ bag w = bag z := by
  constructor
  · intro eq
    have a := eq .a
    have b := eq .b
    have s := eq .s
    have t := eq .t
    simp [interaction_eq, bag, rep, Bags.record, Bags.unit, Bags.a, Bags.b, Bags.s,
      Bags.t, Bags.B, H] at a b s t
    funext i
    fin_cases i <;> simp <;> omega
  · intro h i
    rw [interaction_eq, interaction_eq, h]

/-- The full profile of comparison operations has exactly the bag fibers. -/
theorem profile (w z : Word) : compareWords w = compareWords z ↔ bag w = bag z := by
  constructor
  · intro h
    apply (four w z).mp
    intro i
    rw [interaction, interaction, h]
  · intro h
    funext p
    rw [comparison, comparison, h]

/-- The order of the two letters is detectable before comparison. -/
theorem order_witness :
    run [rep .s, rep .a] ≠ run [rep .a, rep .s] ∧
    compareWords [rep .s, rep .a] = compareWords [rep .a, rep .s] := by
  constructor
  · intro h
    exact (by decide : (1 : ℤ) ≠ 0) (congrArg (fun r => r.1.c) h)
  · rw [profile]
    simp [bag, add_comm]

end Obelisk.Transfer.Words
#print axioms Obelisk.Transfer.Words.channels
#print axioms Obelisk.Transfer.Words.surjective
#print axioms Obelisk.Transfer.Words.comparison
#print axioms Obelisk.Transfer.Words.four
#print axioms Obelisk.Transfer.Words.profile
#print axioms Obelisk.Transfer.Words.order_witness
