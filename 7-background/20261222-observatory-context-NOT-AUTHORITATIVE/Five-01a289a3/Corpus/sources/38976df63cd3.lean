import Align
open Finset QB QB.Space
open scoped Classical
noncomputable section
namespace Orbit
variable {V W : Type} [Fintype V] [Fintype W] {q : ℤ}
def Same (A : Space V) (h : V → ℤ) (B : Space W) (k : W → ℤ) :=
  ∃ F : V ≃ W, (∀ x y, F (A.add x y) = B.add (F x) (F y)) ∧
    (∀ x y, A.b x y = B.b (F x) (F y)) ∧ ∀ x, h x = k (F x)

namespace Chart
variable (C : Chart V q)
theorem selected (x : V) : C.h x = 1 ↔
    C.O x ∨ x = C.e ∨ C.U x ∨ (C.g x = 1 ∧ ¬ C.E x) := by
  constructor
  · intro v
    rcases C.c.base.2.1 x with l|l
    · by_cases t : C.E x
      · have e := (C.A.unit C.e x).resolve_right (fun d => by
          have := C.saturation t d
          omega)
        exact .inr (.inr (.inl ⟨⟨t,e⟩,v⟩))
      exact .inr (.inr (.inr ⟨l,t⟩))
    by_cases t : x = C.e
    · exact .inr (.inl t)
    have w : x ≠ C.A.z := by intro a; rw [a,C.c.base.1] at l; contradiction
    exact .inl ⟨by simp [ins,w,v,l],t⟩
  · rintro (i|rfl|i|⟨g,n⟩)
    · exact (C.bitsO i).1
    · have v := C.c.inserted
      simp [ins] at v
      exact v.2.1
    · exact i.2
    exact (C.hu x).resolve_right (fun h => n (C.deleted (by simp [del,h,g])))
end Chart


theorem Chart.countO (C : Chart V q) : 2*((univ.filter C.O).card : ℤ) = q := by
  have v (x : V) : C.A.ins C.h C.g x = (if C.O x then (1:ℤ) else 0) +
      (if C.e = x then 1 else 0) := by
    by_cases h : C.e = x
    · subst x; simp [Chart.O,C.c.inserted]
    have a : C.A.ins C.h C.g x = 0 ∨ C.A.ins C.h C.g x = 1 := by
      unfold ins; split <;> simp
    rcases a with i|i <;> simp [Chart.O,i,h,Ne.symm h]
  have k := C.c.added
  simp only [v,sum_add_distrib,sum_ite_eq,mem_univ,ite_true,sum_boole] at k
  change 2*((↑(univ.filter C.O).card : ℤ) + 1) = q+2 at k
  omega

theorem ontoPredicate (F : V ≃ W) (P : V → Prop) (Q : W → Prop)
    (incl : ∀ x, P x → Q (F x)) (eq : (univ.filter P).card = (univ.filter Q).card) :
    ∀ x, P x ↔ Q (F x) := by
  have subset : (univ.filter P).image F ⊆ univ.filter Q := by
    intro y h
    obtain ⟨x,hx,rfl⟩ := mem_image.mp h
    exact mem_filter.mpr ⟨mem_univ _,incl _ (mem_filter.mp hx).2⟩
  have a := eq_of_subset_of_card_le subset (by rw [card_image_of_injective _ F.injective,eq])
  intro x
  have k := Finset.ext_iff.mp a (F x)
  simpa using k
theorem sketchRigid {C : Chart V q} {D : Chart W q} (L : Sketch C D) : Same C.A C.h D.A D.h := by
  obtain ⟨F,a,g,e,o,u⟩ := L.realize
  have b (x y : V) : C.A.b x y = D.A.b (F x) (F y) :=
    QB.Space.Witt.pair C.A D.A C.c.base.2.2.1 D.c.base.2.2.1 C.c.base.2.1
      (f := id) (j := F) (fun i j => ⟨_,rfl,a i j⟩) g x y
  refine ⟨F,a,b,?_⟩
  have ord := ontoPredicate F C.O D.O o (by have := C.countO; have := D.countO; omega)
  have sur := ontoPredicate F C.U D.U (fun x h => by rw [u x h]; exact L.send h) (by
    have r := C.survivors
    have t := D.survivors
    rw [sum_boole] at r t
    change 4*((univ.filter C.U).card : ℤ) = q at r
    change 4*((univ.filter D.U).card : ℤ) = q at t
    omega)
  intro x
  have k : C.E x ↔ D.E (F x) := by
    rw [Chart.E,Chart.E,g]
    apply and_congr_right
    intro _
    constructor
    · intro h w hw
      obtain ⟨p,rfl⟩ := F.surjective w
      rw [← b]
      exact h _ ((ord _).mpr hw)
    exact fun h p hp => (b _ _).trans (h _ ((ord _).mp hp))
  have v : C.h x = 1 ↔ D.h (F x) = 1 := by
    rw [C.selected,D.selected,ord,sur,k,g,←e,F.injective.eq_iff]
  rcases C.hu x with i|i <;> rcases D.hu (F x) with j|j <;> omega


theorem rigid {C : Chart V q} {D : Chart W q} (L : Link C D) : Same C.A C.h D.A D.h :=
  sketchRigid L.compress
