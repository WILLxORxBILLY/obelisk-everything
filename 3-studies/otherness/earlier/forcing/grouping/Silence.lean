import Boundary

/-!
A reference that realizes every reply and separates replies by
cancellation. Only *silence* of three blocks is transported to it.
Neither the association of inputs nor an operation on replies is assumed
by the first theorem.
-/
namespace Obelisk.Grouping.Replies

variable {X D : Type*} [Mul X] {K : X → X → D} {z : D} {r : X}

def Closes (K : X → X → D) (z : D) := ∀ a p, ∃ c, K (a*c) p = z

def Separates (K : X → X → D) (z : D) (r : X) :=
  ∀ a b c, K (a*c) r = z → K (b*c) r = z → K a r = K b r

def Transfers (K : X → X → D) (z : D) (r : X) :=
  ∀ a b c p u v w, K a p = K u r → K b p = K v r → K c p = K w r →
    K ((a*b)*c) p = z → K ((u*v)*w) r = z

/-- Padding with the probe lets one transport a two-block silence as well. -/
theorem pair_transfer (diag : ∀ a, K a a = z) (pad : ∀ a p, K (a*p) p = K a p)
    (tri : Transfers K z r) {a b p u v} (e : K a p = K u r)
    (f : K b p = K v r) (h : K (a*b) p = z) : K (u*v) r = z := by
  rw [← pad]
  exact tri a b p p u v r e f ((diag p).trans (diag r).symm) ((pad _ _).trans h)

/-- Lift the two blocks to the reference. Close their product back at
the original probe. At the reference its lift and the product of the
two separate lifts have a common closer, hence the same reply. -/
theorem transport (diag : ∀ a, K a a = z) (pad : ∀ a p, K (a*p) p = K a p)
    (onto : Function.Surjective (fun a => K a r)) (close : Closes K z)
    (sep : Separates K z r) (tri : Transfers K z r)
    {a b p u v} (e : K a p = K u r) (f : K b p = K v r) : K (a*b) p = K (u*v) r := by
  obtain ⟨c,zero⟩ := close (a*b) p
  obtain ⟨w,hw⟩ := onto (K c p)
  obtain ⟨d,hd⟩ := onto (K (a*b) p)
  exact hd.symm.trans (sep d (u*v) w (pair_transfer diag pad tri hd.symm hw.symm zero)
    (tri a b c p u v w e f hw.symm zero))

theorem three_iff (diag : ∀ a, K a a = z) (pad : ∀ a p, K (a*p) p = K a p)
    (onto : Function.Surjective (fun a => K a r)) (close : Closes K z)
    (sep : Separates K z r) : Transfers K z r ↔ Determines K := by
  constructor
  · intro tri a b p c d q e f
    obtain ⟨u,hu⟩ := onto (K c q)
    obtain ⟨v,hv⟩ := onto (K d q)
    exact (transport diag pad onto close sep tri (e.trans hu.symm) (f.trans hv.symm)).trans
      (transport diag pad onto close sep tri hu.symm hv.symm).symm
  · intro det a b c p u v w e f g zero
    exact (det _ _ p _ _ r (det _ _ p _ _ r e f) g).symm.trans zero

/-- This version allows arbitrary inputs with the observation tests. -/
theorem three_group (tests : Tests K z)
    (onto : Function.Surjective (fun a => K a r)) (close : Closes K z)
    (sep : Separates K z r) :
    Transfers K z r ↔ ∃! f, Joins K f ∧ Other K f ∧
      ∃ g : CommGroup D, g.mul = f ∧ g.one = z :=
  (three_iff tests.diagonal (fun a p => tests.back p a) onto close sep).trans
    (criterion (pack onto) tests)

end Obelisk.Grouping.Replies

namespace Obelisk.Grouping.Replies
variable {X D : Type*} [Group X] {K : X → X → D} {z : D} {r : X}

/-- A group of histories supplies a closer by undoing a block.
Use the empty history for padding, so no insertion law is needed. -/
theorem triples (self : ∀ a, K a a = z) (empty : ∀ a, K 1 a = z)
    (swap : SwapStable K) (onto : Function.Surjective (fun a => K a r)) :
    (Separates K z r ∧ Transfers K z r) ↔
    ∃! f, Joins K f ∧ Other K f ∧ ∃ g : CommGroup D, g.mul = f ∧ g.one = z := by
  have split := unital_criterion (pack onto) self empty swap
    (fun a b c p => by rw [mul_assoc])
  rw [← split]
  constructor
  · rintro ⟨sep,tri⟩
    have lift {a b p u v : X} (e : K a p = K u r) (h : K b p = K v r) :
        K (a*b) p = K (u*v) r := by
      let c := (a*b)⁻¹
      have close : K ((a*b)*c) p = z := by simp [c,empty]
      obtain ⟨w,hw⟩ := onto (K c p)
      obtain ⟨d,hd⟩ := onto (K (a*b) p)
      have pair := tri (a*b) 1 c p d 1 w hd.symm ((empty p).trans (empty r).symm)
        hw.symm (by simpa using close)
      rw [mul_one] at pair
      exact hd.symm.trans (sep d (u*v) w pair (tri a b c p u v w e h hw.symm close))
    intro a b p c d q e h
    obtain ⟨u,hu⟩ := onto (K c q)
    obtain ⟨v,hv⟩ := onto (K d q)
    exact (lift (e.trans hu.symm) (h.trans hv.symm)).trans (lift hu.symm hv.symm).symm
  · intro det
    obtain ⟨f,⟨ok,_,g,eq,unit⟩,_⟩ := split.mp det
    let _ := g
    refine ⟨?_,fun a b c p u v w e h i zero =>
      (det _ _ p _ _ r (det _ _ p _ _ r e h) i).symm.trans zero⟩
    intro a b c ac bc
    rw [ok,← eq] at ac bc
    exact mul_right_cancel (ac.trans bc.symm)

end Obelisk.Grouping.Replies
#print axioms Obelisk.Grouping.Replies.transport
#print axioms Obelisk.Grouping.Replies.three_iff
#print axioms Obelisk.Grouping.Replies.three_group
#print axioms Obelisk.Grouping.Replies.triples
