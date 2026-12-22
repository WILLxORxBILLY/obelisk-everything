import Rival
namespace Second
open Obelisk.One PortPairs PortChoice Blind Classical
noncomputable section
variable {V : Type} {G : Graph V}

def onTouch (r s : View G) :=
  ∀ a b, r.val a b → spin r a b = spin s a b

theorem star_move {r s : View G} (c : onTouch r s) {A : V → Prop} (k : Star G (spin r) A) :
    Star G (spin s) A := by
  have readR := reads_turns r.property (cert r)
  have same (a b) (u : A a) (v : A b) : spin r a b = spin s a b := by
    by_cases ab : a = b
    · subst b
      rw [self,self]
    apply c
    rw [← readR]
    exact ⟨ab,A,k,u,v⟩
  refine ⟨k.once,fun a b u v => by rw [← same a b u v]; exact k.stable _ _ u v,?_⟩
  intro a b u v d
  obtain ⟨x,⟨ax,eq⟩,un⟩ := k.middle a b u v d
  exact ⟨x,⟨ax,(same x a ax u).symm.trans eq⟩,
    fun y t => un y ⟨t.1,(same y a t.1 u).trans t.2⟩⟩

theorem touch_iff (r s : View G) : onTouch r s ↔ r = s := by
  refine ⟨?_,by rintro rfl; exact fun _ _ _ => rfl⟩
  intro c
  have sub (a b : V) : r.val a b → s.val a b := by
    rw [← reads_turns r.property (cert r),← reads_turns s.property (cert s)]
    rintro ⟨d,A,k,u,v⟩
    exact ⟨d,A,star_move c k,u,v⟩
  apply Subtype.ext
  funext a
  exact (row_exact r.property s.property a).mpr
    (Set.finite_empty.subset (by rintro b ⟨t,n⟩; exact (n (sub a b t)).elim))

def TouchAt (r : View G) (x : V) :=
  ∀ u, IsMirror G x u → ∀ y, r.val x y → u y = spin r x y

theorem spread_contact (r : View G) (x z : V) (k : TouchAt r x) :
    TouchAt r (spin r z x) := by
  intro u t y xy
  have p := transport_mirror (spin r z) (mirror r z).1 t
  have g : r.val x (spin r z y) := by
    have t := congrFun (congrFun (cert r z).2.2 (spin r z x)) y
    rw [rename,invol] at t
    exact t.symm ▸ xy
  have e := k _ p _ g
  simp only [Equiv.trans_apply,invol,Equiv.symm_apply_eq] at e
  rw [reflection]
  exact e

theorem all_touch (r : View G) (x : V) (k : TouchAt r x) (y : V) : TouchAt r y := by
  have step (a b : V) (ab : r.val a b) : TouchAt r a = TouchAt r b := by
    have w : read G (spin r) a b := by rw [reads_turns r.property (cert r)]; exact ab
    obtain ⟨d,A,l,u,v⟩ := w
    obtain ⟨z,⟨_,e⟩,_⟩ := l.middle _ _ u v d
    have rev : spin r z b = a := by rw [← e,invol]
    exact propext ⟨fun h => e ▸ spread_contact r a z h,fun h => rev ▸ spread_contact r b z h⟩
  exact (meet_coloring r (TouchAt r) step x y) ▸ k

theorem touch_test (r : View G) (x : V) : (∃! u, IsMirror G x u) ↔ TouchAt r x := by
  constructor
  · intro un u k y _
    rw [un.unique k (mirror r x)]
  intro h
  apply (two_mirrors r.property x).mp
  have any (s : View G) : r = s := (touch_iff r s).mp
    (fun a b ab => (all_touch r x h a _ (mirror s a) b ab).symm)
  exact fun _ _ p q => congrArg Subtype.val ((any ⟨_,p⟩).symm.trans (any ⟨_,q⟩))

theorem contact_witness (r : View G) (x : V) (bad : ¬ Exact G) :
    ∃ v, IsMirror G x v ∧ ∃ y, r.val x y ∧ v y ≠ spin r x y := by
  by_contra no
  push Not at no
  exact bad ((two_mirrors r.property x).mpr ((touch_test r x).mpr no))

end
end Second
-- AUDIT
#print axioms Second.star_move
#print axioms Second.touch_iff
#print axioms Second.spread_contact
#print axioms Second.all_touch
#print axioms Second.touch_test
#print axioms Second.contact_witness
