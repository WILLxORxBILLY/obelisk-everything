import Colours
import Triple

/-!
The decision uses one comparison between two exchanges of the seed.
In a compatible frame that comparison is equivalent to an infinite progression.
-/
namespace Universal.Exchange
open Forcing.Progression
open ObeliskV6.Bridges.DistinctionGroup (Name)
noncomputable section
variable {A : Type} [Zero A] {L : Exchange (Option A)} {c : Option A → Name} {e : A}

/-- Both answers have the missing charge, including when they are different ports. -/
theorem Frame.same_charge (f : L.Frame c e) :
    c (L.s none (some e) (some 0)) = .neither ∧
    c (L.s none (some 0) (some e)) = .neither := by
  constructor <;>
    rw [f.respects _ _ _ (by rw [f.top]; simp [f.unit,f.origin])
      (by rw [f.top]; simp [f.unit,f.origin]) (by simp [f.unit,f.origin]),
      f.top,f.origin,f.unit] <;> decide

theorem Frame.decision (f : L.Frame c e) :
    L.s none (some e) (some 0) ≠ L.s none (some 0) (some e) ↔ Free L.T e := by
  rw [L.point,L.point,ne_eq,Option.some.injEq,← ne_eq,L.split_iff]
  refine ⟨fun hs n => ?_, fun free => free 3 (by decide)⟩
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    intro hn h
    obtain ⟨k,hk⟩ := f.return_time n h
    have h3 : N L.T k (N L.T 3 e) = 0 := by rw [nest L.generated,← hk,h]
    exact ih k (by omega) (by omega) (L.descend e f.nonzero hs k h3)

/-- If the first two partners agree, the third is that same port. -/
theorem Frame.closed (f : L.Frame c e)
    (h : L.s none (some e) (some 0) = L.s none (some 0) (some e)) :
    L.s (some 0) (some e) none = L.s none (some 0) (some e) := by
  rw [L.point,L.point,Option.some.injEq] at h
  rw [L.point]
  apply L.reciprocal (by simp : none ≠ some (L.R 0 e))
    (fun d => f.nonzero (Option.some.inj d.symm))
  have k := L.rc 0 e 0
  rw [L.r0,h,L.rr] at k
  rw [L.point,← k]

/-- The same one comparison suffices to recover all equality tests of fractions. -/
theorem Frame.recovery (f : L.Frame c e)
    (h : L.s none (some e) (some 0) ≠ L.s none (some 0) (some e))
    (m n p q : ℕ) (hn : 0 < n) (hq : 0 < q) :
    L.port e m n = L.port e p q ↔ m*q = p*n :=
  L.fractions e (f.decision.mp h) m n p q hn hq

theorem Frame.reciprocal (f : L.Frame c e)
    (h : L.s none (some e) (some 0) ≠ L.s none (some 0) (some e))
    (m n : ℕ) (hm : 0 < m) (hn : 0 < n) :
    L.D e (some (L.port e m n)) = some (L.port e n m) :=
  L.invert e (f.decision.mp h) m n hm hn
end
end Universal.Exchange
#print axioms Universal.Exchange.Frame.decision
#print axioms Universal.Exchange.Frame.closed
#print axioms Universal.Exchange.Frame.same_charge
#print axioms Universal.Exchange.Frame.recovery
#print axioms Universal.Exchange.Frame.reciprocal
