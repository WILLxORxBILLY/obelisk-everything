import Walk
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Tactic.Linarith

/-! Compare arbitrary conditional laws on sign words with the archived
    expected squared prediction error, before minimization. -/
set_option autoImplicit false
noncomputable section
namespace PacketLoss

structure Law (I Ω : Type) [Fintype Ω] where
  p : Ω → ℝ
  mass : ∑ ω, p ω = 1
  pos : ∀ ω, 0 ≤ p ω
  e : I → Ω → ℝ
  unitSq : ∀ i ω, (e i ω)^2 = 1

namespace Law
variable {I Ω : Type} [Fintype Ω] (μ : Law I Ω)

def E (f : Ω → ℝ) : ℝ := ∑ ω, μ.p ω * f ω

theorem add (f g : Ω → ℝ) : μ.E (fun w => f w + g w) = μ.E f + μ.E g := by
  simp [E, mul_add, Finset.sum_add_distrib]

theorem scale (c : ℝ) (f : Ω → ℝ) : μ.E (fun w => c * f w) = c * μ.E f := by
  simp only [E, Finset.mul_sum]
  apply Finset.sum_congr rfl
  intros
  ring

theorem const (c : ℝ) : μ.E (fun _ => c) = c := by
  rw [E, ← Finset.sum_mul, μ.mass, one_mul]

theorem total (s : Finset I) (f : I → Ω → ℝ) :
    μ.E (fun w => ∑ i ∈ s, f i w) = ∑ i ∈ s, μ.E (f i) := by
  simp only [E, Finset.mul_sum]
  rw [Finset.sum_comm]

def T (s : Finset I) (w : Ω) : ℝ := ∑ i ∈ s, μ.e i w

structure Invisible : Prop where
  single : ∀ i, μ.E (μ.e i) = 0
  pair : ∀ i j, i ≠ j → μ.E (fun w => μ.e i w * μ.e j w) = 0
  four : ∀ i j k l, i ≠ j → i ≠ k → i ≠ l → j ≠ k → j ≠ l → k ≠ l →
    μ.E (fun w => μ.e i w * μ.e j w * μ.e k w * μ.e l w) = 0

private theorem mixed (h : μ.Invisible) (a i j k : I) (hi : a ≠ i) (hj : a ≠ j)
    (hk : a ≠ k) : μ.E (fun w => μ.e a w * μ.e i w * μ.e j w * μ.e k w) = 0 := by
  by_cases ij : i = j
  · subst j
    simp_rw [mul_assoc (μ.e a _) (μ.e i _) (μ.e i _), ← pow_two, μ.unitSq, mul_one]
    exact h.pair _ _ hk
  by_cases jk : j = k
  · subst k
    simp_rw [mul_assoc _ (μ.e j _) (μ.e j _), ← pow_two, μ.unitSq, mul_one]
    exact h.pair _ _ hi
  by_cases ik : i = k
  · subst k
    simp_rw [mul_right_comm _ (μ.e j _) (μ.e i _), mul_assoc (μ.e a _) (μ.e i _) (μ.e i _),
      ← pow_two, μ.unitSq, mul_one]
    exact h.pair _ _ hj
  exact h.four a i j k hi hj hk ij ik jk

private theorem crossOne (h : μ.Invisible) (s : Finset I) (a : I) (ha : a ∉ s) :
    μ.E (fun w => μ.e a w * μ.T s w) = 0 := by
  simp only [T, Finset.mul_sum]
  rw [μ.total s (fun i w => μ.e a w * μ.e i w)]
  exact Finset.sum_eq_zero fun i hi => h.pair _ _ (fun eq => ha (eq ▸ hi))

