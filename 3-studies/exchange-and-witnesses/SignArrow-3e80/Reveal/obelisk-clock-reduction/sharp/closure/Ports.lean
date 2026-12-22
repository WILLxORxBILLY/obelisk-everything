import Tangent
open Module LinearMap Submodule Filter Topology ConfinementClock
open scoped InnerProductSpace
noncomputable section
namespace TP.Uni
variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [FiniteDimensional ℂ H]
def Smooth (u : Uni H) (p : Op H) := ∀ v : Op H, u.A*v = v*u.A →
  ∃ w : Op H, u.A*w-w*u.A = (u.A*p)*v-v*(u.A*p)
lemma scalar (u : Uni H) (p : Op H) (h : u.Smooth p) (k : u.Roots) :
    ∃ c : ℂ, ∀ x, u.E k (p (u.E k x)) = c • u.E k x := by
  obtain ⟨y,hy⟩ := k.property.exists_hasEigenvector
  have fy : u.E k y = y := pfix hy.1
  have dy : ⟪y,y⟫_ℂ ≠ 0 := fun e => hy.2 (inner_self_eq_zero.mp e)
  have nz : k.val ≠ 0 := by
    intro e
    apply hy.2
    apply u.inj
    rw [hy.apply_eq_smul,e,zero_smul,map_zero]
  let g : H →ₗ[ℂ] ℂ := ((innerₛₗ ℂ y).comp (u.E k))
  have gy : g y = ⟪y,y⟫_ℂ := by change ⟪y,u.E k y⟫_ℂ = _; rw [fy]
  refine ⟨g (p y) / ⟪y,y⟫_ℂ,fun x => ?_⟩
  let v := g.smulRight (u.E k x)
  have hv (z) : v z = g z • u.E k x := rfl
  have gg (z) : g (u.A z) = k.val * g z := by
      change ⟪y,u.E k (u.A z)⟫_ℂ = k.val * ⟪y,u.E k z⟫_ℂ
      rw [u.left,inner_smul_right]
  have comm : u.A * v = v * u.A := by
    apply LinearMap.ext
    intro z
    rw [mul_apply_eq_comp,mul_apply_eq_comp,hv,hv,gg,map_smul,u.right,mul_smul,smul_comm]
  obtain ⟨w,hw⟩ := h v comm
  have a := congrArg (fun f : Op H => u.E k (f y)) hw
  change u.E k (u.A (w y) - w (u.A y)) =
    u.E k (u.A (p (v y)) - v (u.A (p y))) at a
  rw [map_sub,map_sub,u.left,hy.apply_eq_smul,map_smul,map_smul,sub_self,
    hv y,gy,map_smul,map_smul,map_smul,u.left,hv,gg,map_smul,
    show u.E k (u.E k x) = u.E k x from pfix (pmem _ _),mul_smul,
    eq_comm,sub_eq_zero,smul_comm ⟪y,y⟫_ℂ k.val] at a
  apply smul_right_injective H dy
  dsimp only
  rw [smul_smul,mul_div_cancel₀ _ dy]
  exact smul_right_injective H nz a
