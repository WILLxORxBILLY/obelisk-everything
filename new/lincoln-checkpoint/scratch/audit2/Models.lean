/-
AnySystem.lean -- any number of pairs: the start is the system, and the run is its evolution, term by term.
Lean 4.15.0 core only. No `sorry`, no `native_decide`.
Words are carried by any table algebra R in which other words anticommute and silent words commute.
-/
namespace AnySystem

/-- just what is needed of the tables: add, multiply, negate, and no table is its own negative except nothing -/
class Tab (R : Type) extends Add R, Mul R, Neg R, Zero R where
  add_comm : ∀ a b : R, a + b = b + a
  add_assoc : ∀ a b c : R, a + b + c = a + (b + c)
  zero_add : ∀ a : R, 0 + a = a
  neg_add : ∀ a : R, -a + a = 0
  mul_add : ∀ a b c : R, a * (b + c) = a * b + a * c
  add_mul : ∀ a b c : R, (a + b) * c = a * c + b * c
  halve : ∀ a : R, a + a = 0 → a = 0
open Tab
variable {R : Type} [Tab R]
instance : Std.Commutative (α := R) (· + ·) := ⟨add_comm⟩
instance : Std.Associative (α := R) (· + ·) := ⟨add_assoc⟩
theorem add_zero (a : R) : a + 0 = a := by rw [add_comm, zero_add]
theorem add_neg (a : R) : a + -a = 0 := by rw [add_comm, neg_add]
theorem cancel {a b c : R} (h : a + b = a + c) : b = c := by
  have : -a + (a + b) = -a + (a + c) := by rw [h]
  rwa [← add_assoc, ← add_assoc, neg_add, zero_add, zero_add] at this
theorem neg_sum (a b : R) : -(a + b) = -a + -b := by
  apply cancel (a := a + b); rw [add_neg]
  rw [show a + b + (-a + -b) = (a + -a) + (b + -b) by ac_rfl, add_neg, add_neg, zero_add]
theorem mul_zero (a : R) : a * 0 = 0 := by
  apply cancel (a := a * 0); rw [← mul_add, add_zero, add_zero]
theorem zero_mul (a : R) : 0 * a = 0 := by
  apply cancel (a := 0 * a); rw [← add_mul, add_zero, add_zero]
/-- PQ - QP -/
def comm (a b : R) : R := a * b + -(b * a)
theorem comm_add_left (a b c : R) : comm (a + b) c = comm a c + comm b c := by
  unfold comm; rw [add_mul, mul_add, neg_sum]; ac_rfl
theorem comm_add_right (a b c : R) : comm a (b + c) = comm a b + comm a c := by
  unfold comm; rw [add_mul, mul_add, neg_sum]; ac_rfl
theorem comm_self (a : R) : comm a a = 0 := add_neg _
theorem comm_zero_left (a : R) : comm 0 a = 0 := by unfold comm; rw [mul_zero, zero_mul, add_neg]
theorem comm_zero_right (a : R) : comm a 0 = 0 := by unfold comm; rw [mul_zero, zero_mul, add_neg]

/-! ## The run. An item is (name of its start item, word). The target keeps the trace. -/
variable {N W : Type} (other : W → W → Bool) (prod : W → W → W) (ρ : W → R)
def row (i : N × W) : List (N × W) → List (N × W)
  | [] => []
  | j :: js => if other i.2 j.2 then (j.1, prod i.2 j.2) :: row i js else row i js
def traces : List (N × W) → List (N × W) → List (N × W)
  | [], _ => []
  | i :: is, L => row other prod i L ++ traces is L
def run (start : List (N × W)) : Nat → List (N × W)
  | 0 => start
  | n + 1 => start ++ traces other prod (run start n) (run start n)
def tot (f : N → Bool) : List (N × W) → R
  | [] => 0
  | j :: js => (if f j.1 then ρ j.2 else 0) + tot f js
def all : N → Bool := fun _ => true

/-- the word rules: a trace is the product; other words anticommute; silent words commute -/
structure Rules : Prop where
  trace : ∀ p q, other p q = true → ρ (prod p q) = ρ p * ρ q
  flips : ∀ p q, other p q = true → ρ q * ρ p = -(ρ p * ρ q)
  quiet : ∀ p q, other p q = false → ρ p * ρ q = ρ q * ρ p