private theorem crossThree (h : μ.Invisible) (s : Finset I) (a : I) (ha : a ∉ s) :
    μ.E (fun w => μ.e a w * μ.T s w ^ 3) = 0 := by
  have expand (w : Ω) :
      μ.e a w * μ.T s w ^ 3 =
      ∑ i ∈ s, ∑ j ∈ s, ∑ k ∈ s, μ.e a w * μ.e i w * μ.e j w * μ.e k w := by
    simp only [mul_assoc, ← Finset.mul_sum, ← Finset.sum_mul, T]
    ring
  simp_rw [expand]
  rw [μ.total s (fun i w => ∑ j ∈ s, ∑ k ∈ s, μ.e a w * μ.e i w * μ.e j w * μ.e k w)]
  apply Finset.sum_eq_zero
  intro i hi
  rw [μ.total s (fun j w => ∑ k ∈ s, μ.e a w * μ.e i w * μ.e j w * μ.e k w)]
  apply Finset.sum_eq_zero
  intro j hj
  rw [μ.total s (fun k w => μ.e a w * μ.e i w * μ.e j w * μ.e k w)]
  exact Finset.sum_eq_zero (fun k hk => μ.mixed h a i j k (fun eq => ha (eq ▸ hi))
    (fun eq => ha (eq ▸ hj)) (fun eq => ha (eq ▸ hk)))

def Moments : Prop := ∀ s : Finset I, μ.E (μ.T s) = 0 ∧
    μ.E (fun w => μ.T s w ^ 2) = s.card ∧
    μ.E (fun w => μ.T s w ^ 4) = 3 * (s.card:ℝ)^2 - 2 * s.card

theorem moments (h : μ.Invisible) : μ.Moments := by
  classical
  intro s
  induction s using Finset.induction_on with
  | empty => simp [T, E]
  | @insert a s ha ih =>
    have first : μ.T (insert a s) = fun w => μ.e a w + μ.T s w := by
      funext w
      exact Finset.sum_insert ha
    have second (w : Ω) : (μ.e a w + μ.T s w)^2 =
        1 + 2 * (μ.e a w * μ.T s w) + μ.T s w ^ 2 := by
      rw [add_sq, μ.unitSq]
      ring
    have fourth (w : Ω) : (μ.e a w + μ.T s w)^4 =
        1 + 4 * (μ.e a w * μ.T s w) + 6 * μ.T s w ^ 2 +
          4 * (μ.e a w * μ.T s w ^ 3) + μ.T s w ^ 4 := by
      calc
        _ = (μ.e a w^2)^2 + 4 * (μ.e a w^2) * (μ.e a w * μ.T s w) +
            6 * (μ.e a w^2) * μ.T s w^2 + 4 * (μ.e a w * μ.T s w ^ 3) + μ.T s w^4 := by ring
        _ = _ := by rw [μ.unitSq]; ring
    simp only [first, second, fourth, μ.add, μ.const, μ.scale, μ.crossOne h s a ha,
      μ.crossThree h s a ha, h.single, ih.1, ih.2.1, ih.2.2, Finset.card_insert_of_notMem ha,
      Nat.cast_add, Nat.cast_one]
    constructor
    · ring
    constructor <;> ring

private theorem expandFour (a b c d : ℝ) (ha : a^2 = 1) (hb : b^2 = 1)
    (hc : c^2 = 1) (hd : d^2 = 1) :
    (a + (b + (c + d)))^4 =
    40 + 32 * (a*b + a*c + a*d + b*c + b*d + c*d) + 24 * (a*b*c*d) := by
  have f (x : ℝ) (h : x^2 = 1) : x^3 = x ∧ x^4 = 1 := by
    constructor
    · rw [show 3 = 2+1 from rfl, pow_succ, h, one_mul]
    · rw [show 4 = 2+2 from rfl, pow_add, h, one_mul]
  ring_nf
  simp only [(f a ha).1, (f a ha).2, (f b hb).1, (f b hb).2,
    (f c hc).1, (f c hc).2, (f d hd).1, (f d hd).2, ha, hb, hc, hd]
  ring

