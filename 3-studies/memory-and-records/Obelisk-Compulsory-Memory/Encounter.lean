import Cone

namespace Encounter
open Otherness.Return
noncomputable section
variable {V : Type} [AddCommGroup V] [Module F V] {B : LinearMap.BilinForm F V}
variable {D : Type} {u : V → D} {L : V → V → D}

theorem spread (alt : B.IsAlt) (nd : B.Nondegenerate) (P : V → V → Prop)
    (stable : ∀ x y q, B x y = 1 → P x y → P (turn B q x) (turn B q y))
    {x y : V} (e : B x y = 1) (h : P x y) (a b : V) (ab : B a b = 1) : P a b := by
  obtain ⟨s,t,eq⟩ := Separation.transitive alt nd
    (edge_nonzero alt e).1 (edge_nonzero alt ab).1
  have k := stable _ _ t ((isometry alt s x y).trans e) (stable _ _ s e h)
  have f := (isometry alt t (turn B s x) (turn B s y)).trans ((isometry alt s x y).trans e)
  rw [eq] at k f
  generalize turn B t (turn B s y) = v at k f
  have last (w : V) (aw : B a w = 1) (wb : B w b = 1) (p : P a w) : P a b := by
    have l := stable _ _ (w+b) aw p
    have z : B a (w+b) = 0 := by rw [map_add,aw,ab,double]
    rwa [miss z,Separation.swapEdge alt wb] at l
  rcases binary (B v b) with zero|one
  · have va := (Otherness.Return.symm alt v a).trans f
    apply last (v+a)
    · rw [map_add,f,alt.self_eq_zero,add_zero]
    · rw [map_add,LinearMap.add_apply,zero,zero_add,ab]
    have l := stable _ _ a f k
    rwa [Otherness.Return.self alt,hit va] at l
  exact last v f one k

def Cov (B : LinearMap.BilinForm F V) (u : V → D) (L : V → V → D) :=
  ∀ x y z q, B x y = 1 → L x y = u z →
    L (turn B q x) (turn B q y) = u (turn B q z)

theorem plane (alt : B.IsAlt) (nd : B.Nondegenerate)
    (inj : Function.Injective u) (cov : Cov B u L) {x y z : V}
    (e : B x y = 1) (eq : L x y = u z) :
    z = 0 ∨ z = x ∨ z = y ∨ z = x+y := by
  have ey := (Otherness.Return.symm alt y x).trans e
  have row (t : V) : B z t = B x t * B z y + B y t * B z x := by
    let q := t + (B x t) • y + (B y t) • x
    have xq : B x q = 0 := by simp only [q,map_add,map_smul,smul_eq_mul,e,
      alt.self_eq_zero,mul_one,mul_zero,double]
    have yq : B y q = 0 := by simp only [q,map_add,map_smul,smul_eq_mul,ey,
      alt.self_eq_zero,mul_one,mul_zero,add_zero,double]
    have h := cov x y z q e eq
    rw [miss xq,miss yq,eq] at h
    have zz := (fixed z q).mp (inj h.symm)
    simp only [q,map_add,map_smul,smul_eq_mul] at zz
    rw [add_assoc] at zz
    exact sum_zero.mp zz
  rcases binary (B z y) with hx|hx <;> rcases binary (B z x) with hy|hy
  · exact .inl (nd.1 z (fun t => by simp [row t,hx,hy]))
  · exact .inr (.inr (.inl (sum_zero.mp (nd.1 (z+y) (fun t => by
      simp only [map_add,LinearMap.add_apply,row t,hx,hy,mul_zero,mul_one,zero_add,double])))))
  · exact .inr (.inl (sum_zero.mp (nd.1 (z+x) (fun t => by
      simp only [map_add,LinearMap.add_apply,row t,hx,hy,mul_zero,mul_one,add_zero,double]))))
  · exact .inr (.inr (.inr ((reading nd x y z).mp (fun t => by
      simp only [row t,hx,hy,mul_one]))))

def Mutual (B : LinearMap.BilinForm F V) (L : V → V → D) :=
  (∃ x y z, B x y = 1 ∧ B x z = 1 ∧ L x y ≠ L x z) ∧
  (∃ x y z, B y x = 1 ∧ B z x = 1 ∧ L y x ≠ L z x)

