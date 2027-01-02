open Interval Incidence Separation Factor Direction
def oriented {Y : Type} (r : ℤ → Y) (b : Bool) (z : ℤ) := r (if b then -z else z)
theorem flip {Y : Type} (r : ℤ → Y) (k : ℤ) :
    descends (oriented r true) (shift k) ↔ descends r (shift (-k)) := by
  rw [Factor.fibres,Factor.fibres]
  simp only [oriented,ite_true,shift]
  constructor
  · intro h x y e
    have t := h (-x) (-y) (by simpa using e)
    rwa [show -(-x+k)=x+ -k by omega,show -(-y+k)=y+ -k by omega] at t
  · intro h x y e
    rw [show -(x+k)= -x+ -k by omega,show -(y+k)= -y+ -k by omega]
    exact h _ _ e
def distinguished {Y : Type} (r : ℤ → Y) :=
  forwardOnly r ∧ Return.solve r (recurrent r) ∧ arrow (recurrent r) (shift 1) ∧
    ∃! a, ¬recurrent r a ∧ recurrent r (a+1)
theorem criterion {Y : Type} (r : ℤ → Y) : distinguished r ↔ forwardOnly r :=
  ⟨fun a => a.1,fun h => ⟨h,endogenous _ h⟩⟩
theorem unique {P : Domain} (p : rooted P) (a : ¬throughout P) (i : up P ∨ down P) :
    ∃! b, distinguished (oriented (whole P P) b) := by
  have u : distinguished (oriented (whole P P) false) ↔ up P ∧ ¬down P := by
    change distinguished (whole P P) ↔ _
    rw [criterion,forwardOnly,towardsRight p p,towardsLeft p p];tauto
  have d : distinguished (oriented (whole P P) true) ↔ down P ∧ ¬up P := by
    rw [criterion,forwardOnly,flip,flip,neg_neg,towardsRight p p,towardsLeft p p];tauto
  rw [full p] at a
  rcases i with h|h
  · refine ⟨false,u.mpr (by tauto),?_⟩
    rintro (_|_) e
    · rfl
    · exact ((d.mp e).2 h).elim
  · refine ⟨true,d.mpr (by tauto),?_⟩
    rintro (_|_) e
    · exact ((u.mp e).2 h).elim
    · rfl
theorem intrinsic {X : Type} (F : Bool → X → X) (h : Return.involutions F) (x : X)
    (f : ∀ b v, F b v ≠ v) (t : Endpoint.infiniteTrack F h)
    {P : Domain} (p : rooted P) (a : ¬throughout P) (i : up P ∨ down P) :
    ¬Return.solve (Universal.raw F h x P P) id ∧
    ∃! b, distinguished (oriented (Universal.raw F h x P P) b) := by
  rw [Universal.table F h x f t,Interval.identical p]
  exact ⟨a,unique p a i⟩
