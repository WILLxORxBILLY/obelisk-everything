import Directed
import Mathlib.Analysis.Normed.Ring.Units
open Module LinearMap Filter Topology ConfinementClock
open scoped InnerProductSpace ComplexConjugate
noncomputable section
namespace Motion
variable {E F G K : Type} [NormedAddCommGroup E] [InnerProductSpace ℂ E] [FiniteDimensional ℂ E]
  [NormedAddCommGroup F] [InnerProductSpace ℂ F] [FiniteDimensional ℂ F]
  [NormedAddCommGroup G] [InnerProductSpace ℂ G] [FiniteDimensional ℂ G]
  [NormedAddCommGroup K] [InnerProductSpace ℂ K] [FiniteDimensional ℂ K]
def Lim (a : ℕ → E →ₗ[ℂ] F) (u : E →ₗ[ℂ] F) :=
  Tendsto (fun n => toContinuousLinearMap (a n)) atTop (𝓝 (toContinuousLinearMap u))
omit [FiniteDimensional ℂ K] in
lemma Lim.map {a : ℕ → E →ₗ[ℂ] F} {u} (l : Lim a u)
    (f : (E →ₗ[ℂ] F) →ₗ[ℂ] (G →ₗ[ℂ] K)) : Lim (fun n => f (a n)) (f u) := by
  let t := toContinuousLinearMap.toLinearMap.comp (f.comp toContinuousLinearMap.symm.toLinearMap)
  have r := (t.continuous_of_finiteDimensional.tendsto _).comp l
  simpa only [Lim,t,Function.comp_def,comp_apply,LinearEquiv.coe_coe,LinearEquiv.symm_apply_apply] using r
omit [FiniteDimensional ℂ K] in
lemma Lim.post {a : ℕ → E →ₗ[ℂ] F} {u} (l : Lim a u) (v : F →ₗ[ℂ] K) :
    Lim (fun n => v.comp (a n)) (v.comp u) :=
  l.map { toFun := fun f => v.comp f
          map_add' := by intros;ext;simp
          map_smul' := by intros;ext;simp }
lemma Lim.pre {a : ℕ → E →ₗ[ℂ] F} {u} (l : Lim a u) (v : K →ₗ[ℂ] E) :
    Lim (fun n => (a n).comp v) (u.comp v) :=
  l.map { toFun := fun f => f.comp v
          map_add' := by intros;ext;simp
          map_smul' := by intros;ext;simp }
lemma Lim.inv {a : ℕ → E ≃ₗ[ℂ] E} {u : E ≃ₗ[ℂ] E}
    (l : Lim (fun n => (a n).toLinearMap) u.toLinearMap) :
    Lim (fun n => (a n).symm.toLinearMap) u.symm.toLinearMap := by
  let t (e : E ≃ₗ[ℂ] E) : (E →L[ℂ] E)ˣ :=
    ⟨toContinuousLinearMap e.toLinearMap,toContinuousLinearMap e.symm.toLinearMap,
      by ext x;exact e.apply_symm_apply x,by ext x;exact e.symm_apply_apply x⟩
  have h : Tendsto (fun n => (t (a n)).val) atTop (𝓝 (t u).val) := l
  have e := (NormedRing.inverse_continuousAt (t u)).tendsto.comp h
  simp only [Function.comp_def,Ring.inverse_unit] at e
  exact e
#print axioms Lim.inv
lemma Lim.smooth {a : ℕ → Op E} {u : TP.Uni E} {c : ℕ → ℂ} {p : Op E}
    (h : Lim a u.A) (l : Lim (fun n => c n • (a n - u.A)) (u.A*p))
    (maximal : ∀ n, finrank ℂ (range (TP.br (a n))) ≤ finrank ℂ (range (TP.br u.A))) :
    u.Smooth p := by
  let t (v : Op E) : Op E →ₗ[ℂ] Op E :=
    { toFun := fun x => x * v - v * x
      map_add' := by intros; simp only [add_mul,mul_add];abel
      map_smul' := by intros; simp [smul_sub] }
  apply TP.Uni.smooth_of_limits u p a c maximal
  · intro v
    exact h.map (t v)
  · intro v
    have q := l.map (t v)
    simp only [Lim,map_smul,map_sub] at q
    exact q
lemma Lim.mem {a : ℕ → E →ₗ[ℂ] F} {u} (l : Lim a u) (x : E) (S : Space F)
    (h : ∀ n, a n x ∈ S) : u x ∈ S := by
  let t : (E →L[ℂ] F) →ₗ[ℂ] F :=
    { toFun := fun f => f x
      map_add' := by intros;rfl
      map_smul' := by intros;rfl }
  exact S.isClosed_of_finiteDimensional.mem_of_tendsto
    ((t.continuous_of_finiteDimensional.tendsto _).comp l) (Eventually.of_forall h)
#print axioms Lim.smooth
#print axioms Lim.mem