theorem fusion (alt : B.IsAlt) (nd : B.Nondegenerate)
    (inj : Function.Injective u) (cov : Cov B u L) (dep : Mutual B L)
    {x y z : V} (e : B x y = 1) (eq : L x y = u z) :
    ∀ a b, B a b = 1 → L a b = u (a+b) := by
  obtain ⟨⟨i,j,k,ij,ik,ne⟩,⟨p,r,s,rp,sp,diff⟩⟩ := dep
  rcases plane alt nd inj cov e eq with z0|zx|zy|zsum
  · subst z
    have m := spread alt nd (fun v w => L v w = u 0)
      (fun v w q h l => by simpa [turn] using cov v w 0 q h l) e eq
    exact (ne ((m i j ij).trans (m i k ik).symm)).elim
  · subst z
    have m := spread alt nd (fun v w => L v w = u v)
      (fun v w q h l => cov v w v q h l) e eq
    exact (ne ((m i j ij).trans (m i k ik).symm)).elim
  · subst z
    have m := spread alt nd (fun v w => L v w = u w)
      (fun v w q h l => cov v w w q h l) e eq
    exact (diff ((m r p rp).trans (m s p sp).symm)).elim
  subst z
  apply spread alt nd (fun v w => L v w = u (v+w)) _ e eq
  intro v w q h l
  have g : turn B q (v+w) = turn B q v + turn B q w := by
    simp only [turn,map_add,LinearMap.add_apply,add_smul]
    rw [← add_assoc,add_right_comm v w,add_assoc]
  rw [← g]
  exact cov v w _ q h l

#print axioms spread
#print axioms plane
#print axioms fusion
end
end Encounter

namespace Encounter
open Otherness.Return
noncomputable section
variable {V : Type} [AddCommGroup V] [Module F V] {B : LinearMap.BilinForm F V}
variable {D : Type} {u : V → D} {L : V → V → D}

theorem joint (alt : B.IsAlt) (nd : B.Nondegenerate)
    (inj : Function.Injective u) (cov : Cov B u L) (dep : Mutual B L)
    {x y a b : V} (e : B x y = 1) (f : B a b = 1) :
    (L x y,L y x) ≠ (u a,u b) := by
  intro eq
  obtain ⟨left,right⟩ := Prod.mk.inj eq
  have m := fusion alt nd inj cov dep e left
  have rev := m y x ((Otherness.Return.symm alt y x).trans e)
  rw [add_comm y x] at rev
  exact (edge_nonzero alt f).2.2 (inj (left.symm.trans
    ((m x y e).trans (rev.symm.trans right))))

theorem localRecord (alt : B.IsAlt) (nd : B.Nondegenerate)
    (inj : Function.Injective u) (cov : Cov B u L) (dep : Mutual B L)
    (role : ∃ i j, B i j = 1 ∧ L i j ≠ L j i)
    {x y : V} (e : B x y = 1) (z : V) : L x y ≠ u z := by
  intro eq
  have m := fusion alt nd inj cov dep e eq
  obtain ⟨i,j,ij,ne⟩ := role
  apply ne
  rw [m i j ij,m j i ((Otherness.Return.symm alt j i).trans ij),add_comm]

theorem separated {E G : Type} (f : D → E) (g : D → G)
    (hf : Function.Injective f) (hg : Function.Injective g)
    {a b c d : D} (diff : (a,b) ≠ (c,d)) : (f a,g b) ≠ (f c,g d) := by
  intro eq
  obtain ⟨h,k⟩ := Prod.mk.inj eq
  exact diff (Prod.ext (hf h) (hg k))

def pulse (s : (V × V) × (V × V)) : (V × V) × (V × V) :=
  ((s.1.1,s.1.2+s.2.1),(s.2.1,s.2.2+s.1.1))

theorem echo (s : (V × V) × (V × V)) : pulse (pulse s) = s := by
  simp [pulse,add_assoc,double]

theorem firstHit {x y : V} (e : B x y = 1) :
    B (pulse ((x,0),(y,0))).1.1 (pulse ((x,0),(y,0))).1.2 = 1 ∧ B x 0 = 0 := by
  simp [pulse,e]

#print axioms joint
#print axioms localRecord
#print axioms separated
#print axioms echo
#print axioms firstHit
end
end Encounter
