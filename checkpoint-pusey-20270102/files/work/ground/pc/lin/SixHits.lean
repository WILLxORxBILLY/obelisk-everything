/-
SixHits.lean -- both orders can happen, and there is a minus. Lean 4.15.0 core only. Agent-written, Jan 1, 2027 (Pusey session, step 282).
Stated in the Lincoln session's own terms: `Words`, `Right`, `lit` from new/primitive-closure/Closure.lean (3f8d14c51), things and nets from Audit44.
That session proves for TWO acts on one thing: if both orders are allowed, the words are equal (`Audit47.two_orders_no_minus`). This file shows that it stops at two.
  `both_orders_and_a_minus`  a, b, c are other to each other; x is other to a and c and silent to b. Then
                             x a b c a b c  and  x a b b a c c  are the same six acts on x, each of the two is allowed at every act, and their words are opposite.
So native making can put a minus between two orders that can both happen. No sum of parents is used.
-/
import Audit47
namespace SixHits
open Audit44 Th Happen Closure
variable {S K L : Type}
theorem after {N : Net S K} (add : Adds N) {u v w : Th S} (o : N.other (kind N u) (kind N v) = true) : N.other (kind N (two u v)) (kind N w) = xor (N.other (kind N u) (kind N w)) (N.other (kind N v) (kind N w)) := by
  show N.other (N.plus (kind N u) (kind N v)) (kind N w) = _
  rw [N.back, add _ _ _ o, N.back (kind N w) (kind N u), N.back (kind N w) (kind N v)]
/-- **Both orders can happen, and there is a minus.** -/
theorem both_orders_and_a_minus {N : Net S K} (C : Words N L) (add : Adds N) {x a b c : Th S} (rx : Right N x) (ra : Right N a) (rb : Right N b) (rc : Right N c)
    (xa : N.other (kind N x) (kind N a) = true) (xb : N.other (kind N x) (kind N b) = false) (xc : N.other (kind N x) (kind N c) = true)
    (ab : N.other (kind N a) (kind N b) = true) (bc : N.other (kind N b) (kind N c) = true) (ac : N.other (kind N a) (kind N c) = true) :
    Right N (two (two (two (two (two (two x a) b) c) a) b) c) ∧ Right N (two (two (two (two (two (two x a) b) b) a) c) c) ∧
      lit C (two (two (two (two (two (two x a) b) c) a) b) c) = C.neg (lit C (two (two (two (two (two (two x a) b) b) a) c) c)) := by
  have ba := (N.back _ _).trans ab; have cb := (N.back _ _).trans bc; have ca := (N.back _ _).trans ac
  have aa : N.other (kind N a) (kind N a) = false := N.self _
  have bb : N.other (kind N b) (kind N b) = false := N.self _
  have cc : N.other (kind N c) (kind N c) = false := N.self _
  have h1 : N.other (kind N (two x a)) (kind N b) = true := by rw [after add xa, xb, ab]; rfl
  have h2 : N.other (kind N (two (two x a) b)) (kind N c) = true := by rw [after add h1, after add xa, xc, ac, bc]; rfl
  have h3 : N.other (kind N (two (two (two x a) b) c)) (kind N a) = true := by rw [after add h2, after add h1, after add xa, xa, aa, ba, ca]; rfl
  have h4 : N.other (kind N (two (two (two (two x a) b) c) a)) (kind N b) = true := by rw [after add h3, after add h2, after add h1, after add xa, xb, ab, bb, cb]; rfl
  have h5 : N.other (kind N (two (two (two (two (two x a) b) c) a) b)) (kind N c) = true := by rw [after add h4, after add h3, after add h2, after add h1, after add xa, xc, ac, bc, cc]; rfl
  have g2 : N.other (kind N (two (two x a) b)) (kind N b) = true := by rw [after add h1, h1, bb]; rfl
  have g3 : N.other (kind N (two (two (two x a) b) b)) (kind N a) = true := by rw [after add g2, after add h1, after add xa, xa, aa, ba]; rfl
  have g4 : N.other (kind N (two (two (two (two x a) b) b) a)) (kind N c) = true := by rw [after add g3, after add g2, after add h1, after add xa, xc, ac, bc]; rfl
  have g5 : N.other (kind N (two (two (two (two (two x a) b) b) a) c)) (kind N c) = true := by rw [after add g4, g4, cc]; rfl
  refine ⟨⟨⟨⟨⟨⟨⟨rx, ra, xa⟩, rb, h1⟩, rc, h2⟩, ra, h3⟩, rb, h4⟩, rc, h5⟩, ⟨⟨⟨⟨⟨⟨rx, ra, xa⟩, rb, h1⟩, rb, g2⟩, ra, g3⟩, rc, g4⟩, rc, g5⟩, ?_⟩
  have sCA : C.mul (lit C c) (lit C a) = C.neg (C.mul (lit C a) (lit C c)) := by have := change_places C add rc ra; rw [ca] at this; exact this
  have sCB : C.mul (lit C c) (lit C b) = C.neg (C.mul (lit C b) (lit C c)) := by have := change_places C add rc rb; rw [cb] at this; exact this
  have sAB : C.mul (lit C a) (lit C b) = C.neg (C.mul (lit C b) (lit C a)) := by have := change_places C add ra rb; rw [ab] at this; exact this
  generalize hp : C.mul (C.mul (lit C x) (lit C a)) (lit C b) = p
  have e1 : lit C (two (two (two (two (two (two x a) b) c) a) b) c) = C.mul (C.mul (C.mul (C.mul p (lit C c)) (lit C a)) (lit C b)) (lit C c) := by rw [← hp]; rfl
  have e2 : lit C (two (two (two (two (two (two x a) b) b) a) c) c) = C.mul (C.mul (C.mul (C.mul p (lit C b)) (lit C a)) (lit C c)) (lit C c) := by rw [← hp]; rfl
  have m1 : C.mul (C.mul p (lit C c)) (lit C a) = C.neg (C.mul (C.mul p (lit C a)) (lit C c)) := by rw [C.assoc, sCA, C.right, C.assoc]
  have m2 : C.mul (C.mul (C.mul p (lit C a)) (lit C c)) (lit C b) = C.neg (C.mul (C.mul (C.mul p (lit C a)) (lit C b)) (lit C c)) := by rw [C.assoc, sCB, C.right, C.assoc (C.mul p (lit C a)) (lit C b)]
  have m3 : C.mul (C.mul p (lit C a)) (lit C b) = C.neg (C.mul (C.mul p (lit C b)) (lit C a)) := by rw [C.assoc, sAB, C.right, C.assoc]
  rw [e1, e2, m1, C.left, m2, C.two_neg, m3, C.left, C.left]
end SixHits
#print axioms SixHits.both_orders_and_a_minus
