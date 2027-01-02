/-! # Step 69: who keeps a trace is step 26f's order record (framework session, Dec 26). Lean 4.15.0 core.
The second audit of the motion result named "the target keeps the trace" as a new premise.
* `order_flips_other`: on one pair, for either sign rule, writing the product in the other order flips
  exactly the sign of the trace of two other words, and changes nothing for silent ones. That is the
  order record of step 26f (the crossing sign read the other way round).
* `actor_keeps_reverses`: if every trace is kept by its actor instead of its target, then in every round
  what a part gains is `br (part) (all)` instead of `br (all) (part)`: the same size, the opposite sign.
  So "actor keeps" is "target keeps" with the order record flipped, and the motion runs backward.
* In the bare frame (unsigned profiles) the order is unread (`BareCore.order_unread_profiles`), so the
  keeper is unread there too. -/
namespace Keeper69
structure T where (x z y : Int) deriving DecidableEq
def T.add (p q : T) : T := ⟨p.x + q.x, p.z + q.z, p.y + q.y⟩
def T.neg (p : T) : T := ⟨-p.x, -p.z, -p.y⟩
def zero : T := ⟨0, 0, 0⟩
theorem ext {p q : T} (a : p.x = q.x) (b : p.z = q.z) (c : p.y = q.y) : p = q := by
  cases p; cases q; simp only at a b c; rw [a, b, c]
def br (l : Bool) (P Q : T) : T :=
  if l then ⟨P.z * Q.y - P.y * Q.z, P.y * Q.x - P.x * Q.y, P.x * Q.z - P.z * Q.x⟩
  else ⟨P.y * Q.z - P.z * Q.y, P.x * Q.y - P.y * Q.x, P.x * Q.z - P.z * Q.x⟩
abbrev W := Fin 8
def sgn (l : Bool) (u v : Nat) : Nat :=
  if l then (if u = 0 ∨ v = 0 then 0 else if u = v ∨ (u, v) = (2, 1) ∨ (u, v) = (3, 2) ∨ (u, v) = (1, 3) then 1 else 0)
  else (u / 2) * (v % 2)
def mul (l : Bool) (p q : W) : W :=
  ⟨(2 * ((p.val / 2) ^^^ (q.val / 2)) + (p.val % 2 + q.val % 2 + sgn l (p.val / 2) (q.val / 2)) % 2) % 8, Nat.mod_lt _ (by decide)⟩
def other (p q : W) : Bool := ((p.val / 4) * (q.val / 2 % 2) + (p.val / 2 % 2) * (q.val / 4)) % 2 == 1
def flipSign (p : W) : W := ⟨(p.val ^^^ 1) % 8, Nat.mod_lt _ (by decide)⟩
def vec (p : W) : T :=
  let s : Int := if p.val % 2 = 0 then 1 else -1
  if p.val / 2 = 1 then ⟨s, 0, 0⟩ else if p.val / 2 = 2 then ⟨0, s, 0⟩ else if p.val / 2 = 3 then ⟨0, 0, s⟩ else zero
/-- the other order flips the sign of every trace of two other words, and only its sign -/
theorem order_flips_other : ∀ (l : Bool) (p q : W), other p q = true → mul l q p = flipSign (mul l p q) := by decide
theorem word_is_bracket : ∀ (l : Bool) (p q : W),
    (other p q = true → vec (mul l p q) = br l (vec p) (vec q)) ∧ (other p q = false → br l (vec p) (vec q) = zero) := by decide

variable {N : Type}
/-- target keeps: the trace of i acting on j goes to j's line -/
def rowT (l : Bool) (i : N × W) : List (N × W) → List (N × W)
  | [] => []
  | j :: js => if other i.2 j.2 then (j.1, mul l i.2 j.2) :: rowT l i js else rowT l i js
/-- actor keeps: the same trace goes to i's line -/
def rowA (l : Bool) (i : N × W) : List (N × W) → List (N × W)
  | [] => []
  | j :: js => if other i.2 j.2 then (i.1, mul l i.2 j.2) :: rowA l i js else rowA l i js
def tracesT (l : Bool) : List (N × W) → List (N × W) → List (N × W)
  | [], _ => []
  | i :: is, L => rowT l i L ++ tracesT l is L
