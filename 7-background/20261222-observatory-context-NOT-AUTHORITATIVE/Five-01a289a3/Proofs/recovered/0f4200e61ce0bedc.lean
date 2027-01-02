import EighthCorrection

/-! Orthogonal residual plane at the first corrected threshold.
The base has positive sign sum. Passing to S-perp preserves that sum,
and removing an anisotropic and a split plane changes it to -q/4. -/

namespace QB.Space
open Finset
open scoped Classical
variable {V : Type} (A : Space V) (g : V → ℤ)

def planeX (a b e j : V) (S : Finset V) (x : V) : Prop :=
  A.b a x = 1 ∧ A.b b x = 1 ∧ A.b e x = 1 ∧ A.b j x = 1 ∧ ∀ s ∈ S, A.b s x = 1

theorem restrictedTwist {P : Finset V} (cl : A.Closed P) (pol : ∀ x, A.Good g x)
    (x : V) (hx : x ∈ P) :
    g x * (∑ t ∈ P, g t * A.b t x) = ∑ t ∈ P, g t := by
  rw [mul_sum,← A.slide cl hx g]
  apply sum_congr rfl
  intro t _
  rw [pol x t,A.sym t x,mul_assoc]

theorem pairRestriction {P : Finset V} (cl : A.Closed P) (pol : ∀ x, A.Good g x)
    (x y : V) (i : x ∈ P) (j : y ∈ P) (gx : g x = -1) (xy : A.b x y = -1) :
    (g y = 1 ∨ g y = -1) → 2 * (∑ t ∈ A.perp P x y, g t) = g y * (∑ t ∈ P, g t) := by
  have k := A.quarter P x y g
  have u := A.restrictedTwist g cl pol x i
  have v := A.restrictedTwist g cl pol y j
  have w := A.restrictedTwist g cl pol _ (cl.2 x i y j)
  rw [gx] at u
  rw [pol x y,gx,xy] at w
  rintro (hy|hy) <;> rw [hy] at v w ⊢ <;> omega

variable [Fintype V]

noncomputable def signalPerp (S : Finset V) := univ.filter (fun x => ∀ s ∈ S, A.b s x = 1)

theorem signalClosed (S : Finset V) : A.Closed (A.signalPerp S) := by
  simp only [Closed,signalPerp,mem_filter,mem_univ,true_and]
  refine ⟨fun s _ => A.bz s, ?_⟩
  intro x hx y hy s hs
  rw [A.mul,hx s hs,hy s hs,one_mul]

theorem signalProject (S : Finset V) (cl : A.Closed S) (f : V → ℤ) :
    (S.card : ℤ) * (∑ x ∈ A.signalPerp S, f x) =
      ∑ s ∈ S, ∑ x, f x * A.b s x := by
  rw [signalPerp,sum_filter,mul_sum,sum_comm]
  apply sum_congr rfl
  intro x _
  rw [← mul_sum]
  split
  · rename_i h
    have k : ∑ s ∈ S, A.b s x = ∑ _s ∈ S, (1:ℤ) := sum_congr rfl h
    rw [k,sum_const,nsmul_eq_mul,mul_one,mul_comm]
  · rename_i h
    push Not at h
    obtain ⟨s,hs,k⟩ := h
    rw [A.avg cl x s hs ((A.unit s x).resolve_left k),mul_zero,mul_zero]

