import Reserve
namespace Packed
set_option autoImplicit false

def returned : Nat → Nat → Nat
  | 0, _ => 0
  | k+1, y => (y+1)/2 + returned k ((y+1)/2)

/-- Rounded halving on a chain, with the geometric remainder retained. -/
theorem precise (k y : ℕ) :
    2^k * returned k y + y + 2^k ≤ 2^k * (y+k) + 1 := by
  induction k generalizing y with
  | zero => simp [returned]
  | succ k ih =>
    let u := (y+1)/2
    have p := ih u
    have a : y = 2*u ∨ y+1 = 2*u := by unfold u; omega
    have b : 0 < (2:ℕ)^k := by positivity
    rw [returned, pow_succ']
    change 2 * 2^k * (u + returned k u) + y + 2*2^k ≤ _
    simp only [Nat.mul_add, Nat.mul_assoc, Nat.mul_one] at p ⊢
    rcases a with e|e
    · have l := congrArg (fun x => 2^k * x) e
      simp only [Nat.mul_left_comm (2^k) 2] at l
      omega
    · have l := congrArg (fun x => 2^k * x) e
      simp only [Nat.mul_add, Nat.mul_one, Nat.mul_left_comm (2^k) 2] at l
      omega

theorem margin (k y c : ℕ) (pos : 0 < k) (lo : 2^k*(c+k) ≤ y) :
    returned k y + c + 1 ≤ y := by
  have h := precise k y
  have g : 1 < (2:ℕ)^k := Nat.one_lt_two_pow (by omega)
  by_contra! e
  have l := Nat.mul_le_mul_left (2^k) (show y ≤ returned k y + c by omega)
  simp only [Nat.mul_add] at h lo l
  omega

def chain (q x : ℕ) (j : Fin (q+1)) (i : Fin q) : ℕ :=
  if i.val < j.val then x-1 else x

theorem many (q x : ℕ) (pos : 1 < x) :
    Function.Injective (chain q x) := by
  have sep (a b : Fin (q+1)) (lt : a.val < b.val) : chain q x a ≠ chain q x b := by
    intro h
    have eq := congrFun h ⟨a.val,by omega⟩
    simp [chain, lt] at eq
    omega
  intro a b eq
  rcases lt_trichotomy a.val b.val with h | h | h
  · exact (sep a b h eq).elim
  · exact Fin.ext h
  · exact (sep b a h eq.symm).elim

theorem valid {q x : ℕ} (j : Fin (q+1)) (pos : 1 < x) (i : Fin q) :
    0 < chain q x j i ∧ chain q x j i ≤ x ∧ x ≤ chain q x j i + 1 ∧
    ∀ b : Fin q, i ≤ b → chain q x j i ≤ chain q x j b := by
  unfold chain
  refine ⟨by split <;> omega, by split <;> omega, by split <;> omega, ?_⟩
  intro b le
  split <;> split <;> omega

#print axioms precise
#print axioms margin
#print axioms many
#print axioms valid
end Packed
