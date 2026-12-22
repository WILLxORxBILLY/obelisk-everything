import Growth
namespace Second
open PortPairs PortChoice Blind Classical
noncomputable section
variable {V : Type} {G : Graph V} {v : Equiv.Perm V} {x : V}

theorem swapped (r : View G) (k : IsMirror G x v) (y : V) :
    let s := pull v k.1 r
    pull v k.1 (reflect r y s) = reflect s (v y) r := by
  intro s
  have u (p : V) : spin s (v y) p = v (spin r y (v p)) := by
    rw [show s = pull v k.1 r from rfl,spin_pull,k.2.1 y]
    exact (Equiv.symm_apply_eq _).mpr (k.2.1 _).symm
  apply Subtype.ext
  funext a b
  rw [pull_val,value,value,u,u]
  rfl

theorem vary (r : View G) (k : IsMirror G x v) (other : v ≠ spin r x) :
    ¬ uniform r (pull v k.1 r) := by
  let s := pull v k.1 r
  intro a
  have b : uniform s r := by
    intro i j
    obtain ⟨p,rfl⟩ := v.surjective i
    obtain ⟨q,rfl⟩ := v.surjective j
    exact (swapped r k p).symm.trans ((congrArg (pull v k.1) (a p q)).trans (swapped r k q))
  have eq : r = s := (uniform_iff r s).mp ⟨a,b⟩
  apply other
  obtain ⟨_,_,h,m,nt,e,g,i⟩ := r.property
  let _ := nt
  have n : v ≠ Equiv.refl V := by
    intro f
    apply (cert r x).2.1
    apply Equiv.ext
    intro y
    exact ((mirror r x).2.2 y).mpr ((k.2.2 y).mp (by rw [f]; rfl))
  rw [spin_rule h m r e g i]
  exact only_turn h m e g i (is_pin k) n (congrArg Subtype.val eq.symm)

theorem infinite_from_one (r : View G) (k : IsMirror G x v) (other : v ≠ spin r x) :
    (images r (pull v k.1 r)).Infinite :=
  fun f => vary r k other ((all_or_infinite _ _).mpr f)

theorem witness_pair (r : View G) (k : IsMirror G x v) (other : v ≠ spin r x) :
    ∃ a b, r.val a b ∧ reflect r a (pull v k.1 r) ≠ reflect r b (pull v k.1 r) := by
  by_contra no
  push Not at no
  exact vary r k other (meet_coloring r _ no)

theorem mirror_conjugate (r : View G) (k : IsMirror G x v) (y : V) :
    ∃ u : Equiv.Perm V, ∃ t : IsMirror G (spin r y x) u,
      pull u t.1 r = reflect r y (pull v k.1 r) := by
  have w := transport_mirror (x := spin r y x) (u := v) (spin r y) (mirror r y).1
    (by rw [invol]; exact k)
  refine ⟨_,w,?_⟩
  have inv : (spin r y).symm = spin r y := Equiv.ext (fun z =>
    (Equiv.symm_apply_eq _).mpr (invol r y z).symm)
  apply Subtype.ext
  funext a b
  simp only [pull_val,value,Equiv.trans_apply,inv]
  exact congrFun (congrFun (cert r y).2.2 _) _

def byMirror (r : View G) : Set (View G) :=
  {s | ∃ z u, ∃ k : IsMirror G z u, pull u k.1 r = s}

theorem single_source (r : View G) (k : IsMirror G x v) (other : v ≠ spin r x) :
    (byMirror r).Infinite := by
  apply (infinite_from_one r k other).mono
  rintro s ⟨y,rfl⟩
  exact ⟨_,mirror_conjugate r k y⟩

theorem no_small_orbit (r : View G) (x : V) :
    (∃! u, IsMirror G x u) ↔ (byMirror r).Finite := by
  constructor
  · intro a
    apply (Set.finite_singleton r).subset
    rintro s ⟨z,u,k,rfl⟩
    exact Subtype.ext (((two_mirrors r.property x).mpr a) _ _ (pull u k.1 r).property r.property)
  intro f
  exact ⟨_,mirror r x,fun u k => not_not.mp (fun d => single_source r k d f)⟩
end
end Second
#print axioms Obelisk.recovery_iff_constant_on_fibres
-- AUDIT
#print axioms Second.swapped
#print axioms Second.vary
#print axioms Second.infinite_from_one
#print axioms Second.witness_pair
#print axioms Second.mirror_conjugate
#print axioms Second.single_source
#print axioms Second.no_small_orbit
