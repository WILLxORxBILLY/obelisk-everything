import Mathlib.Algebra.Field.ZMod
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.Algebra.CharP.Lemmas
set_option autoImplicit false
/-!
Report 23. Every binary linear realization of a shortest fair k-window cycle,
with a linear observer, needs at least 2^(k-1)+k dimensions when k ≥ 3.
The hypotheses refer to one orbit. No uniform measure or clock is inferred.
-/
namespace Window
open Finset Module
abbrev F := ZMod 2

def windows (k : ℕ) (s : ℕ → F) (i : Fin (2^k)) (a : Fin k) := s (i.val + a.val)

def diff (s : ℕ → F) : ℕ → ℕ → F
  | 0, i => s i
  | j + 1, i => diff s j (i+1) - diff s j i

def jets (k : ℕ) (s : ℕ → F) (i : Fin (2^k)) (a : Fin k) := diff s a.val i.val

private theorem advance (s : ℕ → F) (x y k : ℕ)
    (h : ∀ a < k, diff s a x = diff s a y)
    (i j : ℕ) (hij : i+j < k) :
    diff s j (x+i) = diff s j (y+i) := by
  induction i generalizing j with
  | zero => simpa using h j (by omega)
  | succ i ih =>
    have h₀ := ih j (by omega)
    have h₁ := ih (j+1) (by omega)
    rw [diff, diff, h₀] at h₁
    simpa only [Nat.add_succ, sub_left_inj] using h₁

theorem jets_bijective {s : ℕ → F} {k : ℕ}
    (h : Function.Injective (windows k s)) :
    Function.Bijective (jets k s) := by
  apply (Fintype.bijective_iff_injective_and_card _).mpr
  refine ⟨?_, by simp [F, ZMod.card]⟩
  intro x y hxy
  apply h
  funext a
  have h' : ∀ b < k, diff s b x.val = diff s b y.val :=
    fun b hb => congrFun hxy ⟨b,hb⟩
  simpa [diff, windows] using advance s x.val y.val k h' a.val 0 (by simp)

private theorem doubled {k : ℕ} (a : Fin k) :
    (∑ w : Fin k → F, (w a).val) + (∑ w : Fin k → F, (w a).val) = 2^k := by
  let E := Equiv.addRight (fun _ : Fin k => (1 : F))
  have h : ∀ z : F, z.val + (z+1).val = 1 := by decide
  calc
    _ = (∑ w : Fin k → F, (w a).val) + (∑ w : Fin k → F, (E w a).val) := by
      exact congrArg (_ + ·) (Equiv.sum_comp E (fun w : Fin k → F => (w a).val)).symm
    _ = ∑ _w : Fin k → F, 1 := by
      rw [← sum_add_distrib]
      exact sum_congr rfl (fun w _ => h (w a))
    _ = _ := by simp [F, ZMod.card]

theorem difference_balance {s : ℕ → F} {k : ℕ}
    (h : Function.Injective (windows k s)) (j : ℕ) (hj : j < k) :
    2 * (∑ i ∈ range (2^k), (diff s j i).val) = 2^k := by
  let E := Equiv.ofBijective _ (jets_bijective h)
  let a : Fin k := ⟨j, hj⟩
  have H := E.sum_comp (fun w : Fin k → F => (w a).val)
  change (∑ i : Fin (2^k), (diff s j i.val).val) = _ at H
  rw [two_mul, ← Fin.sum_univ_eq_sum_range (fun i => (diff s j i).val), H]
  exact doubled a

private theorem descend {s : ℕ → F} {k : ℕ} (hk : 3 ≤ k)
    (h : Function.Injective (windows k s)) (j : ℕ) (hj : j+1 < k)
    (hp : ∀ i, diff s (j+1) (2^(k-1)+i) = diff s (j+1) i) :
    ∀ i, diff s j (2^(k-1)+i) = diff s j i := by
  let m := 2^(k-1)
  let z := fun i => (diff s (j+1) i).val
  have split : 2^k = m+m := by
    unfold m
    conv => lhs; rw [show k = k-1+1 by omega, pow_succ, mul_two]
  have hbal : 2 * (∑ i ∈ range (2^k), z i) = 2^k := difference_balance h (j+1) hj
  have hs : ∀ i, z (m+i) = z i := fun i => congrArg ZMod.val (hp i)
  rw [split, sum_range_add] at hbal
  simp_rw [hs] at hbal
  have e : m = 4 * 2^(k-3) := by
    unfold m
    rw [show k-1 = 2+(k-3) by omega, pow_add]; rfl
  have half : (∑ i ∈ range m, z i) = 2 * 2^(k-3) := by omega
  have hz : (∑ i ∈ range m, diff s (j+1) i) = 0 := by
    have cast := congrArg (Nat.cast : ℕ → F) half
    simpa only [z, Nat.cast_sum, ZMod.natCast_zmod_val, Nat.cast_mul, ZMod.natCast_self,
      zero_mul] using cast
  simp only [diff, sum_range_sub, sub_eq_zero] at hz
  intro i
  induction i with
  | zero => exact hz
  | succ i ih =>
    have a := hp i
    rw [diff, diff, ih] at a
    simpa only [Nat.add_succ, sub_left_inj] using a

