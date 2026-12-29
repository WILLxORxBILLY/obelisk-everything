import Necessity
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry
namespace Five
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
variable {w v : List (P n)} {x y a b : P n}
local notation "B" => pairD D
local notation "T" => turnProfile D
local infixl:65 " +ₒ " => otherProfile
-- Add only the actors of positive occurrences. Multiplicities matter.
def total : List (P n) → P n
  | [] => fun _ => false
  | a::w => a +ₒ total w

theorem accumulate (x : P n) (w : List (P n)) :
    run D x w = x +ₒ total (hits D x w) := by
  induction w generalizing x with
  | nil =>
    funext i
    simp [run,hits,total,otherProfile]
  | cons a w ih =>
    rw [run,ih,hits]
    cases h : B a x with
    | false =>
      have j : T a x = x := by simp [turnProfile,h]
      simp only [j,Bool.false_eq_true,↓reduceIte]
    | true =>
      have j : T a x = x +ₒ a := by rw [turnProfile,ite_eq_left h]
      simp only [j,↓reduceIte,total]
      funext i
      exact Bool.xor_assoc _ _ _

theorem recovered (x : P n) (w : List (P n)) :
    total (hits D x w) = x +ₒ run D x w := by
  rw [accumulate,Activity.cancel]

theorem balance (r x : P n) (w : List (P n)) :
    B r (total (hits D x w)) = (B r x ^^ B r (run D x w)) := by
  rw [recovered,Routing.addR]

theorem same_record :
    Row D (run D x w) (run D x v) ↔
    Row D (total (hits D x w)) (total (hits D x v)) := by
  unfold Row
  exact forall_congr' fun r => by rw [balance,balance,Bool.xor_right_inj]

include sym
theorem read_sum (r : P n) (w : List (P n)) :
    B r (total w) = parity D r w := by
  induction w with
  | nil => rw [total,parity,zero_read]
  | cons a w ih => rw [total,Routing.addR,ih,pairD_symm D sym r a,parity]

theorem odd (r x : P n) (w : List (P n)) :
    Flip D x r w ↔ parity D r (hits D x w) = true := by
  rw [Flip,← read_sum D sym,balance]
  cases B r x <;> cases B r (run D x w) <;> decide

theorem necessary_sum (r x : P n) (w : List (P n)) (e : Flip D x r w) :
    ∃ a ∈ hits D x w, B r a = true := by
  apply Classical.byContradiction
  intro no
  have none (a) (h : a ∈ hits D x w) : B a r = false := by
    rw [pairD_symm D sym]
    cases u : B r a
    · rfl
    · exact False.elim (no ⟨a,h,u⟩)
  have p := (odd D sym r x w).mp e
  rw [silent D none] at p; contradiction
end Five
#print axioms Five.accumulate
#print axioms Five.recovered
#print axioms Five.balance
#print axioms Five.same_record
#print axioms Five.read_sum
#print axioms Five.odd
#print axioms Five.necessary_sum
