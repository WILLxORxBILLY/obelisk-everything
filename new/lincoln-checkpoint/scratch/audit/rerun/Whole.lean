/-
Whole.lean -- the whole keeps its total. What that forces, and what one whole shows another.
Lean 4.15.0 core only. No `sorry`, no `native_decide`.
-/
namespace Whole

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
theorem sum_mul {α : Type} (k : Int) (g : α → Int) : ∀ l : List α, sum l (fun x => k * g x) = k * sum l g
  | [] => by simp [sum]
  | x :: xs => by simp only [sum, sum_mul k g xs, Int.mul_add]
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

/-! ## 1. Any number of pairs. A signed word is a meaning with a sign; `c` is the crossing sign (step 39),
and two words are other exactly when c(a,b) and c(b,a) differ. -/
section Any
variable {V I : Type} [DecidableEq V] (add : V → V → V) (comm : ∀ x y, add x y = add y x) (c : V → V → Bool)
  (g : I → V × Bool)
def B (p q : V × Bool) : Bool := xor (c p.1 q.1) (c q.1 p.1)
def mul (p q : V × Bool) : V × Bool := (add p.1 q.1, xor (xor p.2 q.2) (c p.1 q.1))
def val (m : V) (w : V × Bool) : Int := if w.1 = m then (if w.2 then -1 else 1) else 0
/-- An item i has the signed word `g i` and may carry any history besides. `w i j` = how many traces the law
leaves when i acts on j; the law may read the history. What a round adds to the total of meaning m: -/
def change (w : I → I → Nat) (l : List I) (m : V) : Int :=
  sum l (fun i => sum l (fun j => (w i j : Int) * val m (mul add c (g i) (g j))))

include comm in
theorem other_flips (p q : V × Bool) (h : B c p q = true) (m : V) :
    val m (mul add c p q) = - val m (mul add c q p) := by
  unfold B at h; unfold val mul; simp only [comm q.1 p.1]
  by_cases e : add p.1 q.1 = m <;> simp only [e, if_true, if_false]
  · revert h; cases c p.1 q.1 <;> cases c q.1 p.1 <;> cases p.2 <;> cases q.2 <;> simp
  · rfl
include comm in
theorem silent_adds (p q : V × Bool) (h : B c p q = false) (m : V) :
    val m (mul add c p q) = val m (mul add c q p) := by
  unfold B at h; unfold val mul; simp only [comm q.1 p.1]
  by_cases e : add p.1 q.1 = m <;> simp only [e, if_true, if_false]
  revert h; cases c p.1 q.1 <;> cases c q.1 p.1 <;> cases p.2 <;> cases q.2 <;> simp
theorem val_self (w : V × Bool) : val w.1 w = 1 ∨ val w.1 w = -1 := by
  unfold val; cases w.2 <;> simp

