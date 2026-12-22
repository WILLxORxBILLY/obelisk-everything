import Transvection
import Obelisk.Recovery

/-! Distinguish recoverability after different histories from conservation
under a common history. No paired register is assumed in the first part. -/
namespace Recall
set_option autoImplicit false
variable {V Z H R K : Type}

theorem recover (g : H → V → V) (p : V → K) (stop : H)
    (idle : ∀ x, g stop x = x) :
    (∃ f : V → K, ∀ h x, f (g h x) = p x) ↔ ∀ h x, p (g h x) = p x := by
  constructor
  · rintro ⟨f,ok⟩ h x
    have eq (y : V) : f y = p y := by simpa [idle] using ok stop y
    rw [← eq,ok]
  · exact fun ok => ⟨p,ok⟩

/-- A side label independent of the source must name the pulled-back
question. The pulled-back question itself is also a sufficient label. -/
theorem history_only (g : H → V ≃ V) (p : V → K) (m : H → R)
    (f : V → R → K) (ok : ∀ h x, f (g h x) (m h) = p x)
    {h k : H} (same : m h = m k) :
    p ∘ (g h).symm = p ∘ (g k).symm := by
  funext y
  have a := ok h ((g h).symm y)
  have b := ok k ((g k).symm y)
  rw [Equiv.apply_symm_apply,same] at a
  rw [Equiv.apply_symm_apply] at b
  exact a.symm.trans b

/-- Start from the comparisons against untouched inputs only. -/
theorem flatten (b : V → V → K) (c : Z → Z → K) (i : V → Z)
    (g : H → V → V) (s : H → Z → Z)
    (faithful : ∀ h x y, c (s h (i x)) (i y) = b (g h x) y)
    (base : ∀ h x y, b (g h x) (g h y) = b x y)
    (joint : ∀ h x y, c (s h x) (s h y) = c x y)
    (reverse : ∀ h, ∃ t, (∀ z, s t (s h z) = z) ∧
       ∀ k, ∃ u, (∀ z, s t (s k z) = s u z) ∧ ∀ x, g h (g u x) = g k x)
    (h k : H) (x y : V) :
    c (s k (i x)) (s h (i y)) = b (g k x) (g h y) := by
  obtain ⟨t,inv,move⟩ := reverse h
  obtain ⟨u,rep,proj⟩ := move k
  rw [← joint t,inv,rep,faithful,← base h (g u x) y,proj]

theorem no_internal (p : V → R) (g : H → V → V) (s : H → V → Z)
    (c : Z → Z → K) (b : V → V → K)
    (flat : ∀ h k x y, c (s h x) (s k y) = b (g h x) (g k y))
    {h k : H} {x y : V} (eq : g h x = g k y) (diff : p x ≠ p y) :
    ¬ ∃ f : (H → V → K) → R, ∀ t z, f (fun u v => c (s t z) (s u v)) = p z := by
  rintro ⟨f,ok⟩
  apply diff
  rw [← ok h x,← ok k y]
  exact congrArg f (funext fun u => funext fun v => by rw [flat,flat,eq])

open Otherness.Return Module LinearMap
variable [AddCommGroup V] [Module F V] [AddCommGroup Z] [Module F Z]

omit [Module F V] [Module F Z] in
/-- A zero-preserving recorder must couple to the input when a
reversible branch changes the answer, since idle is allowed. -/
theorem dependence (g : V → V) (p : V → K) (r : V → Z) (f : V → Z → K)
    (idle : ∀ x, f x 0 = p x) (later : ∀ x, f (g x) (r x) = p x)
    (zero : r 0 = 0) {x : V} (diff : p (g x) ≠ p x) : r x ≠ r 0 := by
  intro eq
  exact diff ((idle _).symm.trans (by rw [← zero,← eq,later]))

