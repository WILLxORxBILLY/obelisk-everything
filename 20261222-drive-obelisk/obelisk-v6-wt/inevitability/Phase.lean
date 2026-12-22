import Pairs
import Mathlib.Basic.Complex.Basic
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FinCases

/-!
The cubic invariant in a connected family of triples. A relation H enumerates
the ordered rows. Connectedness is closure under sharing a row. No choice of a
spanning tree or branch orientation enters the statement.
-/
open scoped ComplexConjugate
set_option autoImplicit false
namespace Phase
variable {X : Type*}

def UnitPhase (z : ℂ) := z * conj z = 1

def Joined (H : X → X → X → Prop) : Prop :=
  ∀ P : X → Prop, (∃ i, P i) →
    (∀ a b c, H a b c → (P a ↔ P b) ∧ (P b ↔ P c)) → ∀ i, P i

def Flat (H : X → X → X → Prop) (z : X → ℂ) : Prop :=
  (∀ i, UnitPhase (z i)) ∧ ∀ a b c, H a b c → z a + z b + z c = 0

def Rainbow (H : X → X → X → Prop) (f : X → Fin 3) : Prop :=
  ∀ a b c, H a b c → f a ≠ f b ∧ f b ≠ f c ∧ f c ≠ f a

theorem pair {a b c : ℂ} (ha : UnitPhase a) (hb : UnitPhase b)
    (hc : UnitPhase c) (h : a + b + c = 0) :
    a^2 + a*b + b^2 = 0 ∧ a ≠ b ∧ a^3 = b^3 := by
  unfold UnitPhase at *
  have ht : (a+b)*(conj a + conj b) = 1 := by
    rw [← map_add, show a+b = -c by linear_combination h, map_neg, neg_mul_neg]
    exact hc
  have q : a^2 + a*b + b^2 = 0 := by
    linear_combination a*b*ht - (a*b+b^2)*ha - (a*b+a^2)*hb
  refine ⟨q, ?_, ?_⟩
  · rintro rfl
    have hh : (3 : ℂ) * a^2 = 0 := by linear_combination q
    have hz := (mul_eq_zero.mp hh).resolve_left (by norm_num)
    have : a = 0 := by simpa using hz
    simp [this] at ha
  · linear_combination (a-b)*q

theorem row {H : X → X → X → Prop} {z : X → ℂ} (hz : Flat H z)
    {a b c : X} (h : H a b c) :
    z a ≠ z b ∧ z b ≠ z c ∧ z c ≠ z a ∧ z a ^ 3 = z b ^ 3 ∧ z b ^ 3 = z c ^ 3 := by
  have t := hz.2 _ _ _ h
  have l := pair (hz.1 a) (hz.1 b) (hz.1 c) t
  have m := pair (hz.1 b) (hz.1 c) (hz.1 a) (by linear_combination t)
  have r := pair (hz.1 c) (hz.1 a) (hz.1 b) (by linear_combination t)
  exact ⟨l.2.1,m.2.1,r.2.1,l.2.2,m.2.2⟩

theorem cubic {H : X → X → X → Prop} {z : X → ℂ} (hj : Joined H)
    (hz : Flat H z) (i : X) : ∀ j, z j ^ 3 = z i ^ 3 := by
  apply hj (fun j => z j ^ 3 = z i ^ 3) ⟨i,rfl⟩
  intro a b c h
  obtain ⟨_,_,_,e,f⟩ := row hz h
  simp [e,f]

theorem extract {H : X → X → X → Prop} {z : X → ℂ} (hj : Joined H)
    (hne : ∃ a b c, H a b c) (hz : Flat H z) : ∃ f, Rainbow H f := by
  obtain ⟨a,b,c,h⟩ := hne
  have t := hz.2 _ _ _ h
  have q := (pair (hz.1 a) (hz.1 b) (hz.1 c) t).1
  have roots (i : X) : z i = z a ∨ z i = z b ∨ z i = z c := by
    have p : (z i - z a) * ((z i - z b) * (z i - z c)) = 0 := by
      linear_combination cubic hj hz a i - (z i - z a) * (z i - z b) * t - (z i - z a) * q
    simpa only [mul_eq_zero,sub_eq_zero] using p
  let f : X → Fin 3 := fun i => if z i = z a then 0 else if z i = z b then 1 else 2
  have sep (i j : X) (d : z i ≠ z j) : f i ≠ f j := by
    have p := roots i
    have r := roots j
    unfold f
    split_ifs <;> first | decide | grind
  exact ⟨f,fun i j k e => by
    obtain ⟨d1,d2,d3,_⟩ := row hz e
    exact ⟨sep _ _ d1, sep _ _ d2, sep _ _ d3⟩⟩

noncomputable def ray (i : Fin 3) : ℂ :=
  if i = 0 then 1 else if i = 1 then ⟨-1/2, Real.sqrt 3 / 2⟩ else ⟨-1/2, -(Real.sqrt 3)/2⟩

theorem unitRay (i : Fin 3) : UnitPhase (ray i) := by
  unfold UnitPhase
  rw [Complex.mul_conj]
  have hs := Real.sq_sqrt (show (0:ℝ) ≤ 3 by norm_num)
  suffices Complex.normSq (ray i) = 1 by rw [this, Complex.ofReal_one]
  fin_cases i <;> norm_num [ray,Complex.normSq_apply] <;> nlinarith

theorem raySum (a b c : Fin 3) (hab : a ≠ b) (hbc : b ≠ c) (hca : c ≠ a) :
    ray a + ray b + ray c = 0 := by
  fin_cases a <;> fin_cases b <;> fin_cases c <;> first
    | exact (hab rfl).elim
    | exact (hbc rfl).elim
    | exact (hca rfl).elim
    | (apply Complex.ext <;> norm_num [ray]; ring)

theorem equivalence {H : X → X → X → Prop} (hj : Joined H)
    (hne : ∃ a b c, H a b c) : (∃ z, Flat H z) ↔ ∃ f, Rainbow H f := by
  constructor
  · rintro ⟨z,hz⟩
    exact extract hj hne hz
  · rintro ⟨f,hf⟩
    refine ⟨fun i => ray (f i), fun i => unitRay _, ?_⟩
    intro a b c h
    obtain ⟨e,g,k⟩ := hf a b c h
    exact raySum _ _ _ e g k

/-- Two even markings must jointly hit every input, and this suffices. -/
theorem phase_iff_two_markings {H : X → X → X → Prop} (hj : Joined H)
    (hne : ∃ a b c, H a b c) : (∃ z, Flat H z) ↔
      (∃ u v : X → Bool, Pairs.even H u ∧ Pairs.even H v ∧
        ∀ i, u i = true ∨ v i = true) :=
  (equivalence hj hne).trans (Pairs.cover H)

#print axioms phase_iff_two_markings
#print axioms cubic
#print axioms equivalence
end Phase
