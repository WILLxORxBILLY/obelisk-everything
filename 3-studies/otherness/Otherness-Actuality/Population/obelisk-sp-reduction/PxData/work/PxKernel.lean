import SpReduction
set_option autoImplicit false
noncomputable section
namespace PxKernel
open Twisted Otherness.Return Module
variable {V E : Type} [AddCommGroup V] [Module F V] [AddCommGroup E] [Module F E]
variable (D : Model V E)

def perp := (D.Ω.flip D.r).ker

theorem decompose (z : E) (h : D.Ω z D.r = 0) :
    ∃ x : V, ∃ s : F, z = D.j x + s • D.r := by
  obtain ⟨x,s,t,rfl⟩ := D.span z
  simp only [map_add,LinearMap.add_apply,map_smul,LinearMap.smul_apply,smul_eq_mul,
    D.jr,D.altE.self_eq_zero,D.er,mul_zero,mul_one,zero_add] at h
  subst t
  exact ⟨x,s,by rw [zero_smul,add_zero]⟩

theorem perp_dim [FiniteDimensional F V] :
    finrank F (perp D) = finrank F V + 1 := by
  let f : (V × F) →ₗ[F] E := D.j.coprod (LinearMap.toSpanSingleton F E D.r)
  have mg (p : V × F) : f p ∈ perp D := by
    change D.Ω (D.j p.1 + p.2 • D.r) D.r = 0
    simp [LinearMap.add_apply,LinearMap.smul_apply,D.jr,D.altE.self_eq_zero]
  let g := f.codRestrict (perp D) mg
  have inj : Function.Injective g := by
    apply LinearMap.ker_eq_bot.mp
    rw [eq_bot_iff]
    rintro ⟨x,s⟩ h
    have e : D.j x + s • D.r = 0 := congrArg Subtype.val (LinearMap.mem_ker.mp h)
    have k : x = 0 := by
      apply D.nd
      intro y
      have p := congrArg (fun z => D.Ω z (D.j y)) e
      simpa [LinearMap.add_apply,LinearMap.smul_apply,D.jj,symm D.altE D.r (D.j y),D.jr] using p
    subst x
    have v := congrArg (fun z => D.Ω z D.e) e
    simp [LinearMap.smul_apply,symm D.altE D.r D.e,D.er] at v
    subst s
    exact Submodule.zero_mem _
  have sur : Function.Surjective g := by
    rintro ⟨z,h⟩
    obtain ⟨x,s,eq⟩ := decompose D z h
    exact ⟨(x,s),Subtype.ext eq.symm⟩
  rw [← (LinearEquiv.ofBijective g ⟨inj,sur⟩).finrank_eq,finrank_prod,finrank_self]

theorem invariant [FiniteDimensional F V] (dim : 6 ≤ finrank F V) (K : Submodule F E)
    (stable : ∀ x : V, x ≠ 0 → ∀ w ∈ K, D.L x w ∈ K)
    (witness : ∃ z ∈ K, D.Ω z D.r = 0 ∧ z ≠ 0 ∧ z ≠ D.r) :
    ∀ w : E, D.Ω w D.r = 0 → w ∈ K := by
  obtain ⟨z,hz,h,nz,nr⟩ := witness
  obtain ⟨x,s,eq⟩ := decompose D z h
  have nx : x ≠ 0 := by
    intro ex
    rw [ex,map_zero,zero_add] at eq
    rcases binary s with u|u
    · exact nz (by rw [eq,u,zero_smul])
    · exact nr (by rw [eq,u,one_smul])
  obtain ⟨y,p⟩ := D.partner x nx
  have ny := (edge_nonzero D.alt p).2.1
  have pos : D.Ω z (D.sec y) = 1 := by
    rw [eq,map_add,LinearMap.add_apply,map_smul,LinearMap.smul_apply,
      symm D.altE D.r (D.sec y),D.sec_r,smul_zero,add_zero]
    simp [Model.sec,D.jj,D.jr,p]
  have ky : D.sec y ∈ K := by
    have u := stable y ny z hz
    rw [Model.L,mul_apply_eq_comp,show D.Z z = z from miss h,
      show D.raw y z = z + D.sec y from hit pos] at u
    simpa only [add_sub_cancel_left] using K.sub_mem u hz
  apply D.spanPopulation dim K
  intro a na
  obtain ⟨g,rfl⟩ := D.transitive y a ny na
  refine SP.genSp D.B D.alt (symm D.alt) D.nd (fun t => D.sec (t y) ∈ K)
    ky ?_ g.val g.property
  intro f t v nv ht ih
  have et : t = D.base v := LinearEquiv.ext ht
  rw [et,mul_apply_eq_comp,← (D.LCover v).act]
  exact stable _ nv _ ih


def phase2 (b : F) : ZMod 4 := if b = 0 then 0 else 2

theorem upper [FiniteDimensional F E] (f : E → ZMod 4)
    (add : ∀ x y, f (x+y) = f x + f y) (fix : f D.r = 0) :
    ∃ z ∈ perp D, ∀ x, f x = phase2 (D.Ω z x) := by
  have zero : f 0 = 0 := by
    have t := add 0 0
    rw [zero_add] at t
    exact add_eq_left.mp t.symm
  have two (x : E) : f x + f x = 0 := by rw [← add,double,zero]
  let bit : ZMod 4 → F := fun a => if a = 0 then 0 else 1
  have eq (x : E) : f x = phase2 (bit (f x)) := by
    exact (by decide +kernel : ∀ a : ZMod 4, a+a = 0 →
      a = phase2 (if a = 0 then 0 else 1)) (f x) (two x)
  let l : E →ₗ[F] F :=
    { toFun := fun x => bit (f x)
      map_add' := by
        intro x y
        rw [add]
        exact (by decide +kernel : ∀ a b : ZMod 4, a+a = 0 → b+b = 0 →
          (if a+b = 0 then (0:F) else 1) = (if a = 0 then 0 else 1) +
            (if b = 0 then 0 else 1)) (f x) (f y) (two x) (two y)
      map_smul' := by
        intro c x
        rcases binary c with rfl|rfl <;> simp [zero,bit] }
  have nd : D.Ω.Nondegenerate :=
    ⟨D.ndE,fun x h => D.ndE x (fun y => (symm D.altE x y).trans (h y))⟩
  obtain ⟨z,hz⟩ := (D.Ω.toDual nd).surjective l
  have k (x : E) : D.Ω z x = bit (f x) := by
    change D.Ω.toDual nd z x = l x
    rw [hz]
  refine ⟨z,?_,fun x => by rw [k]; exact eq x⟩
  change D.Ω z D.r = 0
  rw [k,fix]
  simp [bit]

end PxKernel
end
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms PxKernel.decompose
#print axioms PxKernel.perp_dim
#print axioms PxKernel.invariant
#print axioms PxKernel.upper
