import Radii
namespace Second
open PortPairs PortChoice Blind Classical
noncomputable section
variable {V : Type} {G : Graph V} {A : V → Prop}

theorem perfect_pull {v : Equiv.Perm V} (a : Aut G v) (k : perfect G A) :
    perfect G (fun w => A (v w)) := by
  intro y
  have eq (z) : cell G (v y) (v z) ↔ cell G y z := or_congr v.injective.eq_iff (a _ _)
  obtain ⟨u,⟨yu,au⟩,un⟩ := k (v y)
  obtain ⟨w,rfl⟩ := v.surjective u
  exact ⟨w,⟨(eq _).mp yu,au⟩,fun z t => v.injective (un _ ⟨(eq _).mpr t.1,t.2⟩)⟩

theorem fresh (r : View G) (k : perfect G A) {x} (ax : A x)
    (F : Set V) (f : F.Finite) : ∃ p, A p ∧ p ∉ F := by
  have esc := (degree_law r.property).2
  have out : ∃ v, ¬ A v := by
    obtain ⟨_,_,h,m,_,e,g,_⟩ := r.property
    obtain ⟨z,adj⟩ := commute_exists h m (e x)
    obtain ⟨v,rfl⟩ := e.surjective z
    exact ⟨v,fun av => adj.1 (congrArg _ ((k x).unique ⟨.inl rfl,ax⟩ ⟨.inr ((g _ _).mpr adj),av⟩))⟩
  obtain ⟨v,nv⟩ := out
  have small := f.sep A
  obtain ⟨z,_,no⟩ := esc v small.toFinset (fun q => nv (small.mem_toFinset.mp q).2)
  obtain ⟨p,⟨zp,ap⟩,_⟩ := k z
  exact ⟨p,ap,fun q => no p (small.mem_toFinset.mpr ⟨q,ap⟩) zp⟩

theorem almost_stable (r s : View G) (k : Star G (spin r) A) (a : V) (ha : A a)
    (f : {p | A p ∧ spin s a p ≠ spin r a p}.Finite) (x : V) (hx : A x) :
    A (spin s a x) := by
  let B := fun p => A (spin s a p)
  have b := perfect_pull (mirror s a).1 k.once
  by_contra no
  have loss := perfect_diff (degree_law r.property).2 k.once b hx no
  apply loss
  apply (f.image (spin s a)).subset
  rintro w ⟨aw,nw⟩
  have u : spin s a (spin s a w) ≠ spin r a (spin s a w) := by
    intro eq
    apply nw
    rw [← invol s a w,eq]
    exact k.stable _ _ ha aw
  exact ⟨_,⟨aw,u⟩,invol s a w⟩

theorem distinguish (r : View G) (k : Star G (spin r) A) {z w p : V}
    (az : A z) (aw : A w) (ap : A p) (eq : spin r z p = spin r w p) : z = w := by
  by_cases fix : spin r z p = p
  · have zp := ((mirror r z).2.2 p).mp fix
    have wp := ((mirror r w).2.2 p).mp (eq.symm.trans fix)
    exact ((k.once z).unique ⟨.inl rfl,az⟩ ⟨zp,ap⟩).trans
      ((k.once w).unique ⟨wp,ap⟩ ⟨.inl rfl,aw⟩)
  exact (k.middle p _ ap (k.stable _ _ az ap) (Ne.symm fix)).unique ⟨az,rfl⟩ ⟨aw,eq.symm⟩

theorem star_exact (r s : View G) (k : Star G (spin r) A)
    (few : ∀ a, A a → {p | A p ∧ spin s a p ≠ spin r a p}.Finite)
    (a b : V) (ha : A a) (hb : A b) : spin s a b = spin r a b := by
  let bad (z : V) : Set V := {p | A p ∧ spin s z p ≠ spin r z p}
  have t := almost_stable r s k a ha (few a ha) _ hb
  have fa : (bad a).Finite := few a ha
  have fb : (bad b).Finite := few b hb
  have ft : (bad (spin s a b)).Finite := few _ t
  have pre {X : Set V} (h : X.Finite) (z : V) : (spin r z ⁻¹' X).Finite :=
    h.preimage (spin r z).injective.injOn
  obtain ⟨p,ap,n⟩ := fresh r k.once ha _
    (ft.union (fa.union (pre (fb.union (pre fa b)) a)))
  have away : p ∉ bad (spin s a b) ∧ p ∉ bad a ∧ spin r a p ∉ bad b ∧
      spin r b (spin r a p) ∉ bad a := by
    simpa only [Set.mem_union,Set.mem_preimage,not_or] using n
  have eq {z q} (aq : A q) (u : q ∉ bad z) : spin s z q = spin r z q :=
    not_not.mp (fun d => u ⟨aq,d⟩)
  have aq := k.stable _ _ ha ap
  have ar := k.stable _ _ hb aq
  apply distinguish r k t (k.stable _ _ ha hb) ap
  rw [← eq ap away.1,reflection,reflection r a b,eq ap away.2.1,eq aq away.2.2.1,
    eq ar away.2.2.2]

def drift (r : View G) (x : V) (u : Equiv.Perm V) : Set V :=
  {p | r.val x p ∧ u p ≠ spin r x p}

theorem almost_exact (r s : View G) (f : ∀ x, (drift r x (spin s x)).Finite) : r = s := by
  apply (touch_iff r s).mp
  intro a b hit
  have d : read G (spin r) a b := by rw [reads_turns r.property (cert r)]; exact hit
  obtain ⟨_,A,k,ha,hb⟩ := d
  symm
  apply star_exact r s k _ a b ha hb
  intro z az
  apply (f z).subset
  rintro w ⟨aw,ne⟩
  refine ⟨?_,ne⟩
  rw [← reads_turns r.property (cert r)]
  exact ⟨fun eq => ne (by subst w; rw [self,self]),A,k,az,aw⟩

end
end Second
-- AUDIT
#print axioms Second.perfect_pull
#print axioms Second.fresh
#print axioms Second.almost_stable
#print axioms Second.distinguish
#print axioms Second.star_exact
#print axioms Second.almost_exact