theorem signalCount (q : ℤ) (hq : 16 ≤ q) (size : (Fintype.card V : ℤ) = q^2)
    (bg : A.Base g q) (S : Finset V) (card : 8*(S.card : ℤ) = q)
    (cl : A.Closed S) (gs : ∀ s ∈ S, g s = 1) :
    ((A.signalPerp S).card : ℤ) = 8*q ∧ (∑ t ∈ A.signalPerp S, g t) = q := by
  have pos : 0 < (S.card : ℤ) := by omega
  constructor
  · have k := A.signalProject S cl (fun _ => 1)
    have diag (s : V) : ∑ x, A.b s x = if s = A.z then (Fintype.card V : ℤ) else 0 := by
      split
      · subst s
        simp [show ∀ x, A.b A.z x = 1 from fun x => (A.sym _ _).trans (A.bz x)]
      · exact A.orth s (by assumption)
    simp only [one_mul,sum_const,nsmul_eq_mul,mul_one,diag,sum_ite_eq',cl.1,ite_true] at k
    apply mul_left_cancel₀ pos.ne'
    rw [k,size]
    linear_combination -q*card
  · have k := A.signalProject S cl g
    have full : A.Closed univ := ⟨mem_univ _,fun _ _ _ _ => mem_univ _⟩
    have row (s : V) (hs : s ∈ S) : ∑ x, g x * A.b s x = q := by
      have w := A.restrictedTwist g full bg.2.2.1 s (mem_univ _)
      rw [gs s hs,one_mul,bg.2.2.2] at w
      simpa only [A.sym s] using w
    rw [sum_congr (s₁ := S) rfl row,sum_const,nsmul_eq_mul] at k
    exact mul_left_cancel₀ pos.ne' k

omit [Fintype V] in
theorem signalResidual (q : ℤ) (hq : 16 ≤ q) (S X : Finset V)
    (card : 8*(S.card : ℤ) = q) (size : 2*(X.card : ℤ) = q)
    (sum : 4*(∑ t ∈ X, g t) = -q) (cl : A.Closed X)
    (gs : ∀ x ∈ S, g x = 1) (sub : S ⊆ X)
    (orthog : ∀ s ∈ S, ∀ x ∈ X, A.b s x = 1)
    (hu : ∀ x, g x = 1 ∨ g x = -1) (pol : ∀ x, A.Good g x) :
    ∃ u v, u ∈ X ∧ v ∈ X ∧ g u = -1 ∧ g v = -1 ∧ A.b u v = -1 ∧
      ∀ x ∈ X, x ∈ S ∨ A.add u x ∈ S ∨ A.add v x ∈ S ∨ A.add (A.add u v) x ∈ S := by
  have eq : X.filter (fun x => g x = 1) = S := by
    apply Eq.symm
    apply eq_of_subset_of_card_le (fun x hx => mem_filter.mpr ⟨sub hx,gs _ hx⟩)
    have step (x : V) : 2 * (if g x = 1 then (1 : ℤ) else 0) = g x + 1 := by
      rcases hu x with i|i <;> rw [i] <;> decide
    have k := sum_congr (s₁ := X) rfl (fun x _ => step x)
    rw [← mul_sum,sum_boole,sum_add_distrib,sum_const,nsmul_eq_mul,mul_one] at k
    omega
  have ex : ∃ u ∈ X, g u = -1 := by
    by_contra! neg
    have k : (∑ t ∈ X, g t) = ∑ _t ∈ X, (1:ℤ) :=
      sum_congr rfl (fun x hx => (hu x).resolve_right (neg x hx))
    simp at k
    omega
  obtain ⟨u,hux,gu⟩ := ex
  have ev : ∃ v ∈ X, A.b v u = -1 := by
    by_contra! no
    have k := A.restrictedTwist g cl pol u hux
    have h (v : V) (hv : v ∈ X) : g v * A.b v u = g v := by
      rw [(A.unit _ _).resolve_right (no v hv),mul_one]
    rw [sum_congr (s₁ := X) rfl h,gu] at k
    linarith only [k, sum, hq]
  obtain ⟨v,hvx,vu⟩ := ev
  have uv := (A.sym u v).trans vu
  have gv : g v = -1 := by
    apply (hu v).resolve_left
    intro gv
    have hv : v ∈ S := eq ▸ (mem_filter.mpr ⟨hvx,gv⟩ : v ∈ X.filter (fun x => g x = 1))
    have := orthog v hv u hux
    omega
  have resid : S = A.perp X u v := by
    have d := A.dimDrop (fun _ => 1) cl (x:=u) (y:=v) ⟨hux,hvx,rfl,rfl,uv⟩
    apply eq_of_subset_of_card_le _ (by omega)
    intro s hs
    exact mem_filter.mpr ⟨sub hs,orthog _ hs _ hux,orthog _ hs _ hvx⟩
  refine ⟨u,v,hux,hvx,gu,gv,uv,?_⟩
  intro x hx
  have go (t : V) (ht : t ∈ X) (tu : A.b u t = 1) (tv : A.b v t = 1) : t ∈ S := by
    rw [resid]
    exact mem_filter.mpr ⟨ht,(A.sym _ _).trans tu,(A.sym _ _).trans tv⟩
  rcases A.unit u x with ux|ux <;> rcases A.unit v x with vx|vx
  · exact Or.inl (go x hx ux vx)
  · exact Or.inr (Or.inl (go _ (cl.2 u hux x hx)
      (by rw [A.radd,ux]) (by rw [A.mul,vu,vx]; decide)))
  · exact Or.inr (Or.inr (Or.inl (go _ (cl.2 v hvx x hx)
      (by rw [A.mul,uv,ux]; decide) (by rw [A.radd,vx]))))
  · exact Or.inr (Or.inr (Or.inr (go _ (cl.2 _ (cl.2 u hux v hvx) x hx)
      (by rw [A.mul,A.radd,uv,ux]; decide)
      (by rw [A.mul,A.mul,A.alt,vu,vx]; decide))))

theorem plane (q : ℤ) (hq : 16 ≤ q) (size : (Fintype.card V : ℤ) = q^2)
    (bg : A.Base g q) (a b e j : V) (ga : g a = -1) (gb : g b = -1)
    (ge : g e = -1) (gj : g j = 1) (ab : A.b a b = -1) (ej : A.b e j = -1)
    (ae : A.b a e = 1) (aj : A.b a j = 1) (be : A.b b e = 1) (bj : A.b b j = 1)
    (S : Finset V) (card : 8*(S.card : ℤ) = q) (sz : A.z ∈ S)
    (sc : ∀ x ∈ S, ∀ y ∈ S, A.add x y ∈ S) (gs : ∀ x ∈ S, g x = 1)
    (ort : ∀ x ∈ S, A.planeX a b e j S x) :
    ∃ u v, A.planeX a b e j S u ∧ A.planeX a b e j S v ∧
      g u = -1 ∧ g v = -1 ∧ A.b u v = -1 ∧ ∀ x, A.planeX a b e j S x →
        x ∈ S ∨ A.add u x ∈ S ∨ A.add v x ∈ S ∨ A.add (A.add u v) x ∈ S := by
  let P := A.signalPerp S
  let R := A.perp P a b
  let X := A.perp R e j
  have h (x : V) : x ∈ X ↔ A.planeX a b e j S x := by
    simp only [X,R,P,perp,signalPerp,mem_filter,mem_univ,true_and,planeX,
      A.sym x a,A.sym x b,A.sym x e,A.sym x j]
    tauto
  have cl : A.Closed P := A.signalClosed S
  have rc : A.Closed R := A.closedPerp cl a b
  have xc : A.Closed X := A.closedPerp rc e j
  have pa : a ∈ P := mem_filter.mpr ⟨mem_univ _,fun s hs => (A.sym _ _).trans (ort s hs).1⟩
  have pb : b ∈ P := mem_filter.mpr ⟨mem_univ _,fun s hs => (A.sym _ _).trans (ort s hs).2.1⟩
  have re : e ∈ R := mem_filter.mpr ⟨mem_filter.mpr
    ⟨mem_univ _,fun s hs => (A.sym _ _).trans (ort s hs).2.2.1⟩,
    (A.sym _ _).trans ae,(A.sym _ _).trans be⟩
  have rj : j ∈ R := mem_filter.mpr ⟨mem_filter.mpr
    ⟨mem_univ _,fun s hs => (A.sym _ _).trans (ort s hs).2.2.2.1⟩,
    (A.sym _ _).trans aj,(A.sym _ _).trans bj⟩
  have p : (P.card : ℤ) = 8*q ∧ (∑ t ∈ P, g t) = q :=
    A.signalCount g q hq size bg S card ⟨sz,sc⟩ gs
  have rs : 4*(R.card : ℤ) = P.card :=
    A.dimDrop (fun _ => 1) cl (x:=a) (y:=b) ⟨pa,pb,rfl,rfl,ab⟩
  have xs : 4*(X.card : ℤ) = R.card :=
    A.dimDrop (fun _ => 1) rc (x:=e) (y:=j) ⟨re,rj,rfl,rfl,ej⟩
  have rg : 2*(∑ x ∈ R, g x) = g b * ∑ x ∈ P, g x :=
    A.pairRestriction g cl bg.2.2.1 a b pa pb ga ab (Or.inr gb)
  have xg : 2*(∑ x ∈ X, g x) = g j * ∑ x ∈ R, g x :=
    A.pairRestriction g rc bg.2.2.1 e j re rj ge ej (Or.inl gj)
  rw [gb] at rg
  rw [gj] at xg
  have sub : S ⊆ X := fun s hs => (h _).mpr (ort s hs)
  have occ : ∀ s ∈ S, ∀ x ∈ X, A.b s x = 1 :=
    fun s hs x hx => ((h _).mp hx).2.2.2.2 s hs
  have result := A.signalResidual g q hq S X card (by omega) (by omega) xc gs sub occ bg.2.1 bg.2.2.1
  simpa only [h] using result

end QB.Space
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms QB.Space.restrictedTwist
#print axioms QB.Space.pairRestriction
#print axioms QB.Space.signalClosed
#print axioms QB.Space.signalProject
#print axioms QB.Space.signalCount
#print axioms QB.Space.signalResidual
#print axioms QB.Space.plane
