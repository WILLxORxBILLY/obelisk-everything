import Crossing

/-! Invariance on raw completions versus on response classes. -/
set_option autoImplicit false
namespace PacketTransport
open Finset
noncomputable section
variable {X : Type} [Fintype X] [DecidableEq X]

def Stable (T : X → X) (w : X → ℝ) :=
  ∀ y, (∑ x, if T x = y then w x else 0) = w y

theorem permutes {T : X → X} {w : X → ℝ} (hw : ∀ x, 0 < w x)
    (ht : Stable T w) : Function.Bijective T ∧ ∀ x, w (T x) = w x := by
  have onto : Function.Surjective T := by
    intro y
    by_contra! h
    have hz := ht y
    simp [h] at hz
    exact (hw y).ne hz
  have inj := Finite.injective_iff_surjective.mpr onto
  refine ⟨⟨inj,onto⟩, ?_⟩
  intro x
  have hz := ht (T x)
  simpa only [inj.eq_iff, sum_ite_eq', mem_univ, ite_true] using hz.symm

theorem reweight {T : X → X} {w : X → ℝ} (hw : ∀ x, 0 < w x)
    (ht : Stable T w) (f : ℝ → ℝ) : Stable T (fun x => f (w x)) := by
  obtain ⟨⟨inj,surj⟩,h⟩ := permutes hw ht
  intro y
  obtain ⟨a,rfl⟩ := surj y
  simp only [inj.eq_iff, sum_ite_eq', mem_univ, ite_true, h]

def twoLevel (c : X → Bool) (a b : ℝ) (x : X) := if c x then a else b

/-- If unequal atom masses are invariant, the two populations cannot exchange.
    Every alternative pair of masses is then invariant under the same map. -/
theorem raw (c : X → Bool) {T : X → X} {a b : ℝ} (ha : 0 < a) (hb : 0 < b)
    (ne : a ≠ b) (ht : Stable T (twoLevel c a b)) :
    (∀ x, c (T x) = c x) ∧ ∀ d e, Stable T (twoLevel c d e) := by
  have pos : ∀ x, 0 < twoLevel c a b x := by
    intro x
    unfold twoLevel
    split <;> assumption
  constructor
  · intro x
    have := (permutes pos ht).2 x
    unfold twoLevel at this
    cases hx : c x <;> cases ht' : c (T x) <;> simp_all
  · intro d e
    have := reweight pos ht (fun z => if z = a then d else e)
    have eq : (fun x => if twoLevel c a b x = a then d else e) = twoLevel c d e := by
      funext x
      by_cases h : c x <;> simp [twoLevel, h, Ne.symm ne]
    rwa [eq] at this

/-- Equal mass for flat covers and matched fair pivots leave only one
    possible total curved mass on the first shell for the 269/17 split. -/
def radiusSq (x : ℝ) := ((126:ℝ)/143*(1-x))^2+x

theorem unique (x : ℝ) (lo : 0 ≤ x) (hi : x ≤ 1) :
    64*x = 3*(radiusSq x)^2 ↔ x = 4/147 := by
  let y : ℝ := 4/147
  have hy : 64*y = 3*(radiusSq y)^2 := by norm_num [y,radiusSq]
  have h1 : radiusSq x ≤ 1 := by
    unfold radiusSq
    nlinarith [mul_nonneg lo (sub_nonneg.mpr hi)]
  have h0 : 0 ≤ radiusSq x := by unfold radiusSq; positivity
  let f := 1 - (126/143:ℝ)^2*(2-x-y)
  have f1 : f ≤ 1 := by unfold f y; linarith
  have fac : radiusSq x - radiusSq y = (x-y)*f := by unfold f radiusSq; ring
  constructor
  · intro hx
    have prod : (x-y)*(64-3*(radiusSq x+radiusSq y)*f) = 0 := by
      calc
        _ = 64*x-64*y-3*(radiusSq x+radiusSq y)*((x-y)*f) := by ring
        _ = 0 := by rw [← fac,hx,hy]; ring
    have h2 : radiusSq y = 16/21 := by norm_num [radiusSq,y]
    have pos : 0 < 64-3*(radiusSq x+radiusSq y)*f := by
      rw [h2]
      nlinarith [mul_nonneg h0 (sub_nonneg.mpr f1)]
    exact sub_eq_zero.mp ((mul_eq_zero.mp prod).resolve_right pos.ne')
  · rintro rfl
    exact hy

#print axioms permutes
#print axioms reweight
#print axioms raw
#print axioms unique
end
end PacketTransport