theorem invisible (m : μ.Moments) : μ.Invisible := by
  classical
  have pair (i j : I) (hij : i ≠ j) : μ.E (fun w => μ.e i w * μ.e j w) = 0 := by
    have h := (m {i,j}).2.1
    have sq (w : Ω) : (μ.e i w + μ.e j w)^2 = 2 + 2 * (μ.e i w * μ.e j w) := by
      rw [add_sq, μ.unitSq, μ.unitSq]
      ring
    simp [T, hij, sq, μ.add, μ.const, μ.scale] at h
    linarith
  refine ⟨?_, pair, ?_⟩
  · intro i
    have t : μ.T {i} = μ.e i := by funext w; simp [T]
    rw [← t]
    exact (m {i}).1
  intro a b c d ab ac ad bc bd cd
  have h := (m {a,b,c,d}).2.2
  have ex (w : Ω) := expandFour _ _ _ _ (μ.unitSq a w) (μ.unitSq b w)
    (μ.unitSq c w) (μ.unitSq d w)
  simp [T, ab, ac, ad, bc, bd, cd, ex, μ.add, μ.const, μ.scale,
    pair a b ab, pair a c ac, pair a d ad, pair b c bc, pair b d bd, pair c d cd] at h
  linarith

structure Guess where
  x : ℝ
  y : ℝ
  z : ℝ

def loss (s : Finset I) (g : Guess) : ℝ :=
  μ.E fun w => (g.x - μ.T s w ^ 2)^2 + (g.y - 2 * μ.T s w)^2 + (g.z - μ.T s w)^2

def reference (s : Finset I) (g : Guess) : ℝ :=
  GravityWalk.loss s.card 0 1 0 g.x + GravityWalk.loss s.card 0 0 2 g.y +
    GravityWalk.loss s.card 0 0 1 g.z

private theorem gap (s : Finset I) (g : Guess) :
    μ.loss s g - reference s g =
    (-(4 * g.y + 2 * g.z)) * μ.E (μ.T s) +
    (5 - 2 * g.x) * (μ.E (fun w => μ.T s w ^ 2) - s.card) +
    (μ.E (fun w => μ.T s w ^ 4) - (3 * (s.card:ℝ)^2 - 2 * s.card)) := by
  have f (t : ℝ) : (g.x - t^2)^2 + (g.y - 2*t)^2 + (g.z-t)^2 =
      (g.x^2 + g.y^2 + g.z^2) + (-(4*g.y + 2*g.z))*t +
      (5-2*g.x)*t^2 + t^4 := by ring
  simp only [loss, f, μ.add, μ.scale, μ.const, reference, GravityWalk.squared_loss]
  ring

theorem local_iff : (∀ s g, μ.loss s g = reference s g) ↔ μ.Invisible := by
  constructor
  · intro h
    apply μ.invisible
    intro s
    have z := μ.gap s ⟨0,0,0⟩
    have x := μ.gap s ⟨1,0,0⟩
    have t := μ.gap s ⟨0,0,1⟩
    simp only [h] at z x t
    refine ⟨?_,?_,?_⟩ <;> linarith
  · intro h s g
    obtain ⟨a,b,c⟩ := μ.moments h s
    apply sub_eq_zero.mp
    rw [μ.gap, a, b, c]
    ring

abbrev Row (J : Type) := List (Finset J × Guess)

def raw : Row I → Ω → ℝ
  | [], _ => 0
  | (s, g) :: rest, w =>
    (g.x - μ.T s w ^ 2)^2 + (g.y - 2 * μ.T s w)^2 + (g.z - μ.T s w)^2 +
      raw rest w

def fair : Row I → ℝ
  | [] => 0
  | (s, g) :: rest => reference s g + fair rest

