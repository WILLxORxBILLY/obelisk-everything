import Std

/- Acceptance by a serial receiver with an unbounded slot counter. -/
namespace Guarded

structure Offer where
  owner : Nat
  slot : Nat
  before : Nat
  hit : Bool
  paid : Option Bool
  after : Nat
  value : Bool
  deriving DecidableEq

structure Current where
  owner : Nat
  slot : Nat
  grade : Nat
  pending : Option Offer

def valid (s : Current) (e : Offer) : Prop :=
  s.pending = some e ∧ s.owner = e.owner ∧ s.slot = e.slot ∧ s.grade = e.after

def consume (s : Current) : Current :=
  { s with slot := s.slot + 1, pending := none }

theorem unique (s : Current) (a b : Offer) (ha : valid s a) (hb : valid s b) : a = b :=
  Option.some.inj (ha.1.symm.trans hb.1)

theorem singleUse (s : Current) (a : Offer) : ¬valid (consume s) a := by
  simp [valid, consume]

theorem stale (s t : Current) (a : Offer) (ha : valid s a)
    (later : (consume s).slot ≤ t.slot) : ¬valid t a := by
  intro h
  have h₁ := ha.2.2.1
  have h₂ := h.2.2.1
  simp [consume] at later
  omega

-- In the p0,p1,p2 subspace, hit = x1 XOR x2 and paid = x0.
def output (hit paid : Bool) : Bool := hit && (hit ^^ paid)

theorem correct (hit paid : Bool) :
    output hit paid = (if hit then !paid else false) := by
  cases hit <;> cases paid <;> decide

theorem payOnHit (f : Bool → Bool) :
    ∃ paid, f true ≠ output true paid := by
  cases h : f true
  · exact ⟨false, by decide⟩
  · exact ⟨true, by decide⟩

#print axioms unique
#print axioms singleUse
#print axioms stale
#print axioms correct
#print axioms payOnHit
end Guarded
