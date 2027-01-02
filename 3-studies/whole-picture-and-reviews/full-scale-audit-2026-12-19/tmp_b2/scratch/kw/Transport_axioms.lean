import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

set_option autoImplicit false

/-! Parity transport for rectangular matrices of boundary multiplicities.
The Gram identities are assumptions on the multiplicities, not claims about a
physical realization. Neither associativity nor a common label set is used. -/

namespace FusionParity
open scoped BigOperators

/-- The column Gram matrix of `M` is the identity plus the indicator of
`p i = i'`. Use this on the transpose for the row Gram identity. -/
def Gram {I J : Type*} [Fintype J] [DecidableEq I]
    (M : J → I → ℕ) (p : I → I) : Prop :=
  ∀ i i', (∑ j, M j i * M j i') =
    (if i = i' then 1 else 0) + (if p i = i' then 1 else 0)

private theorem term_le_total {A : Type*} [Fintype A] (f : A → ℕ) (a : A) :
    f a ≤ ∑ b, f b :=
  Finset.single_le_sum (fun _ _ => Nat.zero_le _) (Finset.mem_univ a)

private theorem two_terms_le_total {A : Type*} [Fintype A] [DecidableEq A]
    (f : A → ℕ) {a b : A} (hab : a ≠ b) : f a + f b ≤ ∑ c, f c := by
  have h := Finset.sum_erase_add (s := (Finset.univ : Finset A)) f (Finset.mem_univ b)
  have ha : a ∈ (Finset.univ : Finset A).erase b :=
    Finset.mem_erase.mpr ⟨hab, Finset.mem_univ a⟩
  have hb := Finset.single_le_sum (f := f) (fun _ _ => Nat.zero_le _) ha
  omega

private theorem total_eq_term {A : Type*} [Fintype A] (f : A → ℕ) (a : A)
    (off : ∀ b, b ≠ a → f b = 0) : (∑ b, f b) = f a :=
  Finset.sum_eq_single a (fun b _ hb => off b hb) (fun h => (h (Finset.mem_univ a)).elim)

private theorem eq_one_of_pos_le_sq {x : ℕ} (hx : 0 < x) (h : x * x ≤ 2) : x = 1 := by
  by_contra hne
  have htwo : 2 ≤ x := by omega
  have hfour := Nat.mul_le_mul htwo htwo
  omega

/-- A Gram identity already forces its label map to be involutive, by symmetry. -/
theorem involutive_of_gram {I J : Type*} [Fintype J] [DecidableEq I]
    {M : J → I → ℕ} {p : I → I} (col : Gram M p) : Function.Involutive p := by
  intro i
  by_cases hi : p i = i
  · rw [hi, hi]
  · have h₁ := col i (p i)
    have h₂ := col (p i) i
    simp only [ite_eq_right (Ne.symm hi), ite_true, Nat.zero_add] at h₁
    simp only [ite_eq_right hi, Nat.zero_add] at h₂
    have hs : (∑ j, M j (p i) * M j i) = ∑ j, M j i * M j (p i) :=
      Finset.sum_congr rfl (fun _ _ => Nat.mul_comm _ _)
    by_contra hne
    simp only [ite_eq_right hne] at h₂
    omega

