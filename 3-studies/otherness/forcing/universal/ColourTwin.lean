import Residue
import ObeliskV6.Forms.HarmonicQuadruple
import Mathlib.Logic.Equiv.Basic

/-!
A permutation of the rational projective line preserving every charge,
the two exchanges and the four named ports. It changes the harmonic
partner of 0 with respect to ∞ and 1. No incidence or order is assumed.
-/
namespace Forcing.Universal.ColourTwin

open ObeliskV6.Bridges.DistinctionGroup (Name)

abbrev Point := Option ℚ

def charge (x : ℚ) : Option Name := Residue.label (x.num, x.den)

def colour : Point → Option Name
  | none => Residue.label (1,0)
  | some x => charge x

def neg : Point → Point := Option.map (fun x => -x)

def inv : Point → Point
  | none => some 0
  | some x => if x = 0 then none else some x⁻¹

def swap (x : ℚ) : ℚ :=
  if x = 2 then -4 else if x = -4 then 2 else
  if x = -2 then 4 else if x = 4 then -2 else
  if x = 1/2 then -1/4 else if x = -1/4 then 1/2 else
  if x = -1/2 then 1/4 else if x = 1/4 then -1/2 else x

private abbrev hit (x : ℚ) : Prop :=
  x = 2 ∨ x = -4 ∨ x = -2 ∨ x = 4 ∨
  x = 1/2 ∨ x = -1/4 ∨ x = -1/2 ∨ x = 1/4

private theorem active (x : ℚ) (h : hit x) :
    hit (-x) ∧ hit x⁻¹ ∧ swap (swap x) = x ∧
    swap (-x) = -swap x ∧ swap x⁻¹ = (swap x)⁻¹ ∧ charge (swap x) = charge x := by
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> decide +kernel

private theorem away (x : ℚ) (h : ¬hit x) : swap x = x := by
  simp only [hit, not_or] at h
  simp only [swap, h, ite_false]

theorem finite_cases (x : ℚ) :
    swap (swap x) = x ∧ swap (-x) = -swap x ∧
    swap x⁻¹ = (swap x)⁻¹ ∧ charge (swap x) = charge x := by
  by_cases h : hit x
  · exact (active x h).2.2
  · have hn : ¬hit (-x) := fun k => h (by simpa using (active _ k).1)
    have hi : ¬hit x⁻¹ := fun k => h (by simpa using (active _ k).2.1)
    simp only [away x h, away _ hn, away _ hi, and_self]

def flip : Point → Point := Option.map swap

theorem twice : Function.Involutive flip := by
  rintro (_ | x)
  · rfl
  · exact congrArg some (finite_cases x).1

def perm : Equiv.Perm Point := ⟨flip, flip, twice, twice⟩

theorem marked :
    flip none = none ∧ flip (some 0) = some 0 ∧ flip (some 1) = some 1 ∧
    flip (some (-1)) = some (-1) := by decide +kernel

theorem preserves_neg : Function.Commute flip neg := by
  rintro (_ | x)
  · rfl
  · exact congrArg some (finite_cases x).2.1

theorem preserves_inv : Function.Commute flip inv := by
  have hz : swap 0 = 0 := by decide +kernel
  rintro (_ | x)
  · exact congrArg some hz
  · have h : swap x = 0 ↔ x = 0 := by
      simpa only [hz] using (Function.Involutive.injective (fun t => (finite_cases t).1)).eq_iff
        (a := x) (b := 0)
    by_cases e : x = 0 <;> simp [inv, flip, (finite_cases x).2.2.1, h, e, hz]

theorem preserves_label (x : ℚ) :
    Residue.label ((swap x).num,(swap x).den) = Residue.label (x.num,x.den) :=
  (finite_cases x).2.2.2

theorem preserves_colour : ∀ p : Point, colour (flip p) = colour p
  | none => rfl
  | some x => (finite_cases x).2.2.2

/-- Harmonic exchange about the pair ∞,1 on the rational projective line. -/
def reflect : Point → Point := Option.map (fun x => 2 - x)

theorem changes :
    reflect (some 0) = some 2 ∧
    flip (reflect (flip (some 0))) = some (-4) ∧
    flip (reflect (some 0)) ≠ reflect (flip (some 0)) := by decide +kernel

open ObeliskV6.Forms.HarmonicQuadruple (bracket infty one pt)

/-- Vanishing harmonic bracket sum with ∞ and 1 fixed. -/
theorem harmonic (x y : ℚ) :
    bracket infty (pt x) * bracket one (pt y) +
    bracket infty (pt y) * bracket one (pt x) = 0 ↔ y = 2 - x := by
  simp only [bracket, infty, pt, one]
  grind

/-- Two completions related by conjugation agree on every output colour. -/
theorem twin (p : Point) :
    colour (flip (reflect (flip p))) = colour (reflect p) := by
  rw [preserves_colour]
  cases p with
  | none => rfl
  | some x =>
    change charge (2 - swap x) = charge (2 - x)
    by_cases h : hit x
    · rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> decide +kernel
    · rw [away x h]

#print axioms twin
#print axioms harmonic
#print axioms preserves_label
#print axioms twice
#print axioms marked
#print axioms preserves_neg
#print axioms preserves_inv
#print axioms preserves_colour
#print axioms changes

end Forcing.Universal.ColourTwin
