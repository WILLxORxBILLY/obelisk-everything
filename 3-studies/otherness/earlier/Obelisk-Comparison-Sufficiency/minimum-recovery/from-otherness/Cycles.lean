import Rules
import RecoveryForcing

/-! Relabel the four rules themselves. A cycle and its inverse are the two
directions of the same charge. Tables are coordinates for the six cycles. -/
namespace Cycles
open Forcing ObeliskV6.Cocycles.Z2xZ2 ObeliskV6.Bridges.RefinementTable
open ObeliskV6.Bridges.DistinctionGroup (Name toG)

abbrev Rule := Bool × Bool
abbrev Relabelling := Rule → Rule
def table (a b c d : Rule) : Relabelling
  | (false,false) => a
  | (false,true) => b
  | (true,false) => c
  | (true,true) => d

def cycle : Signed → Relabelling
  | (_,false,false) => id
  | (false,false,true) => table gZ gXZ gX zero
  | (true,false,true) => table gXZ gZ zero gX
  | (false,true,false) => table gX gZ gXZ zero
  | (true,true,false) => table gXZ zero gX gZ
  | (false,true,true) => table gZ zero gXZ gX
  | (true,true,true) => table gX gXZ zero gZ

def visits (p : Relabelling) : Bool :=
  let a := p zero
  let b := p a
  let c := p b
  a != zero && b != zero && c != zero && b != a && c != a && c != b && p c == zero

def Y : Signed := (false,gXZ)

set_option maxHeartbeats 2000000 in
theorem exhaustive (p : Relabelling) : visits p = true ↔
    p = cycle X ∨ p = cycle (neg X) ∨ p = cycle Z ∨ p = cycle (neg Z) ∨
    p = cycle Y ∨ p = cycle (neg Y) := by
  have lookup (a b c d : Rule) : visits (table a b c d) = true →
      (a,b,c,d) = (gZ,gXZ,gX,zero) ∨ (a,b,c,d) = (gXZ,gZ,zero,gX) ∨
      (a,b,c,d) = (gX,gZ,gXZ,zero) ∨ (a,b,c,d) = (gXZ,zero,gX,gZ) ∨
      (a,b,c,d) = (gZ,zero,gXZ,gX) ∨ (a,b,c,d) = (gX,gXZ,zero,gZ) := by
    rcases a with ⟨(_|_),(_|_)⟩ <;> rcases b with ⟨(_|_),(_|_)⟩ <;>
      rcases c with ⟨(_|_),(_|_)⟩ <;> rcases d with ⟨(_|_),(_|_)⟩ <;> intro h0 <;>
      first | (cases h0; done) | exact .inl rfl | exact .inr (.inl rfl) |
        exact .inr (.inr (.inl rfl)) | exact .inr (.inr (.inr (.inl rfl))) |
        exact .inr (.inr (.inr (.inr (.inl rfl)))) | exact .inr (.inr (.inr (.inr (.inr rfl))))
  have h : p = table (p zero) (p gX) (p gZ) (p gXZ) := by
    funext i
    rcases i with ⟨(_|_),(_|_)⟩ <;> rfl
  constructor
  · rw [h]
    generalize p zero = a, p gX = b, p gZ = c, p gXZ = d
    intro hv
    rcases lookup a b c d hv with t|t|t|t|t|t <;> cases t <;>
      first | exact .inl rfl | exact .inr (.inl rfl) | exact .inr (.inr (.inl rfl)) |
        exact .inr (.inr (.inr (.inl rfl))) | exact .inr (.inr (.inr (.inr (.inl rfl)))) |
        exact .inr (.inr (.inr (.inr (.inr rfl))))
  · rintro (rfl|rfl|rfl|rfl|rfl|rfl) <;> decide

theorem reversal (a : Signed) (u : Rule) : cycle (neg a) (cycle a u) = u := by
  rcases a with ⟨(_|_),(_|_),(_|_)⟩ <;> rcases u with ⟨(_|_),(_|_)⟩ <;> rfl

theorem square (a : Signed) (u : Rule) : cycle a (cycle a u) = add u a.2 := by
  rcases a with ⟨(_|_),(_|_),(_|_)⟩ <;> rcases u with ⟨(_|_),(_|_)⟩ <;> rfl

def rename (a b : Signed) : Relabelling := cycle a ∘ cycle b ∘ cycle (neg a)

theorem exchanges (b : Bool) (v : Signed) :
    rename (b,gX) v = cycle (turn b v) ∧ rename (b,gZ) v = cycle (turnZ b v) := by
  constructor <;> funext i <;> cases b <;> rcases v with ⟨(_|_),(_|_),(_|_)⟩ <;>
    rcases i with ⟨(_|_),(_|_)⟩ <;> rfl

theorem distinct_product (u v : Signed) (hu : u.2 ≠ zero) (hv : v.2 ≠ zero)
    (h : u.2 ≠ v.2) : rename u v = cycle (mul u v) := by
  funext i
  rcases u with ⟨(_|_),(_|_),(_|_)⟩ <;> rcases v with ⟨(_|_),(_|_),(_|_)⟩ <;>
    first | exact (hu rfl).elim | exact (hv rfl).elim | exact (h rfl).elim |
      (rcases i with ⟨(_|_),(_|_)⟩ <;> rfl)

theorem injective (u v : Signed) (hu : u.2 ≠ zero) (hv : v.2 ≠ zero)
    (h : cycle u = cycle v) : u = v := by
  have p := congrFun h zero
  have q := congrFun h gX
  rcases u with ⟨(_|_),(_|_),(_|_)⟩ <;> rcases v with ⟨(_|_),(_|_),(_|_)⟩ <;>
    first | rfl | exact (hu rfl).elim | exact (hv rfl).elim | (cases p; done) | cases q
end Cycles
#print axioms Otherness.Rules.exactly_four
#print axioms Cycles.exhaustive
#print axioms Cycles.injective
#print axioms Cycles.reversal
#print axioms Cycles.square
#print axioms Cycles.exchanges
#print axioms Cycles.distinct_product