theorem expected_cons (s : Finset I) (g : Guess) (r : Row I) :
    μ.E (μ.raw ((s, g) :: r)) = μ.loss s g + μ.E (μ.raw r) := by
  have u : μ.raw ((s, g) :: r) = fun w =>
      (g.x - μ.T s w ^ 2)^2 + (g.y - 2 * μ.T s w)^2 + (g.z - μ.T s w)^2 +
      μ.raw r w := by funext w; rfl
  rw [u, μ.add]
  rfl

/-- A menu may constrain allocations and predictors. Only the three
    displayed predictions are needed on the distinguished site. -/
def TestRich (admitRow : Row I → Prop) : Prop :=
  ∀ (s : Finset I) (g : Guess),
    (g = ⟨0,0,0⟩ ∨ g = ⟨1,0,0⟩ ∨ g = ⟨0,0,1⟩) →
    ∃ r : Row I, admitRow ((s,g) :: r) ∧
      ∀ p ∈ r, p.2 = ⟨0,0,0⟩ ∧ (p.1 = ∅ ∨ ∃ i, p.1 = {i})

private theorem neutral (r : Row I)
    (h : ∀ p ∈ r, p.2 = ⟨0,0,0⟩ ∧ (p.1 = ∅ ∨ ∃ i, p.1 = {i})) :
    μ.E (μ.raw r) = fair r := by
  induction r with
  | nil =>
    change μ.E (fun _ => 0) = 0
    exact μ.const 0
  | cons p r ih =>
    rcases p with ⟨s,g⟩
    rw [μ.expected_cons, fair, ih (fun p hp => h p (List.mem_cons_of_mem _ hp))]
    have head : g = ⟨0,0,0⟩ ∧ (s = ∅ ∨ ∃ i, s = {i}) := h (s,g) (by simp)
    rcases head with ⟨rfl, he⟩
    congr 1
    rcases he with rfl | ⟨i,rfl⟩
    · simp [loss, T, μ.const, reference, GravityWalk.squared_loss]
    · have f (w : Ω) : (0 - μ.e i w ^ 2)^2 + (0 - 2 * μ.e i w)^2 +
          (0 - μ.e i w)^2 = 6 := by
        simp only [zero_sub, neg_sq, mul_pow, μ.unitSq]
        norm_num
      simp only [loss, T, Finset.sum_singleton, f, μ.const, reference,
        GravityWalk.squared_loss, Finset.card_singleton]
      norm_num

/-- Exact criterion for preserving the entire expected-loss experiment. -/
theorem row_iff {admitRow : Row I → Prop} (rich : TestRich admitRow) :
    (∀ r, admitRow r → μ.E (μ.raw r) = fair r) ↔ μ.Invisible := by
  constructor
  · intro same
    apply μ.invisible
    intro s
    have test (g : Guess) (hg : g = ⟨0,0,0⟩ ∨ g = ⟨1,0,0⟩ ∨ g = ⟨0,0,1⟩) :
        μ.loss s g - reference s g = 0 := by
      obtain ⟨r,hr,ht⟩ := rich s g hg
      have eq := same _ hr
      rw [μ.expected_cons, fair, μ.neutral r ht] at eq
      exact sub_eq_zero.mpr (add_right_cancel eq)
    have z := test ⟨0,0,0⟩ (Or.inl rfl)
    have x := test ⟨1,0,0⟩ (Or.inr (Or.inl rfl))
    have t := test ⟨0,0,1⟩ (Or.inr (Or.inr rfl))
    rw [μ.gap] at z x t
    refine ⟨?_,?_,?_⟩ <;> linarith
  · intro h r hrow
    clear hrow
    induction r with
    | nil =>
      change μ.E (fun _ => 0) = 0
      exact μ.const 0
    | cons p r ih =>
      rcases p with ⟨s,g⟩
      rw [μ.expected_cons, fair, (μ.local_iff.mpr h), ih]

#print axioms moments
#print axioms invisible
#print axioms local_iff
#print axioms row_iff
end Law
end PacketLoss
