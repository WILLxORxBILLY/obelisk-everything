import Mathlib.Basic.Complex.Basic
import Mathlib.Data.Matrix.Mul
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.Abel
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Push

set_option autoImplicit false

open scoped BigOperators

/-!
# Strictly local operators in the periodic Kramers–Wannier commutant

Work in the product basis diagonalizing the on-site spin flips. Bits record
negative eigenvalues and their sum modulo two records the global parity.
The defect is specified by its finite-volume fusion identities and, for the
sharp result, its all-plus column. This is a theorem on the bare spin
Hilbert space about individually commuting operators; it is not a no-go for
translation sums of noncommuting densities or for gauging on an enlarged space.
-/

namespace KramersWannier

abbrev Spin (ι : Type*) := ι → ZMod 2
abbrev Op (ι : Type*) := Matrix (Spin ι) (Spin ι) ℂ

section General

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- The parity-even basis vectors. -/
def EvenSpin (x : Spin ι) : Prop := ∑ i, x i = 0

instance (x : Spin ι) : Decidable (EvenSpin x) := by
  unfold EvenSpin
  infer_instance

/-- The basis permutation that moves the bit at `i` to `r i`. -/
def shift (r : Equiv.Perm ι) : Equiv.Perm (Spin ι) where
  toFun x i := x (r.symm i)
  invFun x i := x (r i)
  left_inv x := by ext i; simp
  right_inv x := by ext i; simp

omit [DecidableEq ι] in
theorem even_shift (r : Equiv.Perm ι) (x : Spin ι) :
    EvenSpin (shift r x) ↔ EvenSpin x := by
  unfold EvenSpin
  change (∑ i, x (r.symm i)) = 0 ↔ (∑ i, x i) = 0
  rw [r.symm.sum_comp]

/-- Exactly the entrywise conditions for a tensor factor times the identity
on its complement: off-support bits must match, and matching exterior bits
can be changed jointly with no effect on the matrix element. -/
structure Local (s : Set ι) (A : Op ι) : Prop where
  zero_out {x y : Spin ι} (i : ι) : i ∉ s → x i ≠ y i → A x y = 0
  congr {x y u v : Spin ι} :
    (∀ i ∈ s, x i = u i) → (∀ i ∈ s, y i = v i) →
    (∀ i ∉ s, x i = y i) → (∀ i ∉ s, u i = v i) → A x y = A u v

omit [Fintype ι] [DecidableEq ι] in
lemma Local.mono {s t : Set ι} {A : Op ι} (h : Local s A) (hst : s ⊆ t) :
    Local t A where
  zero_out i hi hxy := h.zero_out i (fun his => hi (hst his)) hxy
  congr {x y u v} hx hy hxy huv := by
    classical
    by_cases hout : ∀ i ∉ s, x i = y i
    · refine h.congr (fun i hi => hx i (hst hi)) (fun i hi => hy i (hst hi)) hout ?_
      intro i hi
      by_cases hit : i ∈ t
      · exact (hx i hit).symm.trans ((hout i hi).trans (hy i hit))
      · exact huv i hit
    · push Not at hout
      obtain ⟨i, hi, hne⟩ := hout
      have hit : i ∈ t := by
        by_contra hn; exact hne (hxy i hn)
      rw [h.zero_out i hi hne, h.zero_out i hi (by rwa [← hx i hit, ← hy i hit])]

omit [Fintype ι] [DecidableEq ι] in
lemma Local.sub {s : Set ι} {A B : Op ι} (hA : Local s A) (hB : Local s B) :
    Local s (A - B) where
  zero_out i hi hxy := by simp [hA.zero_out i hi hxy, hB.zero_out i hi hxy]
  congr hx hy hxy huv := congrArg₂ (· - ·) (hA.congr hx hy hxy huv) (hB.congr hx hy hxy huv)

