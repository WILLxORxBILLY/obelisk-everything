import Std
namespace Flow
-- Finite binary refinement of a rooted tree, with integer units after
-- common scaling. The last raw step is a terminal capacity.
inductive T where
 | last (w : Nat)
 | early
 | free (a b : T)
 | raw (w : Nat) (a b : T)

def cost : T → Nat
 | .last w => w
 | .early => 0
 | .free a b => cost a + cost b
 | .raw w a b => min w (cost a + cost b)

def routes : T → Nat → Prop
 | .last w, n => n ≤ w
 | .early, n => n = 0
 | .free a b, n => ∃ i j, n = i+j ∧ routes a i ∧ routes b j
 | .raw w a b, n => n ≤ w ∧ ∃ i j, n = i+j ∧ routes a i ∧ routes b j

theorem routing (t : T) (n : Nat) : routes t n ↔ n ≤ cost t := by
  induction t generalizing n with
  | last w => simp [routes,cost]
  | early => simp [routes,cost]
  | free a b ha hb =>
    simp only [routes,cost,ha,hb]
    constructor
    · rintro ⟨i,j,h,h1,h2⟩
      omega
    · intro h
      exact ⟨min n (cost a), n - cost a, by omega, by omega, by omega⟩
  | raw w a b ha hb =>
    simp only [routes,cost,ha,hb]
    constructor
    · rintro ⟨_,i,j,h,h1,h2⟩
      omega
    · intro h
      exact ⟨by omega, min n (cost a), n - cost a, by omega, by omega, by omega⟩
#print axioms routing
end Flow