#print axioms TP.Uni.scalar
end TP.Uni
open ConfinementClock.Device
theorem rankOneVisibility {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    [FiniteDimensional ℂ H] (M : Device H 1) :
    ker (M.effect (2*1+1) covered) = M.total := M.fourVisibility
#print axioms rankOneVisibility

open Module LinearMap Submodule Filter Topology ConfinementClock
open scoped InnerProductSpace
noncomputable section
namespace TP.Uni
variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [FiniteDimensional ℂ H]
structure Positive (p : Op H) : Prop where
  herm : star p = p
  energy : ∀ x, ∃ t : ℝ, 0 ≤ t ∧ ⟪x,p x⟫_ℂ = t ∧ (t = 0 → p x = 0)
lemma levels (u : Uni H) (p : Op H) (h : u.Smooth p) (pos : Positive p) (k : u.Roots) :
    ∃ c : ℝ, 0 ≤ c ∧ (∀ x, u.E k (p (u.E k x)) = (c:ℂ) • u.E k x) ∧
    (c = 0 → ∀ x, p (u.E k x) = 0) := by
  obtain ⟨a,ha⟩ := u.scalar p h k
  have e (x : H) : ⟪u.E k x,p (u.E k x)⟫_ℂ = a * (‖u.E k x‖:ℂ)^2 := by
    have j := ((u.slot k).mem_orthogonal _).mp (psub _ (p (u.E k x))) _ (pmem _ x)
    change ⟪u.E k x,p (u.E k x) - u.E k (p (u.E k x))⟫_ℂ = 0 at j
    rw [inner_sub_right,sub_eq_zero,ha,inner_smul_right,inner_self_eq_norm_sq_to_K] at j
    exact j
  obtain ⟨y,hy⟩ := k.property.exists_hasEigenvector
  have fy : u.E k y = y := pfix hy.1
  have ny : ‖y‖ ≠ 0 := norm_ne_zero_iff.mpr hy.2
  obtain ⟨t,ht,et,_⟩ := pos.energy y
  have ay := e y
  rw [fy,et] at ay
  have eq : ((t / ‖y‖^2 : ℝ) : ℂ) = a := by
    rw [Complex.ofReal_div,Complex.ofReal_pow,div_eq_iff (by exact pow_ne_zero _ (Complex.ofReal_ne_zero.mpr ny))]
    exact ay
  refine ⟨_,div_nonneg ht (sq_nonneg ‖y‖),by rw [eq]; exact ha,?_⟩
  intro z x
  rw [z,Complex.ofReal_zero] at eq
  obtain ⟨r,_,er,dr⟩ := pos.energy (u.E k x)
  apply dr
  rw [e,← eq,zero_mul] at er
  exact Complex.ofReal_injective (by rw [← er,Complex.ofReal_zero])
def gate (u : Uni H) {n : ℕ} (sz : Fintype.card u.Roots = n+1)
    (p : Op H) (h : u.Smooth p) (pos : Positive p) : Sharp.Gate (u.frame sz) :=
  ⟨p,pos.herm,fun k => (u.levels p h pos k).choose,
    fun k => (u.levels p h pos k).choose_spec.1,
    fun k => (u.levels p h pos k).choose_spec.2.1,
    fun k => (u.levels p h pos k).choose_spec.2.2⟩
#print axioms TP.Uni.gate

open Sharp
theorem splitPorts {ι : Type} (T : ι → ConfinementClock.Op H) (p q : ι → Prop)
    (f : Uni H) (P Q : ConfinementClock.Op H) (hp : f.Smooth P) (hq : f.Smooth Q)
    (ap : Positive P) (aq : Positive Q) {x r} (d : finrank ℂ H ≤ r)
    (o u v w : ι) (eo : T o = f.A) (eu : T u = f.A * P) (ev : T v = f.A * Q)
    (ew : T w = f.A * (Q * P)) (pu : p u) (qv : q v) (pw : p w) (qw : q w)
    (base : ∀ a, ¬ p a → ¬ q a → T a = f.A)
    (killA : ∀ a, p a → ∀ y, P y = 0 → T a y = 0)
    (killB : ∀ a, q a → ¬ p a → ∀ y, Q y = 0 → T a y = 0)
    (tests : ∀ l, List.length l ≤ r → hit p l → hit q l → prod T l x = 0) :
    ∃ y z : H, x = y+z ∧ (∀ l, hit p l → prod T l y = 0) ∧
      (∀ l, hit q l → prod T l z = 0) := by
  by_cases h : x = 0
  · exact ⟨0,0,by simp [h],fun l _ => map_zero _,fun l _ => map_zero _⟩
  let : Nontrivial H := ⟨⟨x,0,h⟩⟩
  obtain ⟨z,hz⟩ := Module.End.exists_eigenvalue f.A
  have e : 0 < Fintype.card f.Roots := Fintype.card_pos_iff.mpr ⟨⟨z,hz⟩⟩
  let n := Fintype.card f.Roots - 1
  have sz : Fintype.card f.Roots = n+1 := by unfold n; omega
  exact Sharp.bondSeparation T p q (f.frame sz) (f.gate sz P hp ap) (f.gate sz Q hq aq)
    d (sz ▸ f.bound.trans d) o u v w eo eu ev ew pu qv pw qw base killA killB tests
#print axioms TP.Uni.splitPorts
lemma smooth_of_limits (u : Uni H) (p : ConfinementClock.Op H)
    (a : ℕ → ConfinementClock.Op H) (c : ℕ → ℂ)
    (maximal : ∀ n, finrank ℂ (range (br (a n))) ≤ finrank ℂ (range (br u.A)))
    (t : ∀ v, Tendsto (fun n => br (a n) v) atTop (𝓝 (br u.A v)))
    (l : ∀ v, Tendsto (fun n => c n • (br (a n) v - br u.A v)) atTop (𝓝 (br (u.A*p) v))) :
    u.Smooth p := TP.tangent u.A p a c maximal t l
#print axioms TP.Uni.smooth_of_limits
#print axioms TP.Uni.levels
#print axioms TP.restMul
#print axioms TP.restEval
#print axioms TP.syn_eq
#print axioms TP.Uni.inj
#print axioms TP.Uni.ev
#print axioms TP.Uni.keeps
#print axioms TP.Uni.perp
#print axioms TP.Uni.left
#print axioms TP.Uni.right
#print axioms TP.Uni.sum
#print axioms TP.Uni.par
#print axioms TP.Uni.vanish
#print axioms Sharp.bondSeparation
#print axioms Obelisk.recovery_iff_constant_on_fibres