/-- Comparison preservation forces a reciprocal effect on the original
space from any register probe which detects the trace. -/
theorem feedback (b : LinearMap.BilinForm F V) (c : LinearMap.BilinForm F Z)
    (f : V × Z → V × Z)
    (iso : ∀ x y, b (f x).1 (f y).1 + c (f x).2 (f y).2 =
      b x.1 y.1 + c x.2 y.2)
    {x : V} {m : Z} (hit : c (f (x,0)).2 m ≠ 0) :
    (f (0,m)).1 ≠ 0 ∨ (f (0,m)).2 ≠ m := by
  by_contra! h
  apply hit
  simpa [h.1,h.2] using iso (x,0) (0,m)

theorem reciprocal (b : LinearMap.BilinForm F V) (c : LinearMap.BilinForm F Z)
    (f : V × Z → V × Z)
    (iso : ∀ x y, b (f x).1 (f y).1 + c (f x).2 (f y).2 =
      b x.1 y.1 + c x.2 y.2)
    (nd : c.Nondegenerate) [Finite Z] (inj : Function.Injective f)
    {x : V} (live : (f (x,0)).2 ≠ 0) :
    ∃ m, (f (0,m)).1 ≠ 0 := by
  by_contra! h
  have mono : Function.Injective (fun m : Z => (f (0,m)).2) := by
    intro u v eq
    have s : f (0,u) = f (0,v) := Prod.ext (by rw [h,h]) eq
    exact congrArg Prod.snd (inj s)
  apply live
  apply nd.1
  intro t
  obtain ⟨m,rfl⟩ := Finite.surjective_of_injective mono t
  simpa [h] using iso (x,0) (0,m)

variable [FiniteDimensional F Z]
theorem capacity (c : LinearMap.BilinForm F Z) (nd : c.Nondegenerate)
    (L : Submodule F Z) (silent : L ≤ c.orthogonal L) :
    2 * finrank F L ≤ finrank F Z := by
  have a := Submodule.finrank_mono silent
  have h := BilinForm.finrank_orthogonal nd L
  omega

/-- A single history that changes all k coordinates independently
needs at least k independent silent directions. -/
theorem cost (c : LinearMap.BilinForm F Z) (nd : c.Nondegenerate)
    (L : Submodule F Z) (silent : L ≤ c.orthogonal L)
    {Y : Type} [AddCommGroup Y] [Module F Y] [FiniteDimensional F Y]
    [FiniteDimensional F V] (r : V →ₗ[F] L) (change : V →ₗ[F] Y)
    (sur : Function.Surjective change)
    (retained : ∀ x, r x = 0 → change x = 0) :
    2 * finrank F Y ≤ finrank F Z := by
  have ker : LinearMap.ker r ≤ LinearMap.ker change := fun x hx => retained x hx
  have h := Submodule.finrank_mono ker
  have a := LinearMap.finrank_range_add_finrank_ker r
  have b := LinearMap.finrank_range_add_finrank_ker change
  rw [LinearMap.range_eq_top.mpr sur,finrank_top] at b
  have lt := Submodule.finrank_le (LinearMap.range r)
  have cap := capacity c nd L silent
  omega

/-- Once the trace is a single binary coordinate on a silent line,
a nonconstant linear change fixes its exact value, even with a nonlinear reader. -/
theorem exact_bit (r change : V →ₗ[F] F)
    (sur : ∃ x, change x = 1)
    (retained : ∀ x, r x = 0 → change x = 0) : r = change := by
  obtain ⟨t,ht⟩ := sur
  have rt : r t = 1 := (binary (r t)).resolve_left (fun e => one_ne_zero (ht.symm.trans (retained t e)))
  apply LinearMap.ext
  intro x
  rcases binary (r x) with h|h
  · exact h.trans (retained x h).symm
  · have e := retained (x+t) (by rw [map_add,h,rt,double])
    rw [map_add,ht] at e
    exact h.trans (sum_zero.mp e).symm

#print axioms recover
#print axioms history_only
#print axioms flatten
#print axioms no_internal
#print axioms dependence
#print axioms reciprocal
#print axioms capacity
#print axioms cost
#print axioms exact_bit
end Recall
