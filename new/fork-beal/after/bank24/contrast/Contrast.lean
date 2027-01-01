import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Field.ZMod
import Mathlib.LinearAlgebra.Basis.VectorSpace
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.ZMod.Basic

/-! Exact joint contrasts on Cartesian futures. Scalars are bits. -/

noncomputable section
namespace Obelisk.Contrast

abbrev K := ZMod 2
variable {I J Y : Type*} [Fintype I] [AddCommGroup Y] [Module K Y]
variable (h : I → Y)

/-- A linear combination of the selected columns of an ordered binary matrix. -/
def read (x : I → K) : Y := ∑ i, x i • h i

theorem dual_exists (hi : LinearIndependent K h) :
    ∃ L : Y →ₗ[K] (I → K), ∀ (z : Y) (x : I → K), L (z + read h x) = L z + x := by
  let H := Fintype.linearCombination K h
  have hinj : Function.Injective H :=
    linearIndependent_iff_injective_fintypeLinearCombination.mp hi
  obtain ⟨L,hl⟩ := H.exists_leftInverse_of_injective (LinearMap.ker_eq_bot.mpr hinj)
  refine ⟨L, fun z x => ?_⟩
  have hl' : L (H x) = x := by
    have w := DFunLike.congr_fun hl x
    exact w
  have eq : H x = read h x := Fintype.linearCombination_apply K h x
  rw [map_add, ← eq, hl']

theorem read_split [Fintype J] (H : I ⊕ J → Y) (q : I ⊕ J → K) :
    read H q =
      read (fun j => H (.inr j)) (fun j => q (.inr j)) +
      read (fun i => H (.inl i)) (fun i => q (.inl i)) := by
  unfold read
  rw [Fintype.sum_sum_type,add_comm]

variable [DecidableEq I]

/-- Evaluate all independent local choices, holding outside columns fixed at z. -/
def cube (g : Y → K) (z : Y) (f : I → K → K) : K :=
  ∑ x : I → K, g (z + read h (fun i => f i (x i)))

theorem two_values (x : K) : x = 0 ∨ x = 1 := by
  revert x
  decide +kernel

theorem sum_K (φ : K → K) : ∑ b, φ b = φ 0 + φ 1 := by
  have e : (Finset.univ : Finset K) = {0,1} := by decide +kernel
  rw [e, Finset.sum_pair zero_ne_one]

theorem extract (hi : LinearIndependent K h) :
    ∃ L : Y →ₗ[K] (I → K), ∀ (z : Y) (f : I → K → K),
      cube h (fun y => ∏ i, L y i) z f =
        ∏ i, (f i 0 + f i 1) := by
  obtain ⟨L,e⟩ := dual_exists h hi
  refine ⟨L, fun z f => ?_⟩
  unfold cube
  simp only [e,Pi.add_apply]
  rw [← Fintype.prod_sum (κ := fun _ : I => K) (fun i b => L z i + f i b)]
  apply Finset.prod_congr rfl
  intro i _
  rw [sum_K, add_add_add_comm, CharTwo.add_self_eq_zero, zero_add]

omit [DecidableEq I] in
/-- Dependence gives a single nonzero invisible flip, independent of the outside. -/
theorem hidden (hd : ¬ LinearIndependent K h) :
    ∃ v : I → K, (∃ i, v i ≠ 0) ∧ ∀ (z : Y) (x : I → K),
      z + read h (x+v) = z + read h x := by
  rw [Fintype.linearIndependent_iff] at hd
  obtain ⟨v,hv⟩ := not_forall.mp hd
  have u := not_imp.mp hv
  refine ⟨v, not_forall.mp u.2, fun z x => ?_⟩
  simp only [read, Pi.add_apply, add_smul, Finset.sum_add_distrib,u.1, add_zero]

/-- The Boolean Möbius coefficient in the selected signs at a fixed outside row. -/
def coefficient (g : Y → K) (z : Y) : K :=
  ∑ x : I → K, g (z + read h x)

theorem flip_cancels (v : I → K) (hv : ∃ i, v i ≠ 0) (G : (I → K) → K)
    (e : ∀ x, G (x+v) = G x) : ∑ x, G x = 0 := by
  obtain ⟨i,hi⟩ := hv
  let F := fun x : I → K => x i * G x
  have w := Equiv.sum_comp (Equiv.addRight v) F
  change (∑ x, (x+v) i * G (x+v)) = (∑ x, x i * G x) at w
  simp only [e,Pi.add_apply,add_mul,Finset.sum_add_distrib, ← Finset.mul_sum] at w
  have w' : v i * (∑ x, G x) = 0 := add_left_cancel (w.trans (add_zero _).symm)
  exact (mul_eq_zero.mp w').resolve_left hi

theorem cancel (hd : ¬ LinearIndependent K h) (g : Y → K) (z : Y) :
    coefficient h g z = 0 := by
  obtain ⟨v,hv,e⟩ := hidden h hd
  exact flip_cancels v hv (fun x => g (z + read h x)) (fun x => congrArg g (e z x))

/-- Every superset coefficient vanishes as well. Outside signs may be jointly folded. -/
theorem cancel_superset [Fintype J] [DecidableEq J] (hd : ¬ LinearIndependent K h)
    (g : Y → K) (z : (J → K) → Y) :
    (∑ pair : (J → K) × (I → K), g (z pair.1 + read h pair.2)) = 0 := by
  rw [Fintype.sum_prod_type]
  exact Finset.sum_eq_zero (fun y _ => cancel h hd g (z y))


theorem local_slope {f : K → K} (hf : f 0 ≠ f 1) (x : K) : f x = f 0 + x := by
  rcases two_values x with rfl|rfl
  · rw [add_zero]
  rcases two_values (f 0) with u|u <;> rcases two_values (f 1) with v|v <;>
    rw [u,v] at hf ⊢ <;> first | contradiction | decide +kernel

theorem cube_shift (f : I → K → K) (hf : ∀ i, f i 0 ≠ f i 1) (g : Y → K) (z : Y) :
    cube h g z f = coefficient h g (z + read h (fun i => f i 0)) := by
  unfold cube coefficient
  apply Fintype.sum_congr
  intro x
  have e : (fun i => f i (x i)) = (fun i => f i 0 + x i) := funext fun i => local_slope (hf i) (x i)
  rw [e]
  simp only [read, add_smul, Finset.sum_add_distrib, add_assoc]

theorem repeated_zero (f : I → K → K) (i : I) (hf : f i 0 = f i 1)
    (g : Y → K) (z : Y) : cube h g z f = 0 := by
  let v : I → K := fun j => if j = i then 1 else 0
  refine flip_cancels v ⟨i, by simp [v]⟩ (fun x => g (z + read h (fun j => f j (x j)))) ?_
  intro x
  have e : (fun j => f j ((x+v) j)) = (fun j => f j (x j)) := by
    funext j
    by_cases hji : j = i
    · subst j
      rcases two_values ((x+v) i) with a|a <;> rcases two_values (x i) with b|b <;>
        rw [a,b] <;> simp [hf]
    · simp [v,hji]
  rw [e]

/-- A detector with odd parity at a given offset exists exactly for independent
    columns and two distinct local signs at every selected position. -/
theorem detect_iff (f : I → K → K) (z : Y) :
    (∃ g : Y → K, cube h g z f = 1) ↔
      LinearIndependent K h ∧ (∀ i, f i 0 ≠ f i 1) := by
  constructor
  · rintro ⟨g,e⟩
    have slopes : ∀ i, f i 0 ≠ f i 1 := by
      intro i u
      rw [repeated_zero h f i u] at e
      exact zero_ne_one e
    refine ⟨?_,slopes⟩
    by_contra hd
    rw [cube_shift h f slopes, cancel h hd] at e
    exact zero_ne_one e
  · rintro ⟨hi,hf⟩
    obtain ⟨L,e⟩ := extract h hi
    refine ⟨fun y => ∏ i, L y i, ?_⟩
    rw [e]
    apply Finset.prod_eq_one
    intro i _
    rw [local_slope (hf i) 1, ← add_assoc, CharTwo.add_self_eq_zero, zero_add]

/-- The same detector works for all outside offsets, even if each site
    uses different future alternatives. -/
theorem uniform_detect_iff :
    (∃ g : Y → K, ∀ (z : Y) (f : I → K → K), cube h g z f = ∏ i, (f i 0 + f i 1)) ↔
      LinearIndependent K h := by
  constructor
  · rintro ⟨g,e⟩
    apply ((detect_iff h (fun _ b => b) 0).mp _).1
    exact ⟨g, by rw [e]; simp⟩
  · intro hi
    obtain ⟨L,e⟩ := extract h hi
    exact ⟨fun y => ∏ i, L y i, e⟩

/-- An ANF coefficient is present in some function of the answer iff the
    specified coordinates form an independent column set. -/
theorem coefficient_iff (z : Y) :
    (∃ g : Y → K, coefficient h g z = 1) ↔ LinearIndependent K h := by
  have e := detect_iff h (fun _ b => b) z
  simpa [coefficient, cube] using e


omit [Fintype I] [DecidableEq I] in
/-- On a finite row space every coordinate of a dual map is a plain XOR mask. -/
theorem xor_rows [Fintype J] [DecidableEq J] (L : (J → K) →ₗ[K] (I → K)) :
    ∃ mask : I → J → K, ∀ (y : J → K) (i : I), L y i = ∑ j, y j * mask i j := by
  let unit := fun (j : J) (k : J) => if j = k then (1:K) else 0
  refine ⟨fun i j => L (unit j) i, fun y i => ?_⟩
  have e : (∑ j, y j • unit j) = y := by
    funext k
    simp [Finset.sum_apply, Pi.smul_apply, unit, mul_ite]
  have u := congrArg (fun v => L v i) e
  simpa only [map_sum,map_smul,Finset.sum_apply,Pi.smul_apply,smul_eq_mul] using u.symm

/-- A concrete row-mask detector on a finite ordered bank. -/
theorem masks_extract [Fintype J] [DecidableEq J] (a : I → J → K)
    (hi : LinearIndependent K a) :
    ∃ mask : I → J → K, ∀ (z : J → K) (f : I → K → K),
      cube a (fun y => ∏ i, ∑ j, y j * mask i j) z f =
        ∏ i, (f i 0 + f i 1) := by
  obtain ⟨L,e⟩ := extract a hi
  obtain ⟨mask,r⟩ := xor_rows L
  refine ⟨mask, fun z f => ?_⟩
  simpa only [r] using e z f

section FiniteRows
variable [Fintype J] [DecidableEq J] (a : I → J → K)

/-- Enough rows can be selected without implementing the dual as new wires. -/
theorem row_minor (hi : LinearIndependent K a) :
    ∃ t : I → J, LinearIndependent K (fun i j => a i (t j)) := by
  obtain ⟨mask,eq⟩ := masks_extract a hi
  have e := eq 0 (fun _ b => b)
  simp only [cube,zero_add,Finset.prod_const_one] at e
  by_contra! bad
  simp_rw [Fintype.prod_sum (κ := fun _ : I => J), Finset.prod_mul_distrib] at e
  rw [Finset.sum_comm] at e
  have z : ∀ t : I → J, (∑ x : I → K, ∏ i, read a x (t i)) = 0 := by
    intro t
    have hz := cancel (fun i j => a i (t j)) (bad t) (fun y => ∏ i, y i) 0
    simpa only [coefficient,zero_add,read,Finset.sum_apply,Pi.smul_apply] using hz
  simp_rw [← Finset.sum_mul, z, zero_mul, Finset.sum_const_zero] at e
  exact zero_ne_one e

omit [DecidableEq I] in
theorem square_inj (b : I → I → K) (hi : LinearIndependent K b) :
    Function.Injective (read b) := by
  intro x y eq
  exact funext (Fintype.linearIndependent_iffₛ.mp hi x y eq)

theorem square_total (b : I → I → K) (hi : LinearIndependent K b)
    (w : I → K) : (∑ x : I → K, ∏ i, (w i + read b x i)) = 1 := by
  have hInj := square_inj b hi
  let e := Equiv.ofBijective (read b) ⟨hInj,Finite.surjective_of_injective hInj⟩
  have r := Equiv.sum_comp e (fun y => ∏ i, (w i + y i))
  change (∑ x : I → K, ∏ i, (w i + read b x i)) = (∑ y : I → K, ∏ i, (w i + y i)) at r
  rw [r, ← Fintype.prod_sum (κ := fun _ : I => K) (fun i b => w i + b)]
  apply Finset.prod_eq_one
  intro i _
  rw [sum_K, add_zero, ← add_assoc, CharTwo.add_self_eq_zero, zero_add]

omit [Fintype J] [DecidableEq J] in
theorem minor_inj (t : I → J) (hi : LinearIndependent K (fun i j => a i (t j))) :
    Function.Injective t := by
  let b := fun i j => a i (t j)
  have surj := Finite.surjective_of_injective (square_inj b hi)
  intro i j e
  obtain ⟨x,hx⟩ := surj (fun k => if i = k then (1:K) else 0)
  have he : read b x i = read b x j := by simp [read,Finset.sum_apply,b,e]
  by_contra ne
  simp [hx,ne] at he


/-- One fixed squarefree monomial suffices as a detector.
    Its row set may be picked independently of the local alternatives and offsets. -/
theorem single_monomial_iff :
    (∃ t : I → J, Function.Injective t ∧
      ∀ (z : J → K) (f : I → K → K),
        cube a (fun y => ∏ i, y (t i)) z f = ∏ i, (f i 0 + f i 1)) ↔
       LinearIndependent K a := by
  constructor
  · rintro ⟨t,_,e⟩
    exact (uniform_detect_iff a).mp ⟨fun y => ∏ i, y (t i), e⟩
  intro hi
  obtain ⟨t,ht⟩ := row_minor a hi
  refine ⟨t, minor_inj a t ht, fun z f => ?_⟩
  by_cases hf : ∀ i, f i 0 ≠ f i 1
  · rw [cube_shift a f hf]
    have u : (∏ i, (f i 0 + f i 1)) = 1 := by
      apply Finset.prod_eq_one
      intro i _
      rw [local_slope (hf i) 1, ← add_assoc, CharTwo.add_self_eq_zero, zero_add]
    rw [u]
    let w := z + read a (fun i => f i 0)
    have he := square_total _ ht (fun j => w (t j))
    simpa only [coefficient,read,Pi.add_apply,Finset.sum_apply,Pi.smul_apply,w] using he
  · obtain ⟨i,e⟩ := not_forall.mp hf
    have v : f i 0 = f i 1 := by_contra e
    rw [repeated_zero a f i v]
    symm
    exact Finset.prod_eq_zero (Finset.mem_univ i) (by rw [v,CharTwo.add_self_eq_zero])

end FiniteRows

theorem narrow_zero [Fintype J] [DecidableEq J] (a : I → J → K)
    (hj : Fintype.card J < Fintype.card I)
    (g : (J → K) → K) (z : J → K) (f : I → K → K) :
    cube a g z f = 0 := by
  rcases two_values (cube a g z f) with e|e
  · exact e
  obtain ⟨t,ht⟩ := row_minor a ((detect_iff a f z).mp ⟨g,e⟩).1
  exact False.elim (not_le.mpr hj (Fintype.card_le_of_injective t (minor_inj a t ht)))

/-- Even an unrestricted decoder of fewer than |I| fixed linear readings has zero contrast. -/
theorem narrow_map [Fintype J] [DecidableEq J] (L : Y →ₗ[K] (J → K))
    (hj : Fintype.card J < Fintype.card I)
    (g : (J → K) → K) (z : Y) (f : I → K → K) :
    cube h (fun y => g (L y)) z f = 0 := by
  simpa only [cube,read,map_add,map_sum,map_smul]
    using narrow_zero (fun i => L (h i)) hj g (L z) f

/-- The same obstruction applies to any XOR of such narrow readings, even
    when the linear maps are different and the number of terms is arbitrary. -/
theorem low_degree_zero {T : Type*} [Fintype T] [Fintype J] [DecidableEq J]
    (L : T → Y →ₗ[K] (J → K)) (hj : Fintype.card J < Fintype.card I)
    (g : T → (J → K) → K) (z : Y) (f : I → K → K) :
    cube h (fun y => ∑ t, g t (L t y)) z f = 0 := by
  unfold cube
  rw [Finset.sum_comm]
  exact Finset.sum_eq_zero (fun t _ => narrow_map h (L t) hj (g t) z f)

/-- Equal columns and any fixed outside bit. -/
theorem equal_columns (z : K) (g : K → K) :
    (∑ x : K, ∑ y : K, g (z + x + y)) = 0 := by
  have a : z+1+1 = z := by rw [add_assoc,CharTwo.add_self_eq_zero,add_zero]
  simp only [sum_K, add_zero, a]
  rw [add_comm (g (z+1)) (g z), CharTwo.add_self_eq_zero]

/-- If the outside bit is allowed to depend jointly on the local choices,
    the same two equal columns now have an odd contrast. -/
theorem moving_offset :
    (∑ x : K, ∑ y : K, (x*y+x+y)) = 1 := by
  simp only [sum_K]
  decide +kernel

/-- One independent column, but the added outside bit follows the chosen bit. -/
theorem moving_hides (g : K → K) :
    (∑ x : K, g (x+x)) = 0 := by
  simp only [sum_K, CharTwo.add_self_eq_zero]

end Obelisk.Contrast
#print axioms Obelisk.Contrast.dual_exists
#print axioms Obelisk.Contrast.read_split
#print axioms Obelisk.Contrast.two_values
#print axioms Obelisk.Contrast.sum_K
#print axioms Obelisk.Contrast.extract
#print axioms Obelisk.Contrast.hidden
#print axioms Obelisk.Contrast.flip_cancels
#print axioms Obelisk.Contrast.cancel
#print axioms Obelisk.Contrast.cancel_superset
#print axioms Obelisk.Contrast.local_slope
#print axioms Obelisk.Contrast.cube_shift
#print axioms Obelisk.Contrast.repeated_zero
#print axioms Obelisk.Contrast.detect_iff
#print axioms Obelisk.Contrast.uniform_detect_iff
#print axioms Obelisk.Contrast.coefficient_iff
#print axioms Obelisk.Contrast.xor_rows
#print axioms Obelisk.Contrast.masks_extract
#print axioms Obelisk.Contrast.row_minor
#print axioms Obelisk.Contrast.square_inj
#print axioms Obelisk.Contrast.square_total
#print axioms Obelisk.Contrast.minor_inj
#print axioms Obelisk.Contrast.single_monomial_iff
#print axioms Obelisk.Contrast.narrow_zero
#print axioms Obelisk.Contrast.narrow_map
#print axioms Obelisk.Contrast.low_degree_zero
#print axioms Obelisk.Contrast.equal_columns
#print axioms Obelisk.Contrast.moving_offset
#print axioms Obelisk.Contrast.moving_hides
