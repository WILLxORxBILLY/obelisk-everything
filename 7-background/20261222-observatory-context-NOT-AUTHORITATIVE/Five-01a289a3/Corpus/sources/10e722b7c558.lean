import ObeliskV6.Bridges.PairingSelection

/-! The choice of matching and cut fixes the pairing selection test. -/

/-! Nine of the repository's fourteen planar matchings. In any field,
a nontrivial dependence forces d=0, d²=1 or d²=2. No spectral interval
or positivity hypothesis is needed for this algebraic step. -/
namespace NinthMatching
open ObeliskV6.Bridges.PairingSelection ObeliskV6.Bridges.PairingGram
open Lean.Grind
set_option maxHeartbeats 5000000
set_option maxRecDepth 6000
abbrev V (R : Type) := Fin 9 → R

def ids : List Nat := [0,1,2,3,5,6,7,9,4]
def restrictNine (t : List (List Nat)) := ids.map fun i =>
  ids.map fun j => ((t[i]?.getD [])[j]?.getD 0)
def counts : List (List Nat) :=
  [[4,3,3,2,3,2,2,1,3],
   [3,4,2,3,2,3,1,2,2],
   [3,2,4,3,2,1,3,2,2],
   [2,3,3,4,1,2,2,3,3],
   [3,2,2,1,4,3,3,2,2],
   [2,3,1,2,3,4,2,3,1],
   [2,1,3,2,3,2,4,3,1],
   [1,2,2,3,2,3,3,4,2],
   [3,2,2,3,2,1,1,2,4]]

theorem real_table : restrictNine (loopTable (ncPairings 8)) = counts := by
  rw [loops_table_eight]
  decide +kernel

def actions {R : Type} [CommRing R] (d : R) (x : V R) (i : Fin 9) : R :=
  match i.val with
  | 0 => d^4 * x 0 + d^3 * x 1 + d^3 * x 2 + d^2 * x 3 + d^3 * x 4 + d^2 * x 5 + d^2 * x 6 + d^1 * x 7 + d^3 * x 8
  | 1 => d^3 * x 0 + d^4 * x 1 + d^2 * x 2 + d^3 * x 3 + d^2 * x 4 + d^3 * x 5 + d^1 * x 6 + d^2 * x 7 + d^2 * x 8
  | 2 => d^3 * x 0 + d^2 * x 1 + d^4 * x 2 + d^3 * x 3 + d^2 * x 4 + d^1 * x 5 + d^3 * x 6 + d^2 * x 7 + d^2 * x 8
  | 3 => d^2 * x 0 + d^3 * x 1 + d^3 * x 2 + d^4 * x 3 + d^1 * x 4 + d^2 * x 5 + d^2 * x 6 + d^3 * x 7 + d^3 * x 8
  | 4 => d^3 * x 0 + d^2 * x 1 + d^2 * x 2 + d^1 * x 3 + d^4 * x 4 + d^3 * x 5 + d^3 * x 6 + d^2 * x 7 + d^2 * x 8
  | 5 => d^2 * x 0 + d^3 * x 1 + d^1 * x 2 + d^2 * x 3 + d^3 * x 4 + d^4 * x 5 + d^2 * x 6 + d^3 * x 7 + d^1 * x 8
  | 6 => d^2 * x 0 + d^1 * x 1 + d^3 * x 2 + d^2 * x 3 + d^3 * x 4 + d^2 * x 5 + d^4 * x 6 + d^3 * x 7 + d^1 * x 8
  | 7 => d^1 * x 0 + d^2 * x 1 + d^2 * x 2 + d^3 * x 3 + d^2 * x 4 + d^3 * x 5 + d^3 * x 6 + d^4 * x 7 + d^2 * x 8
  | _ => d^3 * x 0 + d^2 * x 1 + d^2 * x 2 + d^3 * x 3 + d^2 * x 4 + d^1 * x 5 + d^1 * x 6 + d^2 * x 7 + d^4 * x 8

def entry {R : Type} [CommRing R] (d : R) (i j : Nat) :=
  d ^ (((counts[i]?.getD [])[j]?.getD 0))

theorem from_counts {R : Type} [CommRing R] (d : R) (x : V R) (i : Fin 9) :
  actions d x i = entry d i.val 0 * x 0 + entry d i.val 1 * x 1 + entry d i.val 2 * x 2 + entry d i.val 3 * x 3 + entry d i.val 4 * x 4 + entry d i.val 5 * x 5 + entry d i.val 6 * x 6 + entry d i.val 7 * x 7 + entry d i.val 8 * x 8 := by
  have h : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 ∨ i = 4 ∨ i = 5 ∨ i = 6 ∨ i = 7 ∨ i = 8 := by omega
  rcases h with h|h|h|h|h|h|h|h|h <;> subst i <;> rfl

