/-
AuditKeeper.lean -- audit 3, own proofs. Lean 4.15.0 core only. No `sorry`, no `native_decide`.
-/
namespace AuditKeeper

/-- Signed words: an associative product with a sign. No rule for squares, no addition, no size limit. -/
class SW (R : Type) extends Mul R, Neg R where
  one : R
  mul_assoc : ∀ a b c : R, a * b * c = a * (b * c)
  neg_mul : ∀ a b : R, -a * b = -(a * b)
  mul_neg : ∀ a b : R, a * -b = -(a * b)
  neg_neg : ∀ a : R, - -a = a
  one_mul : ∀ a : R, one * a = a
  mul_one : ∀ a : R, a * one = a
open SW
variable {R : Type} [SW R]

/-! ## 1. K7 without any mix. If SOME map that keeps signed products carries the target onto the trace, the actor squares to -1. -/
theorem trace_square (a x : R) (o : x * a = -(a * x)) : (a * x) * (a * x) = -(a * a * (x * x)) := by
  rw [mul_assoc, ← mul_assoc x a x, o, neg_mul, mul_neg, mul_assoc a x x, ← mul_assoc a a]
theorem square_forced (F : R → R) (keeps : ∀ u v, F (u * v) = F u * F v) (h1 : F one = one) (hn : F (-one) = -one)
    (a x : R) (o : x * a = -(a * x)) (sx : x * x = one ∨ x * x = -one) (t : F x = a * x) : a * a = -one := by
  have k : F (x * x) = -(a * a * (x * x)) := by rw [keeps, t, trace_square a x o]
  rcases sx with s | s <;> rw [s] at k
  · rw [h1, mul_one] at k; rw [k, neg_neg]
  · rw [hn, mul_neg, mul_one, neg_neg] at k; exact k.symm
/-- The same for the actor: if a product-keeping map carries the ACTOR onto the trace, the TARGET squares to -1. -/
theorem square_forced_actor (F : R → R) (keeps : ∀ u v, F (u * v) = F u * F v) (h1 : F one = one) (hn : F (-one) = -one)
    (a x : R) (o : x * a = -(a * x)) (sa : a * a = one ∨ a * a = -one) (t : F a = a * x) : x * x = -one := by
  have k : F (a * a) = -(a * a * (x * x)) := by rw [keeps, t, trace_square a x o]
  rcases sa with s | s <;> rw [s] at k
  · rw [h1, one_mul] at k; rw [k, neg_neg]
  · rw [hn, neg_mul, one_mul, neg_neg] at k; exact k.symm

/-! ## 2. K2 for the whole run. A derivation is a tree. Swap actor and target at every act (the mirror). For ANY rule of squares,
any number of pairs, any start and any number of rounds: the mirror of a derivation in the run is in the run, at the same depth,
with the same word up to sign, one sign flip per act; and it trades "follow the target" for "follow the actor". -/
inductive T (S : Type) | start (i : S) | act (a x : T S)
variable {S : Type} (v : S → R)
def w : T S → R | .start i => v i | .act a x => w a * w x
def mir : T S → T S | .start i => .start i | .act a x => .act (mir x) (mir a)
def odd : T S → Bool | .start _ => false | .act a x => !(xor (odd a) (odd x))
def depth : T S → Nat | .start _ => 0 | .act a x => 1 + max (depth a) (depth x)
def byTarget : T S → S | .start i => i | .act _ x => byTarget x
def byActor : T S → S | .start i => i | .act a _ => byActor a
/-- every act is between other words -/
def Run : T S → Prop | .start _ => True | .act a x => Run a ∧ Run x ∧ w v x * w v a = -(w v a * w v x)
def sgn (b : Bool) (r : R) : R := if b then -r else r
theorem sgn_mul (b c : Bool) (r s : R) : sgn b r * sgn c s = sgn (xor b c) (r * s) := by
  cases b <;> cases c <;> simp [sgn, neg_mul, mul_neg, neg_neg]
theorem sgn_neg (b : Bool) (r : R) : sgn b (-r) = sgn (!b) r := by cases b <;> simp [sgn, neg_neg]
theorem mirror_word : ∀ t : T S, Run v t → w v (mir t) = sgn (odd t) (w v t)
  | .start _, _ => rfl
  | .act a x, h => by
      show w v (mir x) * w v (mir a) = _
      rw [mirror_word x h.2.1, mirror_word a h.1, sgn_mul, h.2.2, sgn_neg, Bool.xor_comm]; rfl
