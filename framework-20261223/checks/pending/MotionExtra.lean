/-
Motion.lean -- the total never changes, and the total drives every part. One other pair, both sign choices.
Lean 4.15.0 core only. No `sorry`, no `native_decide`.
An item is (name of the start item it descends from as target, signed word). Words are 0..7: n / 2 is the
meaning (0 nothing, 1 is, 2 isn't, 3 both), n % 2 the sign. `l = true`: no preferred axis (all three square
to -1, quaternion). `l = false`: real signs (is, isn't square to +1, both to -1).
-/
set_option maxRecDepth 100000
namespace Motion

structure T where (x z y : Int) deriving DecidableEq
def T.add (p q : T) : T := ⟨p.x + q.x, p.z + q.z, p.y + q.y⟩
def T.sub (p q : T) : T := ⟨p.x - q.x, p.z - q.z, p.y - q.y⟩
def T.smul (k : Int) (p : T) : T := ⟨k * p.x, k * p.z, k * p.y⟩
def zero : T := ⟨0, 0, 0⟩
theorem ext {p q : T} (a : p.x = q.x) (b : p.z = q.z) (c : p.y = q.y) : p = q := by
  cases p; cases q; simp only at a b c; rw [a, b, c]
/-- half of PQ - QP -/
def br (l : Bool) (P Q : T) : T :=
  if l then ⟨P.z * Q.y - P.y * Q.z, P.y * Q.x - P.x * Q.y, P.x * Q.z - P.z * Q.x⟩
  else ⟨P.y * Q.z - P.z * Q.y, P.x * Q.y - P.y * Q.x, P.x * Q.z - P.z * Q.x⟩
/-- the symmetric part: P times P is this number -/
def dot (l : Bool) (P Q : T) : Int :=
  if l then -(P.x * Q.x + P.z * Q.z + P.y * Q.y) else P.x * Q.x + P.z * Q.z - P.y * Q.y

/-! ## Words -/
abbrev W := Fin 8
def sgn (l : Bool) (u v : Nat) : Nat :=
  if l then (if u = 0 ∨ v = 0 then 0 else if u = v ∨ (u, v) = (2, 1) ∨ (u, v) = (3, 2) ∨ (u, v) = (1, 3) then 1 else 0)
  else (u / 2) * (v % 2)
def mul (l : Bool) (p q : W) : W :=
  ⟨(2 * ((p.val / 2) ^^^ (q.val / 2)) + (p.val % 2 + q.val % 2 + sgn l (p.val / 2) (q.val / 2)) % 2) % 8, Nat.mod_lt _ (by decide)⟩
def other (p q : W) : Bool := ((p.val / 4) * (q.val / 2 % 2) + (p.val / 2 % 2) * (q.val / 4)) % 2 == 1
def vec (p : W) : T :=
  let s : Int := if p.val % 2 = 0 then 1 else -1
  if p.val / 2 = 1 then ⟨s, 0, 0⟩ else if p.val / 2 = 2 then ⟨0, s, 0⟩ else if p.val / 2 = 3 then ⟨0, 0, s⟩ else zero
/-- the word product of two other items is the bracket; for silent items the bracket is nothing -/
theorem word_is_bracket : ∀ (l : Bool) (p q : W),
    (other p q = true → vec (mul l p q) = br l (vec p) (vec q)) ∧ (other p q = false → br l (vec p) (vec q) = zero) := by decide
theorem assoc_words : ∀ (l : Bool) (p q r : W), mul l (mul l p q) r = mul l p (mul l q r) := by decide

/-! ## The run: start, plus one trace for every ordered positive pair of the items there are. The target keeps the trace. -/
variable {N : Type}
def row (l : Bool) (i : N × W) : List (N × W) → List (N × W)
  | [] => []
  | j :: js => if other i.2 j.2 then (j.1, mul l i.2 j.2) :: row l i js else row l i js
def traces (l : Bool) : List (N × W) → List (N × W) → List (N × W)
  | [], _ => []
  | i :: is, L => row l i L ++ traces l is L
def run (l : Bool) (start : List (N × W)) : Nat → List (N × W)
  | 0 => start
  | n + 1 => start ++ traces l (run l start n) (run l start n)
/-- signed total of the items chosen by `f` -/
def tot (f : N → Bool) : List (N × W) → T
  | [] => zero
  | j :: js => T.add (if f j.1 then vec j.2 else zero) (tot f js)
def all : N → Bool := fun _ => true

theorem add_assoc' (p q r : T) : T.add (T.add p q) r = T.add p (T.add q r) := by apply ext <;> simp only [T.add] <;> omega
theorem zero_add' (p : T) : T.add zero p = p := by apply ext <;> simp only [T.add, zero] <;> omega
theorem br_add_right (l : Bool) (P Q R : T) : br l P (T.add Q R) = T.add (br l P Q) (br l P R) := by
  cases l <;> apply ext <;> simp only [br, T.add, Int.mul_add, if_true, if_false, Bool.false_eq_true] <;> omega
theorem br_add_left (l : Bool) (P Q R : T) : br l (T.add P Q) R = T.add (br l P R) (br l Q R) := by
  cases l <;> apply ext <;> simp only [br, T.add, Int.add_mul, if_true, if_false, Bool.false_eq_true] <;> omega
theorem br_sub_right (l : Bool) (P Q R : T) : br l P (T.sub Q R) = T.sub (br l P Q) (br l P R) := by
  cases l <;> apply ext <;> simp only [br, T.sub, Int.mul_sub, if_true, if_false, Bool.false_eq_true] <;> omega
theorem br_zero_left (l : Bool) (Q : T) : br l zero Q = zero := by cases l <;> apply ext <;> simp [br, zero]
theorem br_zero_right (l : Bool) (Q : T) : br l Q zero = zero := by cases l <;> apply ext <;> simp [br, zero]
/-- the whole is silent to itself -/
theorem br_self (l : Bool) (P : T) : br l P P = zero := by
  cases l <;> apply ext <;> simp [br, zero, Int.mul_comm P.y P.x, Int.mul_comm P.y P.z, Int.mul_comm P.z P.x] <;> omega

theorem tot_append (f : N → Bool) : ∀ A B : List (N × W), tot f (A ++ B) = T.add (tot f A) (tot f B)
  | [], B => by simp [tot, zero_add']
  | a :: A, B => by
      show T.add _ (tot f (A ++ B)) = _
      rw [tot_append f A B, ← add_assoc']; rfl
theorem row_tot (l : Bool) (f : N → Bool) (i : N × W) : ∀ L, tot f (row l i L) = br l (vec i.2) (tot f L)
  | [] => by simp [row, tot, br_zero_right]
  | j :: js => by
      obtain ⟨h1, h2⟩ := word_is_bracket l i.2 j.2
      cases o : other i.2 j.2
      · simp only [row, o, if_false, Bool.false_eq_true, tot, br_add_right, row_tot l f i js]
        by_cases c : f j.1 = true
        · simp only [c, if_true, h2 o, zero_add']
        · simp only [c, if_false, br_zero_right, zero_add', Bool.false_eq_true]
      · simp only [row, o, if_true, tot, br_add_right, row_tot l f i js]
        by_cases c : f j.1 = true
        · simp only [c, if_true, h1 o]
        · simp only [c, if_false, br_zero_right, Bool.false_eq_true]
theorem traces_tot (l : Bool) (f : N → Bool) (L : List (N × W)) : ∀ K, tot f (traces l K L) = br l (tot all K) (tot f L)
  | [] => by simp [traces, tot, br_zero_left]
  | i :: is => by simp only [traces, tot_append, row_tot, traces_tot l f L is, tot, all, if_true, br_add_left]

/-- **1. The total never changes.** -/
theorem total_kept (l : Bool) (start : List (N × W)) : ∀ n, tot all (run l start n) = tot all start
  | 0 => rfl
  | n + 1 => by
      rw [run, tot_append, traces_tot, br_self]; apply ext <;> simp only [T.add, zero] <;> omega
/-- **2. The total drives every part.** `f` picks any part of the start and what descends from it. -/
theorem motion (l : Bool) (start : List (N × W)) (f : N → Bool) (n : Nat) :
    tot f (run l start (n + 1)) = T.add (tot f start) (br l (tot all start) (tot f (run l start n))) := by
  rw [run, tot_append, traces_tot, total_kept]
/-- what is new in a part in round n + 1 -/
def new (l : Bool) (start : List (N × W)) (f : N → Bool) (n : Nat) : T :=
  T.sub (tot f (run l start (n + 1))) (tot f (run l start n))
theorem new_step (l : Bool) (start : List (N × W)) (f : N → Bool) (n : Nat) :
    new l start f (n + 1) = br l (tot all start) (new l start f n) := by
  unfold new; rw [motion l start f (n + 1), motion l start f n, br_sub_right]
  apply ext <;> simp only [T.add, T.sub] <;> omega
theorem new_zero (l : Bool) (start : List (N × W)) (f : N → Bool) : new l start f 0 = br l (tot all start) (tot f start) := by
  unfold new; rw [motion]; apply ext <;> simp only [T.add, T.sub, run] <;> omega
/-- acting three times with the total is acting once, times the square of the total -/
theorem three_is_one (l : Bool) (P Q : T) : br l P (br l P (br l P Q)) = T.smul (dot l P P) (br l P Q) := by
  cases l <;> apply ext <;>
    simp only [br, dot, T.smul, if_true, if_false, Bool.false_eq_true, Int.mul_sub, Int.sub_mul, Int.add_mul, Int.neg_mul,
      Int.mul_assoc, Int.mul_left_comm P.z P.x, Int.mul_left_comm P.y P.x, Int.mul_left_comm P.y P.z] <;> omega
/-- **3. The clock.** Two rounds multiply what is new by the square of the total. -/
theorem clock (l : Bool) (start : List (N × W)) (f : N → Bool) : ∀ n,
    new l start f (n + 2) = T.smul (dot l (tot all start) (tot all start)) (new l start f n)
  | 0 => by rw [new_step, new_step, new_zero, three_is_one]
  | n + 1 => by rw [new_step l start f (n + 2), new_step l start f (n + 1), new_step l start f n, three_is_one]
/-- **4. No preferred axis: the square is negative unless the total is nothing.** So two rounds always reverse,
and four rounds always return the direction: a quarter turn each round, from every start. -/
theorem quarter_turn_forced (P : T) (h : P ≠ zero) : dot true P P < 0 := by
  have sq : ∀ a : Int, 0 ≤ a * a := fun a => by
    rcases Int.le_total 0 a with k | k
    · exact Int.mul_nonneg k k
    · exact Int.mul_nonneg_of_nonpos_of_nonpos k k
  have pos : ∀ a : Int, a ≠ 0 → 0 < a * a := fun a k => by
    rcases Int.lt_or_gt_of_ne k with k | k
    · exact Int.mul_pos_of_neg_of_neg k k
    · exact Int.mul_pos k k
  have a := sq P.x; have b := sq P.z; have c := sq P.y
  simp only [dot, if_true]
  by_cases hx : P.x = 0
  · by_cases hz : P.z = 0
    · by_cases hy : P.y = 0
      · exact absurd (ext hx hz hy) h
      · have := pos _ hy; omega
    · have := pos _ hz; omega
  · have := pos _ hx; omega

/-- Obelisk's own start: one `is`, one `isn't`. With no preferred axis the square is -2, with real signs +2. -/
def own : List (Bool × W) := [(true, 2), (false, 4)]
theorem own_squares : dot true (tot all own) (tot all own) = -2 ∧ dot false (tot all own) (tot all own) = 2 := by decide
theorem own_moves : new true own id 0 = ⟨0, 0, -1⟩ ∧ new true own id 1 = ⟨-1, 1, 0⟩ := by decide


/-! ## AUDITOR'S ADDITIONS (what M4 says in English and the file does not state) -/
theorem smul_zero (k : Int) : T.smul k zero = zero := by apply ext <;> simp [T.smul, zero]
/-- a part that moves needs a total that is not nothing -/
theorem moves_needs_total (l : Bool) (start : List (N × W)) (f : N → Bool) (h : new l start f 0 ≠ zero) : tot all start ≠ zero := by
  intro z; apply h; rw [new_zero, z, br_zero_left]
def flat (P Q : T) : Int := P.x * Q.x + P.z * Q.z + P.y * Q.y
/-- no preferred axis: each round's news is at a right angle to the last, and to the total -/
theorem right_angle (P Q : T) : flat Q (br true P Q) = 0 ∧ flat P (br true P Q) = 0 := by
  constructor <;> simp only [flat, br, if_true, Int.mul_sub] <;>
    simp only [Int.mul_left_comm Q.x P.z, Int.mul_left_comm Q.x P.y, Int.mul_left_comm Q.z P.y, Int.mul_left_comm Q.z P.x, Int.mul_left_comm Q.y P.x, Int.mul_left_comm Q.y P.z,
      Int.mul_comm Q.z Q.x, Int.mul_comm Q.y Q.x, Int.mul_comm Q.y Q.z, Int.mul_left_comm P.z P.x, Int.mul_left_comm P.y P.x, Int.mul_left_comm P.y P.z] <;> omega
/-- the clock in full, no preferred axis: two rounds reverse, for every part of every start, by a factor below nothing -/
theorem reverses (start : List (N × W)) (f : N → Bool) (h : new true start f 0 ≠ zero) (n : Nat) :
    ∃ k : Int, k < 0 ∧ new true start f (n + 2) = T.smul k (new true start f n) :=
  ⟨_, quarter_turn_forced _ (moves_needs_total true start f h), clock true start f n⟩
theorem smul_ne (k : Int) (hk : k < 0) (P : T) (h : P ≠ zero) : T.smul k P ≠ zero := by
  intro z; apply h
  have a := congrArg T.x z; have b := congrArg T.z z; have c := congrArg T.y z
  simp only [T.smul, zero] at a b c
  have e : k ≠ 0 := by omega
  exact ext ((Int.mul_eq_zero.mp a).resolve_left e) ((Int.mul_eq_zero.mp b).resolve_left e) ((Int.mul_eq_zero.mp c).resolve_left e)
/-- and it never stops -/
theorem never_stops (start : List (N × W)) (f : N → Bool) (h : new true start f 0 ≠ zero) : ∀ n, new true start f n ≠ zero ∧ new true start f (n + 1) ≠ zero
  | 0 => ⟨h, fun z => by
      obtain ⟨k, hk, e⟩ := reverses start f h 0
      have : new true start f 2 = zero := by rw [new_step, z, br_zero_right]
      exact smul_ne k hk _ h (e.symm.trans this)⟩
  | n + 1 => ⟨(never_stops start f h n).2, fun z => by
      obtain ⟨k, hk, e⟩ := reverses start f h n
      exact smul_ne k hk _ (never_stops start f h n).1 (e.symm.trans z)⟩
/-- a start with as many of each word as of its opposite has total nothing, so no part of it ever moves -/
def balanced : List (Nat × W) := [(0, 2), (1, 3), (2, 4), (3, 5), (4, 6), (5, 7)]
theorem balanced_still (l : Bool) (f : Nat → Bool) : ∀ n, new l balanced f n = zero
  | 0 => by rw [new_zero, show tot all balanced = zero by decide, br_zero_left]
  | n + 1 => by rw [new_step, show tot all balanced = zero by decide, br_zero_left]
#print axioms right_angle
#print axioms reverses
#print axioms never_stops
#print axioms balanced_still
#print axioms total_kept
#print axioms motion
#print axioms clock
#print axioms quarter_turn_forced
#print axioms own_moves
end Motion
