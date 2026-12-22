import Attenuation
import Selection
import Consensus

/-!
# From order-preserving insertion and additive writes to one null quadratic shift

The input permits an arbitrary response at every address, with no support or
preferred spatial direction. Only the entire one-event map has to preserve the
cone. Nontriviality at some address suffices. The mixer is specified by row
equalization and conservation of the updated row sum. The theorem applies
pointwise to every address and every initial uniform symbol, at every size.

The conclusion concerns the quadratic form on a supplied Lorentz cone.
A spacetime interpretation requires additional choices of frame, units and geometry.
-/

set_option autoImplicit false
noncomputable section

namespace GravityJoin

open Filter Topology GravityAttenuation GravityConsensus
open scoped RealInnerProductSpace

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

abbrev Symbol (E : Type*) := ℝ × E

def quadratic (a : Symbol E) : ℝ := a.1 ^ 2 - ‖a.2‖ ^ 2

def component (s : E) (a : Symbol E) : ℝ := a.1 - ⟪s, a.2⟫

/-- The cone condition is imposed on the whole event, x ↦ x + D x. -/
def Preserves (D : Response E) : Prop :=
  ∀ x, InCone x → InCone (x + D x)

def TwoWrites (D : Response E) : Prop :=
  ∀ x, (x + D x) + D (x + D x) = x + (2 : ℝ) • D x

/-- The two-write condition extends to arbitrary additive repeats, so the
increment itself is positive. -/
theorem positive_increment {D : Response E} (hp : Preserves D) (ha : TwoWrites D) :
    Positive D := by
  have hz := GravitySelection.twice D ha
  apply GravitySelection.increment_positive
  intro m x hx
  induction m with
  | zero => simpa using hx
  | succ m ih =>
    have h := hp _ ih
    rw [map_add, map_smul, hz, smul_zero, add_zero] at h
    rw [Nat.cast_succ, add_smul, one_smul, ← add_assoc]
    exact h

/-- The sum before equalization evaluates every address of the full square. -/
def Balanced (D : Rule (Response E)) {n : ℕ}
    (step : Table n (Symbol E) → Table n (Symbol E)) : Prop :=
  (∀ z i j l, step z i j = step z i l) ∧
    ∀ z i, ∑ j, step z i j = ∑ j, (z i j + D n i j (z i j))

theorem step_forced (D : Rule (Response E)) (h : Natural D)
    (hp : ∀ n i j, Preserves (D n i j)) (ha : ∀ n i j, TwoWrites (D n i j))
    (hl : Tendsto (mean (fun n i j => traceAtIdentity (D n i j))) atTop (𝓝 0))
    {n : ℕ} (hn : 0 < n) (step : Table n (Symbol E) → Table n (Symbol E))
    (hb : Balanced D step) : step = tick (D 1 0 0) := by
  have sel := positive_response_selected D h
    (fun m a b => positive_increment (hp m a b) (ha m a b)) hl
  funext z
  apply mix_unique hn _ _ (hb.1 z)
  intro i
  rw [hb.2 z i]
  refine Finset.sum_congr rfl (fun j _ => ?_)
  rw [sel n i j]
  unfold write
  split <;> rfl

theorem null_shift {s : E} (hs : ‖s‖ = 1) (a : Symbol E) (c : ℝ) :
    quadratic (a + c • ((1,s) : Symbol E)) = quadratic a + 2 * c * component s a := by
  simp only [quadratic, component, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd,
    smul_eq_mul, mul_one, norm_add_sq_real, real_inner_smul_right, norm_smul, hs,
    Real.norm_eq_abs, sq_abs]
  rw [real_inner_comm a.2 s]
  ring

