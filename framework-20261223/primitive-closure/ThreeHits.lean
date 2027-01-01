/-
ThreeHits.lean -- both orders can happen, and there is a minus. Lean 4.15.0 core only. Agent-written, Jan 1, 2027 (Pusey session, step 282).
Stated in the Lincoln session's own terms: `Words`, `Right`, `lit` from new/primitive-closure/Closure.lean (3f8d14c51), things and nets from Audit44.
That session proves for TWO acts on one thing: if both orders are allowed, the words are equal (`Audit47.two_orders_no_minus`). Three acts are enough to break it.
  `one_way_or_the_other`  a, b, c are other to each other; x is other to a and c and silent to b. Then x a b c and x c b a are the same three acts on x,
                          each is allowed at every act, they mean the same, and their words are opposite.
So native making can put a minus between two orders that can both happen. No sum of parents is used.
-/
import Audit47
namespace ThreeHits
open Audit44 Th Happen Closure
variable {S K L : Type}
theorem after {N : Net S K} (add : Adds N) {u v w : Th S} (o : N.other (kind N u) (kind N v) = true) : N.other (kind N (two u v)) (kind N w) = xor (N.other (kind N u) (kind N w)) (N.other (kind N v) (kind N w)) := by
  show N.other (N.plus (kind N u) (kind N v)) (kind N w) = _
  rw [N.back, add _ _ _ o, N.back (kind N w) (kind N u), N.back (kind N w) (kind N v)]
/-- **Both orders can happen, and there is a minus.** No comparison tells the two apart: each thing that is there reads them alike -/
theorem one_way_or_the_other {N : Net S K} (C : Words N L) (add : Adds N) {x a b c : Th S} (rx : Right N x) (ra : Right N a) (rb : Right N b) (rc : Right N c)
    (xa : N.other (kind N x) (kind N a) = true) (xb : N.other (kind N x) (kind N b) = false) (xc : N.other (kind N x) (kind N c) = true)
    (ab : N.other (kind N a) (kind N b) = true) (bc : N.other (kind N b) (kind N c) = true) (ac : N.other (kind N a) (kind N c) = true) :
    Right N (two (two (two x a) b) c) ∧ Right N (two (two (two x c) b) a) ∧
      lit C (two (two (two x a) b) c) = C.neg (lit C (two (two (two x c) b) a)) ∧
      ∀ w : Th S, N.other (kind N (two (two (two x a) b) c)) (kind N w) = N.other (kind N (two (two (two x c) b) a)) (kind N w) := by
  have ba := (N.back _ _).trans ab; have cb := (N.back _ _).trans bc; have ca := (N.back _ _).trans ac
  have h1 : N.other (kind N (two x a)) (kind N b) = true := by rw [after add xa, xb, ab]; rfl
  have h2 : N.other (kind N (two (two x a) b)) (kind N c) = true := by rw [after add h1, after add xa, xc, ac, bc]; rfl
  have g1 : N.other (kind N (two x c)) (kind N b) = true := by rw [after add xc, xb, cb]; rfl
  have g2 : N.other (kind N (two (two x c) b)) (kind N a) = true := by rw [after add g1, after add xc, xa, ca, ba]; rfl
  refine ⟨⟨⟨⟨rx, ra, xa⟩, rb, h1⟩, rc, h2⟩, ⟨⟨⟨rx, rc, xc⟩, rb, g1⟩, ra, g2⟩, ?_, fun w => ?_⟩
  · have sAB : C.mul (lit C a) (lit C b) = C.neg (C.mul (lit C b) (lit C a)) := by have := change_places C add ra rb; rw [ab] at this; exact this
    have sAC : C.mul (lit C a) (lit C c) = C.neg (C.mul (lit C c) (lit C a)) := by have := change_places C add ra rc; rw [ac] at this; exact this
    have sBC : C.mul (lit C b) (lit C c) = C.neg (C.mul (lit C c) (lit C b)) := by have := change_places C add rb rc; rw [bc] at this; exact this
    show C.mul (C.mul (C.mul (lit C x) (lit C a)) (lit C b)) (lit C c) = C.neg (C.mul (C.mul (C.mul (lit C x) (lit C c)) (lit C b)) (lit C a))
    rw [C.assoc (lit C x) (lit C a), sAB, C.right, C.left, ← C.assoc, C.assoc (C.mul (lit C x) (lit C b)), sAC, C.right, C.two_neg, ← C.assoc, C.assoc (lit C x) (lit C b), sBC, C.right, C.left, ← C.assoc]
  · rw [after add h2, after add h1, after add xa, after add g2, after add g1, after add xc]
    cases N.other (kind N x) (kind N w) <;> cases N.other (kind N a) (kind N w) <;> cases N.other (kind N b) (kind N w) <;> cases N.other (kind N c) (kind N w) <;> rfl
end ThreeHits
#print axioms ThreeHits.one_way_or_the_other
