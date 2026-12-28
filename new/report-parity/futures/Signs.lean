import Cross
import Axial

/-! Coordinate bridge for testing F19 at selected final gaps.
The reference table is the oriented case 00 in two-wire names. -/
namespace Signs
open Turns Cross Paths
set_option autoImplicit false
set_option maxHeartbeats 60000000
set_option maxRecDepth 60000
set_option synthInstance.maxSize 4096

def base (x y : G) := phase x y ^^ ((!(phase x x)) && (!(phase y y)))
def delta (c : Table) (x y : G) := if B x y then c x y ^^ base x y else false
def Pass (c : Table) (S : G → Prop) := ∀ a x y, S (label a x y) → error c a x y = false
def Full (c : Table) := ∀ a x y, error c a x y = false

theorem base_order : Turns.Order base := by unfold Turns.Order; decide +kernel
theorem base_ok : Full base := by unfold Full; decide +kernel

variable {c : Table}

theorem sym (o : Turns.Order c) (x y : G) : delta c x y = delta c y x := by
  unfold delta
  rw [b_sym y x]
  split
  next h =>
    exact (show ∀ a b x y : Bool, (a ^^ b) = true → (x ^^ y) = true →
      (a ^^ x) = (b ^^ y) by decide) _ _ _ _ (o x y h) (base_order x y h)
  rfl

theorem off (x y : G) (h : B x y = false) : delta c x y = false := by simp [delta,h]

theorem silent (c : Table) (a x y : G) (h : B x y = false) : error c a x y = false := by
  let u : X := (false,a)
  let v : X := (false,x)
  let w : X := (false,y)
  have n : ¬Active v w := by simp [Active,v,w,h]
  have m : ¬Active (R c u v) (R c u w) := by
    unfold Active; rw [projection,projection,together]; exact n
  change ((R c u (R c w v)).1 ^^ (R c (R c u w) (R c u v)).1) = false
  rw [(fixed _ _ _).mpr n,(fixed _ _ _).mpr m,Bool.xor_self]

theorem expansion (c : Table) (a x y : G) (h : B x y = true) :
    error c a x y =
    ((c x y ^^ offset c (false,a) (T y x)) ^^
      (offset c (false,a) x ^^ offset c (false,a) y ^^ c (T a x) (T a y))) := by
  have t := (together a x y).trans h
  simp only [error,lhs,rhs,R,offset,h,t,↓reduceIte,Bool.false_xor,Bool.xor_assoc]

theorem diff (c : Table) (a x : G) :
    delta c x a = (offset c (false,a) x ^^ offset base (false,a) x) := by
  unfold offset delta
  cases B x a <;> simp

theorem vanishes (c : Table) (a x y : G) (h : B x y = true) :
    error c a x y = false ↔ (delta c x y ^^ delta c (T y x) a) =
      (delta c x a ^^ delta c y a ^^ delta c (T a x) (T a y)) := by
  have ref := base_ok a x y
  rw [expansion base _ _ _ h] at ref
  have t := (together a x y).trans h
  rw [expansion c _ _ _ h,diff c a (T y x),diff c a x,diff c a y,
      show delta c x y = (c x y ^^ base x y) by simp [delta,h],
      show delta c (T a x) (T a y) = (c (T a x) (T a y) ^^ base (T a x) (T a y))
        by simp [delta,t]]
  exact (show ∀ a b c d e f g h i j : Bool,
      ((f ^^ g) ^^ (h ^^ i ^^ j)) = false →
      (((a ^^ b) ^^ (c ^^ d ^^ e)) = false ↔
        ((a ^^ f) ^^ (b ^^ g)) = ((c ^^ h) ^^ (d ^^ i) ^^ (e ^^ j)))
    by decide +kernel) _ _ _ _ _ _ _ _ _ _ ref

def site (i : Site) : Nat :=
  match i.val with
  | 0 => 0
  | 1 => 14
  | 2 => 11
  | 3 => 8
  | 4 => 2
  | _ => 15

def edge (i j : Site) : G := ⟨((site i ^^^ site j) - 1) % 15,Nat.mod_lt _ (by decide)⟩
def face (c : Table) (i j k : Site) := delta c (edge i j) (edge j k)
abbrev seen (S : G → Prop) (i j : Site) := S (edge i j)

theorem rev : ∀ i j, edge i j = edge j i := by decide +kernel
theorem hits : ∀ i j k, Tri i j k →
    B (edge i j) (edge j k) = true ∧ T (edge j k) (edge i j) = edge i k := by decide +kernel
theorem quiet : ∀ i j k l, Four i j k l →
    B (edge i j) (edge k l) = false ∧ T (edge k l) (edge i j) = edge i j := by decide +kernel
theorem cover : ∀ x y : G, B x y = true →
    ∃ i j k, Tri i j k ∧ x = edge i j ∧ y = edge j k := by decide +kernel

theorem reverse (o : Turns.Order c) : Axial.Reverse (face c) := by
  intro i j k _
  unfold face
  rw [sym o,rev k j,rev j i]

#print axioms base_order
#print axioms base_ok
#print axioms sym
#print axioms off
#print axioms silent
#print axioms expansion
#print axioms diff
#print axioms vanishes
#print axioms rev
#print axioms hits
#print axioms quiet
#print axioms cover
#print axioms reverse
end Signs
