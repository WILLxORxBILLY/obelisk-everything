open Dihedral Domino Incidence
variable {X : Type} (F : Bool → X → X) (h : Return.involutions F) (x : X)
def base (i : ℤ) := (rot F h ^ (-i)) x
def place (v : Site) := if v.2 then F true (base F h x v.1) else base F h x v.1
theorem horizontal (i : ℤ) :
    base F h x (i-1) = F true (F false (base F h x i)) := by
  unfold base
  rw [show -(i-1)=1+ -i by omega,zpow_add,zpow_one,Equiv.Perm.mul_apply];rfl
theorem edge (b : Bool) (v : Site) : place F h x (pair b v) = F b (place F h x v) := by
  rcases v with ⟨i,c⟩
  cases b <;> cases c
  · change F true (base F h x (i-1)) = F false (base F h x i)
    rw [horizontal,h true _]
  · change base F h x (i+1) = F false (F true (base F h x i))
    have a := horizontal F h x (i+1)
    rw [show i+1-1=i by omega] at a
    rw [a,h true _,h false _]
  · rfl
  · exact (h true _).symm
theorem ordered (p : Endpoint.infiniteTrack F h) : Function.Injective (base F h x) := by
  intro i j e
  have a : -i = -j := p x e
  omega
theorem embedded (f : ∀ b v, F b v ≠ v) (p : Endpoint.infiniteTrack F h) :
    Function.Injective (place F h x) := by
  have disjoint (i j : ℤ) : F true (base F h x i) ≠ base F h x j := by
    intro e
    apply Flow.separate F h f x (base F h x i) ⟨-i,rfl⟩
    apply (Flow.cross F h x _ true).mp
    exact ⟨-j,e.symm⟩
  rintro ⟨i,b⟩ ⟨j,c⟩ e
  cases b <;> cases c
  · exact Prod.ext (ordered F h x p e) rfl
  · exact (disjoint j i e.symm).elim
  · exact (disjoint i j e).elim
  · exact Prod.ext (ordered F h x p ((h true).injective e)) rfl
theorem rooted (z : ℤ) : place F h x leftRoot = x ∧
    place F h x (rightRoot z) = Endpoint.mate F h x false z := by
  constructor
  · change (rot F h ^ (-(0:ℤ))) x = x;simp
  · change F true ((rot F h ^ (-(-1-2*z-0))) x) = (rot F h ^ (-2*z)) (F false x)
    rw [show -(-1-2*z-0)=1+2*z by omega,zpow_add,zpow_one,Equiv.Perm.mul_apply]
    change F true (F true (F false ((rot F h ^ (2*z)) x))) = _
    rw [h true _,Flow.reflectApply F h false,neg_mul]
theorem rightChart (z : ℤ) (v : Site) :
    place F h x (mirror z v) = place F h (place F h x (rightRoot z)) v := by
  let root := place F h x (rightRoot z)
  have i (n : ℤ) : place F h x (mirror z (n,false)) = base F h root n := by
    change F true ((rot F h ^ (-(-1-2*z-n))) x) = (rot F h ^ (-n)) (F true ((rot F h ^ (-(-1-2*z-0))) x))
    rw [show -(-1-2*z-n)=n+ -(-1-2*z-0) by omega,zpow_add,Equiv.Perm.mul_apply,Flow.reflectApply F h true]
  rcases v with ⟨n,c⟩
  cases c
  · exact i n
  · change place F h x (mirror z (pair true (n,false))) = F true (base F h root n)
    rw [← commute,edge,i]
def raw (P Q : Domain) (z : ℤ) (s t : Bool) (u v : Site) (a : Option Bool) :=
  let i := chart P Q z s u
  let j := chart P Q z t v
  i.1 ∧ j.1 ∧
    (match a with
     | none => place F h x i.2
     | some b => F b (place F h x i.2)) = place F h x j.2
theorem table (f : ∀ b v, F b v ≠ v) (p : Endpoint.infiniteTrack F h)
    (P Q : Domain) : raw F h x P Q = whole P Q := by
  funext z s t u v a
  have j := embedded F h x f p
  cases a <;> simp only [raw,whole,test,← edge F h x,j.eq_iff]
theorem twoProper (f : ∀ b v, F b v ≠ v) (p : Endpoint.infiniteTrack F h)
    (P : Domain) (r : Interval.rooted P) :
    Return.solve (raw F h x P P) id ↔ Separation.throughout P := by
  rw [table F h x f p];exact Interval.identical r
theorem enforced (f : ∀ b v, F b v ≠ v) (p : Endpoint.infiniteTrack F h)
    {P Q : Domain} (s : Separation.connected P) (t : Separation.connected Q)
    (l : Defect.onePort P) (r : Defect.onePort Q) :
    ¬Return.solve (raw F h x P Q) id ∧ Factor.forwardOnly (raw F h x P Q) ∧
    (∀ z w, raw F h x P Q z = raw F h x P Q w ↔ Boundary.asks z = Boundary.asks w) ∧
    (∀ z, Factor.recurrent (raw F h x P Q) z ↔ 0 < z) := by
  rw [table F h x f p];exact Defect.force s t l r
theorem witness :
    let D := raw Line.pair Realization.instanceInv (0,false) (Persistence.region 0) (Persistence.region 0)
    D 1 = D 2 ∧ D 0 ≠ D 1 ∧ Factor.forwardOnly D := by
  dsimp only
  rw [table Line.pair Realization.instanceInv (0,false) (fun b => (Line.perfect b).2) Realization.exampleTrack]
  exact ⟨(Persistence.atRoot _ _).mpr Boundary.forbidden.1,
    (Persistence.clash 0 0).2.1,Persistence.strict 0 0⟩
