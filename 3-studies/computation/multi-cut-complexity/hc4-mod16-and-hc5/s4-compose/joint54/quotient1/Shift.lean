import Obelisk
import ObeliskV6.Analysis.Substrate.RadicalFlags
namespace Transport
abbrev K := ZMod 2
theorem xorCancel (x : K) : x+x=0 := by revert x; decide +kernel
#print axioms xorCancel
theorem paired {U : Type} [Fintype U] (f : U × Bool → K)
    (h : ∀ u, f (u,false) = f (u,true)) : ∑ t, f t = 0 := by
  rw [Fintype.sum_prod_type]
  apply Finset.sum_eq_zero
  intro u _
  rw [Fintype.sum_bool, h, xorCancel]
#print axioms paired

theorem pairedVia {U W : Type} [Fintype U] [Fintype W]
    (e : U × Bool ≃ W) (f : W → K)
    (h : ∀ u, f (e (u,false)) = f (e (u,true))) : ∑ w, f w = 0 := by
  rw [← e.sum_comp f]
  exact paired (fun t => f (e t)) h
#print axioms pairedVia

theorem transfer {I : Type} [Fintype I] (p m n : I → K)
    (kill : ∑ i, m i * n i = 0) :
    ∑ i, m i * (p i + n i) = ∑ i, m i * p i := by
  simp only [mul_add, Finset.sum_add_distrib, kill, add_zero]
#print axioms transfer

def g (p a b l t s u : K) := p*l*t + l*(p*t+b) + t*(p*l+a) + s*u
theorem change (p a b l t s u n : K) :
    g (p+n) a b l t s u = g p a b l t s u + n*l*t := by
  unfold g
  have h := xorCancel (n*l*t)
  linear_combination h
#print axioms change

theorem closed (v : K) : ∃ p : K, p + v = 1 := by
  exact ⟨1-v, sub_add_cancel _ _⟩
#print axioms closed

theorem affineExample : ∃ f : (Fin 32 × Bool) → K, f (0,true) = 1 ∧
    (∀ j, f (j,false) = f (j,true)) ∧ ∑ w, f w = 0 :=
  ⟨fun _ => 1,rfl,fun _ => rfl,paired (fun _ => 1) (fun _ => rfl)⟩
#print axioms affineExample
end Transport
