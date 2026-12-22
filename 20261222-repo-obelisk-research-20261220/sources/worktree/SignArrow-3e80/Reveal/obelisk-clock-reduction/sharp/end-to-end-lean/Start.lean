import Guard
open Module LinearMap Submodule
namespace ConfinementClock.Device
noncomputable section
variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [FiniteDimensional ℂ H]
variable {d : ℕ} {M : Device H d} {i : V} {b : Bool} {S D : Space H}
namespace Pair
lemma start {n k x s} (f : M.Pair i b S D) (g : M.Pair (step i b) b D S)
    (u : finrank ℂ (M.sideSpace b S) ≤ k) (v : finrank ℂ (M.sideSpace b D) ≤ k)
    (h : x ∈ S) (a : M.Live (n+2*k) i x s) (w : ∀ c, s c → arc c (step i b)) :
    x ∈ M.ready b n := by
  induction n generalizing i S D x s with
  | zero => exact mem_top
  | succ n ih =>
    rw [show n+1+2*k = n+2*k+1 by omega] at a
    rw [ready]
    constructor
    · exact ih g (by rw [back];exact f) v u (f.across _ h)
        (M.nextLive a b) (fun c e => by rw [back];exact e.2)
    · apply (mem_iInf _).mpr
      have t : M.cycleOp (!b) x ∈ M.sideSpace b S := ⟨_,h,rfl⟩
      apply f.saturate g t _ u
      cases k with
      | zero => simp [test]
      | succ k =>
        have q := M.nextLive a (!b)
        rw [show n+2*(k+1) = n+2*k+1+1 by omega] at q
        have e := M.nextLive q (!b)
        rw [back] at e
        have p := M.liveArc (c := i) e (M.twice (f.loc _ h) (!b)) (by
          intro j r _
          have geo : ∀ (j i : V) b, arc j i → arc j (step i (!b)) → arc j (step i b) → j = i :=
            by decide +kernel
          exact geo j i b r.1.2 r.2 (w _ r.1.1))
        exact M.fromSafe (M.twice (f.loc _ h) (!b)) p (by omega)
#print axioms start
