import Std
namespace Integration30

-- Three overlapping rows force anticommutation. neg is multiplication by -1.
theorem triangle {X : Type} (neg : X → X) (nn : ∀ a, neg (neg a) = a)
    (p q r p' q' : X) (a : p = neg q') (b : q' = neg r) (c : r = neg p')
    (d : p' = neg q) : p = neg p' ∧ p = q := by
  have same : p = r := by rw [a, b, nn]
  constructor
  · exact same.trans c
  · rw [same, c, d, nn]

-- Cancel the two identical middle involutions in the product of halves.
theorem extract {X : Type} (mul : X → X → X)
    (assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c))
    (u v w z : X) (inv : mul v (mul v w) = w)
    (line : mul u w = z) : mul (mul u v) (mul v w) = z := by
  rw [assoc u v, inv, line]

theorem thirdUnique {X : Type} (mul : X → X → X) (x y a z : X)
    (cancel : ∀ s t, mul s a = mul t a → s = t)
    (h : mul x a = z) (k : mul y a = z) : x = y :=
  cancel _ _ (h.trans k.symm)

-- Slicing: each proper color class has size at most two.
theorem color (a b c d : Nat) (h : a+b+c+d = 10) :
    2 < a ∨ 2 < b ∨ 2 < c ∨ 2 < d := by omega
theorem score (bad total : Nat) (h : 60 ≤ 2*bad+9*4) (g : 10*bad ≤ total) :
    120 ≤ total := by omega

-- Proof of the character-sum numerical ceilings.
theorem dualThree (a b : Nat) (s : a+b = 7) (lo : a ≤ 2) :
    100+20*a+4*b ≤ 8*20 := by omega
theorem dualForced (n : Int) (h : 8*n ≤ 100+3*20-20+3*4) : n < 20 := by omega
theorem paid (correct fixed : Nat)
    (h : 2*correct ≤ 2*18*fixed + 18*(100-fixed)) (b : fixed ≤ 60) :
    5*correct ≤ 4*1800 := by omega

-- A square acts by a character even though it returns every mask.
theorem signed : ∀ b q : Bool, ((b && q) ^^ (b && (q ^^ true))) = b := by decide
theorem cancellation : ∀ x y : Bool, ((x ^^ y) ^^ y) = x := by decide
theorem cover : ∀ u v : Bool, (u && v && (u ^^ v)) = false := by decide
theorem orbit : (1+8+40+100+79+12)*256 = 61440 := by decide
theorem saturation : 160*24*16 = 61440 := by decide
theorem hidden : 15*(1800-120) = 14*1800 := by decide
theorem full : 5*315 = 1575 := by decide
theorem charge : 120*(225+255) = 256*225 := by decide
theorem spectrum : 2560*9 = 5*48*96 := by decide
theorem calibration : 100+2*20+5*4 = 20*8 := by decide

theorem cubic (e tr : Int)
    (h : tr = 16*(27+9*135)+96*(1575-2*e)) :
    48^3-tr = 192*(e-315) := by omega

theorem factor (blocks : List (Nat × Nat)) (d : Nat)
    (low : ∀ p ∈ blocks, d ≤ p.1) :
    d * (blocks.map Prod.snd).sum ≤ (blocks.map (fun p => p.1*p.2)).sum := by
  induction blocks with
  | nil => simp
  | cons a l ih =>
    simp only [List.map_cons, List.sum_cons, Nat.mul_add]
    exact Nat.add_le_add (Nat.mul_le_mul_right _ (low a (by simp)))
      (ih (fun p hp => low p (by simp [hp])))

theorem iteration (a b : Nat) (f : Nat → Nat) (h : a ≤ f 0)
    (stepBound : ∀ t, b * f t ≤ f (t+1)) (t : Nat) :
    b^t * a ≤ f t := by
  induction t with
  | zero => simpa using h
  | succ n ih =>
    rw [Nat.pow_succ, Nat.mul_comm (b^n) b, Nat.mul_assoc]
    exact Nat.le_trans (Nat.mul_le_mul_left b ih) (stepBound n)

#print axioms triangle
#print axioms extract
#print axioms dualForced
#print axioms cubic
#print axioms factor
#print axioms iteration
end Integration30
