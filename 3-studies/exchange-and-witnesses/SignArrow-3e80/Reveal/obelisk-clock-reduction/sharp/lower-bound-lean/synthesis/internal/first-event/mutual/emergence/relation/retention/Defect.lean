open Incidence Interval Persistence Separation Factor
-- Internal closure under both mates would recover every integer position.
def sealedView (P : Domain) := ∀ x : Domino.Site, P x.1 → ∀ b, P (Domino.pair b x).1
theorem closed {P : Domain} (h : P 0) :
    sealedView P ↔ throughout P := by
  refine ⟨fun s => ?_,fun p x _ b => p _⟩
  intro i;induction i using Int.induction_on with
  | zero => exact h
  | succ n ih => exact s (n,true) ih false
  | pred n ih => exact s (-(n:ℤ),false) ih false
-- Only the interface at the root lacks its A partner inside this system.
def onePort (P : Domain) := P 0 ∧ ∀ x : Domino.Site, P x.1 →
    (P (Domino.pair false x).1 ↔ x ≠ Domino.leftRoot)
theorem cut {P : Domain} (c : connected P) : onePort P ↔ P=region 0 := by
  constructor
  · rintro ⟨e,t⟩
    have r : ¬P (-1) := fun a => (t Domino.leftRoot e).mp a rfl
    have l (i : ℕ) : P i := by
      induction i with
      | zero => simpa using e
      | succ i ih =>
        rw [Nat.cast_succ]
        exact (t (i,true) ih).mpr (by simp [Domino.leftRoot])
    funext i;apply propext
    unfold region
    constructor
    · intro j;by_contra! a
      exact r (c i (-1) 0 j (by omega) (by omega) e)
    · intro a;simpa [Int.toNat_of_nonneg (show 0 ≤ i by omega)] using l i.toNat
  · rintro rfl
    refine ⟨by unfold region;omega,?_⟩
    rintro ⟨i,b⟩ h
    change -0 ≤ i at h
    cases b <;> simp [Domino.pair,region,Domino.leftRoot] <;> omega
theorem inhabited : onePort (region 0) :=
  (cut (outward (a:=0) (by decide +kernel)).1.2).mpr rfl
theorem force {P Q : Domain} (p : connected P) (q : connected Q)
    (l : onePort P) (r : onePort Q) :
    ¬Return.solve (whole P Q) id ∧ forwardOnly (whole P Q) ∧
      (∀ z w, whole P Q z = whole P Q w ↔ Boundary.asks z = Boundary.asks w) ∧
      (∀ z, recurrent (whole P Q) z ↔ 0 < z) := by
  rw [(cut p).mp l,(cut q).mp r]
  refine ⟨?_,strict 0 0,canonical,?_⟩
  · rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
    intro j;exact (by decide +kernel : (1:ℤ) ≠ 2) (j _ _ ((atRoot 1 2).mpr Boundary.forbidden.1))
  · exact start _ (forward 0 0) (clash 0 0)
def extra (i : ℤ) := 0 ≤ i ∨ i= -6
theorem single (z : ℤ) : sees extra (region 0) z ↔ z ≤ 3 := by
  unfold sees extra region
  constructor
  · rintro ⟨i,j,h,g,_,e⟩;omega
  · intro h;exact ⟨-6,6-2*z,Or.inr rfl,by omega,by omega,by omega⟩
theorem alone : descends (whole extra (region 0)) (shift 1) ∧
    descends (whole (region 0) extra) (shift 1) := by
  rw [Factor.fibres,Factor.fibres]
  constructor <;> intro x y e <;> rw [Incidence.fibres] at e ⊢
  · simp only [single,shift] at e ⊢;omega
  · simp only [Separation.swap (region 0) extra,single,shift] at e ⊢;omega
theorem together : whole extra extra 4 = whole extra extra 7 ∧
    whole extra extra 5 ≠ whole extra extra 8 ∧
    ¬descends (whole extra extra) (shift 1) := by
  have m : whole extra extra 4 = whole extra extra 7 := by
    rw [Incidence.fibres];right
    unfold sees extra;constructor <;> rintro ⟨i,j,a,b,l,r⟩ <;> omega
  have k : whole extra extra 5 ≠ whole extra extra 8 := by
    intro g
    have := pin g ⟨-6,-6,Or.inr rfl,Or.inr rfl,by decide +kernel,by decide +kernel⟩
    omega
  exact ⟨m,k,fun d => k ((Factor.fibres _ _).mp d _ _ m)⟩
