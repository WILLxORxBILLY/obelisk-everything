import OneWait
namespace Return15

-- The two neighbour equations from a tile. Propagate the BC lag across all offsets.
theorem alternating (w v : Int → Rat) (k : Rat)
    (tile : ∀ h, w h + w (h-1) = v h - v (h-1))
    (flat : ∀ h, v h=k) (h : Int) :
    w h = -w (h-1) ∧ w (h+1)=w (h-1) := by
  have a := tile h
  have b := tile (h+1)
  rw [show h+1-1=h by omega] at b
  rw [flat,flat] at a
  rw [flat,flat] at b
  grind

theorem propagate (w : Nat → Rat) (mono : ∀ i, w i ≤ w (i+1)) (i l : Nat) :
    w i ≤ w (i+l) := by
  induction l with
  | zero => simp
  | succ l ih => exact Rat.le_trans ih (mono (i+l))

theorem seam (w : Nat → Rat) (mono : ∀ i, w i ≤ w (i+1))
    (n : Nat) (cycle : w (n+1)=w 0) (jump : w 0 < w 1) : False := by
  have h := propagate w mono 1 n
  rw [Nat.add_comm,cycle] at h
  grind

-- Unit leading coefficient in the translated convolution.
theorem peel (x : Nat → Rat) (rest : Nat → Rat) (n : Nat)
    (support : ∀ i, i<n → (∀ j, j<i → x j=0) → rest i=0)
    (rows : ∀ i, i<n → x i + rest i=0) :
    ∀ i, i<n → x i=0 := by
  intro i
  induction i using Nat.strongRecOn with
  | ind i ih =>
    intro h
    have a := support i h (fun j hj => ih j hj (by omega))
    have b := rows i h
    grind

theorem rim (a b x y : Rat)
    (h : 256*x=9*(a-b)) (g : 4096*y=69*(a-b)) :
    48*y=23*x := by grind

theorem last (a b c d u v w x : Rat)
    (h : 16*u=2*a+b) (i : 16*v=a+2*b+c) (j : 16*w=b+2*c)
    (k : 256*x=15*a+24*b+15*c+6*d) :
    6*d=256*x-48*(u+3*v+w) := by grind

theorem margin (d u v w x : Rat)
    (h : 6*d=256*x-48*(u+3*v+w))
    (i : -1≤u ∧ u≤1) (j : -1≤v ∧ v≤1) (k : -1≤w ∧ w≤1)
    (l : -1≤x ∧ x≤1) : -248/3≤d ∧ d≤248/3 := by grind

theorem delay (H j l : Nat) : H < 2+l+2*j ↔ H-1-2*j ≤ l := by omega

theorem cancel {X : Type} (f : X → X) (inj : ∀ a b, f a = f b → a=b)
    (x y : Nat → X) (hx : ∀ i, x (i+1)=f (x i)) (hy : ∀ i, y (i+1)=f (y i))
    (n : Nat) (eq : x n = y n) : x 0=y 0 := by
  induction n with
  | zero => exact eq
  | succ n ih =>
    rw [hx,hy] at eq
    exact ih (inj _ _ eq)

#print axioms alternating
#print axioms propagate
#print axioms seam
#print axioms peel
#print axioms rim
#print axioms last
#print axioms margin
#print axioms delay
#print axioms cancel
end Return15
