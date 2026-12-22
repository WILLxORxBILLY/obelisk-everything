import Seven
import Interference
open Module LinearMap ConfinementClock ConfinementClock.ClockDevice Fabric Monitor Ports
open scoped InnerProductSpace
noncomputable section
namespace Quantum
variable {X : Type} [NormedAddCommGroup X] [InnerProductSpace ℂ X] [FiniteDimensional ℂ X]
variable {d n : ℕ} (M : ClockDevice X d)
-- A two-port unitary on the direct sum. The second input is initially zero.
def gate : (X × X) →ₗ[ℂ] (X × X) where
  toFun p := (M.T false p.1 + M.T true p.2, M.T true p.1 + M.T false p.2)
  map_add' p q := by ext <;> simp [add_add_add_comm]
  map_smul' a p := by ext <;> simp [smul_add]
def overlap (p q : X × X) := ⟪p.1,q.1⟫_ℂ + ⟪p.2,q.2⟫_ℂ
theorem unitary (p q : X × X) : overlap (gate M p) (gate M q) = overlap p q := by
  have a (x y) : ⟪M.T false x,M.T true y⟫_ℂ = 0 := ports M false x y
  have b (x y) : ⟪M.T true x,M.T false y⟫_ℂ = 0 := ports M true x y
  simp only [overlap,gate,LinearMap.coe_mk,AddHom.coe_mk,inner_add_left,inner_add_right,a,b,
    add_zero,zero_add]
  rw [← singleStep M p.1 q.1,← singleStep M p.2 q.2]
  abel
theorem reversible : Function.Bijective (gate M) := by
  have inj : Function.Injective (gate M) := by
    apply injective_iff_map_eq_zero (gate M) |>.mpr
    intro x e
    have a : ∀ y, overlap x y = 0 := by
      intro y;rw [← unitary M x y,e];simp [overlap]
    have f := a (x.1,0)
    have g := a (0,x.2)
    simp [overlap] at f g
    exact Prod.ext f g
  exact ⟨inj,LinearMap.surjective_of_injective inj⟩
theorem blank (x : X) : gate M (x,0) = (M.T false x,M.T true x) := by simp [gate]
theorem append (w : List Bool) (x : X) :
    gate M (M.K w x,0) = (M.K (w ++ [false]) x,M.K (w ++ [true]) x) := by
  rw [blank,appendMove,appendMove]
-- A reset can force either raw symbol on a fair device.
theorem prepare (b : Bool) :
    ∃ y, y ≠ (0 : X) ∧ M.T (!b) y = 0 ∧ M.U y = M.T b y := by
  obtain ⟨x,h⟩ := active M b
  have ex : ∃ i, M.T b (M.P i x) ≠ 0 := by
    by_contra! e
    apply h
    rw [← M.sum x,map_sum];simp [e]
  obtain ⟨i,hi⟩ := ex
  obtain ⟨y,_,a,z⟩ := M.liftMove (show M.P i (M.P i x) = M.P i x by simp [M.orth]) b
  refine ⟨y,?_,z,by rw [M.split b y,z,add_zero]⟩
  intro e
  apply hi;rw [← a,e,map_zero]
variable {J : Type} [Fintype J]
def response (B : J → Probe X n → ℂ) (a : Probe X n) : EuclideanSpace ℂ J :=
  WithLp.toLp 2 fun j => B j a
-- Squared norms of a coherent pair of trials. Ignore the escape flag completely.
def Statistics (B : J → Probe X n → ℂ) : Prop :=
  ∀ a c (s : ℂ), ‖response B a + s • response B c‖^2 =
    ‖response (amp M) a + s • response (amp M) c‖^2
theorem polarized (B : J → Probe X n → ℂ) (h : Statistics M B) (a c : Probe X n) :
    ⟪response B a,response B c⟫_ℂ = ⟪response (amp M) a,response (amp M) c⟫_ℂ := by
  have eq (s : ℂ) : ‖response B a + s • response B c‖ =
      ‖response (amp M) a + s • response (amp M) c‖ :=
    (sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _)).mp (h a c s)
  have p := eq 1
  have m := eq (-1)
  have r := eq (RCLike.I : ℂ)
  have l := eq (-(RCLike.I : ℂ))
  simp only [neg_smul,one_smul,← sub_eq_add_neg] at p m l
  rw [inner_eq_sum_norm_sq_div_four,inner_eq_sum_norm_sq_div_four,p,m,r,l]
theorem probabilityBound (B : J → Probe X n → ℂ) (h : Statistics M B) :
    2^n ≤ Fintype.card J := by
  obtain ⟨trial,delta⟩ := independent M n
  apply Monitor.count (fun w => response B (trial w))
  intro w v
  rw [polarized M B h,PiLp.inner_apply]
  simp only [response,WithLp.ofLp_toLp,delta]
  exact basisGram w v
theorem noBounded (B : ∀ n, J → Probe X n → ℂ) :
    ¬ ∀ n, Statistics M (B n) := by
  intro h
  have e := probabilityBound M (B (Fintype.card J)) (h _)
  exact (Nat.lt_two_pow_self).not_ge e
theorem dump {E : Type} [Fintype E] (B : J × E → Probe X n → ℂ) (h : Statistics M B) :
    2^n ≤ Fintype.card J * Fintype.card E := by
  simpa using probabilityBound M B h
#print axioms unitary
#print axioms reversible
#print axioms blank
#print axioms append
#print axioms prepare
#print axioms polarized
#print axioms probabilityBound
#print axioms noBounded
#print axioms dump