omit [Fintype ι] [DecidableEq ι] in
lemma Local.shift {s : Set ι} {A : Op ι} (h : Local s A) (r : Equiv.Perm ι) :
    Local (r ⁻¹' s) (fun x y => A (shift r x) (shift r y)) where
  zero_out {x y} i hi hxy := h.zero_out (r i) hi (by
    change x (r.symm (r i)) ≠ y (r.symm (r i))
    simpa using hxy)
  congr hx hy hxy huv := h.congr
    (fun i hi => hx (r.symm i) (by simpa using hi))
    (fun i hi => hy (r.symm i) (by simpa using hi))
    (fun i hi => hxy (r.symm i) (by simpa using hi))
    (fun i hi => huv (r.symm i) (by simpa using hi))

private lemma even_update (y : Spin ι) (j : ι) :
    EvenSpin (Function.update y j (-(∑ i ∈ Finset.univ.erase j, y i))) := by
  unfold EvenSpin
  rw [← Finset.sum_erase_add _ _ (Finset.mem_univ j), Function.update_self]
  have hsum : (∑ i ∈ Finset.univ.erase j,
      Function.update y j (-(∑ k ∈ Finset.univ.erase j, y k)) i) =
      ∑ i ∈ Finset.univ.erase j, y i := by
    apply Finset.sum_congr rfl
    intro i hi
    exact Function.update_of_ne (Finset.ne_of_mem_erase hi) _ _
  rw [hsum, add_neg_cancel]

/-- A proper-support matrix is determined by its even input columns.
One omitted site can always be adjusted to fix the parity. -/
theorem Local.eq_zero_of_even_columns {s : Set ι} {B : Op ι} (hB : Local s B)
    (j : ι) (hj : j ∉ s) (he : ∀ x y, EvenSpin y → B x y = 0) : B = 0 := by
  classical
  ext x y
  by_cases hout : ∀ i ∉ s, x i = y i
  · let b : ZMod 2 := -(∑ i ∈ Finset.univ.erase j, y i)
    let u := Function.update x j b
    let v := Function.update y j b
    have huv : ∀ i ∉ s, u i = v i := by
      intro i hi
      by_cases hij : i = j
      · subst i; simp [u, v]
      · simpa [u, v, Function.update_of_ne hij] using hout i hi
    have hne (i : ι) (hi : i ∈ s) : i ≠ j := fun hij => hj (hij ▸ hi)
    rw [hB.congr (u := u) (v := v)
      (fun i hi => (Function.update_of_ne (hne i hi) _ _).symm)
      (fun i hi => (Function.update_of_ne (hne i hi) _ _).symm) hout huv]
    exact he u v (even_update y j)
  · push Not at hout
    obtain ⟨i, hi, hxy⟩ := hout
    exact hB.zero_out i hi hxy

/-- In the spin-flip eigenbasis, the KW defect kills odd input columns and
its square acts as twice the one-site translation on even inputs (zero on odd).
These are the finite periodic bare-chain identities used below. -/
structure Fusion (r : Equiv.Perm ι) (D : Op ι) : Prop where
  odd_column : ∀ x y, ¬ EvenSpin y → D x y = 0
  square : ∀ x y, (D * D) x y = if EvenSpin y ∧ x = shift r y then 2 else 0

lemma Commute.even_row_odd_column {r : Equiv.Perm ι} {A D : Op ι}
    (hD : Fusion r D) (h : Commute A D) {u y : Spin ι} (hu : EvenSpin u)
    (hy : ¬ EvenSpin y) : A u y = 0 := by
  classical
  have hDA : (D * A) = A * D := h.eq.symm
  have hzero : ∀ x, (D * A) x y = 0 := by
    intro x
    rw [hDA, Matrix.mul_apply]
    simp [hD.odd_column _ _ hy]
  have hz : ((D * D) * A) (shift r u) y = 0 := by
    rw [mul_assoc, Matrix.mul_apply]
    simp [hzero]
  rw [Matrix.mul_apply] at hz
  simp_rw [hD.square] at hz
  have hs (z : Spin ι) : (EvenSpin z ∧ shift r u = shift r z) ↔ z = u := by
    constructor
    · exact fun hz' => (Equiv.injective (shift r) hz'.2).symm
    · rintro rfl; exact ⟨hu, rfl⟩
  simp only [hs, ite_mul, zero_mul, Finset.sum_ite_eq', Finset.mem_univ, ite_true] at hz
  exact (mul_eq_zero.mp hz).resolve_left (by norm_num)

/-- The square identity forces the other parity block to vanish too. -/
lemma Commute.odd_row_even_column {r : Equiv.Perm ι} {A D : Op ι}
    (hD : Fusion r D) (h : Commute A D) {u y : Spin ι} (hu : ¬ EvenSpin u)
    (hy : EvenSpin y) : A u y = 0 := by
  classical
  have heq := congrArg (fun M : Op ι => M u ((shift r).symm y))
    (h.mul_right h).eq
  simp only [Matrix.mul_apply, hD.square] at heq
  have hyv : EvenSpin ((shift r).symm y) :=
    (even_shift r ((shift r).symm y)).mp (by simpa using hy)
  have hz (z : Spin ι) : ¬ (EvenSpin z ∧ u = shift r z) := by
    rintro ⟨hz, he⟩
    exact hu (he ▸ (even_shift r z).mpr hz)
  simp only [hyv, true_and, Equiv.apply_symm_apply, mul_ite, mul_zero,
    Finset.sum_ite_eq', Finset.mem_univ, ite_true, hz, ite_false, zero_mul,
    Finset.sum_const_zero] at heq
  exact (mul_eq_zero.mp heq).resolve_right (by norm_num)

/-- Entrywise version of translation invariance on even input columns. -/
theorem even_translation {r : Equiv.Perm ι} {A D : Op ι}
    (hD : Fusion r D) (h : Commute A D) (x y : Spin ι) (hy : EvenSpin y) :
    A x y = A (shift r x) (shift r y) := by
  classical
  by_cases hx : EvenSpin x
  · have heq := congrArg (fun M : Op ι => M (shift r x) y) (h.mul_right h).eq
    simp only [Matrix.mul_apply, hD.square] at heq
    have hs (z : Spin ι) : (EvenSpin z ∧ shift r x = shift r z) ↔ z = x := by
      constructor
      · exact fun hz => (Equiv.injective (shift r) hz.2).symm
      · rintro rfl; exact ⟨hx, rfl⟩
    simp only [hy, true_and, hs, mul_ite, ite_mul, mul_zero, zero_mul,
      Finset.sum_ite_eq', Finset.mem_univ, ite_true] at heq
    exact mul_left_cancel₀ (by norm_num : (2 : ℂ) ≠ 0)
      (by simpa only [mul_comm] using heq.symm)
  · rw [Commute.odd_row_even_column hD h hx hy,
      Commute.odd_row_even_column hD h (fun hx' => hx ((even_shift r x).mp hx'))
        ((even_shift r y).mpr hy)]

/-- If the support and its one-site translate jointly omit a site, the even
column identity upgrades to an identity on the full spin Hilbert space. -/
theorem full_translation {r : Equiv.Perm ι} {A D : Op ι} {s : Set ι}
    (hD : Fusion r D) (h : Commute A D) (hA : Local s A)
    (j : ι) (hj : j ∉ s) (hrj : r j ∉ s) (x y : Spin ι) :
    A x y = A (shift r x) (shift r y) := by
  let B : Op ι := fun x y => A (shift r x) (shift r y)
  have hB : Local (s ∪ r ⁻¹' s) (A - B) :=
    (hA.mono Set.subset_union_left).sub ((hA.shift r).mono Set.subset_union_right)
  have hz := hB.eq_zero_of_even_columns j (fun hj' => hj'.elim hj hrj) (by
    intro u v hv
    exact sub_eq_zero.mpr (even_translation hD h u v hv))
  exact sub_eq_zero.mp (congrArg (fun M : Op ι => M x y) hz)

/-- A forward orbit, expressed as repeated application of the site permutation. -/
def ReachesAll (r : Equiv.Perm ι) : Prop :=
  ∀ i j : ι, ∃ n : ℕ, (r : ι → ι)^[n] i = j

omit [Fintype ι] [DecidableEq ι] in
private lemma shift_iterate_bit (r : Equiv.Perm ι) (n : ℕ) (x : Spin ι) (i : ι) :
    (shift r : Spin ι → Spin ι)^[n] x ((r : ι → ι)^[n] i) = x i := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [Function.iterate_succ_apply', Function.iterate_succ_apply']
    simpa [shift] using ih

private lemma diagonal_constant {A : Op ι}
    (hdiag : ∀ (x y : Spin ι) (i : ι), (∀ k, k ≠ i → x k = y k) → A x x = A y y)
    (x y : Spin ι) : A x x = A y y := by
  let mix (t : Finset ι) : Spin ι := fun i => if i ∈ t then x i else y i
  have hmix : ∀ t : Finset ι, A (mix t) (mix t) = A y y := by
    intro t
    induction t using Finset.induction_on with
    | empty => simp [mix]
    | insert i t _ ih =>
      rw [hdiag (mix (insert i t)) (mix t) i (by
        intro k hk; simp [mix, Finset.mem_insert, hk]), ih]
  simpa [mix] using hmix Finset.univ

/-- An operator invariant under a transitive site shift and missing even one
site is scalar. -/
theorem scalar_of_translation {r : Equiv.Perm ι} {A : Op ι} {s : Set ι}
    (hr : ReachesAll r) (hA : Local s A) (j : ι) (hj : j ∉ s)
    (hT : ∀ x y, A x y = A (shift r x) (shift r y)) :
    ∃ c : ℂ, A = c • (1 : Op ι) := by
  classical
  have hiter (n : ℕ) (x y : Spin ι) :
      A x y = A ((shift r : Spin ι → Spin ι)^[n] x) ((shift r : Spin ι → Spin ι)^[n] y) := by
    induction n with
    | zero => rfl
    | succ n ih => rw [Function.iterate_succ_apply', Function.iterate_succ_apply', ← hT, ← ih]
  have hdiag : ∀ (x y : Spin ι) (i : ι), (∀ k, k ≠ i → x k = y k) → A x x = A y y := by
    intro x y i hxy
    obtain ⟨n, hn⟩ := hr i j
    rw [hiter n x x, hiter n y y]
    refine hA.congr (fun k hk => ?_) (fun k hk => ?_) (fun _ _ => rfl) (fun _ _ => rfl) <;>
      obtain ⟨l, rfl⟩ := (r.surjective.iterate n) k
    all_goals
      rw [shift_iterate_bit, shift_iterate_bit]
      exact hxy l (fun hl => hj (by rwa [hl, hn] at hk))
  refine ⟨A (fun _ => 0) (fun _ => 0), ?_⟩
  ext x y
  by_cases hxy : x = y
  · subst y
    simpa using diagonal_constant hdiag x (fun _ => 0)
  · have hd : ∃ i, x i ≠ y i := by
      by_contra! he
      exact hxy (funext he)
    obtain ⟨i, hi⟩ := hd
    obtain ⟨n, hn⟩ := hr i j
    have hne : (shift r : Spin ι → Spin ι)^[n] x j ≠ (shift r : Spin ι → Spin ι)^[n] y j := by
      rw [← hn, shift_iterate_bit, shift_iterate_bit]
      exact hi
    simpa [Matrix.one_apply, hxy] using (hiter n x y).trans (hA.zero_out j hj hne)

/-- The full-space parity-even projector, written in the spin-flip basis. -/
def evenProjector : Op ι := fun x y => if x = y ∧ EvenSpin y then 1 else 0

/-- The parity projector is a commuting operator beyond the local no-go. -/
theorem evenProjector_commutes {r : Equiv.Perm ι} {D : Op ι} (hD : Fusion r D) :
    Commute evenProjector D := by
  show evenProjector * D = D * evenProjector
  ext x y
  simp only [Matrix.mul_apply, evenProjector]
  by_cases hx : EvenSpin x <;> by_cases hy : EvenSpin y
  · have hzx (z : Spin ι) : (x = z ∧ EvenSpin z) ↔ x = z := by
      constructor
      · exact And.left
      · rintro rfl; exact ⟨rfl, hx⟩
    simp only [hzx, hy, and_true, ite_mul, mul_ite, one_mul, zero_mul, mul_one, mul_zero,
      Finset.sum_ite_eq, Finset.sum_ite_eq', Finset.mem_univ, ite_true]
  · simp [hy, hD.odd_column _ _ hy]
  · have hzx (z : Spin ι) : ¬ (x = z ∧ EvenSpin z) := fun ⟨he, hz⟩ => hx (he ▸ hz)
    have hxy := Commute.odd_row_even_column hD (Commute.refl D) hx hy
    simp [hzx, hy, mul_ite, hxy]
  · simp [hy, hD.odd_column _ _ hy]

omit [DecidableEq ι] in
private lemma even_zero_spin : EvenSpin (0 : Spin ι) := by simp [EvenSpin]

private lemma odd_single_spin (j : ι) : ¬ EvenSpin (Pi.single j 1 : Spin ι) := by
  simp [EvenSpin]

/-- The parity projector has genuine full support, and in particular is not scalar. -/
theorem evenProjector_not_local {s : Set ι} (j : ι) (hj : j ∉ s) :
    ¬ Local s (evenProjector : Op ι) := by
  intro h
  have hsame (i : ι) (hi : i ∈ s) : (0 : Spin ι) i = (Pi.single j 1 : Spin ι) i := by
    have hne : i ≠ j := fun he => hj (he ▸ hi)
    simp [Pi.single_eq_of_ne hne]
  have he := h.congr hsame hsame (fun _ _ => rfl) (fun _ _ => rfl)
  simp [evenProjector, even_zero_spin, odd_single_spin j] at he

omit [DecidableEq ι] in
private lemma scalar_local (s : Set ι) (c : ℂ) : Local s (c • (1 : Op ι)) where
  zero_out i _ hxy := by
    have hne : _ ≠ _ := fun he => hxy (congrFun he i)
    simp [hne]
  congr {x y u v} hx hy hxy huv := by
    classical
    have he : x = y ↔ u = v := by
      constructor <;> intro h <;> funext i <;> by_cases hi : i ∈ s
      · rw [← hx i hi, ← hy i hi, h]
      · exact huv i hi
      · rw [hx i hi, hy i hi, h]
      · exact hxy i hi
    simp only [Matrix.smul_apply, Matrix.one_apply, he]

theorem evenProjector_nonscalar (j : ι) :
    ¬ ∃ c : ℂ, (evenProjector : Op ι) = c • (1 : Op ι) := by
  rintro ⟨c, hc⟩
  exact evenProjector_not_local (s := ∅) j (by simp) (hc ▸ scalar_local ∅ c)

/-- If the all-plus input column has no zeros on even rows, the support bound
improves to *any* proper subset. This extra hypothesis is not part of `Fusion`.
The full-support parity projector shows sharpness at this stronger threshold. -/
theorem scalar_of_proper_support {r : Equiv.Perm ι} {A D : Op ι} {s : Set ι}
    (hr : ReachesAll r) (hD : Fusion r D) (h : Commute A D) (hA : Local s A)
    (j : ι) (hj : j ∉ s)
    (hcolumn : ∀ x, EvenSpin x → D x 0 ≠ 0) :
    ∃ c : ℂ, A = c • (1 : Op ι) := by
  classical
  have hiter (n : ℕ) (x y : Spin ι) (hy : EvenSpin y) :
      EvenSpin ((shift r : Spin ι → Spin ι)^[n] y) ∧
      A x y = A ((shift r : Spin ι → Spin ι)^[n] x) ((shift r : Spin ι → Spin ι)^[n] y) := by
    induction n with
    | zero => exact ⟨hy, rfl⟩
    | succ n ih =>
      rw [Function.iterate_succ_apply', Function.iterate_succ_apply']
      exact ⟨(even_shift r _).mpr ih.1, ih.2.trans (even_translation hD h _ _ ih.1)⟩
  have hcol (x y : Spin ι) (hy : EvenSpin y) (hxy : x ≠ y) : A x y = 0 := by
    obtain ⟨i, hi⟩ : ∃ i, x i ≠ y i := by
      by_contra! he; exact hxy (funext he)
    obtain ⟨n, hn⟩ := hr i j
    apply (hiter n x y hy).2.trans (hA.zero_out j hj ?_)
    rw [← hn, shift_iterate_bit, shift_iterate_bit]
    exact hi
  have hrow (x y : Spin ι) (hx : EvenSpin x) (hxy : x ≠ y) : A x y = 0 := by
    by_cases hy : EvenSpin y
    · exact hcol x y hy hxy
    · exact Commute.even_row_odd_column hD h hx hy
  let c := A 0 0
  have hdiag (x : Spin ι) (hx : EvenSpin x) : A x x = c := by
    have he := congrArg (fun M : Op ι => M x 0) h.eq
    rw [Matrix.mul_apply, Matrix.mul_apply,
      Finset.sum_eq_single x (fun y _ hy => by rw [hrow x y hx (Ne.symm hy), zero_mul])
        (fun hx' => (hx' (Finset.mem_univ _)).elim),
      Finset.sum_eq_single 0 (fun y _ hy => by rw [hcol y 0 even_zero_spin hy, mul_zero])
        (fun hy' => (hy' (Finset.mem_univ _)).elim)] at he
    exact mul_right_cancel₀ (hcolumn x hx) (he.trans (mul_comm _ _))
  refine ⟨c, sub_eq_zero.mp ((hA.sub (scalar_local s c)).eq_zero_of_even_columns j hj ?_)⟩
  intro x y hy
  by_cases he : x = y
  · subst y; simp [hdiag x hy]
  · simp [he, hcol x y hy he]

/-- Entrywise KW interchange `D X_i = (Z_i Z_{r i}) D`.
In the spin-flip basis the bond flips the two indicated bits. -/
def BondDuality (r : Equiv.Perm ι) (D : Op ι) : Prop :=
  ∀ (i : ι) (x y : Spin ι),
    D (x + (Pi.single i 1 - Pi.single (r i) 1)) y =
      (if y i = 0 then (1 : ℂ) else -1) * D x y

/-- The bond relation forces a nonvanishing even block: adjacent-pair flips
connect the whole even sector, and the fusion square excludes a zero column. -/
theorem dense_even_of_bondDuality {r : Equiv.Perm ι} {D : Op ι}
    (hr : ReachesAll r) (hD : Fusion r D) (hb : BondDuality r D)
    (x y : Spin ι) (hx : EvenSpin x) (hy : EvenSpin y) : D x y ≠ 0 := by
  classical
  let e (i : ι) : Spin ι := Pi.single i 1
  let p (i j : ι) : Spin ι := e i - e j
  have hstep (i : ι) (z : Spin ι) (hz : D z y = 0) : D (z + p i (r i)) y = 0 :=
    (hb i z y).trans (by rw [hz, mul_zero])
  have hpair (i j : ι) (z : Spin ι) (hz : D z y = 0) : D (z + p i j) y = 0 := by
    obtain ⟨n, hn⟩ := hr i j
    rw [← hn]
    clear hn j
    induction n with
    | zero => simpa [p] using hz
    | succ n ih =>
      rw [Function.iterate_succ_apply']
      let k := (r : ι → ι)^[n] i
      have he : z + p i (r k) = (z + p i k) + p k (r k) := by dsimp [p]; abel
      rw [he]
      exact hstep k (z + p i k) ih
  intro hz
  have hall (w : Spin ι) (hw : EvenSpin w) : D w y = 0 := by
    by_cases hi : Nonempty ι
    · let j : ι := Classical.choice hi
      let a : Spin ι := w - x
      have ha : (∑ i, a i) = 0 := by
        change (∑ i, (w i - x i)) = 0
        rw [Finset.sum_sub_distrib, hw, hx, sub_zero]
      have hsum : (∑ i, a i • p i j) = a := by
        ext k
        simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, p, e, Pi.sub_apply, mul_sub]
        rw [Finset.sum_sub_distrib]
        simp only [Pi.single_apply, mul_ite, mul_one, mul_zero, Finset.sum_ite_eq,
          Finset.mem_univ, ite_true]
        by_cases hkj : k = j <;> simp [hkj, ha]
      have hprop (t : Finset ι) : D (x + ∑ i ∈ t, a i • p i j) y = 0 := by
        induction t using Finset.induction_on with
        | empty => simpa using hz
        | insert i t hit ih =>
          rw [Finset.sum_insert hit, add_comm (a i • p i j), ← add_assoc]
          rcases (show ∀ b : ZMod 2, b = 0 ∨ b = 1 by decide) (a i) with h0 | h1
          · simpa [h0] using ih
          · simpa [h1] using hpair i j _ ih
      have he : x + a = w := by dsimp [a]; abel
      rw [← he, ← hsum]
      exact hprop Finset.univ
    · have he : w = x := funext fun i => (hi ⟨i⟩).elim
      rwa [he]
  have hcol (z : Spin ι) : D z y = 0 := by
    by_cases hz' : EvenSpin z
    · exact hall z hz'
    · exact Commute.odd_row_even_column hD (Commute.refl D) hz' hy
  have he := hD.square (shift r y) y
  simp [Matrix.mul_apply, hcol, hy] at he

end General

section Periodic

/-- Sites are residues modulo the chain length; the shift is addition by one. -/
def cyclicShift (L : ℕ) : Equiv.Perm (ZMod L) := Equiv.addRight 1

private lemma cyclic_iterate {L : ℕ} (n : ℕ) (i : ZMod L) :
    (cyclicShift L : ZMod L → ZMod L)^[n] i = i + (n : ZMod L) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Function.iterate_succ_apply', ih, Nat.cast_succ]
    exact add_assoc _ _ _

lemma cyclic_reaches_all (L : ℕ) [NeZero L] : ReachesAll (cyclicShift L) := by
  intro i j
  refine ⟨(j - i).val, ?_⟩
  rw [cyclic_iterate, ZMod.natCast_zmod_val]
  abel

/-- A forward interval of length `len`, with the endpoint excluded. -/
def interval (L : ℕ) (a : ZMod L) (len : ℕ) : Set (ZMod L) :=
  {i | ∃ k : ℕ, k < len ∧ i = a + (k : ZMod L)}

private lemma outside_interval {L len n : ℕ} (a : ZMod L) (hlen : len ≤ n)
    (hn : n < L) : a + (n : ZMod L) ∉ interval L a len := by
  rintro ⟨k, hk, he⟩
  have he' := congrArg ZMod.val (add_left_cancel he)
  rw [ZMod.val_natCast_of_lt hn, ZMod.val_natCast_of_lt (lt_of_lt_of_le hk (hlen.trans hn.le))] at he'
  omega

/-- Finite periodic bare-chain no-go: every operator commuting with a KW
matrix and supported on an interval of at most `L - 2` sites is scalar.
The cyclic support and the tensor-product locality conditions are explicit. -/
theorem periodic_local_commutant (L : ℕ) [NeZero L] (hL : 2 ≤ L)
    (a : ZMod L) (len : ℕ) (hlen : len ≤ L - 2) {A D : Op (ZMod L)}
    (hD : Fusion (cyclicShift L) D) (hcomm : Commute A D)
    (hA : Local (interval L a len) A) : ∃ c : ℂ, A = c • (1 : Op (ZMod L)) := by
  let j := a + (len : ZMod L)
  have hj : j ∉ interval L a len := outside_interval a le_rfl (by omega)
  have he : cyclicShift L j = a + ((len + 1 : ℕ) : ZMod L) := by
    change (a + (len : ZMod L)) + 1 = _
    push_cast
    exact add_assoc _ _ _
  have hrj : cyclicShift L j ∉ interval L a len := by
    rw [he]
    exact outside_interval a (by omega) (by omega)
  exact scalar_of_translation (cyclic_reaches_all L) hA j hj
    (full_translation hD hcomm hA j hj hrj)

/-- The sharp periodic result. The choice of orientation of the ring is absorbed
by labelling the sites so that the shift is addition by one. -/
theorem periodic_proper_support (L : ℕ) [NeZero L]
    {A D : Op (ZMod L)} {s : Set (ZMod L)} (j : ZMod L) (hj : j ∉ s)
    (hD : Fusion (cyclicShift L) D) (hcomm : Commute A D) (hA : Local s A)
    (hcolumn : ∀ x, EvenSpin x → D x 0 ≠ 0) : ∃ c : ℂ, A = c • (1 : Op (ZMod L)) :=
  scalar_of_proper_support (cyclic_reaches_all L) hD hcomm hA j hj hcolumn

/-- For the KW interchange relation, any proper support forces a scalar.
The nonscalar even projector commutes with the defect and needs full support. -/
theorem periodic_bond_proper_support (L : ℕ) [NeZero L]
    {A D : Op (ZMod L)} {s : Set (ZMod L)} (j : ZMod L) (hj : j ∉ s)
    (hD : Fusion (cyclicShift L) D) (hb : BondDuality (cyclicShift L) D)
    (hcomm : Commute A D) (hA : Local s A) : ∃ c : ℂ, A = c • (1 : Op (ZMod L)) :=
  periodic_proper_support L j hj hD hcomm hA
    (fun x hx => dense_even_of_bondDuality (cyclic_reaches_all L) hD hb x 0 hx even_zero_spin)

end Periodic

end KramersWannier

#print axioms KramersWannier.periodic_local_commutant
#print axioms KramersWannier.periodic_proper_support
#print axioms KramersWannier.periodic_bond_proper_support
#print axioms KramersWannier.evenProjector_commutes
#print axioms KramersWannier.evenProjector_nonscalar


#print axioms KramersWannier.even_shift
#print axioms KramersWannier.Local.mono
#print axioms KramersWannier.Local.sub
#print axioms KramersWannier.Local.shift
#print axioms KramersWannier.Local.eq_zero_of_even_columns
#print axioms KramersWannier.Commute.even_row_odd_column
#print axioms KramersWannier.Commute.odd_row_even_column
#print axioms KramersWannier.even_translation
#print axioms KramersWannier.full_translation
#print axioms KramersWannier.scalar_of_translation
#print axioms KramersWannier.evenProjector_commutes
#print axioms KramersWannier.evenProjector_not_local
#print axioms KramersWannier.evenProjector_nonscalar
#print axioms KramersWannier.scalar_of_proper_support
#print axioms KramersWannier.dense_even_of_bondDuality
#print axioms KramersWannier.cyclic_reaches_all
#print axioms KramersWannier.periodic_local_commutant
#print axioms KramersWannier.periodic_proper_support
#print axioms KramersWannier.periodic_bond_proper_support
