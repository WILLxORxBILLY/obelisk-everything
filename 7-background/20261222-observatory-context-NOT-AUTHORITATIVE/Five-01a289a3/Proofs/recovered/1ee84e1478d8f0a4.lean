import ObeliskV6.Bridges.AbelianStokes

/-!
# Two-port loop commutation and a shear extension

The first theorem uses the original periodic walks at one common ordered base cell.
The other theorems analyze a new link with one additional scalar. It preserves the
shared vector and bracket but can move the other port off its designated line.

These are finite algebraic results. No continuum limit, metric connection, field
equation or rule for selecting the new scalars is assumed or derived.
-/

namespace GravityPorts

open Obelisk.ExteriorField
open ObeliskV6.Bridges.PortTransport
open ObeliskV6.Bridges.CycleHolonomy
open ObeliskV6.Bridges.AbelianStokes

variable {α : Type} [Lean.Grind.Field α]

/-- Original even holonomies at one ordered base cell commute on every port. -/
theorem even_commute (P Q : Nat → Port α) (m n : Nat)
    (hP : ∀ i, bracket (P i) (P (i + 1)) ≠ 0)
    (hQ : ∀ i, bracket (Q i) (Q (i + 1)) ≠ 0)
    (hp : ∀ i, P (i + 2 * m) = P i) (hq : ∀ i, Q (i + 2 * n) = Q i)
    (h0 : Q 0 = P 0) (h1 : Q 1 = P 1) (v : Port α) :
    holN P (2 * m) (holN Q (2 * n) v) = holN Q (2 * n) (holN P (2 * m) v) := by
  let c := prodTo (fun j => rho P (2 * j)) m
  let d := prodTo (fun j => rho Q (2 * j)) n
  have hc : c ≠ 0 := by
    have h := (even_cycle P hP m hp).2.2
    change c * _ = 1 at h
    intro he
    rw [he] at h
    grind
  have hd : d ≠ 0 := by
    have h := (even_cycle Q hQ n hq).2.2
    change d * _ = 1 at h
    intro he
    rw [he] at h
    grind
  have hQ' (w : Port α) : holN Q (2 * n) w = boost (P 0) (P 1) d w := by
    rw [even_cycle_is_boost Q hQ n hq, h0, h1]
  have hP' (w : Port α) : holN P (2 * m) w = boost (P 0) (P 1) c w :=
    even_cycle_is_boost P hP m hp w
  have hbase : bracket (P 0) (P 1) ≠ 0 := hP 0
  rw [curvature_adds _ _ c d hbase hc hd _ _ hP' hQ' v,
      curvature_adds _ _ d c hbase hd hc _ _ hQ' hP' v, show c * d = d * c by grind]

/-- A transvection along the shared vector. -/
def shear (s : Port α) (t : α) (v : Port α) : Port α :=
  addP v (smulP (t * bracket v s) s)

theorem shear_fixed (s : Port α) (t : α) : shear s t s = s := by
  cases s
  simp only [shear, addP, smulP, bracket, Port.mk.injEq]
  constructor <;> grind

theorem shear_bracket (s : Port α) (t : α) (v w : Port α) :
    bracket (shear s t v) (shear s t w) = bracket v w := by
  cases s; cases v; cases w
  simp only [shear, addP, smulP, bracket]
  grind

theorem shear_zero (s v : Port α) : shear s 0 v = v := by
  cases v
  simp only [shear, addP, smulP, Port.mk.injEq]
  constructor <;> grind

/-- Composition adds parameters on one fixed axis. -/
theorem shear_add (s : Port α) (t u : α) (v : Port α) :
    shear s t (shear s u v) = shear s (t + u) v := by
  cases s; cases v
  simp only [shear, addP, smulP, bracket, Port.mk.injEq]
  constructor <;> grind

/-- The original link commutes with a shear along its shared port. -/
theorem transport_shear (x s y : Port α) (t : α)
    (hx : bracket x s ≠ 0) (hy : bracket y s ≠ 0) (v : Port α) :
    transport x s y (shear s t v) = shear s t (transport x s y v) := by
  have hb := transport_bracket x s y hx hy v s
  rw [transport_shared x s y hx] at hb
  unfold shear
  rw [transport_add, transport_smul, transport_shared x s y hx, hb]

/-- A candidate link carrying an additional scalar on each oriented edge. -/
def link (x s y : Port α) (t : α) (v : Port α) : Port α :=
  shear s t (transport x s y v)

theorem link_zero (x s y v : Port α) : link x s y 0 v = transport x s y v :=
  shear_zero _ _

theorem link_shared (x s y : Port α) (t : α) (hx : bracket x s ≠ 0) :
    link x s y t s = s := by
  rw [link, transport_shared x s y hx, shear_fixed]

