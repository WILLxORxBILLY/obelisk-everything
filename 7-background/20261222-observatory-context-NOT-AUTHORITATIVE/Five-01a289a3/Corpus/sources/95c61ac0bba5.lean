import Obelisk.Recovery
import Mathlib.Dynamics.PeriodicPts.Lemmas
import Mathlib.Data.Finset.Card
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

/-! No operations on states are assumed. A reader fixes a half of the
state set and watches membership through successive uses of one map. -/
noncomputable section
set_option autoImplicit false
namespace Otherness.Turns
open Function Finset
variable {X : Type} [DecidableEq X] {T : X → X} {m : ℕ}

def Visible (m : ℕ) (T : X → X) : Prop :=
  ∀ s : Finset X, s.card = m → ∀ x y, (∀ i : ℕ, T^[i] x ∈ s ↔ T^[i] y ∈ s) → x = y

def Enough (m n : ℕ) (T : X → X) : Prop :=
  ∀ s : Finset X, s.card = m → ∀ x y, (∀ i : ℕ, i < n → (T^[i] x ∈ s ↔ T^[i] y ∈ s)) → x = y

def trace (T : X → X) (s : Finset X) (n : ℕ) (x : X) (i : Fin n) : Prop := T^[i.val] x ∈ s

omit [DecidableEq X] in
theorem decoder (n : ℕ) : Enough m n T ↔
    ∀ s : Finset X, s.card = m → ∃ d : Set.range (trace T s n) → X,
      ∀ x, d ⟨trace T s n x, x, rfl⟩ = x := by

  constructor
  · intro h s hs
    apply (Obelisk.recovery_iff_constant_on_fibres (trace T s n) (fun x => x)).mpr
    intro x y e
    exact h s hs x y fun i hi => Iff.of_eq (congrFun e ⟨i,hi⟩)
  · intro h s hs x y e
    exact (Obelisk.recovery_iff_constant_on_fibres (trace T s n) (fun x => x)).mp (h s hs) x y (funext fun i => propext (e i.val i.isLt))

omit [DecidableEq X] in
theorem extend {n : ℕ} (h : Enough m n T) : Visible m T :=
  fun s hs x y e => h s hs x y fun i _ => e i

def orb (T : X → X) (x : X) := (range (minimalPeriod T x)).image fun i => T^[i] x

theorem orbSize (T : X → X) (x : X) : (orb T x).card = minimalPeriod T x := by
  unfold orb
  rw [card_image_of_injOn, card_range]
  exact fun _ hi _ hj e => (iterate_eq_iterate_iff_of_lt_minimalPeriod
    (mem_range.mp hi) (mem_range.mp hj)).mp e

def Shape (m : ℕ) (T : X → X) : Prop :=
  Injective T ∧ ∃ o, T o = o ∧ ∀ x, x ≠ o → minimalPeriod T x = 2*m-1

variable [Fintype X] (N : Fintype.card X = 2*m) (big : 2 ≤ m)
include N big

theorem together (x y : X) : ∃ s : Finset X, s.card = m ∧ x ∈ s ∧ y ∈ s := by
  have b : ({x,y} : Finset X).card ≤ m := by
    have h := card_insert_le x ({y} : Finset X)
    rw [card_singleton] at h
    omega
  obtain ⟨s,h,_,hs⟩ := exists_subsuperset_card_eq (subset_univ _) b (by rw [card_univ]; omega)
  exact ⟨s,hs,h (by simp),h (by simp)⟩

theorem reversible (h : Visible m T) : Injective T := by
  intro x y eq
  obtain ⟨s,hs,a,b⟩ := together N big x y
  apply h s hs
  intro i
  cases i with
  | zero => exact iff_of_true a b
  | succ i => rw [iterate_succ_apply,iterate_succ_apply,eq]

omit [DecidableEq X] in
theorem small (h : Visible m T) (s : Finset X) (sm : s.card ≤ m)
    (cl : ∀ x ∈ s, T x ∈ s) : s.card ≤ 1 := by
  obtain ⟨a,ha,_,ca⟩ := exists_subsuperset_card_eq (subset_univ s) sm (by rw [card_univ]; omega)
  have stay (x) (hx : x ∈ s) (n : ℕ) : T^[n] x ∈ s := by
    induction n with
    | zero => exact hx
    | succ i ih => rw [iterate_succ_apply']; exact cl _ ih
  exact card_le_one.mpr fun x hx y hy => h a ca x y fun i =>
    iff_of_true (ha (stay _ hx i)) (ha (stay _ hy i))

omit N big in
theorem member (ht : Injective T) (x : X) (i : ℕ) : T^[i] x ∈ orb T x :=
  mem_image.mpr ⟨i % minimalPeriod T x, mem_range.mpr <|
    Nat.mod_lt _ (minimalPeriod_pos_of_mem_periodicPts (ht.mem_periodicPts x)),
    iterate_mod_minimalPeriod_eq⟩

omit N big [Fintype X] in
theorem invariant (ht : Injective T) (s : Finset X) (cl : ∀ x ∈ s, T x ∈ s) :
    ∀ x, T x ∈ s ↔ x ∈ s := by
  have e := eq_of_subset_of_card_le (image_subset_iff.mpr cl)
    (by exact le_of_eq (card_image_of_injective _ ht).symm)
  intro x
  exact ⟨fun hx => by rw [← e] at hx; obtain ⟨z,hz,e1⟩ := mem_image.mp hx; exact ht e1 ▸ hz,
     cl x⟩

omit N big [Fintype X] in
theorem evenSlots (T : X → X) (x : X) (k : ℕ) (long : 2*k-2 < minimalPeriod T x) :
    ∃ s : Finset X, s.card = k ∧ ∀ i < minimalPeriod T x, (T^[i] x ∈ s ↔ ∃ j < k, 2*j = i) := by
  let f := fun j : ℕ => T^[2*j] x
  refine ⟨(range k).image f,?_,?_⟩
  · rw [card_image_of_injOn,card_range]
    intro i hi j hj e
    have a := mem_range.mp hi
    have b := mem_range.mp hj
    have e' := (iterate_eq_iterate_iff_of_lt_minimalPeriod (f:=T) (x:=x)
      (m:=2*i) (n:=2*j) (by omega) (by omega)).mp e
    omega
  · intro i hi
    rw [mem_image]
    constructor
    · rintro ⟨j,hj,e⟩
      have b := mem_range.mp hj
      exact ⟨j,b,(iterate_eq_iterate_iff_of_lt_minimalPeriod (m:=2*j) (by omega) hi).mp e⟩
    · rintro ⟨j,hj,rfl⟩
      exact ⟨j,mem_range.mpr hj,rfl⟩

