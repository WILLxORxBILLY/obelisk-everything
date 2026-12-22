import Obelisk
open Obelisk Lean.Grind

/-! T2a: relabel_preserves holds for a constant (non-injective) map: collapse every angle to θ₀. -/
example (θ₀ : Nat) (p : Pt Rat Nat) := relabel_preserves (fun _ => θ₀) p
/-! and is `rfl` component by component for any τ on any Θ. -/
example {Θ : Type} (τ : Θ → Θ) (p : Pt Rat Θ) : departure (relabel τ p) = departure p := rfl
/-! With Θ = Unit (the type every witness in the repo uses) every τ fixes the only angle. -/
example (τ : Unit → Unit) (p : Pt Rat Unit) : relabel τ p = p := rfl
/-! Nothing prevents a θ-dependent predicate; the theorem only lists six definitions that never read θ. -/
def marked (p : Pt Rat Nat) : Prop := p.θ = 0
example : marked (⟨1, 0, 0⟩ : Pt Rat Nat) ∧ ¬ marked (relabel (· + 1) ⟨1, 0, 0⟩) := by
  constructor
  · rfl
  · show ¬ ((0:Nat) + 1 = 0); decide

/-! T2b: the "fixed apex" is a Θ-indexed family of distinct formal points. -/
example : (apex 0 : Pt Rat Nat) ≠ apex 1 := by
  intro h; have := congrArg Pt.θ h; simp [apex] at this
/-! axis points at different θ are different points of `Pt`: the type is not Euclidean 3-space. -/
example : (⟨0, 0, 1/2⟩ : Pt Rat Nat) ≠ ⟨0, 1, 1/2⟩ := by
  intro h; have := congrArg Pt.θ h; simp at this

/-! T2c: `exterior_bounded_away_from_axis`: cells come arbitrarily close to the axis. -/
example (ε : Rat) (h0 : 0 < ε) (h1 : ε ≤ 1) : IsCell (⟨ε, (), 1 - ε⟩ : Pt Rat Unit) := by
  rw [isCell_iff_inCellDomain]; simp only [InCellDomain]; grind

/-! T2d: radial half of TwoSetpointAdmissible is implied by IsExteriorSite. -/
example (p : Pt Rat Unit) : IsCell p ↔ (IsExteriorSite p ∧ InCone (verticalSetpoint p)) := by
  simp only [IsCell, IsExteriorSite, TwoSetpointAdmissible, InCone, radialSetpoint, verticalSetpoint]
  grind

/-! T2e: swap_meridional_isometry never asks p.θ = q.θ. -/
example (p q : Pt Rat Nat) := swap_meridional_isometry p q

/-! T2f: swap_breaks_time_order: universal version is immediate; witness mixes exterior and interior. -/
example (p q : Pt Rat Unit) (h : p.r = q.r) : pairX (swap p) = pairX (swap q) := by
  simp only [pairX, swap]; grind
example : IsCell (⟨1/2, (), 3/4⟩ : Pt Rat Unit) ∧ InStrictInterior (⟨1/2, (), 1/4⟩ : Pt Rat Unit) := by
  constructor
  · rw [isCell_iff_inCellDomain]; simp only [InCellDomain]; grind
  · simp only [InStrictInterior]; grind

/-! T2g: inside_stays_inside holds with time running backward too (no `t ≤ t'`). -/
example : (-5 : Rat) < 0 := inside_stays_inside (0:Rat) 1 (-5) 0 (by grind) (by grind)

/-! T2h: moment/shrink: signed sample far from the apex is "fixed". -/
example : moment (shrink (1/2) [(1, 1), (-1, 1)]) = moment [(1, 1), (-1, 1)] := by
  simp only [moment, shrink, List.map, List.foldr]; grind
/-! The missing bridge to the cone is a one-liner that is not in the library. -/
def contract (c : Rat) (p : Pt Rat Unit) : Pt Rat Unit := ⟨c * p.r, p.θ, 1 - c * (1 - p.h)⟩
example (c : Rat) (p : Pt Rat Unit) : sqDistApex (contract c p) = c ^ 2 * sqDistApex p := by
  simp only [sqDistApex, contract]; grind