def tracesA (l : Bool) : List (N × W) → List (N × W) → List (N × W)
  | [], _ => []
  | i :: is, L => rowA l i L ++ tracesA l is L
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
theorem br_zero_left (l : Bool) (Q : T) : br l zero Q = zero := by cases l <;> apply ext <;> simp [br, zero]
theorem br_zero_right (l : Bool) (Q : T) : br l Q zero = zero := by cases l <;> apply ext <;> simp [br, zero]
theorem br_anti (l : Bool) (P Q : T) : br l P Q = T.neg (br l Q P) := by
  cases l <;> apply ext <;> simp only [br, T.neg, if_true, if_false, Bool.false_eq_true] <;>
    simp only [Int.mul_comm P.x, Int.mul_comm P.y, Int.mul_comm P.z] <;> omega
theorem tot_append (f : N → Bool) : ∀ A B : List (N × W), tot f (A ++ B) = T.add (tot f A) (tot f B)
  | [], B => by simp [tot, zero_add']
  | a :: A, B => by
      show T.add _ (tot f (A ++ B)) = _
      rw [tot_append f A B, ← add_assoc']; rfl

theorem rowT_tot (l : Bool) (f : N → Bool) (i : N × W) : ∀ L, tot f (rowT l i L) = br l (vec i.2) (tot f L)
  | [] => by simp [rowT, tot, br_zero_right]
  | j :: js => by
      obtain ⟨h1, h2⟩ := word_is_bracket l i.2 j.2
      cases o : other i.2 j.2
      · simp only [rowT, o, if_false, Bool.false_eq_true, tot, br_add_right, rowT_tot l f i js]
        by_cases c : f j.1 = true
        · simp only [c, if_true, h2 o, zero_add']
        · simp only [c, if_false, br_zero_right, zero_add', Bool.false_eq_true]
      · simp only [rowT, o, if_true, tot, br_add_right, rowT_tot l f i js]
        by_cases c : f j.1 = true
        · simp only [c, if_true, h1 o]
        · simp only [c, if_false, br_zero_right, Bool.false_eq_true]
/-- an actor's row: if `f` picks the actor, all its traces count, else none -/
theorem rowA_tot (l : Bool) (f : N → Bool) (i : N × W) : ∀ L,
    tot f (rowA l i L) = if f i.1 then br l (vec i.2) (tot all L) else zero
  | [] => by by_cases c : f i.1 = true <;> simp [rowA, tot, c, br_zero_right]
  | j :: js => by
      obtain ⟨h1, h2⟩ := word_is_bracket l i.2 j.2
      have ih := rowA_tot l f i js
      cases o : other i.2 j.2
      · simp only [rowA, o, if_false, Bool.false_eq_true, ih, tot, all, if_true, br_add_right, h2 o, zero_add']
      · by_cases c : f i.1 = true
        · simp only [rowA, o, if_true, tot, c, ih, all, br_add_right, h1 o]
        · simp only [rowA, o, if_true, tot, c, ih, if_false, Bool.false_eq_true, zero_add']
theorem tracesT_tot (l : Bool) (f : N → Bool) (L : List (N × W)) : ∀ K, tot f (tracesT l K L) = br l (tot all K) (tot f L)
  | [] => by simp [tracesT, tot, br_zero_left]
  | i :: is => by simp only [tracesT, tot_append, rowT_tot, tracesT_tot l f L is, tot, all, if_true, br_add_left]
theorem tracesA_tot (l : Bool) (f : N → Bool) (L : List (N × W)) : ∀ K, tot f (tracesA l K L) = br l (tot f K) (tot all L)
  | [] => by simp [tracesA, tot, br_zero_left]
  | i :: is => by
      simp only [tracesA, tot_append, rowA_tot, tracesA_tot l f L is, tot, br_add_left]
      by_cases c : f i.1 = true <;> simp [c, zero_add', br_zero_left]

/-- **Actor keeps = target keeps with the order record flipped.** On the same items, every part gains
the negative of what it gains when the target keeps. -/
theorem actor_keeps_reverses (l : Bool) (f : N → Bool) (L : List (N × W)) :
    tot f (tracesA l L L) = T.neg (tot f (tracesT l L L)) := by
  rw [tracesA_tot, tracesT_tot, br_anti]
end Keeper69
#print axioms Keeper69.order_flips_other
#print axioms Keeper69.actor_keeps_reverses