private theorem unit_column {I J : Type*} [Fintype J] [DecidableEq I] [DecidableEq J]
    {M : J → I → ℕ} {p : I → I} (col : Gram M p) {i : I} {j : J}
    (hpos : 0 < M j i) (hi : p i ≠ i) : M j i = 1 ∧ (∀ j', j' ≠ j → M j' i = 0) := by
  have hnorm : (∑ k, M k i * M k i) = 1 := by
    simpa only [ite_true, ite_eq_right hi, Nat.add_zero] using col i i
  have hunit : M j i = 1 :=
    eq_one_of_pos_le_sq hpos ((term_le_total (fun k => M k i * M k i) j).trans
      (by omega))
  refine ⟨hunit, ?_⟩
  intro j' hj'
  have hle := two_terms_le_total (fun k => M k i * M k i) hj'
  rw [hnorm, hunit] at hle
  have hzero : M j' i * M j' i = 0 := by omega
  exact (Nat.mul_eq_zero.mp hzero).elim id id

/-- A moved column and its twin are both supported at the same single fixed row,
whose support consists exactly of the two twin columns. All these entries are `1`.
Transposing gives the corresponding result for a moved row. -/
theorem moved_column_twin {I J : Type*} [Fintype I] [Fintype J]
    [DecidableEq I] [DecidableEq J] {M : J → I → ℕ} {p : I → I} {q : J → J}
    (row : Gram (fun i j => M j i) q) (col : Gram M p) {i : I} {j : J}
    (hpos : 0 < M j i) (hi : p i ≠ i) :
    q j = j ∧ (∀ j', M j' i = if j' = j then 1 else 0) ∧
      (∀ j', M j' (p i) = if j' = j then 1 else 0) ∧
      (∀ i', M j i' = if i' = i ∨ i' = p i then 1 else 0) := by
  obtain ⟨hunit, hoff⟩ := unit_column col hpos hi
  have hcross : (∑ k, M k i * M k (p i)) = 1 := by
    simpa only [ite_eq_right (Ne.symm hi), ite_true, Nat.zero_add] using col i (p i)
  rw [total_eq_term (fun k => M k i * M k (p i)) j
    (fun k hk => by rw [hoff k hk, Nat.zero_mul]), hunit, Nat.one_mul] at hcross
  have hle := two_terms_le_total (fun k => M j k * M j k) hi
  rw [hunit, hcross] at hle
  have hrow := row j j
  change (∑ k, M j k * M j k) = _ at hrow
  have hfixed : q j = j := by
    by_contra hne
    simp only [ite_true, ite_eq_right hne, Nat.add_zero] at hrow
    omega
  have hmoved : p (p i) ≠ p i := (involutive_of_gram col i).trans_ne (Ne.symm hi)
  have hpos' : 0 < M j (p i) := by rw [hcross]; decide
  have hoff' := (unit_column col hpos' hmoved).2
  refine ⟨hfixed, ?_, ?_, ?_⟩
  · intro j'
    by_cases h : j' = j
    · simp [h, hunit]
    · simp [h, hoff j' h]
  · intro j'
    by_cases h : j' = j
    · simp [h, hcross]
    · simp [h, hoff' j' h]
  · intro i'
    by_cases h₁ : i' = i
    · simp [h₁, hunit]
    by_cases h₂ : i' = p i
    · simp [h₂, hcross]
    have horth : (∑ k, M k i * M k i') = 0 := by
      simpa only [ite_eq_right (Ne.symm h₁), ite_eq_right (Ne.symm h₂), Nat.zero_add]
        using col i i'
    have hle := term_le_total (fun k => M k i * M k i') j
    rw [horth, hunit, Nat.one_mul] at hle
    simp [h₁, h₂, Nat.eq_zero_of_le_zero hle]

private theorem no_fixed_fixed {I J : Type*} [Fintype I] [Fintype J]
    [DecidableEq I] [DecidableEq J] {M : J → I → ℕ} {p : I → I} {q : J → J}
    (row : Gram (fun i j => M j i) q) (col : Gram M p) {i : I} {j : J}
    (hpos : 0 < M j i) (hi : p i = i) (hj : q j = j) : False := by
  have hoff : ∀ j', j' ≠ j → M j' i = 0 := by
    intro j' hj'
    have horth : (∑ k, M j k * M j' k) = 0 := by
      simpa only [hj, ite_eq_right (Ne.symm hj'), Nat.zero_add] using row j j'
    have hle := term_le_total (fun k => M j k * M j' k) i
    rw [horth] at hle
    exact (Nat.mul_eq_zero.mp (Nat.eq_zero_of_le_zero hle)).resolve_left (Nat.ne_of_gt hpos)
  have hnorm : (∑ k, M k i * M k i) = 2 := by
    simpa only [hi, ite_true] using col i i
  rw [total_eq_term (fun k => M k i * M k i) j
    (fun k hk => by rw [hoff k hk, Nat.zero_mul])] at hnorm
  have hunit := eq_one_of_pos_le_sq hpos (Nat.le_of_eq hnorm)
  simp only [hunit] at hnorm
  omega

/-- Every positive entry goes from a fixed input to a moved output, or from a
moved input to a fixed output. The label sets need not have equal cardinality.
The two Gram identities alone suffice, even for label maps given as functions. -/
theorem rectangular_transport {I J : Type*} [Fintype I] [Fintype J]
    [DecidableEq I] [DecidableEq J] {M : J → I → ℕ} {p : I → I} {q : J → J}
    (row : Gram (fun i j => M j i) q) (col : Gram M p) {i : I} {j : J}
    (hpos : 0 < M j i) : (p i = i) ↔ (q j ≠ j) := by
  constructor
  · exact fun hi hj => no_fixed_fixed row col hpos hi hj
  · intro hj
    by_contra hi
    exact hj (moved_column_twin row col hpos hi).1

/-- Across a path of positive multiplicities, endpoint fixedness agrees exactly
when the number of steps is even. Only the steps before `n` need Gram identities.
Each `L t` is its own finite label type. -/
theorem path_transport {L : ℕ → Type*} [∀ t, Fintype (L t)] [∀ t, DecidableEq (L t)]
    (p : ∀ t, L t → L t) (M : ∀ t, L (t + 1) → L t → ℕ)
    (x : ∀ t, L t) (n : ℕ)
    (row : ∀ t, t < n → Gram (fun i j => M t j i) (p (t + 1)))
    (col : ∀ t, t < n → Gram (M t) (p t))
    (hpos : ∀ t, t < n → 0 < M t (x (t + 1)) (x t)) :
    ((p 0 (x 0) = x 0) ↔ (p n (x n) = x n)) ↔ n % 2 = 0 := by
  induction n with
  | zero => simp
  | succ n ih =>
    have hlt : n < n + 1 := Nat.lt_succ_self n
    have prev := ih (fun t ht => row t (Nat.lt_trans ht hlt))
      (fun t ht => col t (Nat.lt_trans ht hlt)) (fun t ht => hpos t (Nat.lt_trans ht hlt))
    have step := rectangular_transport (row n hlt) (col n hlt) (hpos n hlt)
    have parity : (n + 1) % 2 = 0 ↔ ¬ n % 2 = 0 := by omega
    rw [parity, ← prev]
    by_cases hstart : p 0 (x 0) = x 0 <;> by_cases hend : p (n + 1) (x (n + 1)) = x (n + 1) <;>
      simp_all

-- Non-vacuous rectangular witness: one fixed input, two exchanged outputs.
private example :
    Gram (fun (_ : Unit) (_ : Bool) => 1) Bool.not ∧
    Gram (fun (_ : Bool) (_ : Unit) => 1) id := by
  constructor <;> unfold Gram <;> decide

#print axioms involutive_of_gram
#print axioms moved_column_twin
#print axioms rectangular_transport
#print axioms path_transport

end FusionParity


#print axioms FusionParity.involutive_of_gram
#print axioms FusionParity.moved_column_twin
#print axioms FusionParity.rectangular_transport
#print axioms FusionParity.path_transport
