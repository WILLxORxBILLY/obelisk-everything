import LocalPair
import Invariant
noncomputable section
set_option autoImplicit false
namespace Otherness.Departure
open Otherness.Return Otherness.Invariant
variable {V Y : Type} [AddCommGroup V] [Module Return.F V] {B : LinearMap.BilinForm Return.F V}
    {G : V → V → V}
abbrev Edge (B : LinearMap.BilinForm Return.F V) := {p : V × V // B p.1 p.2 = 1}
def report (G : V → V → V) (p : Edge B) := G p.val.1 p.val.2
def total (p : Edge B) := p.val.1 + p.val.2

variable (a : B.IsAlt) (nd : B.Nondegenerate) (s : Sym B G) (l : LocalBit B G)
   (task : Edge B → Y) (useful : ∃ p q, task p ≠ task q)
   (ok : recovers (report G) task)
include a nd s l useful ok

theorem information : ∃ c, ∀ p : Edge B, report G p = c + total p := by
  obtain ⟨p,q,d⟩ := useful
  rcases classify a nd s l p.property with ⟨c,h⟩|⟨c,h⟩
  · exact (d ((fibres _ _).mp ok p q ((h _ _ p.property).trans (h _ _ q.property).symm))).elim
  exact ⟨c,fun p => h _ _ p.property⟩

theorem equivalence {Z : Type} (answer : Edge B → Z) :
    recovers (report G) answer ↔ recovers total answer := by
  obtain ⟨c,e⟩ := information a nd s l task useful ok
  rw [fibres,fibres]
  simp only [e,add_right_inj]

theorem calibrated (active : ∀ p : Edge B, report G p ≠ 0) :
    ∀ x y, B x y = 1 → G x y = x+y := by
  obtain ⟨p,q,d⟩ := useful
  have ne : report G p ≠ report G q := fun e => d ((fibres _ _).mp ok p q e)
  exact forced a nd s l (fun x y h => active ⟨(x,y),h⟩) p.property q.property ne

omit a nd s l useful ok in
theorem backtrack : Sym B (fun x _ => x) → ∀ x y, B x y = 1 → x = y :=
  fun h => h

omit a nd s l useful ok in
theorem reversal (alt : B.IsAlt) :
    Memory.Natural B (fun x _ => x) ∧
    (∀ x y, B x y = 1 → B y x = 1) ∧
    Function.Involutive (fun p : V × V => (p.2,p.1)) :=
  ⟨(Memory.realization B).2.1,fun x y h => (Otherness.Return.symm alt y x).trans h,fun _ => rfl⟩

omit a nd s l useful ok [AddCommGroup V] [Module Return.F V] in
theorem flipRecord (answer : V × V → Y) :
    recovers (fun p : V × V => (p.2,p.1)) answer :=
  (fibres _ _).mpr fun _ _ e => congrArg answer (Prod.ext (congrArg Prod.snd e) (congrArg Prod.fst e))


omit s l useful ok in
theorem alphabet : Set.range (total (B:=B)) = {x | x ≠ 0} := by
  ext x
  constructor
  · rintro ⟨p,rfl⟩
    intro h
    have e := sum_zero.mp h
    have b := p.property
    rw [e,a.self_eq_zero] at b
    exact zero_ne_one b
  · intro nx
    obtain ⟨q,_,k⟩ := Separation.common a nd (x:=x) (y:=x) nx nx
    refine ⟨⟨(q,q+x),?_⟩,?_⟩
    · change B q (q+x) = 1
      rw [map_add,a.self_eq_zero,k,zero_add]
    · change q + (q+x) = x
      rw [← add_assoc,double,zero_add]

theorem fullRange : ∃ c, Set.range (report (B:=B) G) = {x | x ≠ c} := by
  obtain ⟨c,k⟩ := information a nd s l task useful ok
  refine ⟨c,?_⟩
  ext x
  constructor
  · rintro ⟨p,rfl⟩
    have h : total p ∈ Set.range (total (B:=B)) := ⟨p,rfl⟩
    rw [alphabet a nd] at h
    change report G p ≠ c
    rwa [k,ne_eq,add_eq_left]
  · intro h
    have m : x-c ∈ Set.range (total (B:=B)) := by
      rw [alphabet a nd]
      exact sub_ne_zero.mpr h
    obtain ⟨p,e⟩ := m
    exact ⟨p,by rw [k,e,add_comm,sub_add_cancel]⟩

omit useful ok in
theorem firstDeparture {x y : V} (e : B x y = 1)
    (active : ∀ u v, B u v = 1 → G u v ≠ 0) :
    ∃ u v, B u v = 1 ∧ G u v = u+v ∧ G u v ≠ 0 ∧ G u v ≠ u ∧ G u v ≠ v := by
  suffices ∃ u v, B u v = 1 ∧ G u v = u+v by
    obtain ⟨u,v,h,k⟩ := this
    obtain ⟨nu,nv,_⟩ := edge_nonzero a h
    exact ⟨u,v,h,k,active u v h,fun eq => nv (add_eq_left.mp (k.symm.trans eq)),
      fun eq => nu (add_eq_right.mp (k.symm.trans eq))⟩
  rcases classify a nd s l e with ⟨c,k⟩|⟨c,k⟩
  · have nc : c ≠ 0 := by rw [← k _ _ e]; exact active _ _ e
    obtain ⟨p,_,b⟩ := Separation.common a nd nc nc
    have t : B p (p+c) = 1 := by rw [map_add,a.self_eq_zero,zero_add,b]
    exact ⟨p,p+c,t,by rw [k _ _ t,← add_assoc,double,zero_add]⟩
  · by_cases nc : c = 0
    · exact ⟨x,y,e,by rw [k _ _ e,nc,zero_add]⟩
    obtain ⟨p,_,b⟩ := Separation.common a nd nc nc
    have t : B p (p+c) = 1 := by rw [map_add,a.self_eq_zero,zero_add,b]
    exact (active _ _ t (by rw [k _ _ t,← add_assoc p p c,double,zero_add,double])).elim
end Otherness.Departure