omit N [Fintype X] in
theorem notFull (h : Visible m T) (x : X) (p : minimalPeriod T x = 2*m) : False := by
  obtain ⟨s,hs,rule⟩ := evenSlots T x m (by omega)
  have e : x = T^[2] x := by
    apply h s hs
    intro i
    rw [← iterate_add_apply, ← iterate_mod_minimalPeriod_eq (n:=i),
      ← iterate_mod_minimalPeriod_eq (n:=i+2)]
    rw [rule _ (Nat.mod_lt _ (by omega)),rule _ (Nat.mod_lt _ (by omega))]
    have par (r : ℕ) : (∃ j < m, 2*j = r % (2*m)) ↔ r % 2 = 0 := by
      have a := Nat.mod_lt r (show 0 < 2*m by omega)
      rw [← Nat.mod_mod_of_dvd r (show 2 ∣ 2*m from dvd_mul_right 2 m)]
      constructor
      · rintro ⟨j,_,e⟩; omega
      · intro h0; exact ⟨(r % (2*m))/2, by omega, by omega⟩
    rw [p,par,par]
    omega
  have z := (iterate_eq_iterate_iff_of_lt_minimalPeriod (f:=T) (x:=x)
    (m:=0) (n:=2) (by omega) (by omega)).mp e
  omega

theorem necessary (h : Visible m T) : Shape m T := by
  have ht := reversible N big h
  have long (x) (hx : T x ≠ x) : m < (orb T x).card := by
    have cl : ∀ y ∈ orb T x, T y ∈ orb T x := by
      intro y hy
      obtain ⟨i,_,rfl⟩ := mem_image.mp hy
      exact (iterate_succ_apply' T i x) ▸ member ht x (i+1)

    by_contra! sm
    exact hx (card_le_one.mp (small N big h _ sm cl) _ (member ht x 1) _ (member ht x 0))
  have fixed (x y) (a : T x = x) (b : T y = y) : x = y := by
    obtain ⟨s,hs,u,v⟩ := together N big x y
    apply h s hs
    intro i
    rw [show T^[i] x = x from IsFixedPt.iterate a i,show T^[i] y = y from IsFixedPt.iterate b i]
    exact iff_of_true u v
  have ex : ∃ x, T x ≠ x := by
    by_contra! no
    have c : (univ : Finset X).card ≤ 1 := card_le_one.mpr (fun x _ y _ => fixed x y (no x) (no y))
    rw [card_univ] at c; omega
  have rest (x) (hx : T x ≠ x) : ((orb T x)ᶜ).card = 1 := by
    have b := long x hx
    have e := invariant ht (orb T x) (by
      intro y hy
      obtain ⟨i,_,rfl⟩ := mem_image.mp hy
      exact (iterate_succ_apply' T i x) ▸ member ht x (i+1))
    have c := small N big h (orb T x)ᶜ (by rw [card_compl]; omega)
      (fun y hy => mem_compl.mpr fun hy' => mem_compl.mp hy ((e y).mp hy'))
    have less := card_le_univ (orb T x)
    rw [card_compl] at c ⊢
    rw [orbSize] at c less b ⊢
    have f : minimalPeriod T x ≠ 2*m := notFull big h x
    omega
  obtain ⟨x,hx⟩ := ex
  obtain ⟨o,ho⟩ := card_eq_one.mp (rest x hx)
  have co := invariant ht (orb T x) (by
      intro y hy
      obtain ⟨i,_,rfl⟩ := mem_image.mp hy
      exact (iterate_succ_apply' T i x) ▸ member ht x (i+1))
  have ofix : T o = o := by
    have r : T o ∈ (orb T x)ᶜ := mem_compl.mpr fun a =>
      mem_compl.mp (show o ∈ (orb T x)ᶜ by simp [ho]) ((co _).mp a)
    rwa [ho,mem_singleton] at r
  refine ⟨ht,o,ofix,?_⟩
  intro y hy
  have a := rest y (fun e => hy (fixed y o e ofix))
  rw [card_compl,orbSize] at a
  omega
end Otherness.Turns
