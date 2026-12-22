import Mathlib

namespace NeutralRecords
variable {I : Type}
def flip (s : I → Bool) : I → Bool := fun i => !(s i)
def relation (r : I) (s : I → Bool) : I → Bool := fun i => xor (s r) (s i)

theorem relativeIff (r : I) (s t : I → Bool) :
    relation r s = relation r t ↔ t = s ∨ t = flip s := by
  constructor
  · intro h
    by_cases a : t r = s r
    · left
      funext i
      have e := congrFun h i
      simp only [relation,a] at e
      revert e
      cases s r <;> cases s i <;> cases t i <;> decide
    · right
      funext i
      have e := congrFun h i
      simp only [relation] at e
      simp only [flip]
      revert e a
      cases t r <;> cases s r <;> cases t i <;> cases s i <;> decide
  · rintro (rfl|rfl)
    · rfl
    · funext i
      simp only [relation,flip]
      cases s r <;> cases s i <;> decide

theorem factorIff {Y : Type} (r : I) (f : (I → Bool) → Y) :
    (∀ s, f (flip s) = f s) ↔ ∃ g : (I → Bool) → Y, ∀ s, f s = g (relation r s) := by
  constructor
  · intro h
    refine ⟨f, fun s => ?_⟩
    by_cases a : s r = true
    · have e : relation r s = flip s := by funext i; simp [relation,flip,a]
      rw [e,h]
    · have e : relation r s = s := by funext i; simp [relation,Bool.eq_false_iff.mpr a]
      rw [e]
  · rintro ⟨g,h⟩ s
    rw [h (flip s),h s, (relativeIff r s (flip s)).mpr (.inr rfl)]

/-- Self-adjoint response in the route basis with one complex off diagonal.
A local sum cannot connect routes differing at two orthogonal legs. -/
structure Probe where
  a : ℝ
  b : ℝ
  z : ℂ

def rev (f : Probe) : Probe := ⟨f.b,f.a,star f.z⟩

theorem invariantIff (f : Probe) :
    rev f = f ↔ f.a = f.b ∧ f.z.im = 0 := by
  cases f with
  | mk a b z =>
    simp only [rev,Probe.mk.injEq]
    constructor
    · rintro ⟨_,eq,h⟩
      have h' := congrArg Complex.im h
      simp at h'
      exact ⟨eq,by linarith⟩
    · rintro ⟨eq,h⟩
      exact ⟨eq.symm,eq,by apply Complex.ext <;> simp [h]⟩

def oneBody (P Q : Bool → Bool → ℂ) (s t : Bool) :=
  P s t * (if (!s) = (!t) then 1 else 0) + (if s = t then 1 else 0) * Q (!s) (!t)

theorem localScalar (f : Probe) (P Q : Bool → Bool → ℂ)
    (entry : f.z = oneBody P Q false true) (symm : rev f = f) :
    f = ⟨f.a,f.a,0⟩ := by
  have h := ((invariantIff f).mp symm).1
  have z : f.z = 0 := by simp [entry,oneBody]
  cases f
  simp_all

/-- An additive diagonal measurement of any number of pairs is constant
when invariant under one simultaneous charge reversal. -/
theorem additiveBlind [Fintype I] (g : I → Bool → ℝ)
    (inv : ∀ s : I → Bool, ∑ i, g i (flip s i) = ∑ i, g i (s i)) (s t : I → Bool) :
    ∑ i, g i (s i) = ∑ i, g i (t i) := by
  have h (u : I → Bool) :
      (∑ i, g i (u i)) + ∑ i, g i (flip u i) = ∑ i, (g i false + g i true) := by
    rw [← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro i _
    unfold flip
    cases u i <;> simp [add_comm]
  have e := (h s).trans (h t).symm
  rw [inv,inv] at e
  linarith

#print axioms relativeIff
#print axioms factorIff
#print axioms invariantIff
#print axioms localScalar
#print axioms additiveBlind
end NeutralRecords