theorem mirror_run : ∀ t : T S, Run v t → Run v (mir t)
  | .start _, _ => trivial
  | .act a x, h => by
      refine ⟨mirror_run x h.2.1, mirror_run a h.1, ?_⟩
      rw [mirror_word v x h.2.1, mirror_word v a h.1, sgn_mul, sgn_mul, h.2.2, sgn_neg, Bool.xor_comm (odd a)]
      cases xor (odd x) (odd a) <;> simp [sgn, neg_neg]
theorem mirror_twice : ∀ t : T S, mir (mir t) = t
  | .start _ => rfl
  | .act a x => by show T.act (mir (mir a)) (mir (mir x)) = _; rw [mirror_twice a, mirror_twice x]
theorem mirror_depth : ∀ t : T S, depth (mir t) = depth t
  | .start _ => rfl
  | .act a x => by show 1 + max (depth (mir x)) (depth (mir a)) = 1 + max (depth a) (depth x); rw [mirror_depth a, mirror_depth x, Nat.max_comm]
theorem mirror_trades : ∀ t : T S, byTarget (mir t) = byActor t
  | .start _ => rfl
  | .act a _ => mirror_trades a

/-! ## 3. K3. One act in both orders gives opposite traces. So any rule that hands both to the same owners moves nothing. -/
theorem both_orders_cancel (t u : T S) (h : Run v (.act t u)) : w v (.act u t) = -(w v (.act t u)) := h.2.2

/-! ## 4. F18's own two laws, on signed words. Real signs: 8 signed words (sign, x, z) of one pair, product X^x Z^z. -/
abbrev Wd := Bool × Bool × Bool
def mulR (u y : Wd) : Wd := (xor (xor u.1 y.1) (u.2.2 && y.2.1), xor u.2.1 y.2.1, xor u.2.2 y.2.2)
def Br (u y : Wd) : Bool := xor (u.2.1 && y.2.2) (u.2.2 && y.2.1)
/-- F18 read with signs in the plainest way: an other target x becomes the trace a*x, a silent one stays. -/
def turnR (a x : Wd) : Wd := if Br a x then mulR a x else x
def X : Wd := (false, true, false)
def Z : Wd := (false, false, true)
/-- With real signs the turns by is and by isn't obey BOTH laws of F18 exactly, and their words square to +1. -/
theorem real_signs_obey_F18 : (∀ x, turnR X (turnR X x) = x) ∧ (∀ x, turnR Z (turnR Z x) = x) ∧
    (∀ x y, Br (turnR X x) (turnR X y) = Br x y) ∧ (∀ x y, Br (turnR Z x) (turnR Z y) = Br x y) ∧
    mulR X X = (false, false, false) ∧ mulR Z Z = (false, false, false) := by
  refine ⟨?_, ?_, ?_, ?_, rfl, rfl⟩
  · rintro ⟨_ | _, _ | _, _ | _⟩ <;> rfl
  · rintro ⟨_ | _, _ | _, _ | _⟩ <;> rfl
  · rintro ⟨_ | _, _ | _, _ | _⟩ ⟨_ | _, _ | _, _ | _⟩ <;> rfl
  · rintro ⟨_ | _, _ | _, _ | _⟩ ⟨_ | _, _ | _, _ | _⟩ <;> rfl
/-- But no rule of squares (q = 1 means "squares to -1") lets all three actors undo themselves exactly: the third is never +1. -/
theorem not_all_three : ∀ qa qx : Bool, ¬ (qa = false ∧ qx = false ∧ (xor (xor qa qx) true) = false) := by decide
/-- On labels, K7 is step 23: with q(a+x) = q(a)+q(x)+1 for other a, x, the trace has the target's q exactly when q(a) = 1. -/
theorem step23 : ∀ qa qx : Bool, (xor (xor qa qx) true = qx) ↔ qa = true := by decide

#print axioms trace_square
#print axioms square_forced
#print axioms square_forced_actor
#print axioms mirror_word
#print axioms mirror_run
#print axioms mirror_twice
#print axioms mirror_depth
#print axioms mirror_trades
#print axioms both_orders_cancel
#print axioms real_signs_obey_F18
#print axioms not_all_three
#print axioms step23
end AuditKeeper
