import Mathlib.Topology.Instances.Matrix
import Polar

/- A finite span bound independent of the dimension or semisimplicity of the
ambient algebra. Number the n crossing generators 0, ..., n-1. Thus there
are n+1 strands. The values of g outside the active range play no role. -/
set_option autoImplicit false
noncomputable section
namespace Hecke

variable {A : Type*} [Ring A] [Algebra ℂ A] (g : ℕ → A)
variable {a b : ℂ} {n : ℕ}

structure Rules (a b : ℂ) (n : ℕ) : Prop where
  quad : ∀ i, i < n → g i * g i = a • g i + b • (1 : A)
  braid : ∀ i, i+1 < n → g i * g (i+1) * g i = g (i+1) * g i * g (i+1)
  far : ∀ i j, i+1 < j → j < n → g i * g j = g j * g i

theorem restrict (r : Rules g a b (n+1)) : Rules g a b n where
  quad i h := r.quad i (by omega)
  braid i h := r.braid i (by omega)
  far i j h k := r.far i j h (by omega)

omit [Algebra ℂ A] in
def tail (n j : ℕ) : A :=
  if j < n then tail n (j+1) * g j else 1
termination_by n-j

omit [Algebra ℂ A] in
theorem step {j : ℕ} (h : j < n) : tail g n j = tail g n (j+1) * g j := by
  rw [tail,ite_eq_left h]

omit [Algebra ℂ A] in
@[simp] theorem endTail (n : ℕ) : tail g n n = 1 := by
  rw [tail,ite_eq_right (lt_irrefl n)]

theorem farRight (r : Rules g a b n) (i j : ℕ) (h : i+1 < j) :
    tail g n j * g i = g i * tail g n j := by
  by_cases lt : j < n
  · rw [step g lt,mul_assoc,← r.far i j h lt,← mul_assoc,
        farRight r i (j+1) (by omega),mul_assoc]
  · rw [tail,ite_eq_right lt,one_mul,mul_one]
termination_by n-j

theorem slide (r : Rules g a b n) (i j : ℕ) (h : j ≤ i) (k : i+1 < n) :
    tail g n j * g (i+1) = g i * tail g n j := by
  rcases h.eq_or_lt with e|lt
  · subst j
    rw [step g (show i < n by omega),step g k,mul_assoc,mul_assoc,
        ← mul_assoc (g (i+1)),← r.braid i k,← mul_assoc,← mul_assoc,farRight g r i (i+1+1) (by omega)]
    simp only [mul_assoc]
  · rw [step g (show j < n by omega),mul_assoc,r.far j (i+1) (by omega) k,
        ← mul_assoc,slide r i (j+1) lt k,mul_assoc]
termination_by n-j

open scoped Classical
def bank : ℕ → Finset A
  | 0 => {1}
  | k+1 => ((bank k) ×ˢ (Finset.range (k+2))).image
        (fun p => p.1 * tail g (k+1) p.2)

def space (n : ℕ) : Submodule ℂ A := Submodule.span ℂ ↑(bank g n)

omit [Algebra ℂ A] in
theorem count (n : ℕ) : (bank g n).card ≤ Nat.factorial (n+1) := by
  induction n with
  | zero => simp [bank]
  | succ k ih =>
    rw [bank]
    apply Finset.card_image_le.trans
    rw [Finset.card_product,Finset.card_range,Nat.factorial_succ (k+1),Nat.mul_comm]
    exact Nat.mul_le_mul_left _ ih

theorem extend {x : A} (hx : x ∈ space g n) (j : ℕ) (hj : j ≤ n+1) :
    x * tail g (n+1) j ∈ space g (n+1) := by
  induction hx using Submodule.span_induction with
  | mem x h =>
    apply Submodule.subset_span
    rw [bank]
    exact Finset.mem_image.mpr ⟨(x,j),Finset.mem_product.mpr
      ⟨h,Finset.mem_range.mpr (by omega)⟩,rfl⟩
  | zero => rw [zero_mul]; exact Submodule.zero_mem _
  | add x y _ _ hx hy =>
    rw [add_mul]
    exact Submodule.add_mem _ hx hy
  | smul c x _ hx =>
    rw [smul_mul_assoc]
    exact Submodule.smul_mem _ c hx

theorem unit (n : ℕ) : (1 : A) ∈ space g n := by
  induction n with
  | zero => exact Submodule.subset_span (by simp [bank])
  | succ n ih => simpa using extend g ih (n+1) le_rfl

