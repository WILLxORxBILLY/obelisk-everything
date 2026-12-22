import Repair
namespace Blind
open Obelisk.One PortPairs PortChoice Anonymous Classical
noncomputable section
variable {V P : Type} {G R T : Graph V} {H : Op P}

def IsMirror (G : Graph V) (x : V) (u : V ≃ V) :=
  Aut G u ∧ Function.Involutive u ∧ ∀ y, u y = y ↔ cell G x y

theorem is_pin {x} {u} (k : IsMirror G x u) : pinned G x u :=
  ⟨k.1,fun y => (k.2.2 y).mpr⟩

theorem is_turn (h : Axiom H) (e : V ≃ Act H)
    (g : ∀ x y, G x y ↔ OrderFree (e x) (e y)) (x : V) :
    IsMirror G x (conj e (turn h) x) := by
  refine ⟨?_,?_,?_⟩
  · intro a b
    simp only [conj,Equiv.trans_apply,g,Equiv.apply_symm_apply]
    exact permute_iso (acts h _) _ _
  · intro y
    simp only [conj,Equiv.trans_apply,Equiv.apply_symm_apply,turn_twice h (e x) (e y),
      Equiv.symm_apply_apply]
  · intro y
    simp only [conj,Equiv.trans_apply,Equiv.symm_apply_eq,turn_fixed,cell,g,e.injective.eq_iff]

theorem transport_mirror {x : V} {u : V ≃ V} (v : V ≃ V) (a : Aut G v)
    (k : IsMirror G (v x) u) : IsMirror G x ((v.trans u).trans v.symm) := by
  refine ⟨(pin_under v (fun l r => (a l r).symm) (is_pin k)).1,?_,?_⟩
  · intro y
    simp only [Equiv.trans_apply,Equiv.apply_symm_apply,k.2.1 (v y),Equiv.symm_apply_apply]
  · intro y
    simp only [Equiv.trans_apply,Equiv.symm_apply_eq,k.2.2,cell,v.injective.eq_iff]
    exact or_congr Iff.rfl (a _ _)

theorem move_unique (r : Represents G R) (x : V) (k : ∃! u, IsMirror G x u) (y : V)
    (v w : V ≃ V) (a : IsMirror G y v) (b : IsMirror G y w) : v = w := by
  obtain ⟨e,g,rfl⟩ := transitive r x y
  have eq := k.unique (transport_mirror e g a) (transport_mirror e g b)
  apply Equiv.ext
  intro t
  obtain ⟨s,rfl⟩ := e.surjective t
  exact e.symm.injective (DFunLike.congr_fun eq s)

theorem two_mirrors (r : Represents G R) (x : V) :
    Exact G ↔ ∃! u, IsMirror G x u := by
  constructor
  · intro a
    have t := (one_cell r x).mp a
    obtain ⟨_,_,h,m,_,e,g,_⟩ := r
    have w := is_turn h e g x
    have b := canonical_pin h m e g x
    refine ⟨_,w,fun v hv => t _ _ (is_pin hv) b.1 ?_ b.2⟩
    intro eq
    apply b.2
    apply Equiv.ext
    intro y
    exact (w.2.2 y).mpr ((hv.2.2 y).mp (by rw [eq]; rfl))
  intro k U W a b
  obtain ⟨_,_,h,m,_,e,g,i⟩ := a
  obtain ⟨_,_,l,n,_,f,j,u⟩ := b
  have eq : conj e (turn h) = conj f (turn l) := funext (fun y =>
    move_unique r x k y _ _ (is_turn h e g y) (is_turn l f j y))
  funext s t
  apply propext
  rw [i,u,← read_exact h m e g,← read_exact l n f j,eq]

theorem mirror_fibre (r : Represents G R) (x : V) :
    (∃ d : {g // ∃ w, rec G w = g} → Graph V, ∀ w, d ⟨rec G w,w,rfl⟩ = goal G w) ↔
      ∃! u, IsMirror G x u := by
  rw [fibre (forget r),← criterion r,two_mirrors r x]

theorem same_model (h : Axiom H) (m : Room P) (x : Act H)
    (v : Act H ≃ Act H) (a : IsMirror OrderFree x v) (ne : v ≠ turn h x) :
    rename one v ≠ one ∧ Represents OrderFree (rename one v) := by
  obtain ⟨p,q,pq,_⟩ := x.property
  let _ : Nontrivial P := ⟨p,q,pq⟩
  have r : Represents OrderFree (one (H := H)) :=
    ⟨_,_,h,m,inferInstance,Equiv.refl _,fun _ _ => Iff.rfl,fun _ _ => Iff.rfl⟩
  refine ⟨fun eq => ne (rigid h m x v a.1 ?_ a.2.2),renamed r (is_pin a)⟩
  exact fun y z => iff_of_eq (congrFun (congrFun eq y) z)

theorem obstruction (h : Axiom H) (m : Room P) (x : Act H) :
    (¬ ∃ d : {g // ∃ w, rec (OrderFree (H := H)) w = g} → Graph (Act H),
       ∀ w, d ⟨rec OrderFree w,w,rfl⟩ = goal OrderFree w) ↔
    ∃ v, IsMirror OrderFree x v ∧ v ≠ turn h x := by
  obtain ⟨p,q,pq,_⟩ := x.property
  have r : Represents OrderFree (one (H := H)) :=
    ⟨_,_,h,m,⟨p,q,pq⟩,Equiv.refl _,fun _ _ => Iff.rfl,fun _ _ => Iff.rfl⟩
  rw [mirror_fibre r x]
  have w : IsMirror OrderFree x (turn h x) :=
    ⟨permute_iso (acts h _),turn_twice h x,turn_fixed h x⟩
  constructor
  · intro no
    by_contra bad
    exact no ⟨_,w,fun v hv => not_not.mp (fun n => bad ⟨v,hv,n⟩)⟩
  · exact fun ⟨_,hv,n⟩ k => n (k.unique hv w)

end
end Blind
#print axioms Obelisk.recovery_iff_constant_on_fibres
-- AUDIT
#print axioms Blind.is_pin
#print axioms Blind.is_turn
#print axioms Blind.transport_mirror
#print axioms Blind.move_unique
#print axioms Blind.two_mirrors
#print axioms Blind.mirror_fibre
#print axioms Blind.same_model
#print axioms Blind.obstruction
