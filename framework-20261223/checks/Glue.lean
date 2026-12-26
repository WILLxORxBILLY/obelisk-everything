import Mathlib
/-! # Lines crossing a cut: always even, and the area counts them

Agent-written, Dec 26, 2026. Lean 4.15.0, Mathlib v4.15.0.

Pieces sit on the edges of a finite graph. Edge `e` joins `s e` and `t e`. A state of the shared
questions marks some edges as lines: `c e = 1`. The loop rule at each vertex: the number of line ends
there is even. A region is a set of vertices, `A v = 1`. An edge crosses the cut when exactly one end
is in the region. -/
namespace Glue
open Finset
variable {V E : Type*} [Fintype V] [DecidableEq V] [Fintype E]

/-- **Loops cross every cut an even number of times.** Any graph, any region. -/
theorem crossings_even (s t : E → V) (c : E → ZMod 2) (A : V → ZMod 2)
    (loop : ∀ v, ∑ e, c e * ((if s e = v then 1 else 0) + (if t e = v then 1 else 0)) = 0) :
    ∑ e, c e * (A (s e) + A (t e)) = 0 := by
  have h : ∀ e, c e * (A (s e) + A (t e))
      = ∑ v, A v * (c e * ((if s e = v then 1 else 0) + (if t e = v then 1 else 0))) := by
    intro e
    have h1 : ∀ w : V, ∑ v, A v * (if w = v then (1 : ZMod 2) else 0) = A w := by
      intro w; simp
    calc c e * (A (s e) + A (t e))
        = c e * (∑ v, A v * (if s e = v then (1 : ZMod 2) else 0)
            + ∑ v, A v * (if t e = v then (1 : ZMod 2) else 0)) := by rw [h1, h1]
      _ = _ := by rw [← sum_add_distrib, mul_sum]; exact sum_congr rfl fun v _ => by ring
  calc ∑ e, c e * (A (s e) + A (t e))
      = ∑ e, ∑ v, A v * (c e * ((if s e = v then 1 else 0) + (if t e = v then 1 else 0))) :=
        sum_congr rfl fun e _ => h e
    _ = ∑ v, A v * ∑ e, c e * ((if s e = v then 1 else 0) + (if t e = v then 1 else 0)) := by
        rw [sum_comm]; exact sum_congr rfl fun v _ => (mul_sum _ _ _).symm
    _ = 0 := sum_eq_zero fun v _ => by rw [loop v, mul_zero]

/-! ## The area adds over the pieces crossed
A piece that crosses the cut carries weights `p e`, one for each of its Schmidt terms, adding to 1. The
weights of all the crossing pieces together are the products. Entropy of the products is the sum. -/

/-- the entropy function, `−x log x` (natural log) -/
noncomputable def ent {ι : Type*} [Fintype ι] (p : ι → ℝ) : ℝ := ∑ i, Real.negMulLog (p i)

/-- **Two pieces.** The entropy of independent pieces adds. -/
theorem ent_two {ι κ : Type*} [Fintype ι] [Fintype κ] (p : ι → ℝ) (q : κ → ℝ)
    (hp : ∑ i, p i = 1) (hq : ∑ j, q j = 1) :
    ent (fun x : ι × κ => p x.1 * q x.2) = ent p + ent q := by
  unfold ent
  rw [Fintype.sum_prod_type]
  have h : ∀ i j, Real.negMulLog (p i * q j)
      = q j * Real.negMulLog (p i) + p i * Real.negMulLog (q j) := fun i j =>
    Real.negMulLog_mul (p i) (q j)
  simp only [h, sum_add_distrib, ← sum_mul, ← mul_sum, hq, one_mul]
  rw [hp, one_mul]

/-- **Many pieces.** `n` crossing pieces with the same weights have `n` times the entropy of one. -/
theorem ent_many {ι : Type*} [Fintype ι] (p : ι → ℝ) (hp : ∑ i, p i = 1) (n : ℕ) :
    ent (fun x : Fin n → ι => ∏ k, p (x k)) = n * ent p := by
  induction n with
  | zero => simp [ent]
  | succ n ih =>
    have hq : ∑ x : Fin n → ι, ∏ k, p (x k) = 1 := by
      rw [← Fintype.piFinset_univ, ← prod_univ_sum]; simp [hp]
    have e : ent (fun x : Fin (n + 1) → ι => ∏ k, p (x k))
        = ent (fun x : ι × (Fin n → ι) => p x.1 * ∏ k, p (x.2 k)) := by
      unfold ent
      refine (Fintype.sum_equiv (Fin.consEquiv (fun _ => ι)) _ _ fun x => ?_).symm
      congr 1
      simp [Fin.consEquiv, Fin.prod_univ_succ]
    rw [e, ent_two p _ hp hq, ih]
    push_cast; ring

/-- the weights of one line: 9 and 16 out of 25 -/
noncomputable def line : Fin 2 → ℝ := ![9 / 25, 16 / 25]
theorem line_sum : ∑ i, line i = 1 := by simp [line, Fin.sum_univ_two]; norm_num

/-- **The area of a cut crossed by `n` lines is `n` times the area of one line.** -/
theorem area_counts_lines (n : ℕ) :
    ent (fun x : Fin n → Fin 2 => ∏ k, line (x k)) = n * ent line := ent_many line line_sum n
end Glue
#print axioms Glue.crossings_even
#print axioms Glue.ent_two
#print axioms Glue.ent_many
#print axioms Glue.area_counts_lines
