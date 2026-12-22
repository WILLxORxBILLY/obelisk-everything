module

public import Circuits

/-! Proofs of the Hamiltonian statements.

A zero gate is an unused product: both factors are the zero affine form, the
wire is zero, and the output coefficient is zero. Padding with zero gates does
not change the computed function.
-/

@[expose] public section
noncomputable section

open SinkTwo Nine.Target
namespace Hamiltonian

/-- Forget the last wire. -/
def cutSucc {s : ℕ} : V 12 (s + 1) →+ V 12 s where
  toFun w := (w.1, fun i => w.2 i.castSucc)
  map_add' x y := by
    apply Prod.ext
    · rfl
    · funext i; rfl
  map_zero' := by
    apply Prod.ext
    · rfl
    · funext i; rfl

/-- Append one unused zero product. -/
def padZero {s : ℕ} (D : Dag 12 s) : Dag 12 (s + 1) where
  row := Fin.snoc (fun i => (D.row i).comp cutSucc) 0
  d := Fin.snoc D.d 0
  p := D.p
  b := Fin.snoc D.b 0
  e := D.e
  run x := Fin.snoc (D.run x) 0
  tri := by
    intro i x y z h
    induction i using Fin.lastCases with
    | last => simp [Fin.snoc_last, AddMonoidHom.zero_apply]
    | cast j =>
      simp only [Fin.snoc_castSucc, AddMonoidHom.comp_apply]
      exact D.tri j x _ _ fun i hi => h i.castSucc (Fin.castSucc_lt_castSucc_iff.mpr hi)
  ok := by
    intro x i
    have q : cutSucc (x, Fin.snoc (D.run x) (0 : K)) = (x, D.run x) := by
      apply Prod.ext
      · rfl
      · funext j
        simp [cutSucc, Fin.snoc_castSucc]
    induction i using Fin.lastCases with
    | last =>
      simp [Fin.snoc_last, AddMonoidHom.zero_apply, Prod.fst_zero,
        Prod.snd_zero, mul_zero]
    | cast j =>
      simp only [Fin.snoc_castSucc, AddMonoidHom.comp_apply, q]
      exact D.ok x j

lemma dot_snoc_zero {s : ℕ} (b y : Fin s → K) :
    dot (Fin.snoc b (0 : K)) (Fin.snoc y 0) = dot b y := by
  unfold dot
  rw [Fin.sum_univ_castSucc]
  simp [Fin.snoc_castSucc, Fin.snoc_last, mul_zero]

lemma padZero_value {s : ℕ} (D : Dag 12 s) (x : X 12) :
    (padZero D).e + (padZero D).base 0 (x, (padZero D).run x) =
      D.e + D.base 0 (x, D.run x) := by
  unfold Dag.base
  simp only [padZero]
  rw [dot_snoc_zero]

lemma pad_cut {s : ℕ} (D : Dag 12 s) (x : X 12) :
    cutSucc (x, (padZero D).run x) = (x, D.run x) := by
  apply Prod.ext
  · rfl
  · funext j
    simp [cutSucc, padZero, Fin.snoc_castSucc]

/-- A scalar affine output cannot compute the cycle sum with at most eight products. -/
theorem noEight {s : ℕ} (hs : s ≤ 8) (D : Dag 12 s)
    (hc : ∀ x, D.e + D.base 0 (x, D.run x) = hc4 x) : False := by
  suffices ∀ k (s : ℕ) (D : Dag 12 s), s + k = 8 →
      (∀ x, D.e + D.base 0 (x, D.run x) = hc4 x) → False by
    exact this (8 - s) s D (by omega) hc
  intro k
  induction k with
  | zero =>
    intro s D hk hc
    have : s = 8 := by omega
    subst this
    exact Nine.Target.noEight D hc
  | succ k ih =>
    intro s D hk hc
    exact ih (s + 1) (padZero D) (by omega) fun x => (padZero_value D x).trans (hc x)

/-- Even unrestricted decoding of two affine outputs needs at least eight products. -/
theorem noSevenTwo {s : ℕ} (hs : s ≤ 7) (D : Dag 12 s) (out : V 12 s →+ Pair)
    (bias : Pair) (f : Pair → K)
    (h : ∀ x, f (out (x, D.run x) + bias) = hc4 x) : False := by
  suffices ∀ k (s : ℕ) (D : Dag 12 s) (out : V 12 s →+ Pair), s + k = 7 →
      (∀ x, f (out (x, D.run x) + bias) = hc4 x) → False by
    exact this (7 - s) s D out (by omega) h
  intro k
  induction k with
  | zero =>
    intro s D out hk h
    have : s = 7 := by omega
    subst this
    exact Nine.Target.noSevenTwo D out bias f h
  | succ k ih =>
    intro s D out hk h
    refine ih (s + 1) (padZero D) (out.comp cutSucc) (by omega) fun x => ?_
    rw [AddMonoidHom.comp_apply, pad_cut D x]
    exact h x

/-- A working nine-product circuit for `sample`, which is not the cycle sum. -/
theorem nine_gate_witness :
    ∃ D : Dag 12 9,
      (∀ x, D.e + D.base 0 (x, D.run x) = sample x) ∧ ∃ x, sample x ≠ hc4 x :=
  ⟨nine, nine_value, 0, by decide +kernel⟩

/-- A fifteen-product realization of the target itself. -/
theorem hc4_upper : ∃ D : Dag 12 15, ∀ x, D.e + D.base 0 (x, D.run x) = hc4 x :=
  ⟨fifteen, fifteen_value⟩

end Hamiltonian
