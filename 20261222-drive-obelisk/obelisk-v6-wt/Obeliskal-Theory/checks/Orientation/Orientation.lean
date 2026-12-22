import Obelisk.Recovery
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.Linarith

/-! For fixed positive pair amplitudes a,b,c the rank-one phase is x+i y.
Take q=(a²+b²+c²-1)/(2abc), k=2abc. On the allowed arc x≥q, the scalar
Gram determinant is k(x-q). The statement below works for every q and k>0.
It uses the native Obelisk recovery theorem and a direct minimax argument. -/
set_option autoImplicit false
noncomputable section
namespace Otherness.Orientation
def Fits {X Y : Type} (r : X → Y) (f : X → ℝ) (e : ℝ) : Prop :=
  ∃ h : Set.range r → ℝ, ∀ u, |h ⟨r u,u,rfl⟩ - f u| ≤ e

def Arc (q : ℝ) := {p : ℝ × ℝ // p.1^2+p.2^2=1 ∧ q ≤ p.1}
variable {q k : ℝ}
def dx (u : Arc q) : ℝ := u.val.1
def dy (u : Arc q) : ℝ := u.val.2
def det (k : ℝ) (u : Arc q) : ℝ := k*(dx u - q)
def orient (u : Arc q) : Bool := decide (0 ≤ dy u)
def radius (q : ℝ) := Real.sqrt (1 - (max q 0)^2)

theorem circle (u : Arc q) : dx u ^ 2 + dy u ^ 2 = 1 := u.property.1

theorem exists_iff (q : ℝ) : Nonempty (Arc q) ↔ q ≤ 1 := by
  constructor
  · rintro ⟨u⟩
    have h : q ≤ dx u := u.property.2
    have key : dx u ≤ 1 := by nlinarith [circle u, sq_nonneg (dy u)]
    exact le_trans h key
  · exact fun h => ⟨⟨(1,0), by simp, h⟩⟩

theorem radius_sq (h : q ≤ 1) : radius q ^ 2 = 1 - (max q 0)^2 := by
  have hu : max q 0 ≤ 1 := max_le h zero_le_one
  have hl : 0 ≤ max q 0 := le_max_right _ _
  exact Real.sq_sqrt (by nlinarith)

theorem bound (u : Arc q) : |dy u| ≤ radius q := by
  have h := (exists_iff q).mp ⟨u⟩
  have h1 : q ≤ dx u := u.property.2
  have h2 : (max q 0)^2 ≤ dx u ^ 2 := by
    rcases le_total q 0 with a|a
    · rw [max_eq_right a]; simpa using sq_nonneg (dx u)
    · rw [max_eq_left a]; nlinarith
  have hr : 0 ≤ radius q := Real.sqrt_nonneg _
  nlinarith [circle u, sq_abs (dy u), radius_sq h]

theorem extremes (h : q ≤ 1) :
    ∃ u v : Arc q, dx u = dx v ∧ dy u = radius q ∧ dy v = -radius q := by
  have hi := radius_sq h
  exact ⟨⟨(max q 0,radius q),by dsimp; linarith, le_max_left _ _⟩,
    ⟨(max q 0,-radius q),by dsimp; nlinarith,le_max_left _ _⟩,rfl,rfl,rfl⟩

/-- Giving even the exact determinant does not reduce the minimax error.
The result holds for every readout that factors through the real part. -/
theorem minimax {Y : Type} (g : ℝ → Y) (h : q ≤ 1) (e : ℝ) :
    Fits (fun u : Arc q => g (dx u)) dy e ↔ radius q ≤ e := by
  constructor
  · intro fit
    obtain ⟨u,v,hx,hu,hv⟩ := extremes h
    obtain ⟨w,hw⟩ := fit
    let R := fun u : Arc q => g (dx u)
    have same : (⟨R u,u,rfl⟩ : Set.range R) = ⟨R v,v,rfl⟩ :=
      Subtype.ext (congrArg g hx)
    have h₁ : |w ⟨R u,u,rfl⟩ - dy u| ≤ e := hw u
    have h₂ : |w ⟨R v,v,rfl⟩ - dy v| ≤ e := hw v
    rw [same,hu] at h₁
    rw [hv] at h₂
    linarith [(abs_le.mp h₁).1, (abs_le.mp h₂).2]
  · intro he
    refine ⟨fun _ => 0,fun u => ?_⟩
    simpa using (bound u).trans he

theorem det_minimax (k : ℝ) (h : q ≤ 1) (e : ℝ) :
    Fits (det k : Arc q → ℝ) dy e ↔ radius q ≤ e :=
  minimax (fun x => k*(x-q)) h e

theorem positive_radius (h : q < 1) : 0 < radius q := by
  have hu : max q 0 < 1 := max_lt h zero_lt_one
  have hl : 0 ≤ max q 0 := le_max_right _ _
  unfold radius
  exact Real.sqrt_pos.mpr (by nlinarith)

theorem collision (k : ℝ) (h : q < 1) :
    ¬ ∃ g : Set.range (det k : Arc q → ℝ) → ℝ,
        ∀ u : Arc q, g ⟨det k u,u,rfl⟩ = dy u := by
  intro decoder
  obtain ⟨u,v,hx,hu,hv⟩ := extremes h.le
  have same := (Obelisk.recovery_iff_constant_on_fibres (det k : Arc q → ℝ) dy).mp decoder
  have bad := same u v (by simp only [det,hx])
  linarith [positive_radius h]

theorem sign_suffices (hk : 0 < k) (q : ℝ) :
    let R := fun u : Arc q => (det k u, orient u)
    ∃ g : Set.range R → Arc q, ∀ u : Arc q, g ⟨R u,u,rfl⟩ = u := by
  dsimp only
  apply (Obelisk.recovery_iff_constant_on_fibres
    (fun u : Arc q => (det k u, orient u)) id).mpr
  intro u v same
  have eq : k*(dx u-q) = k*(dx v-q) := congrArg Prod.fst same
  have ex : dx u = dx v := by linarith [mul_left_cancel₀ hk.ne' eq]
  have tag : orient u = orient v := congrArg Prod.snd same
  have ey : dy u = dy v := by
    have e : dy u ^ 2 = dy v ^ 2 := by linarith [circle u,circle v,congrArg (· ^ 2) ex]
    by_cases hu : 0 ≤ dy u <;> by_cases hv : 0 ≤ dy v
    · nlinarith
    · simp [orient,hu,hv] at tag
    · simp [orient,hu,hv] at tag
    · nlinarith
  exact Subtype.ext (Prod.ext ex ey)

#print axioms circle
#print axioms exists_iff
#print axioms radius_sq
#print axioms bound
#print axioms extremes
#print axioms minimax
#print axioms det_minimax
#print axioms positive_radius
#print axioms collision
#print axioms sign_suffices
end Otherness.Orientation