/-- A polynomial left inverse up to a scalar. The first part is the
tensor product of three binary inverses. The correction uses row nine. -/
def undo {R : Type} [CommRing R] (d : R) (y : V R) (i : Fin 9) : R :=
  let s := d^2-1
  let t := d^2-2
  let r := d*(y 0+y 3) - y 1 - y 2 - s*y 8
  match i.val with
  | 0 => d*t*((d^3) * y 0 + (-(d^2)) * y 1 + (-(d^2)) * y 2 + (d) * y 3 + (-(d^2)) * y 4 + (d) * y 5 + (d) * y 6 + (-1) * y 7) + s*d*r
  | 1 => d*t*((-(d^2)) * y 0 + (d^3) * y 1 + (d) * y 2 + (-(d^2)) * y 3 + (d) * y 4 + (-(d^2)) * y 5 + (-1) * y 6 + (d) * y 7) + s*(-1)*r
  | 2 => d*t*((-(d^2)) * y 0 + (d) * y 1 + (d^3) * y 2 + (-(d^2)) * y 3 + (d) * y 4 + (-1) * y 5 + (-(d^2)) * y 6 + (d) * y 7) + s*(-1)*r
  | 3 => d*t*((d) * y 0 + (-(d^2)) * y 1 + (-(d^2)) * y 2 + (d^3) * y 3 + (-1) * y 4 + (d) * y 5 + (d) * y 6 + (-(d^2)) * y 7) + s*d*r
  | 4 => d*t*((-(d^2)) * y 0 + (d) * y 1 + (d) * y 2 + (-1) * y 3 + (d^3) * y 4 + (-(d^2)) * y 5 + (-(d^2)) * y 6 + (d) * y 7)
  | 5 => d*t*((d) * y 0 + (-(d^2)) * y 1 + (-1) * y 2 + (d) * y 3 + (-(d^2)) * y 4 + (d^3) * y 5 + (d) * y 6 + (-(d^2)) * y 7)
  | 6 => d*t*((d) * y 0 + (-1) * y 1 + (-(d^2)) * y 2 + (d) * y 3 + (-(d^2)) * y 4 + (d) * y 5 + (d^3) * y 6 + (-(d^2)) * y 7)
  | 7 => d*t*((-1) * y 0 + (d) * y 1 + (d) * y 2 + (-(d^2)) * y 3 + (d) * y 4 + (-(d^2)) * y 5 + (-(d^2)) * y 6 + (d^3) * y 7)
  | _ => -s^2*r

theorem scaled_inverse {R : Type} [CommRing R] (d : R) (x : V R) (i : Fin 9) :
    undo d (actions d x) i = d^2 * (d^2-2) * (d^2-1)^3 * x i := by
  have h : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 ∨ i = 4 ∨ i = 5 ∨ i = 6 ∨ i = 7 ∨ i = 8 := by omega
  rcases h with h|h|h|h|h|h|h|h|h <;> subst i <;> simp only [undo, actions, show (0 : Fin 9).val = 0 from rfl, show (1 : Fin 9).val = 1 from rfl, show (2 : Fin 9).val = 2 from rfl, show (3 : Fin 9).val = 3 from rfl, show (4 : Fin 9).val = 4 from rfl, show (5 : Fin 9).val = 5 from rfl, show (6 : Fin 9).val = 6 from rfl, show (7 : Fin 9).val = 7 from rfl, show (8 : Fin 9).val = 8 from rfl] <;> grind

theorem ninth_forces {R : Type} [Field R] (d : R) (hd : d ≠ 0) (hn : d^2 ≠ 1)
    (x : V R) (ne : ∃ i, x i ≠ 0) (rel : ∀ i, actions d x i = 0) : d^2 = 2 := by
  obtain ⟨i,hi⟩ := ne
  have hz : undo d (actions d x) i = 0 := by
    unfold undo
    simp only [rel]
    split <;> grind
  rw [scaled_inverse] at hz
  grind

/-- A nonzero dependence for nine actual matchings over the field of seven
elements. Here 3 is a square root of 2 and the ninth coefficient is 1. -/
theorem dependence_witness :
    ∃ (R : Type) (_ : Field R) (d : R) (x : V R),
      d ≠ 0 ∧ d^2 ≠ 1 ∧ x 8 ≠ 0 ∧ (∀ i, actions d x i = 0) ∧ d^2 = 2 := by
  letI : Inv (Fin 7) := ⟨fun a => a ^ (5 : Nat)⟩
  letI : Div (Fin 7) := ⟨fun a b => a * b⁻¹⟩
  letI : HPow (Fin 7) Int (Fin 7) := ⟨fun a n => match n with
    | .ofNat k => a ^ k
    | .negSucc k => (a ^ (k+1))⁻¹⟩
  letI seven : Field (Fin 7) := {
    div_eq_mul_inv := fun _ _ => rfl
    zero_ne_one := by decide
    inv_zero := by decide
    mul_inv_cancel := by
      intro a h
      exact (by decide +kernel : ∀ b : Fin 7, b ≠ 0 → b * b^(5 : Nat) = 1) a h
    zpow_zero := by intro a; rfl
    zpow_succ := by intro a n; exact Semiring.pow_succ a n
    zpow_neg := by
      intro a n
      rcases n with (_ | k) | k
      · rfl
      · rfl
      · exact (by decide +kernel : ∀ b : Fin 7, b = (b^(5 : Nat))^(5 : Nat)) (a^(k+1))
  }
  let x : V (Fin 7) := fun i => match i.val with
    | 0 | 3 => 4
    | 1 | 2 | 8 => 1
    | _ => 0
  have h : ∀ i, actions (3 : Fin 7) x i = 0 := by unfold x; decide +kernel
  refine ⟨Fin 7,seven,3,x,by decide,by decide,?_,h,?_⟩
  · unfold x; decide
  · exact ninth_forces _ (by decide) (by decide) x ⟨8, by unfold x; decide⟩ h

end NinthMatching
