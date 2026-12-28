import Axes

/-!
Actual ordered IID sum counts on two intersecting coordinate axes.
For elementary abelian 2-groups addition is XOR. The counting argument
works on arbitrary finite abelian groups with the *sum* convention.
-/
set_option autoImplicit false
namespace Axes
open Finset
variable {U V : Type} [AddCommGroup U] [AddCommGroup V] [Fintype U] [Fintype V]
variable (p : U × V → ℝ) {c x y : ℝ}

def OnAxes : Prop := ∀ a b, a ≠ 0 → b ≠ 0 → p (a,b) = 0

def Shape (c x y : ℝ) : Prop :=
  OnAxes p ∧ p (0,0) = c ∧ (∀ a, a ≠ 0 → p (a,0) = x) ∧ (∀ b, b ≠ 0 → p (0,b) = y)

noncomputable def conv (z : U × V) : ℝ := ∑ w, p w * p (z - w)

def Good : Prop :=
  OnAxes p ∧ (∀ z, 0 ≤ p z) ∧ (∑ z, p z) = 1 ∧
    ∃ t : ℝ, 0 < t ∧ ∀ z : U × V, z ≠ 0 → conv p z = t

/-- The convolution includes every ordered pair with the indicated sum. -/
theorem ordered [DecidableEq U] [DecidableEq V] (z : U × V) :
    conv p z = ∑ w : (U × V) × (U × V), if w.1 + w.2 = z then p w.1 * p w.2 else 0 := by
  rw [conv]
  conv_rhs => rw [Fintype.sum_prod_type]
  apply sum_congr rfl
  intro a _
  have eq (b : U × V) : a + b = z ↔ b = z - a := by
    rw [add_comm,eq_sub_iff_add_eq]
  simp [eq]

/-- Exactly the two orientations of a cross pair contribute. -/
theorem cross (h : OnAxes p) (u : U) (v : V) (hu : u ≠ 0) (hv : v ≠ 0) :
    conv p (u,v) = 2 * p (u,0) * p (0,v) := by
  classical
  have term (z : U × V) : p z * p ((u,v) - z) =
      (if z = (u,0) then p (u,0) * p (0,v) else 0) +
      (if z = (0,v) then p (0,v) * p (u,0) else 0) := by
    obtain ⟨a,b⟩ := z
    change p (a,b) * p (u-a,v-b) = _
    by_cases ha : a = 0
    · subst a
      by_cases hb : b = v
      · subst b
        simp [hv]
      · simp [Ne.symm hu, hb, h u (v-b) hu (sub_ne_zero.mpr (Ne.symm hb))]
    by_cases hb : b = 0
    · subst b
      by_cases hu' : a = u
      · subst a
        simp [hu]
      · simp [ha,hu',h (u-a) v (sub_ne_zero.mpr (Ne.symm hu')) hv]
    simp [ha,hb,h a b ha hb]
  simp_rw [conv,term]
  rw [sum_add_distrib]
  simp
  ring

theorem axis_left (h : Shape p c x y) (u : U) (hu : u ≠ 0) :
    conv p (u,0) = 2*c*x + ((Fintype.card U : ℝ)-2)*x^2 := by
  classical
  obtain ⟨supp,centre,left,_⟩ := h
  have term (a : U) : (∑ b : V, p (a,b) * p ((u,0) - (a,b))) =
      x*x + (if a = 0 then c*x-x*x else 0) + (if a = u then x*c-x*x else 0) := by
    rw [sum_eq_single (0 : V)]
    · change p (a,0) * p (u-a,0-0) = _
      by_cases ha : a = 0
      · subst a
        simp [Ne.symm hu, centre, left u hu]
      by_cases hau : a = u
      · subst a
        simp [hu, centre, left u hu]
      simp [ha,hau,left a ha,left _ (sub_ne_zero.mpr (Ne.symm hau))]
    · intro b _ hb
      change p (a,b) * p (u-a,0-b) = 0
      by_cases ha : a = 0
      · subst a
        simp [supp u (-b) hu (neg_ne_zero.mpr hb)]
      · rw [supp a b ha hb,zero_mul]
    · simp
  rw [conv,Fintype.sum_prod_type]
  simp_rw [term]
  simp [sum_add_distrib]
  ring

theorem axis_right (h : Shape p c x y) (v : V) (hv : v ≠ 0) :
    conv p (0,v) = 2*c*y + ((Fintype.card V : ℝ)-2)*y^2 := by
  let q : V × U → ℝ := fun w => p w.swap
  have hs : Shape q c y x :=
    ⟨fun a b ha hb => h.1 b a hb ha, h.2.1, h.2.2.2, h.2.2.1⟩
  rw [← axis_left q hs v hv]
  exact (Equiv.sum_comp (Equiv.prodComm V U) (fun z => p z * p ((0,v) - z))).symm

