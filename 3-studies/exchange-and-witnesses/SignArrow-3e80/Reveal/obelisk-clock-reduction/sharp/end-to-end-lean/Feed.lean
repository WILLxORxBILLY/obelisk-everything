import Coin
open Module LinearMap Submodule
open scoped InnerProductSpace ComplexConjugate
namespace ConfinementClock.Device
noncomputable section
abbrev Phase := {z : ℂ // conj z * z = 1}
variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [FiniteDimensional ℂ H]
variable {d : ℕ} {M : Device H d} {i : V} {b : Bool} {S D : Space H}
namespace Pair
variable (f : M.Pair i b S D) (g : M.Pair (step i b) b D S)
def delay := (M.cycleOp (!b)).restrict f.bounce
def line (z : Phase) : Op S := 1 - z.val • f.delay
lemma faithful (z : Phase) : Function.Injective (f.line z) := by
  apply (LinearMap.ker_eq_bot).mp
  apply eq_bot_iff.mpr
  intro x hx
  change x = 0
  apply Subtype.ext
  have h : x - z.val • f.delay x = 0 := hx
  exact f.noLoop x.property z.property (congrArg Subtype.val (sub_eq_zero.mp h))
def loop (z : Phase) := LinearEquiv.ofBijective (f.line z)
  ⟨f.faithful z,LinearMap.surjective_of_injective (f.faithful z)⟩
def entry : M.pitch b D →ₗ[ℂ] S := inclusion g.receive
def wave (z : Phase) : M.pitch b D →ₗ[ℂ] H :=
  S.subtype.comp ((f.loop z).symm.toLinearMap.comp g.entry)
lemma insideWave (z : Phase) (x : M.pitch b D) : f.wave g z x ∈ S :=
  ((f.loop z).symm (g.entry x)).property
lemma equation (z : Phase) (x : M.pitch b D) :
    f.wave g z x = (x:H) + z.val • M.cycleOp (!b) (f.wave g z x) := by
  have h := congrArg Subtype.val ((f.loop z).apply_symm_apply (g.entry x))
  exact sub_eq_iff_eq_add.mp h
def feed (z : Phase) : M.pitch b D →ₗ[ℂ] M.pitch b S :=
  ((M.T b).comp (f.wave g z)).codRestrict _ fun x => ⟨_,f.insideWave g z x,rfl⟩
def echo (z : Phase) := (M.cycleOp (!b)).comp (f.wave g z)
lemma law (z w : Phase) (x y : M.pitch b D) :
    ⟪f.feed g z x,f.feed g w y⟫_ℂ =
    ⟪x,y⟫_ℂ + (conj z.val * w.val - 1) * ⟪f.echo g z x,f.echo g w y⟫_ℂ := by
  have r := f.balance (f.insideWave g z x) (f.insideWave g w y)
  have rx : f.echo g z x ∈ M.sideSpace b S := ⟨_,f.insideWave g z x,rfl⟩
  have ry : f.echo g w y ∈ M.sideSpace b S := ⟨_,f.insideWave g w y,rfl⟩
  have h : ⟪f.wave g z x,f.wave g w y⟫_ℂ =
      ⟪(x:H),(y:H)⟫_ℂ + conj z.val * w.val * ⟪f.echo g z x,f.echo g w y⟫_ℂ := by
    conv => lhs;rw [f.equation g z x,f.equation g w y]
    change ⟪(x:H) + z.val • f.echo g z x,(y:H) + w.val • f.echo g w y⟫_ℂ = _
    rw [inner_add_left,inner_add_right,inner_add_right,inner_smul_right,inner_smul_left,
      inner_smul_left,inner_smul_right,f.separate g x.property ry,
      ← inner_conj_symm (f.echo g z x) (y:H),f.separate g y.property rx]
    simp [mul_assoc]
  rw [h] at r
  change ⟪f.feed g z x,f.feed g w y⟫_ℂ + ⟪f.echo g z x,f.echo g w y⟫_ℂ =
    ⟪x,y⟫_ℂ + _ at r
  rw [sub_mul,one_mul,← add_sub_assoc,← r,add_sub_cancel_right]
lemma lossless (z : Phase) (x y : M.pitch b D) :
    ⟪f.feed g z x,f.feed g z y⟫_ℂ = ⟪x,y⟫_ℂ := by
  rw [f.law,z.property,sub_self,zero_mul,add_zero]
#print axioms lossless
