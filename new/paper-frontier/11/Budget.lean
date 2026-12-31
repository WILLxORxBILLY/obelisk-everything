import Std
namespace Paid
-- Binary replies, one branch with the true bit, one branch charging an error.
def balls : Nat → Nat → Nat
 | 0, _ => 1
 | _+1, 0 => 1
 | n+1,t+1 => balls n (t+1) + balls n t

-- In a padded k-query tree different candidates may have different remaining budgets.
-- A valid leaf has at most one candidate. The next truthful bit may depend on history.
def load (remaining : List Nat) (k : Nat) := (remaining.map (balls k)).sum
def debit (reply : Bool) : List (Bool × Nat) → List Nat
 | [] => []
 | (b,n)::xs => if b = reply then n :: debit reply xs else
     match n with
     | 0 => debit reply xs
     | n+1 => n :: debit reply xs
@[simp] theorem zeroBudget (k : Nat) : balls k 0 = 1 := by cases k <;> rfl
theorem splitLoad (xs : List (Bool × Nat)) (k : Nat) :
 load (xs.map Prod.snd) (k+1) = load (debit false xs) k + load (debit true xs) k := by
 induction xs with
 | nil => simp [load,debit]
 | cons a l ih =>
   obtain ⟨b,n⟩ := a
   unfold load at *
   cases b <;> cases n <;> simp [debit,balls] at * <;> omega

inductive Separable : Nat → List Nat → Prop where
 | leaf (l) (h : List.length l ≤ 1) : Separable 0 l
 | node (k) (x : List (Bool × Nat))
   (no : Separable k (debit false x))
   (yes : Separable k (debit true x)) :
   Separable (k+1) (x.map Prod.snd)

theorem capacity {l : List Nat} {k : Nat} (h : Separable k l) : load l k ≤ 2^k := by
 induction h with
 | leaf l h =>
   cases l with
   | nil => simp [load]
   | cons a l =>
     have hl : l = [] := by simpa using h
     simp [load,hl,balls]
 | node k x _ _ i j =>
   rw [splitLoad, Nat.pow_succ]
   omega

theorem charge (n t k : Nat) (h : Separable k (List.replicate n t)) :
 n * balls k t ≤ 2^k := by
 have c := capacity h
 have f : ∀ m, load (List.replicate m t) k = m * balls k t := by
   intro m
   induction m with
   | zero => simp [load]
   | succ m ih =>
     unfold load at *
     rw [List.replicate_succ,Nat.succ_mul]
     simp only [List.map_cons,List.sum_cons,ih,Nat.add_comm]
 rwa [f] at c

theorem lower :
 32*balls 4 0 > 2^4 ∧ 32*balls 8 1 > 2^8 ∧ 32*balls 11 2 > 2^11 ∧
 4608*balls 12 0 > 2^12 ∧ 4608*balls 16 1 > 2^16 ∧ 4608*balls 19 2 > 2^19 := by decide

-- Private losses in E/U at x=3 on the first two active slots.
theorem check (u a b : Bool) :
 (((if u then b else a) && (if u then a else b)) = true) ↔ a = true ∧ b = true :=
 by decide +revert
#print axioms charge
#print axioms lower
#print axioms check
end Paid
