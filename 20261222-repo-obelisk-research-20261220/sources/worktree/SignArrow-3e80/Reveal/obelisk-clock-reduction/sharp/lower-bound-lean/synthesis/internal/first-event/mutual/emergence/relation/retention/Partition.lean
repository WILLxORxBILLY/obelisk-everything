open Incidence Separation Interval Persistence Domino
def disjoint (P Q : Domain) (z : ℤ) := ∀ i j, P i → Q j → i+j ≠ -1-2*z
def divide (P : Domain) (z : ℤ) := ∀ i, P i ↔ ¬P (-1-2*z-i)
def near (z i : ℤ) := if 0 ≤ z then -z ≤ i else i < -z
def table (P Q : ℤ → Domain) (z : ℤ) := whole (P z) (Q z) z
theorem root (z : ℤ) : rooted (near z) := by
  constructor
  · unfold near;split <;> omega
  · intro i j k a b c d
    by_cases e : 0 ≤ z <;> simp [near,e] at a d ⊢ <;> omega
theorem covers (z : ℤ) : divide (near z) z := by
  intro i;unfold near;split <;> omega
theorem privateSides {P : Domain} {z : ℤ} (d : divide P z) : disjoint P P z := by
  intro i j x y e;apply (d i).mp x;rwa [show -1-2*z-i=j by omega]
theorem unique {P : Domain} {z : ℤ} (p : rooted P) (d : divide P z) : P=near z := by
  have m (i : ℤ) (e : P i) : near z i := by
    by_cases h : 0 ≤ z
    · simp only [near,h,ite_true];by_contra! k
      have a := p.2 i (-z-1) 0 e (by omega) (by omega) p.1
      have b := p.2 i (-z) 0 e (by omega) (by omega) p.1
      exact privateSides d _ _ a b (by omega)
    · simp only [near,h,ite_false];by_contra! k
      have a := p.2 0 (-z-1) i p.1 (by omega) (by omega) e
      have b := p.2 0 (-z) i p.1 (by omega) (by omega) e
      exact privateSides d _ _ a b (by omega)
  funext i;apply propext
  exact ⟨m i,fun h => (d i).mpr (fun a => (covers z i).mp h (m _ a))⟩
theorem recovered : Return.solve (table near near) id := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  intro z w h
  have k : sees (near z) (near z) z := by
    by_cases e : 0 ≤ z
    · exact ⟨-z,-z,by simp [near,e],by simp [near,e],by omega,by omega⟩
    · exact ⟨-z-1,-z-1,by simp [near,e],by simp [near,e],by omega,by omega⟩
  obtain ⟨x,y,a,g⟩ := (cross _ _ _).mp k
  change table near near z false true x y a at g
  have u := g.2.2
  rw [h] at g
  have v := g.2.2
  change test a x = mirror z y at u
  change test a x = mirror w y at v
  have j := congrArg Prod.fst (u.symm.trans v)
  simp only [mirror] at j;change z=w;omega
-- Disjoint support plus a mixed comparison pins the placement for this shape.
theorem gap {P Q : Domain} (p : rooted P) (q : rooted Q) {z : ℤ} (e : 0 ≤ z)
    (d : disjoint P Q z) {i j : ℤ} (a : P i) (b : Q j) : -2*z ≤ i+j := by
  by_contra! k
  obtain ⟨u,v,l,r,t⟩ := interpolate (t:= -1-2*z) p q a b (by omega) (by omega)
  exact d _ _ l r t
theorem binary {P Q : Domain} (p : rooted P) (q : rooted Q) {z w : ℤ} (e : 0 ≤ z) (f : 0 ≤ w)
    (d : disjoint P Q z) (g : disjoint P Q w) (b : sees P Q z ↔ sees P Q w) :
    whole P Q z = whole P Q w := by
  rw [Incidence.fibres]
  by_cases t : sees P Q z
  · obtain ⟨i,j,l,r,_,u⟩ := b.mp t
    obtain ⟨m,n,h,k,_,v⟩ := t
    have := gap p q e d l r
    have := gap p q f g h k
    left;omega
  · exact Or.inr ⟨t,mt b.mpr t⟩
variable {n : ℕ} {S : Type}
def adaptive (L R : S → Domain) (a : Fin n → S) (i : Fin n) :=
  whole (L (a i)) (R (a i)) i.val
theorem minimum [Fintype S] (L R : S → Domain) (a : Fin n → S)
    (l : ∀ s, rooted (L s)) (r : ∀ s, rooted (R s))
    (d : ∀ i, disjoint (L (a i)) (R (a i)) i.val)
    (h : Return.solve (adaptive L R a) id) : (n+1)/2 ≤ Fintype.card S := by
  classical
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at h
  let code := fun i : Fin n => (a i,decide (sees (L (a i)) (R (a i)) i.val))
  have k : Function.Injective code := by
    intro i j e;apply h
    obtain ⟨u,v⟩ := Prod.mk.inj e
    have m := d i
    unfold adaptive
    rw [u] at m v ⊢
    apply binary (l _) (r _) (by omega) (by omega) m (d j)
    simpa using v
  have t := Fintype.card_le_of_injective code k
  simp only [Fintype.card_fin,Fintype.card_prod,Fintype.card_bool] at t;omega
def shape (n : ℕ) (s : Fin ((n+1)/2)) := region (2*s.val)
def choose (i : Fin n) : Fin ((n+1)/2) := ⟨i.val/2,by omega⟩
theorem optimal (n : ℕ) :
    (∀ s, rooted (shape n s)) ∧
    (∀ i : Fin n, disjoint (shape n (choose i)) (shape n (choose i)) i.val) ∧
    Return.solve (adaptive (shape n) (shape n) choose) id := by
  refine ⟨fun s => (outward (a:=2*(s.val:ℤ)) (by omega)).1,?_,?_⟩
  · intro i u v a b;unfold shape choose region at a b;dsimp only at a b;omega
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  intro i j e
  have own (k : Fin n) (t : ℤ) :
      adaptive (shape n) (shape n) choose k false false (t,false) (t,false) none ↔
      -(2*((k.val/2:ℕ):ℤ)) ≤ t := by
    simp [adaptive,whole,chart,shape,choose,region,test]
  have same (t : ℤ) := (own i t).symm.trans ((congrFun (congrFun (congrFun
    (congrFun (congrFun e false) false) (t,false)) (t,false)) none).to_iff.trans (own j t))
  have c := same (-(2*((i.val/2:ℕ):ℤ)))
  have g := same (-(2*((j.val/2:ℕ):ℤ)))
  have k : choose i = choose j := Fin.ext (by simp only [choose];omega)
  unfold adaptive at e;rw [k] at e
  rw [Incidence.fibres] at e
  change i=j
  apply Fin.ext
  rcases e with b|⟨b,t⟩
  · omega
  · unfold shape at b t;rw [aperture] at b t;unfold cap choose at b t;dsimp only at b t;omega
