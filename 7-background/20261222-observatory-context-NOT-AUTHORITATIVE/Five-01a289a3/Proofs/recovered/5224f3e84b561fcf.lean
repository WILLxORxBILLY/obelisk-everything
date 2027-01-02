import ObeliskV6.Bridges.FormBoundary

namespace Locked
open Obelisk ObeliskV6.Bridges.FormBoundary

variable {Θ : Type}
abbrev Six := Prop × Prop × Prop × Prop × Prop × Prop

def facts (p : Pt Rat Θ) : Six :=
  ⟨p.r = 0 ∧ p.h = 1, InInterior p, OnLateralInterface p,
   IsExteriorSite p, InCone p, IsCell p⟩

def decode (a e c k : Prop) : Six := ⟨a, c ∧ ¬ a ∧ ¬ e, c ∧ e, e, c, k⟩

theorem geometry (p : Pt Rat Θ) :
    facts p = decode (p.r = 0 ∧ p.h = 1) (IsExteriorSite p) (InCone p) (IsCell p) := by
  have i : InInterior p ↔ InCone p ∧ ¬(p.r = 0 ∧ p.h = 1) ∧ ¬IsExteriorSite p := by
    simp only [InInterior, InCone, IsExteriorSite]
    grind
  have g : OnLateralInterface p ↔ InCone p ∧ IsExteriorSite p := by
    simp only [OnLateralInterface, InCone, IsExteriorSite]
    grind
  unfold facts decode
  rw [i, g]

/-- Access only the four form-side truth values. -/
theorem four_reads (p : Pt Rat Θ) (x z : Rat) (hv : Reads p x z) :
    facts p = decode (remainderAt p x z).IsZero
      (0 ≤ p.h ∧ p.h < 1 ∧ (remainderAt p x z).det ≤ 0)
      (0 ≤ p.h ∧ p.h ≤ 1 ∧ (remainderAt p x z).PSD)
      (0 ≤ p.h ∧ p.h < 1 ∧ (remainderAt p x z).det ≤ 0 ∧ StateOK x z) := by
  rw [geometry, pointA_iff p x z hv, exterior_iff p x z hv, inCone_iff p x z hv,
    isCell_iff p x z hv]

/-- Alternative optimal selection. -/
theorem alternative (p : Pt Rat Θ) :
    (p.r = 0 ∧ p.h = 1) ↔ InCone p ∧ ¬InInterior p ∧ ¬IsExteriorSite p := by
  simp only [InCone, InInterior, IsExteriorSite]
  grind

def point (r h : Rat) : Pt Rat Unit := ⟨r, (), h⟩
def row (r h : Rat) (a i g e c k : Prop) : Prop :=
  Reads (point r h) r 0 ∧ 0 ≤ h ∧ h ≤ 1 ∧ facts (point r h) = (a,i,g,e,c,k)

/-- Each obstruction occurs on the rational chart, even with one fixed meridian. -/
theorem rows :
    row 1 1 False False False False False False ∧
    row 0 1 True False False False True False ∧
    row 0 0 False True False False True False ∧
    row 1 0 False False True True True True ∧
    row 1 (1/2) False False False True False True ∧
    row 2 (1/2) False False False True False False := by
  simp only [row, Reads, facts, point, InInterior, OnLateralInterface,
    IsCell, TwoSetpointAdmissible, radialSetpoint, verticalSetpoint, InCone,
    IsExteriorSite, Prod.mk.injEq, eq_iff_iff]
  repeat first | apply And.intro | decide +kernel

/-- Mask a subset of the six original answers. -/
def mask (a i g e c k : Prop) (s : Six) : Six :=
  (a ∧ s.1, i ∧ s.2.1, g ∧ s.2.2.1, e ∧ s.2.2.2.1,
    c ∧ s.2.2.2.2.1, k ∧ s.2.2.2.2.2)

/-- Exact alternatives. Each disjunct requires at least four selected answers.
    Restricting attention to charted points of legal height already forces this. -/
theorem necessary (a i g e c k : Prop)
    (recovers : ∀ p q : Pt Rat Unit, Reads p p.r 0 → 0 ≤ p.h → p.h ≤ 1 →
      Reads q q.r 0 → 0 ≤ q.h → q.h ≤ 1 →
      mask a i g e c k (facts p) = mask a i g e c k (facts q) → facts p = facts q) :
    e ∧ k ∧ ((c ∧ (a ∨ i)) ∨ (a ∧ i ∧ g)) := by
  have distinguish : ∀ r h u v b₁ b₂ b₃ b₄ b₅ b₆ d₁ d₂ d₃ d₄ d₅ d₆,
      row r h b₁ b₂ b₃ b₄ b₅ b₆ → row u v d₁ d₂ d₃ d₄ d₅ d₆ →
      mask a i g e c k (b₁,b₂,b₃,b₄,b₅,b₆) = mask a i g e c k (d₁,d₂,d₃,d₄,d₅,d₆) →
      (b₁,b₂,b₃,b₄,b₅,b₆) = (d₁,d₂,d₃,d₄,d₅,d₆) := by
    intro r h u v _ _ _ _ _ _ _ _ _ _ _ _ p q
    rw [← p.2.2.2, ← q.2.2.2]
    exact recovers _ _ p.1 p.2.1 p.2.2.1 q.1 q.2.1 q.2.2.1
  obtain ⟨t, ap, inside, lateral, cell, outside⟩ := rows
  have he := distinguish _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ t outside
  have hk := distinguish _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ outside cell
  have hac := distinguish _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ t ap
  have hic := distinguish _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ t inside
  have hai := distinguish _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ ap inside
  have hgc := distinguish _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ lateral cell
  simp [mask] at he hk hac hic hai hgc
  grind

end Locked

#print axioms Locked.four_reads
#print axioms Locked.alternative
#print axioms Locked.rows
#print axioms Locked.necessary

#print axioms Locked.geometry