variable {other prod ρ}
theorem neg_neg (a : R) : - -a = a := by apply cancel (a := -a); rw [add_neg, neg_add]
theorem tot_append (f : N → Bool) : ∀ A B : List (N × W), tot ρ f (A ++ B) = tot ρ f A + tot ρ f B
  | [], B => (zero_add _).symm
  | a :: A, B => by show _ + tot ρ f (A ++ B) = _; rw [tot_append f A B, ← add_assoc]; rfl
theorem row_tot (H : Rules other prod ρ) (f : N → Bool) (i : N × W) : ∀ L,
    tot ρ f (row other prod i L) + tot ρ f (row other prod i L) = comm (ρ i.2) (tot ρ f L)
  | [] => by simp only [row, tot, comm_zero_right, add_zero]
  | j :: js => by
      have ih := row_tot H f i js
      cases o : other i.2 j.2
      · simp only [row, o, tot, if_false, Bool.false_eq_true, comm_add_right, ih]
        by_cases c : f j.1 = true
        · have z : comm (ρ i.2) (ρ j.2) = 0 := by unfold comm; rw [H.quiet _ _ o, add_neg]
          simp only [c, if_true, z, zero_add]
        · simp only [c, if_false, comm_zero_right, zero_add, Bool.false_eq_true]
      · simp only [row, o, if_true, tot, comm_add_right, ← ih]
        by_cases c : f j.1 = true
        · have z : comm (ρ i.2) (ρ j.2) = ρ i.2 * ρ j.2 + ρ i.2 * ρ j.2 := by unfold comm; rw [H.flips _ _ o, neg_neg]
          simp only [c, if_true, H.trace _ _ o, z]; ac_rfl
        · simp only [c, if_false, comm_zero_right, zero_add, Bool.false_eq_true]
theorem traces_tot (H : Rules other prod ρ) (f : N → Bool) (L : List (N × W)) : ∀ K,
    tot ρ f (traces other prod K L) + tot ρ f (traces other prod K L) = comm (tot ρ all K) (tot ρ f L)
  | [] => by simp only [traces, tot, comm_zero_left, add_zero]
  | i :: is => by
      have a := row_tot H f i L; have b := traces_tot H f L is
      simp only [traces, tot_append, tot, all, if_true, comm_add_left, ← a]
      rw [← b]; ac_rfl

/-- **The total never changes**, for any number of pairs. -/
theorem total_kept (H : Rules other prod ρ) (start : List (N × W)) : ∀ n, tot ρ all (run other prod start n) = tot ρ all start
  | 0 => rfl
  | n + 1 => by
      rw [run, tot_append, halve _ ((traces_tot H all _ _).trans (comm_self _)), add_zero]
/-- **The total drives every part**, for any number of pairs. -/
theorem motion (H : Rules other prod ρ) (start : List (N × W)) (f : N → Bool) (n : Nat) :
    ∃ new : R, tot ρ f (run other prod start (n + 1)) = tot ρ f start + new ∧
      new + new = comm (tot ρ all start) (tot ρ f (run other prod start n)) :=
  ⟨_, by rw [run, tot_append], by rw [traces_tot H, total_kept H]⟩

/-! ## Any system. Put in the words of a system `sys`, and a probe word a with its opposite a'. -/
/-- names: 0 the system, 1 the probe, 2 its opposite -/
def begin (sys : List W) (a a' : W) : List (Nat × W) := (1, a) :: (2, a') :: sys.map fun w => (0, w)
def probe : Nat → Bool := fun n => n == 1
def sumW (ρ : W → R) : List W → R | [] => 0 | w :: ws => ρ w + sumW ρ ws
theorem sys_all (sys : List W) : tot ρ all (sys.map fun w => ((0 : Nat), w)) = sumW ρ sys := by
  induction sys with
  | nil => rfl
  | cons w ws ih => simp only [List.map, tot, all, if_true, sumW] at *; rw [ih]
theorem sys_probe (sys : List W) : tot ρ probe (sys.map fun w => ((0 : Nat), w)) = 0 := by
  induction sys with
  | nil => rfl
  | cons w ws ih => simp only [List.map, tot, probe] at *; simp only [ih, show ((0 : Nat) == 1) = false from rfl, if_false, Bool.false_eq_true, zero_add]
