import Submodel
namespace Blind
open Obelisk.One PortPairs PortChoice Classical
noncomputable section
variable {P V : Type} {H : Op P} {G R : Graph V}
def induced (W : Set V) (G : Graph V) : Graph W := fun x y => G x.val y.val
section
variable (h : Axiom H) (m : Room P) {e : V ≃ Act H} {W : Set V}
  (nt : Nontrivial W) (cl : Closed e W)
include h m
theorem at_vertex (x : W) : ∃ a b : Small e W, ∃ d : a.val ≠ b.val,
    e x.val = pair H d := by
  obtain ⟨p,q,pq,r⟩ := (e x.val).property
  have eq : e x.val = pair H pq := Subtype.ext r
  obtain ⟨fp,fq⟩ := (fixes_both h m _ _).mpr eq
  exact ⟨⟨p,x,fp⟩,⟨q,x,fq⟩,pq,eq⟩

include nt
theorem enough : Nontrivial (Small e W) ∧ Room (Small e W) := by
  obtain ⟨x,y,xy⟩ := nt.exists_pair_ne
  obtain ⟨p,q,pq,_⟩ := at_vertex h m (e := e) x
  refine ⟨⟨p,q,fun u => pq (congrArg Subtype.val u)⟩,?_⟩
  intro a b ab
  by_contra no
  have confined (i : Small e W) : a = i ∨ b = i := by
    by_cases ai : a = i
    · exact .inl ai
    exact .inr (not_not.mp (fun bi => no ⟨i,ai,bi⟩))
  have d : a.val ≠ b.val := Subtype.val_injective.ne ab
  have all (w : W) : e w.val = pair H d := by
    obtain ⟨i,j,ij,f⟩ := at_vertex h m (e := e) w
    have aa := confined i
    have bb := confined j
    have n : i ≠ j := fun r => ij (congrArg Subtype.val r)
    apply (fixes_both h m _ _).mp
    rw [f,fixed h m,fixed h m]
    simp only [Subtype.val_inj]
    grind
  exact xy (Subtype.ext (e.injective ((all x).trans (all y).symm)))

omit nt in
def down (h : Axiom H) (m : Room P) (cl : Closed e W) (x : W) : Act (subOp h m cl) :=
  ⟨fun p => ⟨_,moves h m cl x p.property⟩,by
    obtain ⟨a,b,d,eq⟩ := at_vertex h m (e := e) x
    refine ⟨a,b,fun r => d (congrArg Subtype.val r),?_⟩
    funext p
    apply Subtype.ext
    change (e x.val).val p.val = _
    rw [eq,sub_eval]
    rfl⟩

include cl
theorem down_pair (x : W) {a b : Small e W} (ab : a ≠ b) :
    down h m cl x = pair _ ab ↔ e x.val = pair H (Subtype.val_injective.ne ab) := by
  rw [← fixes_both (sub_law h m cl) (enough h m nt).2,← fixes_both h m]
  simp only [← Subtype.val_inj (a := (down h m cl x).val a),
    ← Subtype.val_inj (a := (down h m cl x).val b)]
  rfl

theorem restricted_map : Function.Bijective (down h m cl) := by
  constructor
  · intro x y eq
    obtain ⟨a,b,d,f⟩ := at_vertex h m (e := e) x
    have n : a ≠ b := fun r => d (congrArg Subtype.val r)
    have p := (down_pair h m nt cl x n).mpr f
    rw [eq,down_pair h m nt] at p
    exact Subtype.ext (e.injective (f.trans p.symm))
  · intro t
    obtain ⟨a,b,ab,f⟩ := t.property
    have d := Subtype.val_injective.ne ab
    have vt : t = pair _ ab := Subtype.ext f
    rw [vt]
    refine ⟨⟨_,joined h m cl d a.property b.property⟩,?_⟩
    rw [down_pair h m nt]
    exact e.apply_symm_apply _

theorem restricted (g : ∀ x y, G x y ↔ OrderFree (e x) (e y))
    (i : ∀ x y, R x y ↔ one (e x) (e y)) :
    Represents (induced W G) (induced W R) := by
  obtain ⟨many,room⟩ := enough h m (e := e) nt
  let f := Equiv.ofBijective _ (restricted_map h m nt cl)
  refine ⟨_,_,sub_law h m cl,room,many,f,?_,?_⟩
  · intro x y
    obtain ⟨a,b,d,v⟩ := at_vertex h m (e := e) y
    have n : a ≠ b := fun r => d (congrArg Subtype.val r)
    have u : f y = pair _ n := (down_pair h m nt cl y n).mpr v
    rw [induced,g,v,u,switch h m,switch (sub_law h m cl) room]
    exact Subtype.val_inj (a := (f x).val a) (b := b)
  · intro x y
    rw [induced,i,one,one,shared h m,shared (sub_law h m cl) room]
    simp only [ne_eq,e.injective.eq_iff,Subtype.val_inj,f.injective.eq_iff]
    apply and_congr_left'
    constructor
    · rintro ⟨p,xp,yp⟩
      exact ⟨⟨p,x,xp⟩,Subtype.ext xp,Subtype.ext yp⟩
    · rintro ⟨p,xp,yp⟩
      exact ⟨p.val,congrArg Subtype.val xp,congrArg Subtype.val yp⟩

end
end
end Blind
-- AUDIT
#print axioms Blind.at_vertex
#print axioms Blind.enough
#print axioms Blind.down_pair
#print axioms Blind.restricted_map
#print axioms Blind.restricted