theorem half_obstruction {s : ℕ → F} {k : ℕ} (hk : 3 ≤ k)
    (h : Function.Injective (windows k s)) (j : ℕ) (hj : j < k) :
    ¬ ∀ i, diff s j (2^(k-1)+i) = diff s j i := by
  induction j with
  | zero =>
    intro hp
    have b : 2^(k-1) < 2^k := Nat.pow_lt_pow_right (by decide) (by omega)
    have H : (⟨2^(k-1), b⟩ : Fin (2^k)) = 0 := by
      apply h
      funext a
      simpa [windows, diff] using hp a.val
    have : 2^(k-1) = 0 := congrArg Fin.val H
    exact (pow_ne_zero _ (by decide)) this
  | succ j ih => exact fun hp => ih (by omega) (descend hk h j hj hp)

variable {V : Type*} [AddCommGroup V] [Module F V]
def trace (T : End F V) (x : V) (L : V →ₗ[F] F) (i : ℕ) := L ((T^i) x)

theorem diff_trace (T : End F V) (x : V) (L : V →ₗ[F] F) (j i : ℕ) :
    diff (trace T x L) j i = L ((T^i) (((T-1)^j) x)) := by
  induction j generalizing i with
  | zero => simp [trace, diff]
  | succ j ih =>
    rw [diff, ih, ih, pow_succ T, pow_succ' (T-1)]
    simp only [mul_apply_eq_comp, LinearMap.sub_apply, one_apply_eq_self, map_sub]

private theorem end_char [Nontrivial V] : CharP (End F V) 2 := by
  constructor
  intro n
  have h := (algebraMap F (End F V)).injective.eq_iff (a := (n : F)) (b := (0 : F))
  simpa using h.trans (CharP.cast_eq_zero_iff F 2 n)

theorem pow_diff [Nontrivial V] (T : End F V) (m : ℕ) :
    (T-1)^(2^m) = T^(2^m) - 1 := by
  let : CharP (End F V) 2 := end_char
  rw [sub_pow_char_pow_of_commute 2 m (Commute.one_right T), one_pow]

theorem no_early_zero (T : End F V) (x : V) (L : V →ₗ[F] F)
    {k : ℕ} (hk : 3 ≤ k) (hf : Function.Injective (windows k (trace T x L))) :
    ((T-1)^(2^(k-1)+(k-1))) x ≠ 0 := by
  intro H
  apply half_obstruction hk hf (k-1) (by omega)
  intro i
  by_cases hv : Nontrivial V
  · rw [pow_add, pow_diff, mul_apply_eq_comp, LinearMap.sub_apply, one_apply_eq_self,
      sub_eq_zero] at H
    rw [diff_trace, diff_trace, Nat.add_comm, pow_add, mul_apply_eq_comp, H]
  · have : Subsingleton V := not_nontrivial_iff_subsingleton.mp hv
    rw [diff_trace, diff_trace, Subsingleton.elim ((T ^ (2 ^ (k - 1) + i)) (((T - 1) ^ (k - 1)) x))
      ((T^i) (((T-1)^(k-1)) x))]

theorem lower_bound [FiniteDimensional F V] (T : End F V) (x : V) (L : V →ₗ[F] F)
    {k : ℕ} (hk : 3 ≤ k)
    (cycle : (T^(2^k)) x = x) (hf : Function.Injective (windows k (trace T x L))) :
    2^(k-1)+k ≤ finrank F V := by
  by_contra small
  have nz := no_early_zero T x L hk hf
  have : Nontrivial V := ⟨_, _, nz⟩
  have hit : x ∈ LinearMap.ker ((T-1)^(2^k)) := by
    rw [LinearMap.mem_ker, pow_diff, LinearMap.sub_apply, one_apply_eq_self, cycle, sub_self]
  apply nz
  rw [← LinearMap.mem_ker, Module.End.ker_pow_eq_ker_pow_finrank_of_le (by omega)]
  exact Module.End.ker_pow_le_ker_pow_finrank (T-1) _ hit

/-- Current observations under all future shifts. -/
def observe (T : End F V) (L : V →ₗ[F] F) : V →ₗ[F] (ℕ → F) where
  toFun x := trace T x L
  map_add' := by intro x y; ext i; simp [trace]
  map_smul' := by intro a x; ext i; simp [trace]

def successor : End F (ℕ → F) where
  toFun s i := s (i+1)
  map_add' := by intros; rfl
  map_smul' := by intros; rfl

private theorem closed (T : End F V) (L : V →ₗ[F] F) :
    ∀ s ∈ (observe T L).range, successor s ∈ (observe T L).range := by
  rintro _ ⟨x,rfl⟩
  refine ⟨T x, ?_⟩
  ext i
  change trace T (T x) L i = trace T x L (i+1)
  rw [trace, trace, pow_succ, mul_apply_eq_comp]

def reduced (T : End F V) (L : V →ₗ[F] F) : End F (observe T L).range :=
  successor.restrict (closed T L)

def first (T : End F V) (L : V →ₗ[F] F) : (observe T L).range →ₗ[F] F where
  toFun s := s.val 0
  map_add' := by intros; rfl
  map_smul' := by intros; rfl

private theorem reduced_pow (T : End F V) (L : V →ₗ[F] F)
    (z : (observe T L).range) (n i : ℕ) :
    (((reduced T L)^n) z).val i = z.val (n+i) := by
  induction n generalizing i with
  | zero => simp
  | succ n ih =>
    rw [pow_succ', mul_apply_eq_comp]
    change (((reduced T L)^n) z).val (i+1) = _
    rw [ih, show n+(i+1) = n+1+i by omega]

private theorem reduce_cycle (T : End F V) (x : V) (L : V →ₗ[F] F) {N : ℕ}
    (hp : ∀ i, trace T x L (N+i) = trace T x L i) :
    let z := (observe T L).rangeRestrict x
    ((reduced T L)^N) z = z ∧ trace (reduced T L) z (first T L) = trace T x L := by
  intro z
  constructor
  · apply Subtype.ext
    funext i
    rw [reduced_pow]
    exact hp i
  · funext i
    change (((reduced T L)^i) z).val 0 = _
    rw [reduced_pow, Nat.add_zero]
    rfl

theorem periodic_output_bound [FiniteDimensional F V] (T : End F V)
    (x : V) (L : V →ₗ[F] F) {k : ℕ} (hk : 3 ≤ k)
    (period : ∀ i, trace T x L (2^k+i) = trace T x L i)
    (hf : Function.Injective (windows k (trace T x L))) :
    2^(k-1)+k ≤ finrank F V := by
  obtain ⟨cycle, eq⟩ := reduce_cycle T x L period
  rw [← eq] at hf
  exact (lower_bound _ _ _ hk cycle hf).trans (observe T L).finrank_range_le

private theorem kills [FiniteDimensional F V] (T : End F V)
    (x : V) (L : V →ₗ[F] F) {k d : ℕ} (hd : finrank F V ≤ d)
    (cycle : (T^(2^k)) x = x) : ∀ i, diff (trace T x L) d i = 0 := by
  have zero : ((T-1)^d) x = 0 := by
    by_cases hv : Nontrivial V
    · have hit : x ∈ LinearMap.ker ((T-1)^(2^k)) := by
        rw [LinearMap.mem_ker, pow_diff, LinearMap.sub_apply, one_apply_eq_self, cycle, sub_self]
      rw [← LinearMap.mem_ker, Module.End.ker_pow_eq_ker_pow_finrank_of_le hd]
      exact Module.End.ker_pow_le_ker_pow_finrank (T-1) _ hit
    · have : Subsingleton V := not_nontrivial_iff_subsingleton.mp hv
      exact Subsingleton.elim _ _
  intro i
  rw [diff_trace, zero, map_zero, map_zero]

theorem necessary [FiniteDimensional F V] (T : End F V)
    (x : V) (L : V →ₗ[F] F) {k d : ℕ} (hd : finrank F V ≤ d)
    (period : ∀ i, trace T x L (2^k+i) = trace T x L i) :
    ∀ i, diff (trace T x L) d i = 0 := by
  obtain ⟨cycle, eq⟩ := reduce_cycle T x L period
  rw [← eq]
  exact kills _ _ _ ((observe T L).finrank_range_le.trans hd) cycle

/-- Differences in increasing order, updated by adding the next coordinate. -/
def jetState (s : ℕ → F) (d i : ℕ) (j : Fin d) := diff s j.val i

def step (d : ℕ) : End F (Fin d → F) where
  toFun y j := (if h : j.val+1 < d then y ⟨j.val+1,h⟩ else 0) + y j
  map_add' := by
    intro x y
    funext j
    simp only [Pi.add_apply]
    split <;> simp [add_add_add_comm]
  map_smul' := by
    intro c x
    funext j
    simp only [Pi.smul_apply, RingHom.id_apply]
    split <;> simp [mul_add]

theorem step_jetState (s : ℕ → F) {d : ℕ} (hd : ∀ i, diff s d i = 0) (i : ℕ) :
    step d (jetState s d i) = jetState s d (i+1) := by
  funext j
  change (if h : j.val+1 < d then diff s (j.val+1) i else 0) +
    diff s j.val i = diff s j.val (i+1)
  have split : (if j.val+1 < d then diff s (j.val+1) i else 0) =
      diff s (j.val+1) i := by
    split
    · rfl
    · rw [show j.val+1 = d by omega, hd]
  rw [dite_eq_ite, split, diff, sub_add_cancel]

theorem jet_trajectory (s : ℕ → F) {d : ℕ} (hd : ∀ i, diff s d i = 0) (i : ℕ) :
    ((step d)^i) (jetState s d 0) = jetState s d i := by
  induction i with
  | zero => simp
  | succ i ih => rw [pow_succ', mul_apply_eq_comp, ih, step_jetState _ hd]

def readout {d : ℕ} (h : 0 < d) : (Fin d → F) →ₗ[F] F where
  toFun x := x ⟨0,h⟩
  map_add' := by intros; rfl
  map_smul' := by intros; rfl

theorem realizes (s : ℕ → F) {d : ℕ} (h : 0 < d)
    (hd : ∀ i, diff s d i = 0) :
    trace (step d) (jetState s d 0) (readout h) = s := by
  ext i
  rw [trace, jet_trajectory _ hd]
  rfl

theorem exact_test (s : ℕ → F) {k d : ℕ} (h : 0 < d)
    (period : ∀ i, s (2^k+i) = s i) :
    (∃ (T : End F (Fin d → F)) (x : Fin d → F) (L : (Fin d → F) →ₗ[F] F),
      trace T x L = s) ↔ ∀ i, diff s d i = 0 := by
  constructor
  · rintro ⟨T, x, L, rfl⟩
    exact necessary T x L (by simp) period
  · intro hd
    exact ⟨_, _, _, realizes s h hd⟩

theorem step_bijective (d : ℕ) : Function.Bijective (step d) := by
  apply (Fintype.bijective_iff_injective_and_card _).mpr
  refine ⟨?_, rfl⟩
  intro x y h
  have H (m : ℕ) (j : Fin d) (hm : d ≤ j.val + m) : x j = y j := by
    induction m generalizing j with
    | zero => omega
    | succ m ih =>
      have e := congrFun h j
      change (if g : j.val+1 < d then x ⟨_,g⟩ else 0) + x j =
        (if g : j.val+1 < d then y ⟨_,g⟩ else 0) + y j at e
      split at e
      · rename_i g
        rw [ih ⟨_,g⟩ (by simp; omega)] at e
        exact add_left_cancel e
      · exact add_left_cancel e
  funext j
  exact H d j (by omega)

theorem periodic_jetState (s : ℕ → F) {N : ℕ} (p : ∀ i, s (N+i) = s i)
    (d i : ℕ) : jetState s d (N+i) = jetState s d i := by
  have aux (j t : ℕ) : diff s j (N+t) = diff s j t := by
    induction j generalizing t with
    | zero => exact p t
    | succ j ih => rw [diff, diff, Nat.add_assoc, ih, ih]
  funext j
  exact aux _ _

#print axioms step_bijective
#print axioms periodic_jetState
#print axioms periodic_output_bound
#print axioms necessary
#print axioms step_jetState
#print axioms jet_trajectory
#print axioms realizes
#print axioms exact_test
#print axioms jets_bijective
#print axioms difference_balance
#print axioms half_obstruction
#print axioms diff_trace
#print axioms no_early_zero
#print axioms lower_bound
end Window