theorem shape_sum (h : Shape p c x y) :
    (∑ z, p z) = c + ((Fintype.card U : ℝ)-1)*x + ((Fintype.card V : ℝ)-1)*y := by
  classical
  obtain ⟨supp,centre,left,right⟩ := h
  have term (z : U × V) : p z =
      (if z.2 = 0 then x else 0) + (if z.1 = 0 then y else 0) +
        (if z = (0,0) then c-x-y else 0) := by
    obtain ⟨a,b⟩ := z
    by_cases ha : a = 0
    · subst a
      by_cases hb : b = 0
      · subst b
        simp [centre]
      simp [hb,right b hb]
    by_cases hb : b = 0
    · subst b
      simp [ha,left a ha]
    simp [ha,hb,supp a b ha hb]
  have sx : (∑ z : U × V, if z.2 = 0 then x else 0) = Fintype.card U * x := by
    rw [Fintype.sum_prod_type]
    simp
  have sy : (∑ z : U × V, if z.1 = 0 then y else 0) = Fintype.card V * y := by
    rw [Fintype.sum_prod_type,sum_comm]
    simp
  simp_rw [term]
  rw [sum_add_distrib,sum_add_distrib,sx,sy]
  simp
  ring


/-- Both axes contain a nonzero point. Flatness forces the constant
weights on each axis and exactly the scalar equations in Axes.lean. -/
theorem good_iff [Nontrivial U] [Nontrivial V] :
    Good p ↔ ∃ c x y, Shape p c x y ∧
      Feasible (Fintype.card U) (Fintype.card V) c x y := by
  constructor
  · rintro ⟨supp,nn,unit,t,pt,flat⟩
    obtain ⟨u,hu⟩ := exists_ne (0 : U)
    obtain ⟨v,hv⟩ := exists_ne (0 : V)
    have prod (a : U) (b : V) (ha : a ≠ 0) (hb : b ≠ 0) :
        2 * p (a,0) * p (0,b) = t :=
      (cross p supp a b ha hb).symm.trans (flat _ (fun h => ha (congrArg Prod.fst h)))
    have base := prod u v hu hv
    have nx : p (u,0) ≠ 0 := by intro z; rw [z] at base; linarith
    have ny : p (0,v) ≠ 0 := by intro z; rw [z] at base; linarith
    have shape : Shape p (p (0,0)) (p (u,0)) (p (0,v)) := by
      refine ⟨supp,rfl,?_,?_⟩
      · intro a ha
        apply mul_right_cancel₀ ny
        linarith [prod a v ha hv]
      · intro b hb
        apply mul_left_cancel₀ nx
        linarith [prod u b hu hb]
    refine ⟨_,_,_,shape,nn _,nn _,nn _,base.symm ▸ pt,
      (shape_sum p shape).symm.trans unit,?_,?_⟩
    · rw [← axis_left p shape u hu, base]
      exact flat _ (fun h => hu (congrArg Prod.fst h))
    · rw [← axis_right p shape v hv, base]
      exact flat _ (fun h => hv (congrArg Prod.snd h))
  · rintro ⟨c,x,y,shape,hc,hx,hy,pos,unit,hL,hR⟩
    have ⟨supp,centre,left,right⟩ := shape
    refine ⟨supp,?_,(shape_sum p shape).trans unit,2*x*y,pos,?_⟩
    · rintro ⟨a,b⟩
      by_cases ha : a = 0
      · subst a
        by_cases hb : b = 0
        · subst b; rwa [centre]
        · rwa [right b hb]
      by_cases hb : b = 0
      · subst b; rwa [left a ha]
      · rw [supp a b ha hb]
    · rintro ⟨a,b⟩ ne
      by_cases ha : a = 0
      · subst a
        have hb : b ≠ 0 := by intro e; subst b; exact ne rfl
        exact (axis_right p shape b hb).trans hR
      by_cases hb : b = 0
      · subst b
        exact (axis_left p shape a ha).trans hL
      rw [cross p supp a b ha hb,left a ha,right b hb]

/-- An actual law exists exactly when the scalar solution does. -/
theorem law_existence [Nontrivial U] [Nontrivial V] :
    (∃ p : U × V → ℝ, Good p) ↔
      ∃ c x y, Feasible (Fintype.card U) (Fintype.card V) c x y := by
  classical
  constructor
  · rintro ⟨p,hp⟩
    obtain ⟨c,x,y,_,feas⟩ := (good_iff p).mp hp
    exact ⟨c,x,y,feas⟩
  · rintro ⟨c,x,y,h⟩
    let q : U × V → ℝ := fun z =>
      if z.1 = 0 then (if z.2 = 0 then c else y) else (if z.2 = 0 then x else 0)
    refine ⟨q,(good_iff q).mpr ⟨c,x,y,?_,h⟩⟩
    refine ⟨?_,?_,?_,?_⟩
    · intro a b ha hb
      simp [q,ha,hb]
    · simp [q]
    · intro a ha
      simp [q,ha]
    · intro b hb
      simp [q,hb]

theorem binary_laws [Nontrivial U] [Nontrivial V] {a b : ℕ} (ha : 0 < a) (hb : 0 < b)
    (hu : Fintype.card U = 2^a) (hv : Fintype.card V = 2^b) :
    (∃ p : U × V → ℝ, Good p) ↔ a = 1 ∨ b = 1 ∨ (a = 2 ∧ b = 2) := by
  rw [law_existence,hu,hv]
  push_cast
  exact binary_existence ha hb

#print axioms ordered
#print axioms cross
#print axioms axis_left
#print axioms axis_right
#print axioms shape_sum
#print axioms good_iff
#print axioms law_existence
#print axioms binary_laws
end Axes
