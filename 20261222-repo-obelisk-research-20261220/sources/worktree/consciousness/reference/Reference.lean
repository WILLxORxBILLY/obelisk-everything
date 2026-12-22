import Transvection
set_option autoImplicit false
noncomputable section
namespace Reference
open Otherness.Return
variable {V : Type} [AddCommGroup V] [Module F V]
variable {B : LinearMap.BilinForm F V} {x y d : V}

theorem silentProbe (a : B.IsAlt) (nd : B.Nondegenerate)
    (h : B x y = 1) (same : B d x = B d y)
    (moved : d ≠ 0) (swap : d ≠ x+y) :
    ∃ w, B x w = 0 ∧ B y w = 0 ∧ B d w = 1 := by
  by_contra bad
  have vanish : ∀ t, B d t + (B y t * B d x + B x t * B d x) = 0 := by
    intro t
    let w := t + (B y t • x + B x t • y)
    have hx : B x w = 0 := by
      simp only [w,map_add,map_smul,smul_eq_mul,a.self_eq_zero,h,mul_zero,zero_add,mul_one]
      exact (by decide +kernel : ∀ i : F, i+i=0) _
    have hy : B y w = 0 := by
      simp only [w,map_add,map_smul,smul_eq_mul,a.self_eq_zero,Otherness.Return.symm a y x,
        h,mul_zero,add_zero,mul_one]
      exact (by decide +kernel : ∀ i : F, i+i=0) _
    rcases binary (B d w) with e|e
    · simpa only [w,map_add,map_smul,smul_eq_mul,←same] using e
    · exact (bad ⟨w,hx,hy,e⟩).elim
  rcases binary (B d x) with k|k
  · apply moved
    apply nd.1
    intro t
    simpa [k] using vanish t
  · apply swap
    apply sum_zero.mp
    apply nd.1
    intro t
    rw [map_add,LinearMap.add_apply,map_add,LinearMap.add_apply]
    simpa only [k,mul_one,add_comm (B y t) (B x t)] using vanish t

theorem realize (a : B.IsAlt) (nd : B.Nondegenerate)
    (h : B x y = 1) (same : B d x = B d y)
    (moved : d ≠ 0) (swap : d ≠ x+y) (i j k : F) :
    ∃ q, B x q = i ∧ B y q = j ∧ B d q = k := by
  obtain ⟨w,hx,hy,hw⟩ := silentProbe a nd h same moved swap
  let t := j • x + i • y
  refine ⟨t + (k+B d t) • w,?_,?_,?_⟩
  · simp [t,map_add,map_smul,hx,a.self_eq_zero,h]
  · simp [t,map_add,map_smul,hy,a.self_eq_zero,Otherness.Return.symm a y x,h]
  · rw [map_add,map_smul,hw,smul_eq_mul,mul_one]
    exact (by decide +kernel : ∀ u v : F, u+(v+u)=v) _ _

theorem common {W : Type} (f g : F → F → W)
    (allBits : ∀ i j k : F, ∃ q, B x q = i ∧ B y q = j ∧ B d q = k)
    (stable : ∀ q, f (B x q) (B y q) = g (B (x+d) q) (B (y+d) q)) :
    ∃ p : F → W, ∀ i j, f i j = p (i+j) ∧ g i j = p (i+j) := by
  have eq : ∀ i j k, f i j = g (i+k) (j+k) := by
    intro i j k
    obtain ⟨q,u,v,w⟩ := allBits i j k
    simpa only [map_add,LinearMap.add_apply,u,v,w] using stable q
  refine ⟨g 0, fun i j => ?_⟩
  have first := eq i j i
  rw [show i+i=0 from double i,add_comm j i] at first
  have second := eq i j 0
  rw [add_zero,add_zero] at second
  exact ⟨first,second.symm.trans first⟩

theorem disturbance (q : V) :
    turn B q x + turn B q y = turn B q (x+y) := by
  simp only [turn,map_add,LinearMap.add_apply,add_smul]
  ac_rfl

#print axioms silentProbe
#print axioms realize
#print axioms common
#print axioms disturbance
end Reference
