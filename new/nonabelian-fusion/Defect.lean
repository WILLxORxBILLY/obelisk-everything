import Germ
/- A local polarized flag need not extend to the required global system.
A single pure motion already breaks a projective relation. -/
set_option autoImplicit false
noncomputable section
open Fibers Polar Filter Topology
namespace Germ.Defect

def a : Ch 6 := ⟨[false,true,true,true,true,true], (Fibers.mem _).mpr (by decide)⟩
def b : Ch 6 := ⟨[true,true,false,true,true,true], (Fibers.mem _).mpr (by decide)⟩
def c : Ch 6 := ⟨[false,true,false,true,true,true], (Fibers.mem _).mpr (by decide)⟩
def v (s : Base 6) : Fiber 6 := col s ∅
def Q (x : Fiber 6) := x (top 6) * x c - x a * x b
def M := pureStep (1 : Fin 6)

theorem entries (s : Base 6) :
    v s (top 6) = 1 ∧ v s a = s 0 ∧ v s b = s 2 ∧ v s c = s 0 * s 2 ∧
    v s (mate 1 (top 6)) = s 1 := by
  have a0 : support (top 6) = ∅ := by decide
  have a1 : support a = {0} := by decide
  have a2 : support b = {2} := by decide
  have a3 : support c = {0,2} := by decide
  have a4 : support (mate 1 (top 6)) = {1} := by decide
  simp [v,col,a0,a1,a2,a3,a4]

theorem quadric (s : Base 6) : Q (v s) = 0 := by
  obtain ⟨p,q,r,t,_⟩ := entries s
  simp [Q,p,q,r,t]

theorem singles (s : Base 6) : M (v s) a = R true ^ 2 * s 0 ∧
    M (v s) b = R true ^ 2 * s 2 ∧ M (v s) c = R false ^ 2 * (s 0 * s 2) := by
  have one (x : Ch 6) (hx : mate 1 x = x) :
      M (v s) x = R (output (.inner 1) x) ^ 2 * v s x := by
    simp only [M,pureStep,cross,LinearMap.comp_apply,turn,Fback,fixed hx,D,
      LinearMap.coe_mk,AddHom.coe_mk,r,ite_true]
    ring
  obtain ⟨_,q,r,t,_⟩ := entries s
  rw [one a (by decide), one b (by decide),one c (by decide),q,r,t]
  exact ⟨rfl,rfl,rfl⟩

theorem response (s t : Base 6) :
    M (v s) (top 6) - M (v t) (top 6) =
      (s 1 - t 1) * M (ket (mate 1 (top 6))) (top 6) := by
  let x := top 6
  let y := mate 1 x
  have ne : mate 1 x ≠ x := by decide
  have dep (u w : Fiber 6) (h : u x = w x) (g : u y = w y) :
      M u x = M w x := by
    unfold y at g
    simp only [M,pureStep,cross,LinearMap.comp_apply,turn,Fback,Fval ne,Fmate ne,D,
      LinearMap.coe_mk,AddHom.coe_mk,h,g]
  rw [← Pi.sub_apply,← map_sub]
  have p := dep (v s - v t) ((s 1 - t 1) • ket y)
    (by simp [x,y,ket,(entries s).1,(entries t).1,show top 6 ≠ mate 1 (top 6) from ne.symm])
    (by simp [y,x,ket,(entries s).2.2.2.2,(entries t).2.2.2.2])
  exact p.trans (by rw [map_smul];rfl)

theorem rigidity {s t : Base 6} (a0 : s 0 = t 0) (a2 : s 2 = t 2)
    (nz : s 0 * s 2 ≠ 0) (hs : Q (M (v s)) = 0) (ht : Q (M (v t)) = 0) :
    s 1 = t 1 := by
  have hyp : mate 1 (mate 1 (top 6)) ≠ mate 1 (top 6) := by decide
  have live := crosses hyp
  rw [back] at live
  have rf : R false ≠ 0 := fun h => by have := Runit false; simp [h] at this
  obtain ⟨i,j,k⟩ := singles s
  obtain ⟨l,m,n⟩ := singles t
  rw [Q,i,j,k] at hs
  rw [Q,l,m,n,← a0,← a2] at ht
  have eq := mul_right_cancel₀ (mul_ne_zero (pow_ne_zero 2 rf) nz)
    ((sub_eq_zero.mp hs).trans (sub_eq_zero.mp ht).symm)
  have vanish := response s t
  rw [eq,sub_self] at vanish
  exact sub_eq_zero.mp ((mul_eq_zero.mp vanish.symm).resolve_right live)

theorem failure : ∃ᶠ s in 𝓝 (0 : Base 6), Q (M (v s)) ≠ 0 := by
  let u := fun z : ℂ => fun _ : Fin 6 => z
  let w := fun z : ℂ => fun i : Fin 6 => if i = 1 then 0 else z
  have hu : Continuous u := continuous_pi fun _ => continuous_id
  have hw : Continuous w := by
    refine continuous_pi fun i => ?_
    unfold w; split <;> first | exact continuous_const | exact continuous_id
  have z : w 0 = 0 := by funext i; simp [w]
  have t : Tendsto w (𝓝[≠] 0) (𝓝 0) := by
    have p := hw.continuousAt (x := 0)
    unfold ContinuousAt at p
    rw [z] at p
    exact p.mono_left nhdsWithin_le_nhds
  intro h
  have h' : ∀ᶠ s in 𝓝 (0 : Base 6), Q (M (v s)) = 0 := h.mono fun _ p => not_not.mp p
  have a' : Tendsto u (𝓝[≠] 0) (𝓝 0) := (hu.continuousAt (x := 0)).tendsto.mono_left nhdsWithin_le_nhds
  obtain ⟨b,hb,hs,ht⟩ := ((show ∀ᶠ z : ℂ in 𝓝[≠] 0, z ≠ 0 from self_mem_nhdsWithin).and
    ((a'.eventually h').and (t.eventually h'))).exists
  exact hb (rigidity (s := u b) (t := w b) (by simp [u,w]) (by simp [u,w])
    (mul_ne_zero hb hb) hs ht)

#print axioms entries
#print axioms quadric
#print axioms response
#print axioms rigidity
#print axioms failure
end Germ.Defect