theorem link_bracket (x s y : Port α) (t : α)
    (hx : bracket x s ≠ 0) (hy : bracket y s ≠ 0) (v w : Port α) :
    bracket (link x s y t v) (link x s y t w) = bracket v w := by
  rw [link, link, shear_bracket, transport_bracket x s y hx hy]

/-- This is where the new link departs from port-to-port transport. -/
theorem link_other_bracket (x s y : Port α) (t : α) (hx : bracket x s ≠ 0)
    (hy : bracket y s ≠ 0) : bracket (link x s y t x) y =
    t * bracket x s * bracket s y := by
  have hb := transport_bracket x s y hx hy x s
  rw [transport_shared x s y hx] at hb
  rw [link, shear, hb, transport_port]
  cases y; cases s
  simp only [bracket, addP, smulP]
  grind

/-- Two consecutive links with the same shared vector. -/
theorem link_trans (x s y z : Port α) (t u : α)
    (hx : bracket x s ≠ 0) (hy : bracket y s ≠ 0) (hz : bracket z s ≠ 0)
    (v : Port α) : link y s z u (link x s y t v) = link x s z (u + t) v := by
  unfold link
  rw [transport_shear y s z t hy hz, shear_add, transport_trans x s y z hx hy hz]

theorem link_inverse (x s y : Port α) (t : α)
    (hx : bracket x s ≠ 0) (hy : bracket y s ≠ 0) (v : Port α) :
    link y s x (-t) (link x s y t v) = v := by
  rw [link_trans x s y x t (-t) hx hy hx, show -t + t = 0 by grind,
      link_zero, transport_self x s hx]

/-- The original star was flat. The new star measures the oriented sum. -/
theorem star_shear (x s y z : Port α) (t u r : α)
    (hx : bracket x s ≠ 0) (hy : bracket y s ≠ 0) (hz : bracket z s ≠ 0)
    (v : Port α) :
    link z s x r (link y s z u (link x s y t v)) = shear s (r + (u + t)) v := by
  rw [link_trans x s y z t u hx hy hz, link_trans x s z x _ r hx hz hx,
      link, transport_self x s hx]

def e1 : Port α := ⟨1, 0⟩
def e2 : Port α := ⟨0, 1⟩

/-- On the first basis vector the two orders differ by the product of the parameters. -/
theorem shear_order_gap (t u : α) :
    (shear e1 t (shear e2 u e1)).u - (shear e2 u (shear e1 t e1)).u = -(t * u) := by
  simp only [shear, e1, e2, addP, smulP, bracket]
  grind

theorem shear_noncommute (t u : α) (ht : t ≠ 0) (hu : u ≠ 0) :
    shear e1 t (shear e2 u e1) ≠ shear e2 u (shear e1 t e1) := by
  intro h
  have hgap := shear_order_gap t u
  rw [h] at hgap
  have ht' := Lean.Grind.Field.mul_inv_cancel ht
  have hu' := Lean.Grind.Field.mul_inv_cancel hu
  grind

/-- A three-link star with all its extra shear on the first link. -/
def star (x s y z : Port α) (t : α) (v : Port α) : Port α :=
  link z s x 0 (link y s z 0 (link x s y t v))

/-- Two closed stars at the same unordered base cell {e1, e2}, one through each
shared port, fail to commute when both added parameters are nonzero. -/
theorem stars_noncommute (y z : Port α)
    (hy₁ : bracket y e1 ≠ 0) (hz₁ : bracket z e1 ≠ 0)
    (hy₂ : bracket y e2 ≠ 0) (hz₂ : bracket z e2 ≠ 0)
    (t u : α) (ht : t ≠ 0) (hu : u ≠ 0) :
    star e2 e1 y z t (star e1 e2 y z u e1) ≠ star e1 e2 y z u (star e2 e1 y z t e1) := by
  have h : bracket (e1 : Port α) e2 ≠ 0 := by simp only [e1, e2, bracket]; grind
  have h' := bracket_swap_ne e1 e2 h
  have h₁ (v : Port α) : star e2 e1 y z t v = shear e1 t v := by
    rw [star, star_shear e2 e1 y z t 0 0 h' hy₁ hz₁, show 0 + (0 + t) = t by grind]
  have h₂ (v : Port α) : star e1 e2 y z u v = shear e2 u v := by
    rw [star, star_shear e1 e2 y z u 0 0 h hy₂ hz₂, show 0 + (0 + u) = u by grind]
  rw [h₁, h₂, h₂, h₁]
  exact shear_noncommute t u ht hu

#print axioms even_commute
#print axioms shear_fixed
#print axioms shear_bracket
#print axioms shear_zero
#print axioms shear_add
#print axioms transport_shear
#print axioms link_zero
#print axioms link_shared
#print axioms link_bracket
#print axioms link_other_bracket
#print axioms link_trans
#print axioms link_inverse
#print axioms star_shear
#print axioms shear_order_gap
#print axioms shear_noncommute
#print axioms stars_noncommute

end GravityPorts
