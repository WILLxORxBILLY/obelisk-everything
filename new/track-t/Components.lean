import Std

namespace TrackT

-- A and -A are radial and depth marginals on a dark state.
-- x,y are the two radial endpoint densities and r,s their rings.
theorem face (r s x y : Rat) :
    (r+s)*(x-y) - 2*(r*x-s*y) = (s-r)*(x+y) := by
  grind

theorem transfer (lam r f g a b : Rat)
    (h : lam*r*(b-a) = 4*f*a-4*g*b) :
    (lam*r+4*g)*b = (lam*r+4*f)*a := by
  grind

theorem twoDiff (x y t : Rat) :
    (2*t*t + (9+2*x+y)*t + 8+6*x+2*y) -
    (2*t*t + (9+2*y+x)*t + 8+6*y+2*x) = (x-y)*(t+4) := by
  grind

theorem overlap (a b c : Rat) :
    (a+b)^2 - 4*a*b*c^2 =
    (1-c^2)*(a+b)^2 + c^2*(a-b)^2 := by
  grind

-- A scalar invariant kernel cannot become observable at a later order.
theorem dark {V : Type} (L : V → V) (R : V → Rat)
    (f : Rat → V) (lam : Rat) (step : ∀ a, L (f a) = f (lam*a))
    (blind : ∀ a, R (f a) = 0) (k : Nat) (a : Rat) :
    R (Nat.repeat L k (f a)) = 0 := by
  have image : ∀ j : Nat, ∃ b, Nat.repeat L j (f a) = f b := by
    intro j
    induction j with
    | zero => exact ⟨a,rfl⟩
    | succ j ih =>
      obtain ⟨b, hb⟩ := ih
      exact ⟨lam*b, by simp only [Nat.repeat, hb, step]⟩
  obtain ⟨b,hb⟩ := image k
  rw [hb, blind]
#print axioms face
#print axioms transfer
#print axioms twoDiff
#print axioms overlap
#print axioms dark
end TrackT