/-- One direction s and one positive gain β work simultaneously across all
sizes, all permitted mixers, all event counts and all initial symbols. -/
theorem common_null_update (D : Rule (Response E)) (h : Natural D)
    (hp : ∀ n i j, Preserves (D n i j)) (ha : ∀ n i j, TwoWrites (D n i j))
    (hl : Tendsto (mean (fun n i j => traceAtIdentity (D n i j))) atTop (𝓝 0))
    (hne : ∃ n i j, D n i j ≠ 0) :
    ∃ (s : E) (β : ℝ), ‖s‖ = 1 ∧ 0 < β ∧ β = traceAtIdentity (D 1 0 0) ∧
      ∀ (n : ℕ), 0 < n → ∀ step : Table n (Symbol E) → Table n (Symbol E),
        Balanced D step → ∀ (k : ℕ) (a : Symbol E) (i j : Fin n),
        let y := step^[k] (uniform n a) i j
        y = a + (β / 2 * ((k : ℝ) / n) * component s a) • ((1,s) : Symbol E) ∧
        quadratic y = quadratic a + β * ((k : ℝ) / n) * (component s a)^2 := by
  have pos : ∀ n i j, Positive (D n i j) :=
    fun n i j => positive_increment (hp n i j) (ha n i j)
  have nonzero : D 1 0 0 ≠ 0 := by
    obtain ⟨m,i,j,hij⟩ := hne
    rw [positive_response_selected D h pos hl m i j] at hij
    by_contra hh
    simp [hh] at hij
  have sqz := GravitySelection.twice (D 1 0 0) (ha 1 0 0)
  obtain ⟨s,hs,hu,haxis,hform⟩ := GravitySelection.selected (pos 1 0 0) nonzero sqz
  let u := (D 1 0 0 GravitySelection.axis).1
  refine ⟨s,2*u,hs,mul_pos (by norm_num) hu,rfl,?_⟩
  intro n hn step hb k a i j
  dsimp only
  have result : step^[k] (uniform n a) i j =
      a + (2*u / 2 * ((k : ℝ) / n) * component s a) • ((1,s) : Symbol E) := by
    rw [step_forced D h hp ha hl hn step hb, each_address hn _ sqz, hform a, haxis,
      smul_smul, smul_smul]
    change a + ((k : ℝ) / n * component s a * u) • ((1,s) : Symbol E) = _
    congr 2
    ring
  refine ⟨result, ?_⟩
  rw [result, null_shift hs]
  ring

/-- In the aligned frame the advanced covector has time component v
and spatial component (v+r)s+x, with x transverse to s. -/
def advanced (s : E) (v r : ℝ) (x : E) : Symbol E := (v, (v+r) • s + x)

/-- The characteristic polynomial in the advanced coordinates. The choice
of this coordinate interpretation is separate from the response law. -/
theorem advanced_characteristic (D : Rule (Response E)) (h : Natural D)
    (hp : ∀ n i j, Preserves (D n i j)) (ha : ∀ n i j, TwoWrites (D n i j))
    (hl : Tendsto (mean (fun n i j => traceAtIdentity (D n i j))) atTop (𝓝 0))
    (hne : ∃ n i j, D n i j ≠ 0) :
    ∃ (s : E) (β : ℝ), ‖s‖ = 1 ∧ 0 < β ∧ β = traceAtIdentity (D 1 0 0) ∧
      ∀ (n : ℕ), 0 < n → ∀ step : Table n (Symbol E) → Table n (Symbol E),
        Balanced D step → ∀ (k : ℕ) (v r : ℝ) (x : E), ⟪s, x⟫ = 0 →
        ∀ i j : Fin n,
        -quadratic (step^[k] (uniform n (advanced s v r x)) i j) =
          2*v*r + (1 - β*((k : ℝ)/n))*r^2 + ‖x‖^2 := by
  obtain ⟨s,β,hs,hβ,ht,hout⟩ := common_null_update D h hp ha hl hne
  refine ⟨s,β,hs,hβ,ht,?_⟩
  intro n hn step hb k v r x hx i j
  rw [(hout n hn step hb k (advanced s v r x) i j).2]
  unfold advanced quadratic component
  dsimp only
  rw [norm_add_sq_real, real_inner_smul_left, inner_add_right, real_inner_smul_right,
    real_inner_self_eq_norm_sq, norm_smul, mul_pow, Real.norm_eq_abs, sq_abs, hx, hs]
  ring

#print axioms positive_increment
#print axioms step_forced
#print axioms null_shift
#print axioms common_null_update
#print axioms advanced_characteristic

end GravityJoin