/-- the probe and its opposite do not disturb the system: the total is the system -/
theorem undisturbed (sys : List W) (a a' : W) (h : ρ a' = -ρ a) : tot ρ all (begin sys a a') = sumW ρ sys := by
  simp only [begin, tot, all, if_true]
  rw [sys_all, h, ← add_assoc, add_neg, zero_add]
/-- the terms of the evolution: E 0 = A, and twice E (n+1) is [system, E n] -/
def Terms (S : R) (E : Nat → R) (A : R) : Prop := E 0 = A ∧ ∀ n, E (n + 1) + E (n + 1) = comm S (E n)
def upto (E : Nat → R) : Nat → R | 0 => E 0 | n + 1 => upto E n + E (n + 1)
theorem halve_eq {a b : R} (h : a + a = b + b) : a = b := by
  have : a + -b = 0 := halve _ (by
    rw [show a + -b + (a + -b) = (a + a) + (-b + -b) by ac_rfl, h, ← neg_sum, add_neg])
  have k : a + -b + b = b := by rw [this, zero_add]
  rwa [add_assoc, neg_add, add_zero] at k
theorem shift (S A : R) (E : Nat → R) (h : Terms S E A) : ∀ n, comm S (upto E n) + (A + A) = upto E (n + 1) + upto E (n + 1)
  | 0 => by simp only [upto]; rw [← h.2 0, h.1]; ac_rfl
  | n + 1 => by
      rw [show upto E (n + 1) = upto E n + E (n + 1) from rfl, comm_add_right, ← h.2 (n + 1),
        show upto E (n + 1 + 1) = upto E (n + 1) + E (n + 2) from rfl,
        show upto E (n + 1) + E (n + 2) + (upto E (n + 1) + E (n + 2)) = (upto E (n + 1) + upto E (n + 1)) + (E (n + 2) + E (n + 2)) by ac_rfl,
        ← shift S A E h n]
      ac_rfl
/-- **Any system.** After n rounds, what descends from the probe adds up to exactly the first n + 1 terms of
the evolution of A under the system. Round n adds term n, nothing more and nothing less. -/
theorem run_is_evolution (H : Rules other prod ρ) (sys : List W) (a a' : W) (h : ρ a' = -ρ a)
    (E : Nat → R) (hE : Terms (sumW ρ sys) E (ρ a)) : ∀ n, tot ρ probe (run other prod (begin sys a a') n) = upto E n
  | 0 => by
      show (if probe 1 then ρ a else 0) + ((if probe 2 then ρ a' else 0) + tot ρ probe (sys.map _)) = E 0
      rw [sys_probe, hE.1]; simp only [probe, show ((1 : Nat) == 1) = true from rfl, show ((2 : Nat) == 1) = false from rfl, if_true, if_false, Bool.false_eq_true, add_zero]
  | n + 1 => by
      obtain ⟨new, e1, e2⟩ := motion H (begin sys a a') probe n
      have z := run_is_evolution H sys a a' h E hE 0
      rw [undisturbed sys a a' h, run_is_evolution H sys a a' h E hE n] at e2
      have s := shift _ _ _ hE n
      rw [← e2] at s
      rw [e1, show tot ρ probe (begin sys a a') = E 0 from z, hE.1]
      apply halve_eq; rw [← s]; ac_rfl


/-! ## AUDITOR'S ADDITIONS: real models of `Tab` and `Rules`, so the theorems are not empty -/
instance : Tab Int where
  add_comm := Int.add_comm
  add_assoc := Int.add_assoc
  zero_add := Int.zero_add
  neg_add := Int.add_left_neg
  mul_add := Int.mul_add
  add_mul := Int.add_mul
  halve := fun a h => by omega
/-- two-by-two tables over any table algebra are again a table algebra -/
structure Two (R : Type) where (a b c d : R) deriving DecidableEq
variable {R : Type} [Tab R]
instance : Add (Two R) := ⟨fun p q => ⟨p.a + q.a, p.b + q.b, p.c + q.c, p.d + q.d⟩⟩
instance : Mul (Two R) := ⟨fun p q => ⟨p.a * q.a + p.b * q.c, p.a * q.b + p.b * q.d, p.c * q.a + p.d * q.c, p.c * q.b + p.d * q.d⟩⟩
instance : Neg (Two R) := ⟨fun p => ⟨-p.a, -p.b, -p.c, -p.d⟩⟩
instance : Zero (Two R) := ⟨⟨0, 0, 0, 0⟩⟩
theorem tadd (p q : Two R) : p + q = ⟨p.a + q.a, p.b + q.b, p.c + q.c, p.d + q.d⟩ := rfl
theorem tmul (p q : Two R) : p * q = ⟨p.a * q.a + p.b * q.c, p.a * q.b + p.b * q.d, p.c * q.a + p.d * q.c, p.c * q.b + p.d * q.d⟩ := rfl
theorem tneg (p : Two R) : -p = ⟨-p.a, -p.b, -p.c, -p.d⟩ := rfl
theorem tzero : (0 : Two R) = ⟨0, 0, 0, 0⟩ := rfl
instance : Tab (Two R) where
  add_comm p q := by simp only [tadd, Two.mk.injEq]; exact ⟨add_comm _ _, add_comm _ _, add_comm _ _, add_comm _ _⟩
  add_assoc p q r := by simp only [tadd, Two.mk.injEq]; exact ⟨add_assoc _ _ _, add_assoc _ _ _, add_assoc _ _ _, add_assoc _ _ _⟩
  zero_add p := by simp only [tadd, tzero, zero_add]
  neg_add p := by simp only [tadd, tneg, tzero, neg_add]
  mul_add p q r := by simp only [tadd, tmul, Tab.mul_add, Two.mk.injEq]; refine ⟨?_, ?_, ?_, ?_⟩ <;> ac_rfl
  add_mul p q r := by simp only [tadd, tmul, Tab.add_mul, Two.mk.injEq]; refine ⟨?_, ?_, ?_, ?_⟩ <;> ac_rfl
  halve p h := by
    simp only [tadd, tzero, Two.mk.injEq] at h
    cases p; simp only [tzero, Two.mk.injEq]
    exact ⟨halve _ h.1, halve _ h.2.1, halve _ h.2.2.1, halve _ h.2.2.2⟩
/-- whole numbers with i, as real two-by-two tables: i = [[0,-1],[1,0]] -/
abbrev G := Two Int
def n0 : G := ⟨0,0,0,0⟩
def n1 : G := ⟨1,0,0,1⟩
def ni : G := ⟨0,-1,1,0⟩
def scale (g : G) : Two G → Two G := fun p => ⟨g * p.a, g * p.b, g * p.c, g * p.d⟩
def P1 : Fin 4 → Two G | 0 => ⟨n1,n0,n0,n1⟩ | 1 => ⟨n0,n1,n1,n0⟩ | 2 => ⟨n1,n0,n0,-n1⟩ | 3 => ⟨n0,-ni,ni,n0⟩
/-- one pair, "every word squares to -1": number 2k + sign -/
def w1 (p : Fin 8) : Two G := let m := if p.val / 2 = 0 then P1 0 else scale ni (P1 ⟨p.val / 2, by omega⟩); if p.val % 2 = 0 then m else -m
def find1 (t : Two G) : Fin 8 := ((List.finRange 8).find? fun p => w1 p = t).getD 0
def ot1 (p q : Fin 8) : Bool := decide (w1 p * w1 q ≠ w1 q * w1 p)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 4000000 in
theorem model_one_pair : Rules ot1 (fun p q => find1 (w1 p * w1 q)) w1 where
  trace := by decide
  flips := by decide
  quiet := by decide
set_option maxRecDepth 100000 in
/-- every word but the first two squares to -1, and the model is not trivial -/
theorem model_squares : (∀ p : Fin 8, 2 ≤ p.val → w1 p * w1 p = -(P1 0)) ∧ ot1 2 4 = true := by decide
/-- so a run on the model does move: the theorems are about something -/
theorem model_run (sys : List (Fin 8)) (E : Nat → Two G) (hE : Terms (sumW w1 sys) E (w1 2)) (n : Nat) :
    tot w1 probe (run ot1 (fun p q => find1 (w1 p * w1 q)) (begin sys 2 3) n) = upto E n :=
  run_is_evolution model_one_pair sys 2 3 (by decide) E hE n
#print axioms model_one_pair
#print axioms model_run
#print axioms total_kept
#print axioms motion
#print axioms undisturbed
#print axioms run_is_evolution
end AnySystem