/-- Closure by all positive generators, including at a root of unity. -/
theorem closed (r : Rules g a b n) (i : ℕ) (hi : i < n)
    {x : A} (hx : x ∈ space g n) : x * g i ∈ space g n := by
  induction n generalizing x i with
  | zero => omega
  | succ n ih =>
    induction hx using Submodule.span_induction with
    | zero => rw [zero_mul]; exact Submodule.zero_mem _
    | add x y _ _ hx hy =>
      rw [add_mul]
      exact Submodule.add_mem _ hx hy
    | smul c x _ hx =>
      rw [smul_mul_assoc]
      exact Submodule.smul_mem _ c hx
    | mem x hx =>
      rw [bank] at hx
      obtain ⟨⟨y,j⟩,hp,rfl⟩ := Finset.mem_image.mp hx
      obtain ⟨hy,hj⟩ := Finset.mem_product.mp hp
      have hy' : y ∈ space g n := Submodule.subset_span hy
      have hj' : j ≤ n+1 := Nat.lt_succ_iff.mp (Finset.mem_range.mp hj)
      change y * tail g (n+1) j * g i ∈ _
      rw [mul_assoc]
      rcases lt_trichotomy i j with lt|eq|gt
      · by_cases h : i+1 = j
        · subst j
          rw [← step g hi]
          exact extend g hy' i hi.le
        · rw [farRight g r i j (by omega),← mul_assoc]
          exact extend g (ih (restrict g r) i (by omega) hy') j hj'
      · subst j
        have z : tail g (n+1) i * g i =
            a • tail g (n+1) i + b • tail g (n+1) (i+1) := by
          rw [step g hi,mul_assoc,r.quad i hi,mul_add,mul_smul_comm,
            mul_smul_comm,mul_one]
        rw [z,mul_add,mul_smul_comm,mul_smul_comm]
        exact Submodule.add_mem _ (Submodule.smul_mem _ a (extend g hy' i hi.le))
          (Submodule.smul_mem _ b (extend g hy' (i+1) hi))
      · cases i with
        | zero => omega
        | succ i =>
          rw [slide g r i j (by omega) hi,← mul_assoc]
          exact extend g (ih (restrict g r) i (by omega) hy') j hj'

def generated (n : ℕ) : Subalgebra ℂ A := Algebra.adjoin ℂ (g '' Set.Iio n)

theorem upper (r : Rules g a b n) :
    (generated g n).toSubmodule ≤ space g n := by
  intro y hy
  have h : ∀ x ∈ space g n, x * y ∈ space g n := by
    change y ∈ Algebra.adjoin ℂ (g '' Set.Iio n) at hy
    induction hy using Algebra.adjoin_induction with
    | mem y h =>
      obtain ⟨i,hi,rfl⟩ := h
      exact fun _ hx => closed g r i hi hx
    | algebraMap z =>
      intro x hx
      rw [Algebra.algebraMap_eq_smul_one, mul_smul_comm, mul_one]
      exact Submodule.smul_mem _ _ hx
    | add p q _ _ hp hq =>
      intro x hx
      rw [mul_add]
      exact Submodule.add_mem _ (hp x hx) (hq x hx)
    | mul p q _ _ hp hq =>
      intro x hx
      rw [← mul_assoc]
      exact hq _ (hp x hx)
  simpa using h 1 (unit g n)

theorem tail_mem (n j : ℕ) : tail g n j ∈ generated g n := by
  by_cases h : j < n
  · rw [step g h]
    exact Subalgebra.mul_mem _ (tail_mem n (j+1)) (Algebra.subset_adjoin ⟨j,h,rfl⟩)
  · rw [tail,ite_eq_right h]
    exact Subalgebra.one_mem _
termination_by n-j

theorem lower (n : ℕ) : space g n ≤ (generated g n).toSubmodule := by
  induction n with
  | zero =>
    apply Submodule.span_le.mpr
    intro x hx
    have e : x = 1 := by simpa [bank] using hx
    subst x
    exact Subalgebra.one_mem _
  | succ n ih =>
    apply Submodule.span_le.mpr
    intro x hx
    rw [bank] at hx
    obtain ⟨⟨y,j⟩,hp,rfl⟩ := Finset.mem_image.mp hx
    have m := ih (Submodule.subset_span (Finset.mem_product.mp hp).1)
    have sub : generated g n ≤ generated g (n+1) :=
      Algebra.adjoin_mono (Set.image_mono (Set.Iio_subset_Iio (Nat.le_succ n)))
    exact Subalgebra.mul_mem _ (sub m) (tail_mem g (n+1) j)

theorem normal (r : Rules g a b n) :
    (generated g n).toSubmodule = space g n := le_antisymm (upper g r) (lower g n)

theorem finite (r : Rules g a b n) : FiniteDimensional ℂ (generated g n) := by
  change FiniteDimensional ℂ (generated g n).toSubmodule
  rw [normal g r]
  exact Module.Finite.span_of_finite _ (Finset.finite_toSet (bank g n))

theorem factorial (r : Rules g a b n) :
    Module.finrank ℂ (generated g n) ≤ (n+1).factorial := by
  change Module.finrank ℂ (generated g n).toSubmodule ≤ _
  rw [normal g r]
  have h := finrank_span_le_card (R := ℂ) (↑(bank g n) : Set A)
  rw [Finset.toFinset_coe] at h
  exact h.trans (count g n)

/-- A two-sided inverse, if supplied, already belongs to the positive algebra. -/
theorem inverse (r : Rules g a b n) (hb : b ≠ 0) (i : ℕ) (hi : i < n)
    (y : A) (inv : g i * y = 1) : y ∈ generated g n := by
  have m : g i ∈ generated g n := Algebra.subset_adjoin ⟨i,hi,rfl⟩
  have eq := congrArg (· * y) (r.quad i hi)
  rw [mul_assoc,add_mul,smul_mul_assoc,smul_mul_assoc,inv,mul_one,one_mul] at eq
  have h : b • y = g i - a • (1 : A) := by rw [eq,add_sub_cancel_left]
  rw [← inv_smul_smul₀ hb y,h]
  exact Subalgebra.smul_mem _ (Subalgebra.sub_mem _ m
    (Subalgebra.smul_mem _ (Subalgebra.one_mem _) _)) _

section Family
variable {T : Type*} (B : Subalgebra ℂ (T → A))

def vanished (S : Finset T) : Submodule ℂ B where
  carrier := {x | ∀ t ∈ S, x.val t = 0}
  add_mem' := by
    intro x y hx hy t ht
    change x.val t + y.val t = 0
    rw [hx t ht,hy t ht,zero_add]
  smul_mem' := by
    intro r x hx t ht
    change r • x.val t = 0
    rw [hx t ht,smul_zero]
  zero_mem' := by intros _ _; rfl

/-- Any restriction of the common algebra admits a finite detecting subbank. -/
theorem detects [FiniteDimensional ℂ B] (bad : T → Prop) :
    ∃ S : Finset T, (∀ t ∈ S, bad t) ∧
      ∀ x : B, (∀ t ∈ S, x.val t = 0) → ∀ t, bad t → x.val t = 0 := by
  classical
  have e : ∃ k : ℕ, ∃ S : Finset T, (∀ t ∈ S, bad t) ∧
      Module.finrank ℂ (vanished B S) = k := ⟨_,∅,by simp,rfl⟩
  obtain ⟨S,hS,h⟩ := Nat.find_spec e
  refine ⟨S,hS,?_⟩
  intro x hx t ht
  by_contra ne
  have lt : vanished B (insert t S) < vanished B S := by
    refine lt_of_le_not_ge (fun y hy i hi => hy i (Finset.mem_insert_of_mem hi)) ?_
    intro l
    exact ne (l (show x ∈ vanished B S from hx) t (Finset.mem_insert_self t S))
  have q := Submodule.finrank_lt_finrank_of_lt lt
  rw [h] at q
  apply (Nat.find_min' e _).not_gt q
  exact ⟨insert t S,by simpa using And.intro ht hS,rfl⟩

/-- If a single nonzero discrepancy can be amplified to the identity, all
evaluation kernels in a preconnected continuous family coincide. -/
theorem constant [Nontrivial A] [TopologicalSpace T] [PreconnectedSpace T]
    [TopologicalSpace A] [T2Space A] [FiniteDimensional ℂ B]
    (cont : ∀ x : B, Continuous x.val)
    (amplify : ∀ s t : T, ∀ x : B, x.val s = 0 → x.val t ≠ 0 →
      ∃ y : B, y.val s = 0 ∧ y.val t = 1) (s t : T) (x : B) (hs : x.val s = 0) :
    x.val t = 0 := by
  classical
  let bad (u : T) := ∃ y : B, y.val s = 0 ∧ y.val u ≠ 0
  obtain ⟨S,hS,detect⟩ := detects B bad
  have separate (U : Finset T) (hu : ∀ u ∈ U, bad u) :
      ∃ p : B, p.val s = 1 ∧ ∀ u ∈ U, p.val u = 0 := by
    induction U using Finset.induction_on with
    | empty => exact ⟨1,rfl,by simp⟩
    | @insert i U _ ih =>
      obtain ⟨y,z,w⟩ := hu i (Finset.mem_insert_self i U)
      obtain ⟨q,f,e⟩ := amplify s i y z w
      obtain ⟨p,g,r⟩ := ih fun u h => hu u (Finset.mem_insert_of_mem h)
      refine ⟨p * (1 - q),?_,?_⟩
      · change p.val s * (1 - q.val s) = 1
        rw [g,f,sub_zero,mul_one]
      · intro u h
        change p.val u * (1 - q.val u) = 0
        rcases Finset.mem_insert.mp h with h|h
        · subst u
          rw [e,sub_self,mul_zero]
        · rw [r u h,zero_mul]
  obtain ⟨p,hp,w⟩ := separate S hS
  have dich : {u | p.val u = 1}ᶜ = {u | p.val u = 0} := by
    ext u
    change (¬ p.val u = 1) ↔ p.val u = 0
    refine ⟨fun ne => detect p w u ⟨p-1,?_,?_⟩,fun eq => by simp [eq]⟩
    · change p.val s - 1 = 0
      rw [hp,sub_self]
    · exact sub_ne_zero.mpr ne
  have c : IsClopen {u | p.val u = 1} :=
    ⟨isClosed_eq (cont p) continuous_const,
      isClosed_compl_iff.mp (by rw [dich]; exact isClosed_eq (cont p) continuous_const)⟩
  have pt : p.val t = 1 := by
    change t ∈ {u | p.val u = 1}
    rw [c.eq_univ ⟨s,hp⟩]
    exact Set.mem_univ _
  by_contra ht
  exact one_ne_zero (pt.symm.trans (detect p w t ⟨x,hs,ht⟩))

end Family

section Matrices
variable {J : Type*} [Fintype J] [DecidableEq J] {T : Type*}
local notation "M" => Matrix J J ℂ

theorem amplify (B : Subalgebra ℂ (T → M)) (s t : T) (full : ∀ m : M, ∃ y : B, y.val t = m)
    (x : B) (hs : x.val s = 0) (ht : x.val t ≠ 0) :
    ∃ y : B, y.val s = 0 ∧ y.val t = 1 := by
  have someEntry : ∃ i j, x.val t i j ≠ 0 := by
    by_contra! h
    exact ht (Matrix.ext h)
  obtain ⟨i,j,h⟩ := someEntry
  choose lift eq using full
  let P (k : J) := lift (Matrix.single k i (x.val t i j)⁻¹) * x * lift (Matrix.single j k 1)
  refine ⟨∑ k, P k,?_,?_⟩
  · change (B.val (∑ k, P k)) s = 0
    rw [map_sum,Finset.sum_apply]
    exact Finset.sum_eq_zero fun k _ => by simp [P,hs]
  · change (B.val (∑ k, P k)) t = 1
    rw [map_sum,Finset.sum_apply]
    simp [P,eq,Matrix.single_mul_mul_single,h,Matrix.sum_single_one]

theorem column (x : M) (j a : J) :
    x * Matrix.single j a 1 = ∑ k, x k j • Matrix.single k a 1 := by
  ext u v
  rw [Matrix.sum_apply]
  by_cases hv : v = a
  · subst v
    rw [Matrix.mul_single_apply_same]
    simp [Matrix.single_apply]
  · rw [Matrix.mul_single_apply_of_ne _ _ _ _ _ hv]
    simp [Ne.symm hv]

theorem invertible (U : M) (ne : U ≠ 0)
    (stable : ∀ x : M, ∃ y, x * U = U * y) : IsUnit U := by
  have ex : ∃ i j, U i j ≠ 0 := by
    by_contra! h
    exact ne (Matrix.ext h)
  obtain ⟨i,j,h⟩ := ex
  choose right eq using stable
  refine IsUnit.of_mul_eq_one (∑ k, right (Matrix.single k i (U i j)⁻¹) * Matrix.single j k 1) ?_
  rw [Finset.mul_sum]
  simp only [← mul_assoc,← eq,Matrix.single_mul_mul_single,inv_mul_cancel₀ h,mul_one,
    Matrix.sum_single_one]

theorem conjugate [Nonempty J] (B : Subalgebra ℂ (T → M)) (s t : T)
    (left : ∀ m : M, ∃ y : B, y.val s = m)
    (right : ∀ m : M, ∃ y : B, y.val t = m)
    (kernel : ∀ x : B, x.val s = 0 ↔ x.val t = 0) :
    ∃ U : M, IsUnit U ∧ ∀ x : B, x.val t * U = U * x.val s := by
  have transfer (x y : B) (h : x.val s = y.val s) : x.val t = y.val t :=
    sub_eq_zero.mp ((kernel (x-y)).mp (sub_eq_zero.mpr h))
  obtain ⟨a⟩ := ‹Nonempty J›
  choose lift eq using left
  let Y (i : J) := lift (Matrix.single i a 1)
  have col (i : J) : (Y i).val s = Matrix.single i a 1 := eq _
  have entry : ∃ u v, (Y a).val t u v ≠ 0 := by
    by_contra! h
    have z := (kernel (Y a)).mpr (Matrix.ext h)
    rw [col] at z
    have := congrArg (fun m : M => m a a) z
    simp at this
  obtain ⟨u,v,h⟩ := entry
  let U : M := Matrix.of fun i j => (Y j).val t i v
  have intertwine (x : B) : x.val t * U = U * x.val s := by
    ext i j
    let R : B := ∑ k, x.val s k j • Y k
    have eval (w : T) : R.val w = ∑ k, x.val s k j • (Y k).val w := by
      change B.val (∑ k, x.val s k j • Y k) w = _
      rw [map_sum,Finset.sum_apply]
      rfl
    have e : x.val t * (Y j).val t = R.val t := by
      apply transfer (x * Y j) R
      change x.val s * (Y j).val s = _
      rw [eval,col,column]
      simp only [col]
    have z := congrArg (fun m : M => m i v) e
    rw [eval,Matrix.mul_apply,Matrix.sum_apply] at z
    simp only [U,Matrix.mul_apply,Matrix.of_apply]
    simpa only [Matrix.smul_apply,smul_eq_mul,mul_comm (x.val s _ j)] using z
  refine ⟨U,invertible U ?_ ?_,intertwine⟩
  · intro z
    apply h
    change U u a = 0
    rw [z]
    rfl
  · intro m
    obtain ⟨x,rfl⟩ := right m
    exact ⟨_,intertwine x⟩

/-- No finiteness assumption on the parameter space. Full matrix image
is the irreducibility input in the harmonic application. -/
theorem rigid [TopologicalSpace T] [PreconnectedSpace T] [Nonempty J]
    (G : ℕ → T → M) (r : Rules G a b n)
    (cont : ∀ i, i < n → Continuous (G i))
    (full : ∀ t, ∀ m : M, ∃ x : generated G n, x.val t = m)
    (s t : T) :
    ∃ U : M, IsUnit U ∧ ∀ i, i < n → G i t * U = U * G i s := by
  let := finite G r
  have allCont (x : generated G n) : Continuous x.val := by
    obtain ⟨x,hx⟩ := x
    change x ∈ Algebra.adjoin ℂ (G '' Set.Iio n) at hx
    change Continuous x
    induction hx using Algebra.adjoin_induction with
    | mem x h =>
      obtain ⟨i,hi,rfl⟩ := h
      exact cont i hi
    | algebraMap z => exact continuous_const
    | add p q _ _ hp hq => exact hp.add hq
    | mul p q _ _ hp hq => exact hp.mul hq
  have ker := constant (generated G n) allCont (fun u v => amplify _ u v (full v))
  obtain ⟨U,h,k⟩ := conjugate (generated G n) s t (full s) (full t)
    (fun x => ⟨ker s t x,ker t s x⟩)
  exact ⟨U,h,fun i hi => k ⟨G i,Algebra.subset_adjoin ⟨i,hi,rfl⟩⟩⟩

/-- A finite bank of pairwise inequivalent full representations surjects
onto the product of the matrix algebras. No radical quotient is needed. -/
theorem capacity [Fintype T] [Nonempty J] (G : ℕ → T → M) (r : Rules G a b n)
    (full : ∀ t, ∀ m : M, ∃ x : generated G n, x.val t = m)
    (diff : ∀ s t : T, s ≠ t → ¬∃ U : M, IsUnit U ∧ ∀ i, i < n → G i t * U = U * G i s) :
    Fintype.card T * Fintype.card J ^ 2 ≤ (n+1).factorial := by
  classical
  let B := generated G n
  have sep (s t : T) (ne : s ≠ t) : ∃ x : B, x.val s = 1 ∧ x.val t = 0 := by
    by_contra no
    have ker (x : B) : x.val t = 0 → x.val s = 0 := by
      intro z
      by_contra p
      obtain ⟨w,f,g⟩ := amplify B t s (full s) x z p
      exact no ⟨w,g,f⟩
    have rev (x : B) (h : x.val s = 0) : x.val t = 0 := by
      by_contra p
      obtain ⟨w,f,g⟩ := amplify B s t (full t) x h p
      have l := ker (1-w) (sub_eq_zero.mpr g.symm)
      change 1 - w.val s = 0 at l
      exact one_ne_zero ((sub_eq_zero.mp l).trans f)
    obtain ⟨U,h,k⟩ := conjugate B s t (full s) (full t) (fun x => ⟨rev x,ker x⟩)
    exact diff s t ne ⟨U,h,fun i hi => k ⟨G i,Algebra.subset_adjoin ⟨i,hi,rfl⟩⟩⟩
  have block (s : T) (w : M) (S : Finset T) :
      ∃ p : B, p.val s = w ∧ ∀ u ∈ S, s ≠ u → p.val u = 0 := by
    induction S using Finset.induction_on with
    | empty =>
      obtain ⟨y,h⟩ := full s w
      exact ⟨y,h,by simp⟩
    | @insert i S _ ih =>
      obtain ⟨p,h,k⟩ := ih
      by_cases e : s = i
      · exact ⟨p,h,fun u hu ne => k u (Finset.mem_of_mem_insert_of_ne hu (ne.symm.trans_eq e)) ne⟩
      obtain ⟨q,f,g⟩ := sep s i e
      refine ⟨p*q,?_,?_⟩
      · change p.val s * q.val s = _
        rw [h,f,mul_one]
      · intro u hu ne
        change p.val u * q.val u = _
        rcases Finset.mem_insert.mp hu with eq|mem
        · subst u
          rw [g,mul_zero]
        · rw [k u mem ne,zero_mul]
  have onto : Function.Surjective B.val.toLinearMap := by
    intro y
    choose p h k using fun s => block s (y s) Finset.univ
    refine ⟨∑ s, p s,?_⟩
    change B.val (∑ s, p s) = y
    rw [map_sum]
    ext t : 1
    rw [Finset.sum_apply,Finset.sum_eq_single t]
    · exact h t
    · exact fun s _ ne => k s t (Finset.mem_univ _) ne
    · simp
  let _ := finite G r
  have bound := (LinearMap.finrank_le_finrank_of_surjective onto).trans (factorial G r)
  simpa [Module.finrank_pi_fintype,Module.finrank_matrix,pow_two] using bound

theorem ninetyTwo (G : ℕ → Fin 92 → Matrix (Fin 21) (Fin 21) ℂ) (r : Rules G a b 7)
    (full : ∀ t m, ∃ x : generated G 7, x.val t = m) :
    ∃ s t, s ≠ t ∧ ∃ U : Matrix (Fin 21) (Fin 21) ℂ, IsUnit U ∧
      ∀ i, i < 7 → G i t * U = U * G i s := by
  by_contra h
  have bad := capacity G r full (fun s t ne e => h ⟨s,t,ne,e⟩)
  rw [Fintype.card_fin,Fintype.card_fin] at bad
  exact (by decide : ¬92 * 21 ^ 2 ≤ Nat.factorial 8) bad
end Matrices

#print axioms farRight
#print axioms slide
#print axioms count
#print axioms closed
#print axioms normal
#print axioms finite
#print axioms factorial
#print axioms inverse
#print axioms detects
#print axioms constant
#print axioms amplify
#print axioms conjugate
#print axioms rigid
#print axioms capacity
#print axioms ninetyTwo
end Hecke
