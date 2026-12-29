import Std

/-! Integer bounds for forests of adaptive binary decisions. Keep
    single-child branches for the mean cost. For the anytime bound,
    suppress all decisions with only one attainable continuation. -/
set_option autoImplicit false
namespace CrossingCost

inductive Tree
  | empty
  | leaf
  | fork (x y : Tree)
open Tree

def leaves : Tree → Nat
  | empty => 0
  | leaf => 1
  | fork x y => leaves x + leaves y

def work : Tree → Nat
  | empty | leaf => 0
  | fork x y => work x + work y + leaves x + leaves y

def depth : Tree → Nat
  | empty | leaf => 0
  | fork x y => 1 + max (depth x) (depth y)

/-- Each nonempty leaf is one transcript. -/
theorem capacity (x : Tree) (q : Nat) (h : depth x ≤ q) : leaves x ≤ 2^q := by
  induction x generalizing q with
  | empty => simp [leaves]
  | leaf => exact Nat.pow_pos (by decide : 0 < 2)
  | fork x y a b =>
    simp only [depth] at h
    cases q with
    | zero => omega
    | succ k =>
      have hx := a k (by omega)
      have hy := b k (by omega)
      rw [leaves,Nat.pow_succ]
      omega

theorem budget (f : List Tree) (q : Nat) (h : ∀ x ∈ f, depth x ≤ q) :
    (f.map leaves).sum ≤ f.length * 2^q := by
  induction f with
  | nil => simp
  | cons x f ih =>
    have hx := capacity x q (h x (by simp))
    have hf := ih (fun y hy => h y (by simp [hy]))
    simp only [List.map_cons,List.sum_cons,List.length_cons,Nat.succ_mul]
    omega

private theorem one (k : Nat) : k+1 ≤ 2^k := by
  induction k with
  | zero => decide
  | succ k ih => rw [Nat.pow_succ]; omega

/-- Integer supporting lines of the exact length bound. For k>0
a balanced tree with depths k and k−1 gives equality. -/
theorem supporting (x : Tree) (k : Nat) :
    (k+1)*leaves x ≤ work x + 2^k := by
  induction x generalizing k with
  | empty => simp [leaves]
  | leaf => simpa [leaves,work] using one k
  | fork x y a b =>
    cases k with
    | zero =>
      simp [work,leaves]
      omega
    | succ k =>
      have hx := a k
      have hy := b k
      rw [leaves,work,Nat.succ_mul,Nat.mul_add,Nat.pow_succ]
      omega

/-- Forest off a fixed cut, one tree per pair of supplied record
and known inner values. Works for nonlinear records. -/
theorem cut (f : List Tree) (k : Nat) :
    (k+1)*(f.map leaves).sum ≤ (f.map work).sum + f.length * 2^k := by
  induction f with
  | nil => simp
  | cons x f ih =>
    have hx := supporting x k
    simp only [List.map_cons,List.sum_cons,List.length_cons,Nat.succ_mul f.length,Nat.mul_add]
    omega

#print axioms capacity
#print axioms budget
#print axioms supporting
#print axioms cut
end CrossingCost