include comm in
/-- **One principle, two rules.** The total never changes, for every collection, exactly when
(1) silence leaves no trace and (2) actor and target are treated alike. -/
theorem keeps_total_iff (w : I → I → Nat) :
    (∀ l m, change add c g w l m = 0) ↔
    ((∀ i j, B c (g i) (g j) = false → w i j = 0) ∧ (∀ i j, w i j = w j i)) := by
  constructor
  · intro h
    have own : ∀ i, w i i = 0 := by
      intro i
      have k := h [i] (mul add c (g i) (g i)).1
      simp only [change, sum, Int.add_zero] at k
      rcases val_self (mul add c (g i) (g i)) with e | e <;> rw [e] at k <;> omega
    have two : ∀ i j, (w i j : Int) * val (mul add c (g i) (g j)).1 (mul add c (g i) (g j))
        + (w j i : Int) * val (mul add c (g i) (g j)).1 (mul add c (g j) (g i)) = 0 := by
      intro i j
      have k := h [i, j] (mul add c (g i) (g j)).1
      simp only [change, sum, Int.add_zero, own, Int.ofNat_zero, Int.zero_mul, Int.zero_add] at k
      simpa using k
    have both : ∀ i j, (B c (g i) (g j) = false → w i j = 0 ∧ w j i = 0) ∧ w i j = w j i := by
      intro i j
      have k := two i j
      cases s : B c (g i) (g j)
      · rw [← silent_adds add comm c _ _ s] at k
        rcases val_self (mul add c (g i) (g j)) with e | e <;> rw [e] at k <;>
          exact ⟨fun _ => by omega, by omega⟩
      · have f := other_flips add comm c _ _ s (mul add c (g i) (g j)).1
        have f' : val (mul add c (g i) (g j)).1 (mul add c (g j) (g i))
            = - val (mul add c (g i) (g j)).1 (mul add c (g i) (g j)) := by omega
        rw [f'] at k
        rcases val_self (mul add c (g i) (g j)) with e | e <;> rw [e] at k <;>
          exact ⟨fun x => by simp at x, by omega⟩
    exact ⟨fun i j s => ((both i j).1 s).1, fun i j => (both i j).2⟩
  · rintro ⟨h1, h2⟩ l m
    apply traces_cancel
    intro i j
    cases s : B c (g i) (g j)
    · have s' : B c (g j) (g i) = false := by unfold B at s ⊢; rw [Bool.xor_comm]; exact s
      rw [h1 i j s, h1 j i s']; simp
    · rw [other_flips add comm c _ _ s m, h2 i j, Int.mul_neg]
end Any

/-! ## 2. One pair: what one whole leaves on another is the cross product of their totals. -/
abbrev W := (Bool × Bool) × Bool
def ad (x y : Bool × Bool) : Bool × Bool := (xor x.1 y.1, xor x.2 y.2)
def cr (x y : Bool × Bool) : Bool := x.2 && y.1
def tr (m : Bool × Bool) (p q : W) : Int := if B cr p q then val m (mul ad cr p q) else 0
def x : Bool × Bool := (true, false)
def z : Bool × Bool := (false, true)
def y : Bool × Bool := (true, true)
def net (P : List W) (m : Bool × Bool) : Int := sum P (val m)
def onto (P Q : List W) (m : Bool × Bool) : Int := sum P (fun p => sum Q (fun q => tr m p q))

theorem tr_y : ∀ p q : W, tr y p q = val x p * val z q + (- val z p) * val x q := by
  rintro ⟨⟨a, b⟩, s⟩ ⟨⟨d, e⟩, u⟩
  cases a <;> cases b <;> cases s <;> cases d <;> cases e <;> cases u <;> rfl
theorem tr_x : ∀ p q : W, tr x p q = val y p * val z q + (- val z p) * val y q := by
  rintro ⟨⟨a, b⟩, s⟩ ⟨⟨d, e⟩, u⟩
  cases a <;> cases b <;> cases s <;> cases d <;> cases e <;> cases u <;> rfl
theorem tr_z : ∀ p q : W, tr z p q = val x p * val y q + (- val y p) * val x q := by
  rintro ⟨⟨a, b⟩, s⟩ ⟨⟨d, e⟩, u⟩
  cases a <;> cases b <;> cases s <;> cases d <;> cases e <;> cases u <;> rfl
theorem factor (P Q : List W) (m a b : Bool × Bool)
    (h : ∀ p q : W, tr m p q = val a p * val b q + (- val b p) * val a q) :
    onto P Q m = net P a * net Q b - net P b * net Q a := by
  unfold onto net
  have e : (fun p => sum Q (fun q => tr m p q)) = fun p => sum Q (val b) * val a p + (- sum Q (val a)) * val b p := by
    funext p
    have : (fun q => tr m p q) = fun q => val a p * val b q + (- val b p) * val a q := by funext q; exact h p q
    rw [this, sum_add, sum_mul, sum_mul, Int.mul_comm (val a p), Int.neg_mul, Int.neg_mul, Int.mul_comm (val b p)]
  rw [e, sum_add, sum_mul, sum_mul, Int.mul_comm (sum Q (val b)), Int.neg_mul, Int.mul_comm (sum Q (val a))]
  omega
/-- **From outside, a whole is its total.** Nothing else about P or Q enters. -/
theorem cross_product (P Q : List W) :
    onto P Q y = net P x * net Q z - net P z * net Q x ∧
    onto P Q x = net P y * net Q z - net P z * net Q y ∧
    onto P Q z = net P x * net Q y - net P y * net Q x :=
  ⟨factor P Q y x z tr_y, factor P Q x y z tr_x, factor P Q z x y tr_z⟩
/-- action and reaction are equal and opposite -/
theorem reaction (P Q : List W) : onto P Q y = - onto Q P y ∧ onto P Q x = - onto Q P x ∧ onto P Q z = - onto Q P z := by
  obtain ⟨a, b, d⟩ := cross_product P Q; obtain ⟨a', b', d'⟩ := cross_product Q P
  rw [a, b, d, a', b', d']
  simp only [Int.mul_comm (net Q x), Int.mul_comm (net Q y), Int.mul_comm (net Q z)]
  refine ⟨?_, ?_, ?_⟩ <;> omega

#print axioms keeps_total_iff
#print axioms cross_product
#print axioms reaction
end Whole
