import Witness
import Isolation
namespace Gaps
open Charge
variable {A : Type} [Fintype A] (B : A → A → Bool)

def Small (d : Finset A) : Prop :=
  d.Nonempty ∧ (∃ x y, delta B x y = d) ∧
  ∀ u v, (delta B u v).Nonempty → delta B u v ⊆ d → delta B u v = d

def Edge (d : Finset A) := ∃ x y, delta B x y = d ∧ B x y = true
def Paired (d : Finset A) (x : A) := ∃ y, delta B x y = d

theorem descend (x y : A) (ne : (delta B x y).Nonempty) :
    ∃ d, Small B d ∧ d ⊆ delta B x y := by
  classical
  suffices ∀ s : Finset A, s.Nonempty → (∃ a b, delta B a b = s) →
      ∃ d, Small B d ∧ d ⊆ s from this _ ne ⟨x,y,rfl⟩
  intro s
  induction s using Finset.strongInductionOn with
  | _ s ih =>
    intro n r
    by_cases h : Small B s
    · exact ⟨s,h,Finset.Subset.refl s⟩
    have bad : ¬ ∀ u v, (delta B u v).Nonempty → delta B u v ⊆ s → delta B u v = s :=
      fun k => h ⟨n,r,k⟩
    push Not at bad
    obtain ⟨u,v,n',sub,neq⟩ := bad
    obtain ⟨d,m,a⟩ := ih _ (Finset.ssubset_iff_subset_ne.mpr ⟨sub,neq⟩) n' ⟨u,v,rfl⟩
    exact ⟨d,m,Finset.Subset.trans a sub⟩

theorem criterion : uniform B ↔ ∀ d, Small B d → ∀ x, Paired B d x := by
  constructor
  · intro h d hd x
    obtain ⟨a,b,rfl⟩ := hd.2.1
    obtain ⟨y,k⟩ := transport B h a b x
    refine ⟨y,?_⟩
    ext t
    rw [mem,mem,k t]
    cases B a t <;> cases B b t <;> cases B x t <;> decide
  · intro h P x hx y z agree t
    by_contra ne
    obtain ⟨d,m,s⟩ := descend B y z ⟨t,(mem B).mpr ne⟩
    obtain ⟨w,k⟩ := h d m x
    have eq := hx w (by
      intro i hi
      by_contra no
      have a : i ∈ d := k ▸ (mem B).mpr no
      exact (mem B).mp (s a) (agree i hi))
    obtain ⟨j,hj⟩ := m.1
    rw [← k] at hj
    exact (mem B).mp hj (eq j)

theorem inside (sym : ∀ x y, B x y = B y x) (sep : Witness.separated B)
    (localMap : ∀ a b, B a b = true → Small B (delta B a b) → ∃ f, Witness.exactMap B a b f)
    (d : Finset A) (m : Small B d) (edge : Edge B d) (x : A) (hx : x ∈ d) : Paired B d x := by
  obtain ⟨a,b,rfl,e⟩ := edge
  obtain ⟨f,k⟩ := localMap a b e m
  have diff : Witness.D B a b x := by
    unfold Witness.D
    rw [sym x a,sym x b]
    exact (mem B).mp hx
  obtain ⟨y,n,g⟩ := Witness.necessary B a b f k x diff
  refine ⟨y,m.2.2 x y ?_ ?_⟩
  · by_contra none
    apply n
    apply sep
    intro i
    rw [sym i y,sym i x]
    by_contra no
    exact none ⟨i,(mem B).mpr (Ne.symm no)⟩
  · intro i hi
    rw [mem] at hi ⊢
    intro eq
    apply hi
    rw [sym x i,sym y i]
    exact g i (by rw [sym i a,sym i b,eq])

theorem two_gaps (sym : ∀ x y, B x y = B y x) (alt : ∀ x, B x x = false)
    (sep : Witness.separated B)
    (localMap : ∀ a b, B a b = true → Small B (delta B a b) → ∃ f, Witness.exactMap B a b f) :
    uniform B ↔ (∀ d, Small B d → Edge B d) ∧
      (∀ d, Small B d → ∀ x, x ∉ d → Paired B d x) := by
  rw [criterion]
  constructor
  · intro all
    refine ⟨?_,fun d m x _ => all d m x⟩
    intro d m
    obtain ⟨x,hx⟩ := m.1
    obtain ⟨y,e⟩ := all d m x
    rw [← e,mem,alt,sym y x] at hx
    exact ⟨x,y,e,by cases k : B x y <;> simp [k] at hx ⊢⟩
  · rintro ⟨p,q⟩ d m x
    by_cases e : x ∈ d
    · exact inside B sym sep localMap d m (p d m) x e
    · exact q d m x e
end Gaps
#print axioms Gaps.criterion
#print axioms Gaps.two_gaps
