import Std

/- Semantic progress state. In the device the remaining sets are computed
   from the complements of occupied cells, and the aperture is an actual flag. -/
namespace Frontier
inductive State where
 | shut : List (List Nat) → State
 | live : List Nat → List (List Nat) → State
deriving Repr
open State

def cost : List (List Nat) → Nat
 | [] => 0
 | h::t => 1+h.length+cost t
def debt : State → Nat
 | shut t => cost t
 | live h t => h.length+cost t
inductive Step : State → Nat → State → Prop where
 | tick (a : Nat) (l : List Nat) (t : List (List Nat)) :
     Step (shut ((a::l)::t)) 0 (live (a::l) t)
 | take {h t a b l} (p : List.Perm h (a::b::l)) :
     Step (live h t) a (live (b::l) t)
 | last (a : Nat) (t : List (List Nat)) : Step (live [a] t) a (shut t)

def ready (s : State) : Prop :=
  match s with
  | shut l => ∀ b ∈ l, b ≠ []
  | live b l => b ≠ [] ∧ ∀ x ∈ l, x ≠ []

theorem decreases {s y k} (h : Step s k y) : debt s = debt y + 1 := by
  cases h with
  | tick => simp only [debt,cost]; omega
  | take p => simp only [debt,p.length_eq,List.length_cons]; omega
  | last => simp only [debt,List.length_cons,List.length_nil]; omega

theorem keep {s y k} (r : ready s) (h : Step s k y) : ready y := by
  cases h with
  | tick a l t =>
    exact ⟨by simp,fun b u => r b (by simp [u])⟩
  | take p => exact ⟨by simp,r.2⟩
  | last => exact r.2

theorem enabled {s} (r : ready s) (h : s ≠ shut []) : ∃ k y, Step s k y := by
  cases s with
  | shut l =>
    cases l with
    | nil => exact False.elim (h rfl)
    | cons b t =>
      cases b with
      | nil => exact False.elim (r [] (by simp) rfl)
      | cons a u => exact ⟨_,_,.tick a u t⟩
  | live b t =>
    cases b with
    | nil => exact False.elim (r.1 rfl)
    | cons a l =>
      cases l with
      | nil => exact ⟨_,_,.last a t⟩
      | cons b l => exact ⟨_,_,.take (List.Perm.refl _)⟩

inductive Path : State → List Nat → State → Prop where
 | stop (s) : Path s [] s
 | more {s k y w z} : Step s k y → Path y w z → Path s (k::w) z

theorem exactSteps {s w z} (h : Path s w z) : debt s = w.length + debt z := by
  induction h with
  | stop => simp
  | more p _ ih =>
    have d := decreases p
    simp only [List.length_cons]
    omega

def init := shut [[1,2,3],[1,2],[1,2,3],[1,2]]
theorem sharp {w} (h : Path init w (shut [])) : w.length = 14 := by
  have d := exactSteps h
  change 14 = w.length + 0 at d
  exact d.symm

-- Distinguish "fold next" from "sample next" even if a fold is stationary.
theorem lost {X : Type} (view : State → X) (f : X → Bool)
    (e : view init = view (live [1,2,3] [[1,2],[1,2,3],[1,2]]))
    (a : f (view init) = false)
    (b : f (view (live [1,2,3] [[1,2],[1,2,3],[1,2]])) = true) : False := by
  rw [e,b] at a
  contradiction
#print axioms decreases
#print axioms keep
#print axioms enabled
#print axioms exactSteps
#print axioms sharp
#print axioms lost
end Frontier
