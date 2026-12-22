import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
namespace Future
variable {K V : Type} [Field K] [AddCommGroup V] [Module K V]
  [FiniteDimensional K V]

theorem rewind (W : Submodule K V) (u : V ≃ₗ[K] V)
    (stable : ∀ x ∈ W, u x ∈ W) (x : V) (h : u x ∈ W) : x ∈ W := by
  have le : W.map (u : V →ₗ[K] V) ≤ W := by
    rintro _ ⟨y,hy,rfl⟩
    exact stable _ hy
  have eq := Submodule.eq_of_le_of_finrank_eq le
    (LinearEquiv.finrank_map_eq u W)
  obtain ⟨y,hy,e⟩ := eq.symm.le h
  exact (u.injective e) ▸ hy

variable {A : Type}
def silent (u : V ≃ₗ[K] V) (q : A → V →ₗ[K] K) : Submodule K V where
  carrier := {x | ∀ n : ℕ, ∀ a, q a ((u : V → V)^[n] x) = 0}
  zero_mem' := by
    intro n a
    rw [Function.iterate_fixed (show u 0 = 0 from map_zero u) n, map_zero]
  add_mem' := by
    intro x y hx hy n a
    have e : (u : V → V)^[n] (x+y) = (u : V → V)^[n] x + (u : V → V)^[n] y := by
      induction n with
      | zero => rfl
      | succ n ih => simp only [Function.iterate_succ_apply',ih,map_add]
    rw [e,map_add,hx n a,hy n a,add_zero]
  smul_mem' := by
    intro c x hx n a
    have e : (u : V → V)^[n] (c • x) = c • (u : V → V)^[n] x := by
      induction n with
      | zero => rfl
      | succ n ih => simp only [Function.iterate_succ_apply',ih,map_smul]
    rw [e,map_smul,hx n a,smul_zero]

theorem returns (u : V ≃ₗ[K] V) (q : V →ₗ[K] K) (x : V) (h : q x ≠ 0) (delay : ℕ) :
    ∃ n : ℕ, delay ≤ n ∧ q ((u : V → V)^[n] x) ≠ 0 := by
  let W := silent u (fun _ : Unit => q)
  have stable : ∀ y ∈ W, u y ∈ W := by
    intro y hy n a
    exact hy (n+1) a
  by_contra! no
  have late : (u : V → V)^[delay] x ∈ W := by
    intro n _
    rw [← Function.iterate_add_apply]
    exact no _ (Nat.le_add_left _ _)
  have back : ∀ k : ℕ, (u : V → V)^[k] x ∈ W → x ∈ W := by
    intro k
    induction k with
    | zero => exact fun e => e
    | succ k ih =>
      rw [Function.iterate_succ_apply']
      exact fun e => ih (rewind W u stable _ e)
  exact h (back delay late 0 ())
#print axioms returns
end Future

namespace Future
def shift : (ℤ → Bool) ≃ (ℤ → Bool) where
  toFun x i := x (i+1)
  invFun x i := x (i-1)
  left_inv x := by funext i; simp
  right_inv x := by funext i; simp

def pulse (i : ℤ) : Bool := decide (i = 0)
theorem escape : pulse 0 = true ∧
    ∀ n : ℕ, 0 < n → (shift : (ℤ → Bool) → (ℤ → Bool))^[n] pulse 0 = false := by
  refine ⟨rfl, ?_⟩
  have atTime (n : ℕ) (i : ℤ) :
      (shift : (ℤ → Bool) → (ℤ → Bool))^[n] pulse i = pulse (i+n) := by
    induction n generalizing i with
    | zero => simp
    | succ n ih =>
      rw [Function.iterate_succ_apply']
      change (shift : (ℤ → Bool) → (ℤ → Bool))^[n] pulse (i+1) = _
      rw [ih]
      congr 1
      omega
  intro n hn
  rw [atTime]
  simp [pulse, Nat.ne_of_gt hn]

variable {K : Type} [Field K]
theorem noGap (f : ℕ → K) (m L : ℕ) (c : Fin L → K)
    (law : ∀ t, f t = ∑ j : Fin L, c j * f (t+j.val+1)) (h : f 0 ≠ 0) :
    ∃ j : Fin L, f (m+j.val+1) ≠ 0 := by
  by_contra! z
  have back : ∀ t, (∀ j : Fin L, f (t+j.val+1) = 0) → f 0 = 0 := by
    intro t
    induction t with
    | zero =>
      intro e
      rw [law 0]
      exact Finset.sum_eq_zero (fun i _ => by rw [e,mul_zero])
    | succ t ih =>
      intro e
      have curr : f (t+1) = 0 := by
        rw [law (t+1)]
        exact Finset.sum_eq_zero (fun i _ => by rw [e,mul_zero])
      apply ih
      intro j
      by_cases hj : j.val = 0
      · simpa [hj] using curr
      · let k : Fin L := ⟨j.val-1, by omega⟩
        rw [show t+j.val+1 = t+1+k.val+1 by dsimp [k]; omega]
        exact e k
  exact h (back m z)
#print axioms noGap
#print axioms escape
end Future
