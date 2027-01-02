import Field
import Mathlib.Tactic.FieldSimp

/-!
A single inherited operation at one anchor. The schema contains only ports,
the old ternary exchange, and equality. Coordinates enter in the model proof.
-/
namespace Obelisk.Recursion.Line

variable {P : Type*}

abbrev Op (P : Type*) := P → P → P → P

def partner (s : Op P) (i o e x : P) := s i o (s e (s i o e) x)
def reply (s : Op P) (i o e x : P) := s x (partner s i o e x) o

def Inherited (s : Op P) (i o e : P) : Prop :=
  ∀ x y : P, ∃ z : P, s i (reply s i o e x) (reply s i o e y) = reply s i o e z

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
abbrev Port (K : Type*) := Option K

/-- [a:b] is the slope b/a, with the pole represented by none. -/
def ray (a b : K) : Port K := if a = 0 then none else some (b/a)

/-- The normalized harmonic model, including the diagonal convention. -/
def S : Op (Port K)
  | none, none, z => z
  | none, some a, z | some a, none, z => z.map (fun x => 2*a-x)
  | some a, some b, z =>
    if a = b then z else
      match z with
      | none => some ((a+b)/2)
      | some x => ray (2*x-a-b) ((a+b)*x-2*a*b)

def E : Port K → Port K := reply S none (some 0) (some 1)

omit [IsStrictOrderedRing K] in
theorem axis (p q : K) : S none (some p) (some q) = some (2*p-q) := rfl

theorem conj_finite (t : K) (ht : t ≠ 0) :
    partner S none (some 0) (some 1) (some t) = some (-(1/t)) := by
  have h : 2*t-1-(-1) ≠ 0 := by intro he; apply ht; linarith
  simp only [partner,S,Option.map_some,mul_zero,zero_sub,ray]
  rw [ite_eq_right (show (1:K) ≠ -1 by linarith),ite_eq_right h]
  simp only [Option.map_some]
  congr 1
  field_simp
  ring

theorem e_zero : E (some (0:K)) = some 0 := by
  norm_num [E,reply,partner,S,ray]

theorem e_top : E (none : Port K) = some 0 := by
  norm_num [E,reply,partner,S,ray]

theorem e_finite (t : K) : E (some t) = ray (1-t^2) (2*t) := by
  by_cases ht : t = 0
  · subst t
    simp [e_zero,ray]
  have h : t ≠ -(1/t) := by
    intro h
    have e : t*t = -1 := by rw [← neg_div] at h; exact (eq_div_iff ht).mp h
    nlinarith [sq_nonneg t]
  unfold E reply
  rw [conj_finite t ht]
  simp only [S,h,ite_false,ray,mul_zero,zero_sub]
  have he : -t - -(1/t) = (1-t^2)/t := by field_simp; ring
  simp only [he,div_eq_zero_iff,ht,or_false]
  split
  · rfl
  · congr 1
    field_simp

theorem e_quarter : E (some (1:K)) = none := by simp [e_finite,ray]

theorem e_eq (t x : K) : E (some t) = some x ↔ HalfAt 1 x t := by
  rw [e_finite,ray]
  split
  · rename_i h
    have ht := (square_valid t).resolve_left (not_not.mpr h)
    simp [HalfAt,h,Ne.symm ht]
  · rename_i h
    rw [Option.some.injEq,div_eq_iff h,HalfAt,mul_one,mul_comm x,eq_comm]

theorem in_range (x : K) :
    (∃ p, E p = some x) ↔ ∃ t, HalfAt 1 x t := by
  constructor
  · rintro ⟨_|t,h⟩
    · rw [e_top,Option.some.injEq] at h
      exact ⟨0, by simp [HalfAt,← h]⟩
    · exact ⟨t,(e_eq t x).mp h⟩
  · rintro ⟨t,h⟩
    exact ⟨some t,(e_eq t x).mpr h⟩

/-- Each of these slopes is already reachable by one paired reply. -/
def g (t : K) := (1-t^2)/(2*t)

theorem g_mem (t : K) (h : t ≠ 0) : ∃ p, E p = some (g t) := by
  rw [in_range,half_exists_iff]
  refine ⟨(1+t^2)/(2*t), ?_⟩
  unfold g
  field_simp
  ring

theorem cancel (t : K) (h : t ≠ 0) : 2*g (2*t) - g t = -3*t/2 := by
  unfold g
  field_simp
  ring

/-- Without any closure premise, every port occurs one step later. -/
theorem one_more (w : Port K) : ∃ x y, S none (E x) (E y) = w := by
  cases w with
  | none =>
    exact ⟨none,some 1,by rw [e_top,e_quarter]; rfl⟩
  | some r =>
    by_cases hr : r = 0
    · subst r
      exact ⟨none,none,by rw [e_top,axis]; simp⟩
    let t := -2*r/3
    have ht : t ≠ 0 := div_ne_zero (mul_ne_zero (by norm_num) hr) (by norm_num)
    obtain ⟨x,hx⟩ := g_mem (2*t) (mul_ne_zero two_ne_zero ht)
    obtain ⟨y,hy⟩ := g_mem t ht
    exact ⟨x,y,by rw [hx,hy,axis,cancel t ht]; unfold t; congr 1; ring⟩

theorem closure_iff :
    Inherited S none (some (0:K)) (some 1) ↔ Function.Surjective (E (K:=K)) := by
  constructor
  · intro h w
    obtain ⟨x,y,e⟩ := one_more w
    obtain ⟨z,hz⟩ := h x y
    exact ⟨z,hz.symm.trans e⟩
  · intro h x y
    obtain ⟨z,hz⟩ := h (S none (E x) (E y))
    exact ⟨z,hz.symm⟩

theorem recursive_iff :
    Inherited S none (some (0:K)) (some 1) ↔
    ∀ u v : K, u ≠ 0 ∨ v ≠ 0 → ∃ t, FixedAt u v t := by
  rw [closure_iff]
  constructor
  · intro h u v hn
    by_cases hu : u = 0
    · subst u
      exact ⟨1,(fixed_iff_half hn 1).mpr (by simp [HalfAt])⟩
    obtain ⟨t,ht⟩ := (in_range (v/u)).mp (h _)
    refine ⟨t,(fixed_iff_half hn t).mpr ?_⟩
    unfold HalfAt at *
    field_simp at ht
    linear_combination ht
  · intro h p
    cases p with
    | none => exact ⟨some 1,e_quarter⟩
    | some x =>
      obtain ⟨t,ht⟩ := h 1 x (Or.inl one_ne_zero)
      exact (in_range x).mpr ⟨t,(fixed_iff_half (Or.inl one_ne_zero) t).mp ht⟩

theorem rational_failure : ¬Inherited S none (some (0:ℚ)) (some 1) :=
  fun h => rational_no_fixed (recursive_iff.mp h 1 1 (Or.inl one_ne_zero))

theorem rational_witness :
    S none (E (some (-7:ℚ))) (E (some 5)) = some 1 ∧ ¬ ∃ z : Port ℚ, E z = some 1 := by
  constructor
  · norm_num [e_finite,ray,S]
  · exact fun h => rational_no_half ((in_range 1).mp h)

end Obelisk.Recursion.Line
#print axioms Obelisk.Recursion.Line.e_finite
#print axioms Obelisk.Recursion.Line.in_range
#print axioms Obelisk.Recursion.Line.one_more
#print axioms Obelisk.Recursion.Line.closure_iff
#print axioms Obelisk.Recursion.Line.recursive_iff
#print axioms Obelisk.Recursion.Line.rational_failure
#print axioms Obelisk.Recursion.Line.rational_witness
