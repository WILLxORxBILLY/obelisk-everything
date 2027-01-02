import Std

namespace ReachableEcho
variable {X U : Type}

inductive At (r : X → X → Prop) (s : X → Prop) : Nat → X → Prop where
  | start {x} : s x → At r s 0 x
  | step {n x y} : At r s n x → r x y → At r s (n+1) y

theorem least (r : X → X → Prop) (s p : X → Prop)
    (init : ∀ x, s x → p x) (closed : ∀ x y, p x → r x y → p y)
    (n : Nat) (x : X) (a : At r s n x) : p x := by
  induction a with
  | start b => exact init _ b
  | step _ h ih => exact closed _ _ ih h

theorem invariant (r : X → X → Prop) (s : X → Prop) (x y : X)
    (a : ∃ n, At r s n x) (h : r x y) : ∃ n, At r s n y := by
  obtain ⟨n,b⟩ := a
  exact ⟨n+1,.step b h⟩

def skip (L j : Nat) := L ≤ j%L + 2

theorem delay (K : Nat) :
    (∀ j ≤ K, ¬skip (K+3) j) ∧ skip (K+3) (K+1) := by
  constructor
  · intro j hj
    unfold skip
    rw [Nat.mod_eq_of_lt (show j < K+3 by omega)]
    omega
  · unfold skip
    rw [Nat.mod_eq_of_lt (show K+1 < K+3 by omega)]
    omega

def act (A : U → X → X) (w : List U) (x : X) := w.foldl (fun y u => A u y) x

theorem carry (A B : U → X → X) (T : X → X)
    (left : ∀ u x, T (A u x) = B u (T x)) (w : List U) (x : X) :
    T (act A w x) = act B w (T x) := by
  induction w generalizing x with
  | nil => rfl
  | cons u w ih => simp only [act,List.foldl_cons] at ih ⊢; rw [ih,left]

theorem exchange (A B : U → X → X) (T : X → X)
    (left : ∀ u x, T (A u x) = B u (T x))
    (right : ∀ u x, T (B u x) = A u (T x))
    (w : List U) (x : X) :
    T (act A w (T x)) = act B w (T (T x)) ∧
    T (T (act A w x)) = act A w (T (T x)) := by
  refine ⟨carry A B T left w (T x), ?_⟩
  rw [carry A B T left, carry B A T right]
#print axioms least
#print axioms invariant
#print axioms delay
#print axioms exchange
end ReachableEcho
