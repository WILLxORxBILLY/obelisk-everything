import Almost
namespace Second
open Obelisk.One PortPairs PortChoice Blind Classical
noncomputable section
variable {V : Type} {G : Graph V}

theorem pull_locks {U : Type} {J : Graph U} (e : V ≃ U)
    (g : ∀ a b, G a b ↔ J (e a) (e b)) (x y : V)
    (h : locks J (e x) (e y)) : locks G x y := by
  obtain ⟨a,b,c,s,t,u,i,j,l,k⟩ := h
  obtain ⟨a,rfl⟩ := e.surjective a
  obtain ⟨b,rfl⟩ := e.surjective b
  obtain ⟨c,rfl⟩ := e.surjective c
  have move (z) (q : second J (e x) (e z)) : second G x z := by
    obtain ⟨n,w,p,r⟩ := q
    obtain ⟨w,rfl⟩ := e.surjective w
    exact ⟨mt (or_congr e.injective.eq_iff.symm (g _ _)).mp n,w,
      (g _ _).mpr p,(g _ _).mpr r⟩
  exact ⟨a,b,c,move _ s,move _ t,move _ u,(g _ _).mpr i,(g _ _).mpr j,(g _ _).mpr l,
    fun z a b c => e.injective (k _ ((g _ _).mp a) ((g _ _).mp b) ((g _ _).mp c))⟩

theorem locking (r : View G) (x y : V) (p : r.val x y) : locks G x y := by
  obtain ⟨_,_,h,m,_,e,g,i⟩ := r.property
  exact pull_locks e g _ _ (locks_contact h m _ _ ((i _ _).mp p))

theorem detectable (r : View G) (x y : V) (p : r.val x y) {u : Equiv.Perm V}
    (k : IsMirror G x u) (d : u y ≠ spin r x y) :
    ∃ z, second G x z ∧ G y z ∧ u z ≠ spin r x z := by
  obtain ⟨a,b,c,sa,sb,sc,ia,ib,ic,w⟩ := locking r x y p
  by_contra no
  push Not at no
  have edge (z) (q : second G x z) (e : G y z) : G (spin r x (u y)) z := by
    have t := (k.1 _ _).mpr e
    rw [no z q e] at t
    have m := ((mirror r x).1 _ _).mpr t
    rwa [invol] at m
  have eq := w _ (edge _ sa ia) (edge _ sb ib) (edge _ sc ic)
  exact d ((invol r x (u y)).symm.trans (congrArg (spin r x) eq))

def changed (G : Graph V) (x : V) (u v : Equiv.Perm V) :=
  {z | second G x z ∧ u z ≠ v z}

theorem finite_hit (r : View G) (x z : V) :
    {y | r.val x y ∧ G y z}.Finite := by
  have bal := (degree_law r.property).1 x z
  have flip (y) (e : G y z) : cell G z y := by
    obtain ⟨_,_,_,_,_,_,g,_⟩ := r.property
    exact .inr ((g _ _).mpr ((PortChoice.reverse _ _).mp ((g _ _).mp e)))
  by_cases p : cell G z x
  · apply Set.finite_empty.subset
    rintro y ⟨a,b⟩
    exact (bal.1 p y (flip _ b) a).elim
  obtain ⟨a,b,_,eq⟩ := bal.2 p
  apply (Set.toFinite ({a,b} : Set V)).subset
  rintro y ⟨l,m⟩
  exact (eq y).mp ⟨flip _ m,l⟩

theorem transfer_finite (r : View G) {x : V} {u : Equiv.Perm V}
    (k : IsMirror G x u) (small : (changed G x u (spin r x)).Finite) :
    (drift r x u).Finite := by
  apply (small.biUnion (fun z _ => finite_hit r x z)).subset
  rintro y ⟨p,d⟩
  obtain ⟨z,s,e,b⟩ := detectable r x y p k d
  exact Set.mem_iUnion₂.mpr ⟨z,⟨s,b⟩,p,e⟩

def Tangent (r : View G) (x : V) := ∀ u, IsMirror G x u → (drift r x u).Finite

theorem transfer_tangent (r : View G) (x z : V) (a : Tangent r x) :
    Tangent r (spin r z x) := by
  intro v k
  have q := a _ (transport_mirror (spin r z) (mirror r z).1 k)
  apply (q.image (spin r z)).subset
  rintro y ⟨xy,d⟩
  refine ⟨spin r z y,⟨?_,?_⟩,invol r z y⟩
  · have t := congrFun (congrFun (cert r z).2.2 (spin r z x)) y
    rw [rename,invol] at t
    exact t.symm ▸ xy
  intro bad
  apply d
  simp only [Equiv.trans_apply,invol,Equiv.symm_apply_eq] at bad
  rw [reflection]
  exact bad

theorem cofinite_criterion (r : View G) (x : V) : Exact G ↔ Tangent r x := by
  constructor
  · intro a u k
    have e := ((two_mirrors r.property x).mp a).unique k (mirror r x)
    simp [drift,e]
  intro co
  have spread (a b : V) (ab : r.val a b) : Tangent r a = Tangent r b := by
    have w : read G (spin r) a b := by rw [reads_turns r.property (cert r)]; exact ab
    obtain ⟨d,A,l,p,q⟩ := w
    obtain ⟨z,⟨_,e⟩,_⟩ := l.middle _ _ p q d
    have rev : spin r z b = a := by rw [← e,invol]
    exact propext ⟨fun h => e ▸ transfer_tangent r a z h,fun h => rev ▸ transfer_tangent r b z h⟩
  have all (y : V) : Tangent r y := (meet_coloring r (Tangent r) spread x y) ▸ co
  have any (s : View G) : r = s := almost_exact r s (fun y => all y _ (mirror s y))
  exact fun _ _ p q => congrArg Subtype.val ((any ⟨_,p⟩).symm.trans (any ⟨_,q⟩))

def TwoStep (G : Graph V) (x : V) :=
  ∀ u v, IsMirror G x u → IsMirror G x v → (changed G x u v).Finite

theorem sphere_criterion (r : View G) (x : V) : (∃! u, IsMirror G x u) ↔ TwoStep G x := by
  constructor
  · intro q u v a b
    simp [changed,q.unique a b]
  intro t
  apply (two_mirrors r.property x).mp
  apply (cofinite_criterion r x).mpr
  exact fun u k => transfer_finite r k (t u _ k (mirror r x))

theorem everywhere (r : View G) (x : V) (bad : ¬ Exact G) :
    ∃ u, IsMirror G x u ∧ (drift r x u).Infinite ∧ (changed G x u (spin r x)).Infinite := by
  have t := mt (cofinite_criterion r x).mpr bad
  unfold Tangent at t
  push Not at t
  obtain ⟨v,k,h⟩ := t
  exact ⟨v,k,h,fun f => h (transfer_finite r k f)⟩

end
end Second
-- AUDIT
#print axioms Second.pull_locks
#print axioms Second.locking
#print axioms Second.detectable
#print axioms Second.finite_hit
#print axioms Second.transfer_finite
#print axioms Second.transfer_tangent
#print axioms Second.cofinite_criterion
#print axioms Second.sphere_criterion
#print axioms Second.everywhere
