import Std

namespace Oriented

-- Which member of a fixed target is at the source and destination
-- of a directed actor? The constructors are exclusive at each site.
inductive Member where | neither | center | leaf
  deriving DecidableEq

def tag : Member → Int
  | .neither => 0
  | _ => 1

def hit (a b : Member) : List Int :=
  if tag a == tag b then [] else [tag a - tag b]

def delta (m a b : Member) : Int :=
  (if m = a then 1 else 0) - (if m = b then 1 else 0)

theorem step : ∀ a b : Member,
    (hit a b).sum = delta .center a b + delta .leaf a b := by
  intro a b
  cases a <;> cases b <;> decide

abbrev Event := Member × Member

def total (m : Member) (w : List Event) :=
  (w.map fun e => delta m e.1 e.2).sum

def reports (w : List Event) := w.flatMap fun e => hit e.1 e.2

theorem transfer (w : List Event) :
    (reports w).sum = total .center w + total .leaf w := by
  induction w with
  | nil => rfl
  | cons e w ih =>
    simp only [reports, List.flatMap_cons, List.sum_append, step, total, List.map_cons,
      List.sum_cons] at *
    omega

theorem pair (w v : List Event) (h : reports w = reports v) :
    total .center w - total .center v + (total .leaf w - total .leaf v) = 0 := by
  have a := transfer w
  have b := transfer v
  rw [h] at a
  omega

-- Each coordinate is a difference between two signed crossing counts.
theorem rigidity (a b c d e f g h : Int)
    (s : a + b + c + d + e + f + g + h = 0)
    (x : a+b=0) (y : a+c=0) (z : a+d=0)
    (u : e+f=0) (v : e+g=0) (w : e+h=0) :
    b = -a ∧ c = -a ∧ d = -a ∧ e = -a ∧ f = a ∧ g = a ∧ h = a := by
  omega

theorem sameParity (a b : Int) (h : b = a ∨ b = -a) :
    b % 2 = a % 2 := by omega

theorem lower (a b c d e f g h n : Int)
    (r : b = -a ∧ c = -a ∧ d = -a ∧ e = -a ∧ f = a ∧ g = a ∧ h = a)
    (cost : a - b - c - d - e + f + g + h ≤ 2*n)
    (cost' : -(a - b - c - d - e + f + g + h) ≤ 2*n) :
    4*a ≤ n ∧ -4*a ≤ n := by omega

#print axioms transfer
#print axioms pair
#print axioms rigidity
#print axioms sameParity
#print axioms lower
end Oriented
