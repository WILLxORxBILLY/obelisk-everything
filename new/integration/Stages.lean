import Std
namespace Stages

-- Local masks are center, then leaves, in the four low-to-high bits.
abbrev M := BitVec 4
def allowed (j d : M) : Bool :=
  d == 0 || d == j || (j == 1 && [1,2,3,4,5,8,9].contains d)

def small (j : M) : Bool := [0,1,2,3,4,5,6,8,9,10,12].contains j
def silent (d : M) : Bool :=
  ((d &&& 1) == ((d >>> 1) &&& 1)) &&
  ((d &&& 1) == ((d >>> 2) &&& 1)) &&
  ((d &&& 1) == ((d >>> 3) &&& 1))

theorem gap : ∀ j d : M, allowed j d → allowed j (d ^^^ j) := by decide
theorem terminal : ∀ j d : M, small j → allowed j d → silent d → d = 0 := by decide
theorem start (j : M) : allowed j 0 := by simp [allowed]

-- The finite transition check is separate. This theorem makes the
-- induction on arbitrarily many such transitions explicit.
abbrev State := Bool → M × M
def inv (s : State) := ∀ i, allowed (s i).1 (s i).2 = true

theorem chain {R : State → State → Prop}
    (step : ∀ a b, R a b → inv a → inv b)
    (u : Nat → State) (h : ∀ i, (u 0 i).2 = 0)
    (run : ∀ t, R (u t) (u (t+1))) (n : Nat)
    (bound : ∀ i, small (u n i).1 = true)
    (eq : ∀ i, silent (u n i).2 = true) : ∀ i, (u n i).2 = 0 := by
  have all : ∀ t, inv (u t) := by
    intro t
    induction t with
    | zero =>
      intro i
      rw [h i]
      exact start _
    | succ t ih => exact step _ _ (run t) ih
  exact fun i => terminal _ _ (bound i) (all n i) (eq i)

#print axioms gap
#print axioms terminal
#print axioms chain
end Stages
