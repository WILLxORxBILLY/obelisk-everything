import Selection
/-! Separating the local normalized comparison language from operations
on the four underlying counts. See README.md for the smooth argument. -/
namespace ReversalTest
noncomputable section

/-- The first bin varies. The other three have counts 4,1,1.
With total t, the sum of squared multiplicities is (t-6)^2+18. -/
def rate (t : ℝ) := (t^2-((t-6)^2+18))/t^2
def rayK (s t : ℝ) := Counts.score s (s-4) (s-10) (s-10) t (t-4) (t-10) (t-10)
theorem all_scores (s t : ℝ) : rayK s t = 1 := by
  unfold rayK Counts.score
  have h : 3*(s-t)^2 - (s-4-(t-4))^2 - (s-10-(t-10))^2 - (s-10-(t-10))^2 = 0 := by ring
  rw [h]; simp

/-- The lift of this ray is affine in the reciprocal total. -/
theorem lift_line (t : ℝ) (ht : t ≠ 0) :
    (t-4)/t = 1-4/t ∧ (t-10)/t = 1-10/t ∧
    Counts.last t (t-4) (t-10) (t-10) = -16+72/t := by
  unfold Counts.last
  constructor
  · field_simp
  constructor
  · field_simp
  · field_simp; ring

theorem rate_line (t : ℝ) (ht : t ≠ 0) : rate t = 12*(1/t)-54*(1/t)^2 := by
  unfold rate
  field_simp
  ring

theorem flipped_rates (d : ℝ) :
    12*(1/18-d)-54*(1/18-d)^2 = 1/2-6*d-54*d^2 ∧
    12*(1/18+d)-54*(1/18+d)^2 = 1/2+6*d-54*d^2 := by
  constructor <;> ring

theorem straddle (d : ℝ) (hd : 0 < d) (hs : d < 1/18) :
    12*(1/18-d)-54*(1/18-d)^2 < 1/2 ∧ 1/2 < 12*(1/18+d)-54*(1/18+d)^2 := by
  rw [(flipped_rates d).1, (flipped_rates d).2]
  constructor <;> nlinarith [mul_pos hd (sub_pos.mpr hs)]

theorem integer_witness :
    (2:ℝ)/18 - 1/36 = 1/12 ∧ rate 18 = 1/2 ∧ rate 36 = 7/24 ∧ rate 12 = 5/8 := by
  norm_num [rate]

/-- Local comparison syntax. An atom can apply any scalar test to the
entire matrix of scores, but receives no names, totals or count vectors. -/
inductive Query where
  | test : ((ℕ → ℕ → ℝ) → Prop) → Query
  | same : ℕ → ℕ → Query
  | neg : Query → Query
  | both : Query → Query → Query
  | somePoint : Query → Query

variable {X : Type}
def put (x : X) (v : ℕ → X) : ℕ → X
  | 0 => x
  | n+1 => v n

def eval (K : X → X → ℝ) : Query → (ℕ → X) → Prop
  | .test t, v => t (fun i j => K (v i) (v j))
  | .same i j, v => v i = v j
  | .neg a, v => ¬ eval K a v
  | .both a b, v => eval K a v ∧ eval K b v
  | .somePoint a, v => ∃ x, eval K a (put x v)

theorem move_put (r : Equiv.Perm X) (x : X) (v : ℕ → X) :
    r ∘ put x v = put (r x) (r ∘ v) := by
  funext n
  cases n <;> rfl

theorem invariant (K : X → X → ℝ) (r : Equiv.Perm X)
    (iso : ∀ x y, K (r x) (r y) = K x y) (a : Query) (v : ℕ → X) :
    eval K a (r ∘ v) ↔ eval K a v := by
  induction a generalizing v with
  | test t => simp only [eval, Function.comp_apply, iso]
  | same i j => simp [eval]
  | neg a ih => exact not_congr (ih v)
  | both a b ha hb => exact and_congr (ha v) (hb v)
  | somePoint a ih =>
    simp only [eval]
    constructor
    · rintro ⟨y,hy⟩
      obtain ⟨x,rfl⟩ := r.surjective y
      rw [← move_put] at hy
      exact ⟨x,(ih _).mp hy⟩
    · rintro ⟨x,hx⟩
      exact ⟨r x, by rw [← move_put]; exact (ih _).mpr hx⟩

/-- A unique output defined by a score formula commutes with the symmetry.
There is no covariance hypothesis on F. -/
theorem unique_transport (K : X → X → ℝ) (r : Equiv.Perm X)
    (iso : ∀ x y, K (r x) (r y) = K x y) (a : Query)
    (F : (ℕ → X) → X) (graph : ∀ v y, eval K a (put y v) ↔ y = F v)
    (v : ℕ → X) : F (r ∘ v) = r (F v) := by
  have h := (invariant K r iso a (put (F v) v)).mpr ((graph v _).mpr rfl)
  rw [move_put] at h
  exact ((graph _ _).mp h).symm

/-- Along the replication launch, the scalar component paired with the
middle axis is -λ f times that component of Z. At the witness f=2/3
and raw first contrast Z1=14/18. -/
def component (l : ℝ) := Selection.force l (-(2/3)) 0 (14/18) 0
theorem defect (l : ℝ) : component l - (-component l) = -(28/27)*l := by
  unfold component Selection.force; ring
theorem at_witness (l : ℝ) : component l = -component l ↔ l = 0 := by
  rw [← sub_eq_zero, defect]
  constructor <;> intro h <;> linarith
end
end ReversalTest
#print axioms ReversalTest.all_scores
#print axioms ReversalTest.lift_line
#print axioms ReversalTest.rate_line
#print axioms ReversalTest.flipped_rates
#print axioms ReversalTest.straddle
#print axioms ReversalTest.integer_witness
#print axioms ReversalTest.invariant
#print axioms ReversalTest.unique_transport
#print axioms ReversalTest.defect
#print axioms ReversalTest.at_witness
