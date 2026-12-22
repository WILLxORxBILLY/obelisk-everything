import MediationResult

/-! The outside generator acts by C4. A span carries a line between
the pulled-back faces at each of its points. Rotating the point rotates
the line, without fixing it at an individual point. -/
namespace Resolve
open Cross Junction Med
variable {X : Type} (T : X → X)

def act (x : X) (a : K4) : X :=
  if a = 0 then x else if a = 1 then T x else if a = 2 then T (T x) else T (T (T x))

theorem next (four : Fourth T) (x : X) (a : K4) :
    act T x (turn a) = T (act T x a) := by
  have h : a = 0 ∨ a = 1 ∨ a = 2 ∨ a = 3 :=
    (by decide : ∀ a : K4, a = 0 ∨ a = 1 ∨ a = 2 ∨ a = 3) a
  rcases h with w|w|w|w <;> subst a <;> first | rfl | exact (four x).symm

theorem addAct (four : Fourth T) (x : X) (a b : K4) :
    act T x (a+b) = act T (act T x a) b := by
  have h : b = 0 ∨ b = 1 ∨ b = 2 ∨ b = 3 :=
    (by decide : ∀ b : K4, b = 0 ∨ b = 1 ∨ b = 2 ∨ b = 3) b
  have m : a+2 = turn (turn a) := (by decide : ∀ i : K4, i+2 = turn (turn i)) a
  have n : a+3 = turn (turn (turn a)) :=
    (by decide : ∀ i : K4, i+3 = turn (turn (turn i))) a
  rcases h with w|w|w|w <;> subst b
  · rw [(by decide : ∀ i : K4, i+0 = i) a]; rfl
  · exact next T four x a
  · rw [m,next T four,next T four]; rfl
  · rw [n,next T four,next T four,next T four]; rfl

def bit (a : K4) := decide (a.val%2 = 1)
theorem bitNext : ∀ i, bit (turn i) = !bit i := by decide

def sheetAt (R : Obj) (b : Bool) : Obj := if b then rotF R else R
def row (R : Obj) (i : K4) := sheetAt R (bit i)
theorem rowNext {R : Obj} (h : invariant R halfTurn) (i : K4) :
    row R (turn i) = rotF (row R i) := by
  rw [row,bitNext,row]
  cases bit i
  · rfl
  · exact (twice h).symm

def relabel (p : Arrow) (i : K4) : Arrow := fun a b => p (a+i) (b+i)
theorem rotateLine (p : Arrow) (i : K4) : relabel p (turn i) = rotL (relabel p i) := by
  have k : ∀ x y, x + turn y = turn x + y := by decide
  funext x y
  simp only [rotL,restrictLine,relabel,k]

variable {t : Fin 2} (B : Box t) (s r : Bool)

def deltaLine (F H : Obj) : Arrow := fun i j => 2 * (H 0 i j - F 0 i j)
theorem contract {F H : Obj} (a : valid B s F) (b : valid B s H) :
    ArrowLaw F H (deltaLine F H) := by
  intro i j k
  have u := a 0 i j k
  have v := b 0 i j k
  unfold deltaLine
  omega

theorem advance {F H : Obj} {p : Arrow} (a : ArrowLaw F H p) :
    ArrowLaw (rotF F) (rotF H) (rotL p) :=
  fun i j k => a (turn i) (turn j) (turn k)

structure Transport (R : Obj) (x : X) (F : X → Obj) (p : K4 → Arrow) : Prop where
  line : ∀ i, ArrowLaw (row R i) (F (act T x i)) (p i)
  equiv : ∀ i, p (turn i) = rotL (p i)

def frame (x : X) (F : X → Obj) := relabel (deltaLine (route B s r) (F x))

theorem transport (x : X) (F : X → Obj) (h : Realized B s T F) (four : Fourth T) :
    Transport T (route B s r) x F (frame B s r x F) := by
  let p := frame B s r x F
  have step (i : K4) (a : ArrowLaw (row (route B s r) i) (F (act T x i)) (p i)) :
      ArrowLaw (row (route B s r) (turn i)) (F (act T x (turn i))) (p (turn i)) := by
    rw [rowNext (fixedHalf B s r),next T four,h.2]
    unfold p frame
    rw [rotateLine]
    exact advance a
  have z : p 0 = deltaLine (route B s r) (F x) := by
    funext i j
    have e : ∀ x : K4, x+0 = x := by decide
    simp only [p,frame,relabel,e]
  have q : ArrowLaw (row (route B s r) 0) (F (act T x 0)) (p 0) := by
    rw [z]
    exact contract B s (typed B s r) (h.1 x)
  refine ⟨?_,rotateLine _⟩
  intro i
  have k : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 :=
    (by decide : ∀ i : K4, i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3) i
  rcases k with w|w|w|w <;> subst i
  · exact q
  · exact step 0 q
  · exact step 1 (step 0 q)
  · exact step 2 (step 1 (step 0 q))

end Resolve
#print axioms Resolve.next
#print axioms Resolve.addAct
#print axioms Resolve.bitNext
#print axioms Resolve.rowNext
#print axioms Resolve.rotateLine
#print axioms Resolve.contract
#print axioms Resolve.advance
#print axioms Resolve.transport
