import Projection
import Early

/-!
# From optimal operator prediction to a test of unavoidable curvature

The three coordinates of the coefficient increment multiply b in the
upper entry, p in the upper entry and b in the real off-diagonal entry.
These are exactly the entries varying under S_t. The other coordinates
are constant. The advanced frame and the conversion from its radial
coefficient to a dimensionless Schwarzschild invariant are hypotheses.
-/
set_option autoImplicit false
noncomputable section
namespace GravityBridge
open GravityProjection GravityCover GravityEarly
variable {n q s : ℕ}

def D (j : Fin 3) : ℝ := if j = 0 then 1 else 0
def L (j : Fin 3) : ℝ := if j = 1 then 2 else if j = 2 then 1 else 0

def optimal (x : Prediction 3 n) (k : ℕ) :=
  ∀ i, score x D L k i ≤ best n D L k

theorem unique (hn : 2 ≤ n) (x : Prediction 3 n) (k : ℕ) :
    optimal x k ↔ x = field n D k := by
  simpa only [optimal, forall_eq] using
    (forced hn (fun m => m = k) rfl (fun _ h => h.le) x D L)

/-- Negative determinant in a supplied advanced frame a=2V+R, b=-R. -/
def symbol (x : Prediction 3 n) (i : Fin n) (V R p w : ℝ) :=
  let a := 2*V+R
  let b := -R
  0 - ((a + x 0 i*b + x 1 i*p)*b - (p + x 2 i*b)^2 - w^2)

theorem characteristic (hn : 2 ≤ n) (x : Prediction 3 n) (k : ℕ)
    (hx : optimal x k) (i : Fin n) (V R p w : ℝ) :
    symbol x i V R p w = 2*V*R + (1-(k:ℝ)/n)*R^2 + p^2 + w^2 := by
  rw [(unique hn x k).mp hx]
  simp [symbol, field, D, GravityRadius.center]
  ring

/-- With the exterior calibration, 12 (1 - f)² = r⁴ R_abcd R^abcd.
The identity from classical geometry is an input, not a Lean conclusion. -/
def curvature (x : Prediction 3 n) (i : Fin n) := 12 * (1-symbol x i 0 1 0 0)^2

theorem reading (hn : 2 ≤ n) (x : Prediction 3 n) (k : ℕ)
    (hx : optimal x k) (i : Fin n) :
    curvature x i = 12 * ((k:ℝ)/n)^2 := by
  unfold curvature
  rw [characteristic hn x k hx]
  ring

/-- Each feasible history gets its own full-information prediction.
A single partial-information minimax prediction would use the maximum. -/
def possibleReading (C : Family (3*q) s) (y : ℝ) : Prop :=
  ∃ k, attainable C k ∧ ∃ x : Prediction 3 (6*q), optimal x k ∧
    ∃ i, curvature x i = y

variable {C : Family (3*q) s}

theorem invariant_spectrum (hq : 0 < q) (ht : triples C) (y : ℝ) :
    possibleReading C y ↔
      y = 16/3 ∨ (y = 0 ∧ ∃ S, exactCover C S) := by
  have hn : 2 ≤ 6*q := by omega
  have nonzero : (q:ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hq.ne'
  have hi : 12 * (((4*q:ℕ):ℝ)/(6*q:ℕ))^2 = 16/3 := by
    push_cast
    field_simp
    ring
  have lo : 12 * (((0:ℕ):ℝ)/(6*q:ℕ))^2 = 0 := by simp
  have hit (k : ℕ) (hk : attainable C k) :
      possibleReading C (12 * ((k:ℝ)/(6*q:ℕ))^2) := by
    have ho := (unique hn (field (6*q) D k) k).mpr rfl
    exact ⟨k,hk,_,ho,⟨0,by omega⟩,reading hn _ k ho _⟩
  constructor
  · rintro ⟨k,hk,x,hx,i,rfl⟩
    rw [reading hn x k hx]
    rcases (GravityEarly.spectrum hq ht k).mp hk with rfl | ⟨rfl,hc⟩
    · exact Or.inl hi
    · exact Or.inr ⟨lo,hc⟩
  · rintro (rfl | ⟨rfl,hc⟩)
    · rw [← hi]
      exact hit _ ((GravityEarly.spectrum hq ht _).mpr (Or.inl rfl))
    · rw [← lo]
      exact hit _ ((GravityEarly.spectrum hq ht _).mpr (Or.inr ⟨rfl,hc⟩))

theorem unavoidable (hq : 0 < q) (ht : triples C) :
    (∀ y, possibleReading C y → 0 < y) ↔ ¬ ∃ S, exactCover C S := by
  constructor
  · intro pos hc
    exact (lt_irrefl (0:ℝ)) (pos 0 ((invariant_spectrum hq ht 0).mpr (Or.inr ⟨rfl,hc⟩)))
  · intro noCover y hy
    rcases (invariant_spectrum hq ht y).mp hy with rfl | ⟨_,hc⟩
    · norm_num
    · exact (noCover hc).elim

#print axioms unique
#print axioms characteristic
#print axioms reading
#print axioms invariant_spectrum
#print axioms unavoidable

end GravityBridge
