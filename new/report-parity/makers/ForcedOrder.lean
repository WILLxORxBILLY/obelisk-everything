import ForcedSquares

/-!
A group realization of the six active states generates at most eight
elements. The common flip being nontrivial is exactly faithfulness on
the states. In that case the generated subgroup has order eight.
-/
set_option autoImplicit false
namespace ForcedSquares
open Triad
variable {G : Type*} [Group G] {t : Table} {f : V → G}

theorem same_axis (x y : V) (h : ¬ Active x y) : y = x ∨ y = flip x := by
  obtain ⟨a,i⟩ := x
  obtain ⟨b,j⟩ := y
  have e : i = j := not_ne_iff.mp h
  subst j
  cases a <;> cases b <;> first | exact .inl rfl | exact .inr rfl

variable (h : Preserves t f)
include h

theorem noncommuting (nt : sign f ≠ 1) (x y : V) (a : Active x y) :
    ¬ Commute (f x) (f y) := by
  intro eq
  apply nt
  apply mul_right_cancel (b := f x * f y)
  rw [← exchange h x y a,one_mul,eq.eq]

theorem faithful_iff : Function.Injective f ↔ sign f ≠ 1 := by
  refine ⟨nontrivial h,?_⟩
  intro nt x y e
  by_cases a : Active x y
  · exact (noncommuting h nt x y a (e ▸ Commute.refl (f y))).elim
  rcases same_axis x y a with eq | eq
  · exact eq.symm
  · rw [eq,flip_left h] at e
    exact (nt (mul_right_cancel (e.symm.trans (one_mul (f x)).symm))).elim

theorem image_product (x y : V) :
    f x * f y = 1 ∨ f x * f y = sign f ∨ ∃ z, f x * f y = f z := by
  by_cases a : Active x y
  · exact .inr (.inr ⟨mul t x y,(h x y a).symm⟩)
  rcases same_axis x y a with rfl | rfl
  · rw [← pow_two,square h]
    split <;> simp
  · rw [flip_right h,← mul_assoc,← pow_two,square h]
    cases axisBit t x.2 <;> simp [← pow_two,sign_sq h]

theorem image_inverse (x : V) : ∃ y, (f x)⁻¹ = f y := by
  have sq := square h x
  cases b : axisBit t x.2
  · refine ⟨x,?_⟩
    apply mul_left_cancel (a := f x)
    rw [mul_inv_cancel,← pow_two,sq,b]
    rfl
  · refine ⟨flip x,?_⟩
    apply mul_left_cancel (a := f x)
    rw [mul_inv_cancel,flip_right h,← mul_assoc,← pow_two,sq,b]
    simp [← pow_two,sign_sq h]

theorem inside {g : G} (hg : g ∈ Subgroup.closure (Set.range f)) :
    g = 1 ∨ g = sign f ∨ ∃ x, g = f x := by
  induction hg using Subgroup.closure_induction with
  | mem g hg =>
    obtain ⟨x,rfl⟩ := hg
    exact .inr (.inr ⟨x,rfl⟩)
  | one => exact .inl rfl
  | mul x y _ _ hx hy =>
    rcases hx with rfl | rfl | ⟨x,rfl⟩
    · rwa [one_mul]
    · rcases hy with rfl | rfl | ⟨y,rfl⟩
      · simp
      · exact .inl (by rw [← pow_two,sign_sq h])
      · exact .inr (.inr ⟨flip y,(flip_left h y).symm⟩)
    · rcases hy with rfl | rfl | ⟨y,rfl⟩
      · exact .inr (.inr ⟨x,mul_one _⟩)
      · exact .inr (.inr ⟨flip x,(flip_right h x).symm⟩)
      · exact image_product h x y
  | inv x _ hx =>
    rcases hx with rfl | rfl | ⟨x,rfl⟩
    · exact .inl inv_one
    · right; left
      apply mul_left_cancel (a := sign f)
      rw [mul_inv_cancel,← pow_two,sign_sq h]
    · exact .inr (.inr (image_inverse h x))

theorem generated :
    (Subgroup.closure (Set.range f) : Set G) = insert 1 (insert (sign f) (Set.range f)) := by
  ext g
  constructor
  · intro hg
    rcases inside h hg with rfl | rfl | ⟨x,rfl⟩
    · exact .inl rfl
    · exact .inr (.inl rfl)
    · exact .inr (.inr ⟨x,rfl⟩)
  · intro hg
    have mem (x : V) : f x ∈ Subgroup.closure (Set.range f) :=
      Subgroup.subset_closure ⟨x,rfl⟩
    rcases hg with rfl | rfl | ⟨x,rfl⟩
    · exact Subgroup.one_mem _
    · exact Subgroup.mul_mem _ (Subgroup.inv_mem _ (mem x0)) (mem (flip x0))
    · exact mem x

theorem sign_central (g : G) (hg : g ∈ Subgroup.closure (Set.range f)) :
    Commute (sign f) g := by
  rcases inside h hg with rfl | rfl | ⟨x,rfl⟩
  · exact Commute.one_right _
  · exact Commute.refl _
  · exact commutes h x

local instance : Fintype M := Fintype.ofList [.X,.Y,.Z] (by intro i; cases i <;> simp)

theorem order_eight (inj : Function.Injective f) :
    Nat.card (Subgroup.closure (Set.range f)) = 8 := by
  have nt := nontrivial h inj
  have ext1 : (1 : G) ∉ Set.range f := by
    rintro ⟨x,hx⟩
    apply noncommuting h nt _ _ (active_witness x)
    rw [hx]
    exact Commute.one_right _
  have exts : sign f ∉ Set.range f := by
    rintro ⟨x,hx⟩
    apply noncommuting h nt _ _ (active_witness x)
    rw [hx]
    exact (commutes h _).symm
  have fresh : (1 : G) ∉ insert (sign f) (Set.range f) :=
    fun e => e.elim nt.symm ext1
  have size : Nat.card V = 6 := by
    rw [Nat.card_eq_fintype_card,Fintype.card_prod,Fintype.card_bool]
    decide +kernel
  change (Subgroup.closure (Set.range f) : Set G).ncard = 8
  rw [generated h,Set.ncard_insert_of_notMem fresh,Set.ncard_insert_of_notMem exts,
    Set.ncard_range_of_injective inj,size]

#print axioms faithful_iff
#print axioms generated
#print axioms sign_central
#print axioms order_eight
end ForcedSquares
