import Circuit

/-! Reversing the two writes, and reversing the marked history operations.
No relative-phase capability is included in either construction. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Circuit
open Op
set_option maxHeartbeats 8000000
set_option maxRecDepth 6000

def play (ops : List Op) (s : State) := ops.foldl step s

theorem undo_step (o : Op) (s : State) : step (step s o) o = s := by
  have h : ∀ v w : V, xor (xor v w) w = v := by decide +kernel
  cases o <;> simp [step, h]

theorem undo (ops : List Op) (s : State) : play ops.reverse (play ops s) = s := by
  induction ops generalizing s with
  | nil => rfl
  | cons o os ih =>
    simp only [List.reverse_cons, play, List.foldl_append, List.foldl_cons, List.foldl_nil]
    exact (congrArg (fun t => step t o) (ih (step s o))).trans (undo_step o s)

def forward : List Op := [xry,dxy]
def backward : List Op := [dxy,xry]
def echo := forward ++ backward.reverse

theorem compare_orders (s : State) :
    play echo s = play backward.reverse (play forward s) ∧
    (play echo s = s ↔ play forward s = play backward s) := by
  have e : play echo s = play backward.reverse (play forward s) := by
    simp only [echo, play, List.foldl_append]
  refine ⟨e, ?_⟩
  rw [e]
  constructor
  · intro h
    have h' := congrArg (play backward) h
    have k := undo backward.reverse (play forward s)
    rw [List.reverse_reverse] at k
    exact k.symm.trans h'
  · intro h
    rw [h, undo]

theorem echo_action : ∀ x r d y : V,
    play echo (x,r,d,y) = (x,r,if y = 0 then d else xor d r,y) := by decide +kernel

theorem when_distinct (x r d y : V) :
    play forward (x,r,d,y) ≠ play backward (x,r,d,y) ↔ r ≠ 0 ∧ y ≠ 0 := by
  rw [Ne, ← (compare_orders _).2, echo_action]
  have h : ∀ u v : V, xor u v = u ↔ v = 0 := by decide +kernel
  by_cases hy : y = 0 <;> simp [hy, h]

-- The controlled comparison also exists for the marked multiplications.
-- The control is stored on y, with the two settings 0 and A.
def frame (g : G) (d y : V) : State := ((enc g).1,(enc g).2,d,y)
def choose (y : V) (g : G) := if y = 0 then g else U g

theorem route (g : G) (d y : V) (hy : y = 0 ∨ y = 1) :
    play word (frame g d y) = frame (choose y g) d y := by
  rcases hy with rfl | rfl
  · have hs : ∀ x r : V, S 0 x r = (x,r) := by decide +kernel
    simp [play, frame, restored.2, hs, choose]
  · exact implements g d

def B (s : State) : State :=
  let (x,r,d,y) := s
  (xor x 2,xor r (m x),d,y)
def C (s : State) : State :=
  let (x,r,d,y) := s
  (xor x 3,xor (xor r (m x)) (if x = 1 ∨ x = 2 then 1 else 0),d,y)

theorem actB : ∀ g : G, ∀ d y : V, B (frame g d y) = frame (gmul g b) d y := by decide +kernel
theorem actC : ∀ g : G, ∀ d y : V, C (frame g d y) = frame (gmul g c) d y := by decide +kernel

def routed (s : State) := play word (C (B (play word s)))
def markedEcho (s : State) := B (C (routed s))

theorem routed_order (g : G) (d y : V) (hy : y = 0 ∨ y = 1) :
    routed (frame g d y) =
    frame (if y = 0 then gmul (gmul g b) c else gmul (gmul g c) b) d y := by
  have h : ∀ u : G, ∀ v : V, v = 0 ∨ v = 1 →
      choose v (gmul (gmul (choose v u) b) c) =
      (if v = 0 then gmul (gmul u b) c else gmul (gmul u c) b) := by decide +kernel
  rw [routed, route g d y hy, actB, actC, route _ d y hy, h _ _ hy]

theorem marked_echo (g : G) (d y : V) (hy : y = 0 ∨ y = 1) :
    markedEcho (frame g d y) = frame (if y = 0 then g else gmul g z) d y := by
  have h : ∀ u : G, ∀ v : V,
      gmul (gmul (if v = 0 then gmul (gmul u b) c else gmul (gmul u c) b) c) b =
        (if v = 0 then u else gmul u z) := by decide +kernel
  rw [markedEcho, routed_order g d y hy, actC, actB, h]

#print axioms undo
#print axioms compare_orders
#print axioms echo_action
#print axioms when_distinct
#print axioms routed_order
#print axioms marked_echo
end TwistStudy.Circuit
