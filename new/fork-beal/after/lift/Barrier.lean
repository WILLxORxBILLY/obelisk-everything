import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Linarith

set_option autoImplicit false
namespace LiftBarrier

-- One translate’s worth of freely interpolated values must fit in the false
-- positives outside the target half. The probe family can be nonlinear.
theorem interpolation {X T : Type} [Fintype T] [DecidableEq T]
    (errors : Finset X) (atPoint : T → X)
    (probe : (T → Bool) → X → Bool)
    (free : ∀ a i, probe a (atPoint i) = a i)
    (rigid : ∀ a b, (∀ x ∈ errors, probe a x = probe b x) →
      ∀ i, probe a (atPoint i) = probe b (atPoint i)) :
    Fintype.card T ≤ errors.card := by
  classical
  let encode : (T → Bool) → (↥errors → Bool) := fun a x => probe a x.val
  have inj : Function.Injective encode := by
    intro a b eq
    have hh : ∀ x ∈ errors, probe a x = probe b x := by
      intro x hx
      exact congrFun eq ⟨x,hx⟩
    funext i
    rw [← free a i, ← free b i]
    exact rigid a b hh i
  have h := Fintype.card_le_of_injective encode inj
  apply (Nat.pow_le_pow_iff_right (a:=2) (by decide)).mp
  simpa only [Fintype.card_pi, Fintype.card_bool, Finset.prod_const,
    Finset.card_univ, Fintype.card_coe] using h

-- On a binary cube use move x z = x XOR z.
theorem translate {X : Type} [Fintype X] [DecidableEq X] (B V : Finset X)
    (move : X → X ≃ X) (k : ℕ)
    (each : ∀ z, (B.filter fun x => move x z ∈ V).card ≤ k) :
    B.card * V.card ≤ Fintype.card X * k := by
  calc
    B.card * V.card =
        ∑ x ∈ B, ∑ z : X, if move x z ∈ V then 1 else 0 := by
      symm
      apply Finset.sum_const_nat
      intro x _
      rw [Fintype.sum_equiv (move x) _ (fun z => if z ∈ V then (1 : ℕ) else 0)
        (fun _ => rfl)]
      simp
    _ ≤ Fintype.card X * k := by
      rw [Finset.sum_comm, ← Finset.card_univ]
      refine le_trans (Finset.sum_le_sum (g := fun _ => k) ?_)
        (Finset.sum_const_nat (fun _ _ => rfl)).le
      intro z _
      simpa only [Finset.sum_boole, Nat.cast_id] using each z

theorem falseBudget {X R : Type} [Fintype R] [Nonempty R]
    (outside : Finset X) (keep : R → X → Bool)
    (D : ℕ)
    (rare : ∀ x ∈ outside,
      D * (Finset.univ.filter (fun r => keep r x)).card ≤ Fintype.card R) :
    ∃ r, D * (outside.filter (fun x => keep r x)).card ≤ outside.card := by
  let cost (r : R) (x : X) := if keep r x then 1 else 0
  have h : (∑ r : R, D * (∑ x ∈ outside, cost r x)) ≤ ∑ _ : R, outside.card := by
    rw [← Finset.mul_sum, Finset.sum_comm, Finset.mul_sum]
    calc
      _ ≤ ∑ _ ∈ outside, Fintype.card R := by
        apply Finset.sum_le_sum
        intro x hx
        simpa only [cost, Finset.sum_boole, Nat.cast_id] using rare x hx
      _ = _ := by simp [Nat.mul_comm]
  obtain ⟨r,_,hr⟩ := Finset.exists_le_of_sum_le Finset.univ_nonempty h
  exact ⟨r,by simpa only [cost, Finset.sum_boole, Nat.cast_id] using hr⟩

theorem robustTerm {B V M K e outside extra : ℕ}
    (rank : B * V ≤ M * e)
    (err : K * e ≤ outside + (K-1)*extra) :
    B * (K * V) ≤ M * (outside + (K-1)*extra) := by
  calc
    _ = K * (B * V) := Nat.mul_left_comm _ _ _
    _ ≤ K * (M * e) := Nat.mul_le_mul_left K rank
    _ = M * (K * e) := Nat.mul_left_comm _ _ _
    _ ≤ _ := Nat.mul_le_mul_left M err

theorem robustUnion {I : Type} [Fintype I] (b e : I → ℕ)
    {total V M K outside : ℕ}
    (cover : total ≤ ∑ i, b i)
    (term : ∀ i, b i * (K * V) ≤ M * (outside + (K-1)*e i)) :
    total * (K * V) ≤ M * (Fintype.card I * outside + (K-1) * ∑ i, e i) := by
  apply le_trans (Nat.mul_le_mul_right (K*V) cover)
  rw [Finset.sum_mul]
  apply le_trans (Finset.sum_le_sum (fun i _ => term i))
  rw [← Finset.mul_sum, Finset.sum_add_distrib, ← Finset.mul_sum]
  simp

def forecast : ℕ → List Bool → Prop
  | n, [] => 1 ≤ n
  | n, x :: xs => ∃ m, m ≤ n ∧ (x = true → 2 * m ≤ n) ∧ forecast m xs

theorem halving (n : ℕ) (mistakes : List Bool) (h : forecast n mistakes) :
    2 ^ mistakes.count true ≤ n := by
  induction mistakes generalizing n with
  | nil => simpa [forecast] using h
  | cons b rest ih =>
    rw [forecast] at h
    obtain ⟨m,le,half,next⟩ := h
    have s := ih m next
    cases b
    · simpa using le_trans s le
    · simp [pow_succ]
      have t := half rfl
      omega

theorem saturation {a b l r slack : ℕ}
    (ha : a ≤ l) (hb : b ≤ r) (tight : l+r ≤ a+b+slack) :
    l ≤ a+slack ∧ r ≤ b+slack := by omega

#print axioms interpolation
#print axioms translate
#print axioms falseBudget
#print axioms robustTerm
#print axioms robustUnion
#print axioms halving
#print axioms saturation
end LiftBarrier
