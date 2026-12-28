import Std

/-! The seven translated ideal records and their gaps. The six indices
    are r, l, empty, lrb, lrc, lrbc. Coordinates are lowL,lowR,upperB,upperC.
    Everything here is finite. No distribution or signed lift is assumed. -/
namespace Six
set_option maxHeartbeats 4000000
local instance {α β : Type} {p : α × β → Prop}
    [Decidable (∀ a b, p (a,b))] : Decidable (∀ x, p x) :=
  decidable_of_iff (∀ a b, p (a,b)) ⟨fun h ⟨a,b⟩ => h a b, fun h a b => h (a,b)⟩

abbrev P := Bool × Bool
abbrev V := P × P
abbrev Idx := Fin 6
def z : P := (false,false)
def zero : V := (z,z)
def add (u v : V) : V :=
  ((xor u.1.1 v.1.1,xor u.1.2 v.1.2),(xor u.2.1 v.2.1,xor u.2.2 v.2.2))
def pt (i : Idx) : V :=
  match i.val with
  | 0 => ((true,false),z)
  | 1 => ((false,true),z)
  | 2 => ((true,true),z)
  | 3 => (z,(true,false))
  | 4 => (z,(false,true))
  | _ => (z,(true,true))
def edge (i j : Idx) := add (pt i) (pt j)
def q (a : P) := xor (xor a.1 a.2) (a.1 && a.2)
def Q (a : V) := xor (q a.1) (q a.2)
def det (a b : P) := xor (a.1 && b.2) (a.2 && b.1)
def B (u v : V) := xor (det u.1 v.1) (det u.2 v.2)
def turn (u v : V) := if B u v then add u v else v

/-- No coordinates of a quadratic form are required to count these
    representations. The first six pairs use the seventh point, zero. -/
def reps (v : V) : Nat :=
  let labels := List.finRange 6
  let raw := labels.map pt ++ labels.flatMap (fun i =>
    (labels.filter (i < ·)).map (edge i))
  raw.count v

theorem multiplicity : ∀ v : V,
    reps v = if v = zero then 0 else if Q v then 2 else 1 := by decide
theorem support : ∀ v : V, Q v = true ↔ ∃ i, v = pt i := by decide
theorem coverage : ∀ v : V, v ≠ zero → ∃ i j, i ≠ j ∧ edge i j = v := by decide
theorem same_edge : ∀ i j k l, i ≠ j → edge i j = edge k l →
    (i = k ∧ j = l) ∨ (i = l ∧ j = k) := by decide
theorem polar : ∀ u v : V, Q (add u v) = xor (xor (Q u) (Q v)) (B u v) := by decide
theorem separating : ∀ u, (∀ v, B u v = false) ↔ u = zero := by decide

/-- The form reads whether two edges meet at exactly one endpoint. -/
def incidence (i j k l : Idx) : Bool :=
  xor (xor (i == k) (i == l)) (xor (j == k) (j == l))
theorem shared : ∀ i j k l, B (edge i j) (edge k l) = incidence i j k l := by decide

/-- The F18 transvection on gaps implements a transposition of vertices. -/
def swap (i j k : Idx) : Idx := if k = i then j else if k = j then i else k
theorem transposition : ∀ i j k l, turn (edge i j) (edge k l) =
    edge (swap i j k) (swap i j l) := by decide

/-- In the affine six-point set the very same transposition may need a translation. -/
def offset (g : V) : V := if Q g then zero else g
theorem affine_swap : ∀ i j k, add (turn (edge i j) (pt k)) (offset (edge i j)) =
    pt (swap i j k) := by decide
theorem fixes_centre : ∀ g, g ≠ zero → (offset g = zero ↔ Q g = true) := by decide

/-- A shared source and two distinct nonzero outputs can be inferred exactly
    from the alternating comparison. This is a statement of possibility. -/
theorem two_contacts (u v : V) (hu : u ≠ zero) (hv : v ≠ zero) (hne : u ≠ v) :
    (∃ i j k, edge i j = u ∧ edge i k = v) ↔ B u v = true := by
  constructor
  · rintro ⟨i,j,k,rfl,rfl⟩
    exact (by decide : ∀ i j k, edge i j ≠ zero → edge i k ≠ zero → edge i j ≠ edge i k →
      B (edge i j) (edge i k) = true) i j k hu hv hne
  · obtain ⟨i,j,_,rfl⟩ := coverage u hu
    obtain ⟨k,l,_,rfl⟩ := coverage v hv
    rw [shared]
    intro h
    have meet := (by decide : ∀ i j k l, incidence i j k l = true →
      i = k ∨ i = l ∨ j = k ∨ j = l) i j k l h
    have symm : ∀ x y, edge x y = edge y x := by decide
    rcases meet with h' | h' | h' | h'
    · subst k
      exact ⟨i,j,l,rfl,rfl⟩
    · subst l
      exact ⟨i,j,k,rfl,symm i k⟩
    · subst k
      exact ⟨j,i,l,symm j i,rfl⟩
    · subst l
      exact ⟨j,i,k,symm j i,symm j k⟩

#print axioms multiplicity
#print axioms support
#print axioms coverage
#print axioms same_edge
#print axioms polar
#print axioms separating
#print axioms shared
#print axioms transposition
#print axioms affine_swap
#print axioms fixes_centre
#print axioms two_contacts
end Six
