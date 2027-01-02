import Std

/- A fully received word is the payload AND its error location.
   "pair" is logical. No free external registers are assumed. -/
namespace Blueprint33
structure Presentation (W X E : Type) where
  pack : X × E → W
  split : W → X × E
  ps : ∀ w, pack (split w) = w
  sp : ∀ p, split (pack p) = p

variable {W X E : Type} (p : Presentation W X E)
def liftStep (f : X → X) (w : W) : W :=
  p.pack (f (p.split w).1, (p.split w).2)

theorem observation (f : X → X) (w : W) :
    p.split (liftStep p f w) = (f (p.split w).1, (p.split w).2) := p.sp _

theorem forced (f : X → X) (g : W → W)
    (h : ∀ w, p.split (g w) = (f (p.split w).1, (p.split w).2)) :
    g = liftStep p f := by
  funext w
  exact (p.ps (g w)).symm.trans (congrArg p.pack (h w))

theorem compose (f g : X → X) (w : W) :
    liftStep p g (liftStep p f w) = liftStep p (g ∘ f) w := by
  simp [liftStep, p.sp]

theorem undo (f g : X → X) (h : ∀ x, g (f x) = x) (w : W) :
    liftStep p g (liftStep p f w) = w := by
  simp [liftStep, p.sp, h, p.ps]

theorem clean_collision (x : X) (i j : E) (h : i ≠ j) :
    p.pack (x,i) ≠ p.pack (x,j) := by
  intro he
  have hc := congrArg p.split he
  simp [p.sp] at hc
  exact h hc

-- An action commuting with every translation must be a translation.
theorem transOnly (add : W → W → W) (z : W) (hz : ∀ w, add z w = w)
    (f : W → W) (hf : ∀ w u, f (add w u) = add (f w) u) :
    ∀ w, f w = add (f z) w := by
  intro w
  simpa [hz] using hf z w

def fits (n m : Nat) := n * (m+1) ≤ 2^m
instance (n m : Nat) : Decidable (fits n m) := inferInstanceAs (Decidable (_ ≤ (_ : Nat)))
theorem growth (n m : Nat) (h : fits n m) : fits n (m+1) := by
  unfold fits at *
  rw [Nat.pow_succ, Nat.mul_succ n (m+1)]
  rw [Nat.mul_succ] at h
  rw [Nat.mul_succ n m]
  omega

theorem sharp : ¬fits 1848 14 ∧ fits 1848 15 ∧
    ¬fits (1848*16) 19 ∧ fits (1848*16) 20 ∧
    ¬fits (1848*16*21) 23 ∧ fits (1848*16*21) 24 ∧
    ¬fits 4096 16 ∧ fits 4096 17 := by decide

#check forced
#check undo
#check growth
#check sharp
end Blueprint33
