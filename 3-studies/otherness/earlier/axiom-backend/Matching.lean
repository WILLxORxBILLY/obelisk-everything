import ObeliskV6.Bridges.DistinctionGroup
import ObeliskV6.Bridges.FourStates

/-!
# The two pairs of names

Only the existing names and their mates enter the construction.
Numerical labels appear at the end to compare with the repository's table.
-/
namespace AxiomBackend.Matching
open ObeliskV6.Bridges.DistinctionGroup (Name onIs onBoth)

def mate : Name → Name
  | .is => .isNot
  | .isNot => .is
  | .neither => .both
  | .both => .neither

theorem pairing (x : Name) :
    mate (mate x) = x ∧ mate x ≠ x ∧ mate x = onIs (onBoth x) := by
  cases x <;> decide

/-- Fix the pair containing x. Exchange the other pair. -/
def reflect (x y : Name) : Name := if y = x ∨ y = mate x then y else mate y

theorem exchanges (y : Name) :
    reflect .is y = onBoth y ∧ reflect .isNot y = onBoth y ∧
    reflect .neither y = onIs y ∧ reflect .both y = onIs y := by
  cases y <;> decide

/-- The action determines the original matching. -/
theorem recover_mate (x y : Name) :
    y = mate x ↔ y ≠ x ∧ reflect x y = y := by
  cases x <;> cases y <;> decide

/-- Precisely the injective relabellings preserving mates preserve the action. -/
theorem natural (f : Name → Name) (hf : Function.Injective f) :
    (∀ x, f (mate x) = mate (f x)) ↔
    ∀ x y, f (reflect x y) = reflect (f x) (f y) := by
  constructor
  · intro h x y
    unfold reflect
    split
    · rename_i same
      exact (ite_eq_left (same.imp (congrArg f) (fun e => (congrArg f e).trans (h x)))).symm
    · rename_i diff
      have ne : ¬ (f y = f x ∨ f y = mate (f x)) :=
        fun e => diff (e.imp (fun a => hf a) (fun a => hf (a.trans (h x).symm)))
      exact (h y).trans (ite_eq_right ne).symm
  · intro h x
    obtain ⟨hne, he⟩ := (recover_mate x (mate x)).mp rfl
    exact (recover_mate _ _).mpr ⟨fun e => hne (hf e), by rw [← h, he]⟩

theorem reflection (x y : Name) :
    reflect x (reflect x y) = y ∧ reflect x (mate y) = mate (reflect x y) := by
  cases x <;> cases y <;> decide

theorem distribute (x y z : Name) :
    reflect x (reflect y z) = reflect (reflect x y) (reflect x z) := by
  have inj : Function.Injective (reflect x) := by
    intro u v e
    rw [← (reflection x u).1, e, (reflection x v).1]
  exact (natural _ inj).mp (fun t => (reflection x t).2) y z

def B (p : Name × Name) := (reflect p.1 p.2, p.1)
def undo (p : Name × Name) := (p.2, reflect p.2 p.1)
def left (p : Name × Name × Name) :=
  let q := B (p.1,p.2.1)
  (q.1,q.2,p.2.2)
def right (p : Name × Name × Name) := (p.1, B p.2)

theorem reversible (p : Name × Name) : undo (B p) = p ∧ B (undo p) = p := by
  exact ⟨Prod.ext rfl (reflection p.1 p.2).1, Prod.ext (reflection p.2 p.1).1 rfl⟩

theorem braid (p : Name × Name × Name) :
    left (right (left p)) = right (left (right p)) :=
  Prod.ext (distribute p.1 p.2.1 p.2.2).symm rfl

/-- Even equivariance under the simultaneous swap is impossible for a
commutative single-name output. No selectivity hypothesis is needed. -/
theorem no_mate_merge (m : Name → Name → Name) (hc : ∀ x y, m x y = m y x)
    (he : ∀ x y, m (mate x) (mate y) = mate (m x y)) : False :=
  (pairing (m .is .isNot)).2.1 ((he .is .isNot).symm.trans (hc .isNot .is))

theorem no_equivariant_merge (m : Name → Name → Name) (hc : ∀ x y, m x y = m y x)
    (hi : ∀ x y, m (onIs x) (onIs y) = onIs (m x y))
    (hb : ∀ x y, m (onBoth x) (onBoth y) = onBoth (m x y)) : False := by
  apply no_mate_merge m hc
  intro x y
  rw [(pairing x).2.2, (pairing y).2.2, hi, hb, (pairing (m x y)).2.2]

/-! The numerical labelling is an adapter to FourStates. -/
open ObeliskV6.Bridges.FourStates (L4 sq4 Bq)

def label : Name → Nat
  | .is => 0
  | .neither => 1
  | .isNot => 2
  | .both => 3

theorem labels : Function.Injective label ∧ ∀ n, n ∈ L4 ↔ ∃ x, label x = n := by
  constructor
  · intro x y
    cases x <;> cases y <;> decide
  · intro n
    constructor
    · intro h
      cases h with
      | head => exact ⟨.is, rfl⟩
      | tail _ h =>
        cases h with
        | head => exact ⟨.neither, rfl⟩
        | tail _ h =>
          cases h with
          | head => exact ⟨.isNot, rfl⟩
          | tail _ h =>
            cases h with
            | head => exact ⟨.both, rfl⟩
            | tail _ h => cases h
    · rintro ⟨x, rfl⟩
      cases x with
      | is => exact .head _
      | neither => exact .tail _ (.head _)
      | isNot => exact .tail _ (.tail _ (.head _))
      | both => exact .tail _ (.tail _ (.tail _ (.head _)))

theorem four_states (x y : Name) :
    label (reflect x y) = sq4 (label x) (label y) ∧
    Prod.map label label (B (x,y)) = Bq (label x,label y) := by
  cases x <;> cases y <;> decide

#print axioms pairing
#print axioms exchanges
#print axioms recover_mate
#print axioms natural
#print axioms reflection
#print axioms distribute
#print axioms reversible
#print axioms braid
#print axioms no_mate_merge
#print axioms no_equivariant_merge
#print axioms labels
#print axioms four_states
end AxiomBackend.Matching
