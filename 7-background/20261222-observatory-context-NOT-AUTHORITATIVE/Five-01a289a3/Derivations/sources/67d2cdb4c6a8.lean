import Obelisk

namespace RobustProbe
variable {S O T : Type}

/-- A disturbance relation specifies all outcomes available from each state. -/
def Adequate (read : S → O) (target : S → T) (disturb : S → S → Prop) :=
  ∀ x y x' y', disturb x x' → disturb y y' → read x' = read y' → target x = target y

def Samples (disturb : S → S → Prop) := {p : S × S // disturb p.1 p.2}

theorem robust_iff (read : S → O) (target : S → T) (disturb : S → S → Prop) :
    (∃ decode : {o // ∃ p : Samples disturb, read p.val.2 = o} → T,
      ∀ p : Samples disturb, decode ⟨read p.val.2,p,rfl⟩ = target p.val.1) ↔
      Adequate read target disturb := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h x y x' y' hx hy e
    exact h ⟨(x,x'),hx⟩ ⟨(y,y'),hy⟩ e
  · intro h x y e
    exact h x.val.1 y.val.1 x.val.2 y.val.2 x.property y.property e

/-- A shared disturbed state defeats any decoder from that state. -/
theorem collision (read : S → O) (target : S → T) (disturb : S → S → Prop)
    (x y z : S) (hx : disturb x z) (hy : disturb y z) (ne : target x ≠ target y) :
    ¬ Adequate read target disturb := by
  intro h
  exact ne (h x y z z hx hy rfl)

/-- Supplying the correct target is an attaining repair for every relation. -/
theorem repair (read : S → O) (target : S → T) (disturb : S → S → Prop) :
    ∀ x y x' y', disturb x x' → disturb y y' →
      (read x', target x) = (read y', target y) → target x = target y := by
  intro _ _ _ _ _ _ h
  exact congrArg Prod.snd h

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms robust_iff
#print axioms collision
#print axioms repair
end RobustProbe
