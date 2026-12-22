import ContactBit

/-! The regular case has exactly two components under nonmixed writes.
A single missing directed route implies the full classification. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation
open Return Joint Privilege Circuit React
variable {m : Machine} {x y z : X} {i j k : Key} {u v d : Path}
set_option maxHeartbeats 9000000
set_option synthInstance.maxSize 4096

variable {q : X → Bool}

def UsesContact (m : Machine) := ∃ y z, ¬∃ w, Quiet m y w ∧ act m w y = z

theorem pair_count (p : Counts m q) (y : X) :
    q (sq m 0 y) = q y ∧ q (act m [0,1,2] y) = !q y := by
  have l : (act m [0,0] y).1 = y.1 := closedSq m 0 y
  have k : (act m [0,1,2] y).1 = y.1 := closedTri m (by unfold perm; decide : perm 0 1 2) y
  change q (act m [0,0] y) = _ ∧ _
  rw [integrate p,integrate p,telescope,telescope,l,k]
  generalize q y = a, active y.1 = b
  revert a b; decide +kernel

theorem slots (p : Counts m q) (e : z.1 = y.1) :
    (q y = q z ↔ z = y ∨ z = sq m 0 y) := by
  let a := sq m 0 y
  let b := act m [0,1,2] y
  let c := sq m 0 b
  have l : a.1 = y.1 := closedSq m 0 y
  have k : b.1 = y.1 := closedTri m (by unfold perm; decide : perm 0 1 2) y
  have j : c.1 = y.1 := (closedSq m 0 b).trans k
  have qa : q a = q y := (pair_count p y).1
  have qb : q b = !q y := (pair_count p y).2
  have qc : q c = !q y := (pair_count p b).1.trans qb
  have ay : a ≠ y := square m 0 y
  have cb : c ≠ b := square m 0 b
  have by' : b ≠ y := by grind
  have cy : c ≠ y := by grind
  have ba : b ≠ a := by grind
  have ca : c ≠ a := by grind
  have all : z = y ∨ z = a ∨ z = b ∨ z = c := by
    simp only [ne_eq,Prod.ext_iff,l,k,j,e,true_and] at ay cb by' cy ba ca ⊢
    exact (by decide +kernel : ∀ a b c d z : V, b ≠ a → d ≠ c → c ≠ a →
      d ≠ a → c ≠ b → d ≠ b → z = a ∨ z = b ∨ z = c ∨ z = d)
      _ _ _ _ _ ay cb by' cy ba ca
  change _ ↔ z = y ∨ z = a
  grind

theorem same_class (p : Counts m q) (y z : X) :
    q y = q z ↔ Route m y z 4 := by
  refine ⟨fun e => ?_,on_quiet p⟩
  obtain ⟨a,l,h⟩ := (hubs m y).1
  obtain ⟨b,k,g⟩ := (hubs m z).2
  have eq := (on_quiet p h).symm.trans (e.trans (on_quiet p g).symm)
  have mid : Route m a b 2 := by
    rcases (slots p (k.trans l.symm)).mp eq with rfl|rfl
    · exact still _ _ _
    · exact repeat_route m 0 l
  exact (h.chain mid).chain g

theorem exactly (p : Counts m q) (y z : X) :
    (∃ w, Quiet m y w ∧ act m w y = z) ↔ q y = q z := by
  constructor
  · rintro ⟨w,a,h⟩; exact on_quiet p (n := w.length) ⟨w,Nat.le_refl _,a,h⟩
  · intro e
    obtain ⟨w,_,a,h⟩ := (same_class p _ _).mp e
    exact ⟨w,a,h⟩

theorem necessary (r : Reuse m x) : UsesContact m ↔ m.Regular := by
  constructor
  · rintro ⟨y,z,n⟩
    apply Classical.byContradiction
    intro bad
    obtain ⟨w,_,a,b⟩ := bypass r bad y z
    exact n ⟨w,a,b⟩
  · intro reg
    obtain ⟨q,p⟩ := has_bit r reg
    refine ⟨x,act m [0,1,2] x,fun e => ?_⟩
    have ne := (exactly p _ _).mp e
    rw [(pair_count p x).2] at ne
    cases a : q x <;> simp [a] at ne

theorem endpoints (r : Reuse m x) (reg : m.Regular) (w : Path) :
    (∃ u, Quiet m x u ∧ act m u x = act m w x) ↔ trace m x w = false := by
  obtain ⟨q,p⟩ := has_bit r reg
  rw [exactly p,integrate p]
  exact (by decide : ∀ a b : Bool, a = (a ^^ b) ↔ b = false) _ _

#print axioms pair_count
#print axioms slots
#print axioms same_class
#print axioms exactly
#print axioms necessary
#print axioms endpoints
end TwistStudy.Memory.React.Formation
