/-
Net.lean -- counted with their signs, the copies of a meaning never change in number.
Lean 4.15.0 core only. No `sorry`, no `native_decide`.
-/
namespace Net

/-! ## 1. Any size: if swapping actor and target flips the sign, all traces of a round cancel. -/
def sum {α : Type} : List α → (α → Int) → Int
  | [], _ => 0
  | x :: xs, g => g x + sum xs g
theorem sum_zero {α : Type} : ∀ l : List α, sum l (fun _ => 0) = 0
  | [] => rfl
  | _ :: xs => by simp [sum, sum_zero xs]
theorem sum_add {α : Type} (g h : α → Int) : ∀ l : List α, sum l (fun x => g x + h x) = sum l g + sum l h
  | [] => rfl
  | x :: xs => by simp only [sum, sum_add g h xs]; omega
theorem sum_neg {α : Type} (g : α → Int) : ∀ l : List α, sum l (fun x => - g x) = - sum l g
  | [] => rfl
  | x :: xs => by simp only [sum, sum_neg g xs]; omega
theorem swap {α : Type} (f : α → α → Int) (k : List α) : ∀ l : List α,
    sum l (fun x => sum k (fun y => f x y)) = sum k (fun y => sum l (fun x => f x y))
  | [] => by simp [sum, sum_zero]
  | x :: xs => by simp only [sum, swap f k xs]; rw [← sum_add]
theorem traces_cancel {α : Type} (f : α → α → Int) (anti : ∀ x y, f x y = - f y x) (l : List α) :
    sum l (fun x => sum l (fun y => f x y)) = 0 := by
  have h := swap f l l
  have e : (fun y => sum l (fun x => f x y)) = fun y => - sum l (fun x => f y x) := by
    funext y; rw [← sum_neg]; congr; funext x; exact anti x y
  rw [e, sum_neg] at h
  omega

/-! ## 2. One pair with signs. A signed word is (x, z, minus). -/
structure W where (x z minus : Bool) deriving DecidableEq
def B (p q : W) : Bool := xor (p.x && q.z) (p.z && q.x)
def mul (p q : W) : W := ⟨xor p.x q.x, xor p.z q.z, xor (xor p.minus q.minus) (p.z && q.x)⟩
/-- +1, -1 or 0: what a word adds to the signed count of the meaning (x, z) -/
def val (mx mz : Bool) (w : W) : Int := if w.x = mx ∧ w.z = mz then (if w.minus then -1 else 1) else 0
def trace (mx mz : Bool) (p q : W) : Int := if B p q then val mx mz (mul p q) else 0
theorem trace_anti (mx mz : Bool) : ∀ p q : W, trace mx mz p q = - trace mx mz q p := by
  rintro ⟨a, b, c⟩ ⟨d, e, f⟩
  cases mx <;> cases mz <;> cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> rfl

/-- signed count of a meaning after a round: the start, plus every trace of the items there were -/
def after (mx mz : Bool) (start items : List W) : Int :=
  sum start (val mx mz) + sum items (fun p => sum items (fun q => trace mx mz p q))
/-- **The law.** Whatever items there were, the signed count is the count at the start. -/
theorem net_never_changes (mx mz : Bool) (start items : List W) :
    after mx mz start items = sum start (val mx mz) := by
  unfold after; rw [traces_cancel _ (trace_anti mx mz)]; omega

/-- one of each at the start gives net one, for ever; three of each gives net three -/
def one : List W := [⟨true, false, false⟩, ⟨false, true, false⟩, ⟨true, true, false⟩]
theorem one_stays_one (items : List W) : after true true one items = 1 := by rw [net_never_changes]; decide
theorem three_must_be_put_in (items : List W) : after true true (one ++ one ++ one) items = 3 := by
  rw [net_never_changes]; decide

#print axioms traces_cancel
#print axioms trace_anti
#print axioms net_never_changes
#print axioms one_stays_one
#print axioms three_must_be_put_in
end Net
