import Std
namespace Integration29

-- F8 and F18 pairing with an actor held on both occupied ports.
def step (x hit actor : Bool) := x ^^ (hit && actor)
theorem shared : ∀ x y h k a : Bool, (step x h a ^^ step y k a) = step (x ^^ y) (h ^^ k) a := by decide
theorem crossing : ∀ x h a : Bool, step (step x h a) h a = x := by decide
theorem silent : ∀ i j : Bool, (i && j && (i ^^ j)) = false := by decide

-- Each suffix acts on the difference, rather than on a chosen representative.
theorem descend {A X Y : Type} (f : X → Y) (u : X → A → X) (v : Y → A → Y)
    (comm : ∀ x a, f (u x a) = v (f x) a) (x : X) (w : List A) :
    f (w.foldl u x) = w.foldl v (f x) := by
  induction w generalizing x with
  | nil => rfl
  | cons a l ih => simp [ih, comm]

-- Any two members of the same retained fibre have identical terminal rows.
theorem obstruction {X R A : Type} (r : X → R) (t : X → A)
    (x y : X) (same : r x = r y) (different : t x ≠ t y) :
    ¬ ∃ d : R → A, ∀ a, d (r a) = t a := by
  rintro ⟨d, hd⟩
  apply different
  exact (hd x).symm.trans ((congrArg d same).trans (hd y))

-- Unnormalize the rounded effect estimates using common integer scale n.
theorem frameGap (n d e : Int) (pos : n > 0)
    (diag : 255*d ≥ 251*n) (tot : d+254*e ≤ 3*n) :
    100*(d-e) > 97*n := by omega
theorem center (m c n : Int) (h : 255*m = 127*n) (a : c ≥ 0)
    (b : 255*c ≤ 2*n) (pos : n > 0) :
    49*(n-c) < 100*(m-c) ∧ 100*(m-c) < 51*(n-c) := by omega

-- Trace identity for every entry of the exceptional branch.
theorem exactMix (k x r : Int) : (k-1)*x+(k*r-(k-1)*x) = k*r := by grind
theorem cancel (h d e : Int) : h*d + (-h)*e = (d-e)*h := by grind
theorem listBound (k n total : Nat) (h : k ≤ total) (b : 15*total ≤ 32*n) :
    15*k ≤ 32*n := by omega
theorem sharpGrowth (a b : Nat) (f : Nat → Nat) (h : a ≤ f 0)
    (stepBound : ∀ t, b * f t ≤ f (t+1)) (t : Nat) :
    b^t * a ≤ f t := by
  induction t with
  | zero => simpa using h
  | succ n ih =>
    rw [Nat.pow_succ, Nat.mul_comm (b^n) b, Nat.mul_assoc]
    exact Nat.le_trans (Nat.mul_le_mul_left b ih) (stepBound n)

-- Strict gap without evaluating the logarithms.
theorem strict : decide (2^13*3^2*15^15 < 32^15) = true := by decide
theorem tie : 120*(225+255) = 256*225 := by decide
theorem valency : 56+35*8 = 84*4 := by decide
theorem cyclic : ∀ a : Fin 15, (a.val+2)/15 = (if a.val < 13 then 0 else 1) := by decide
theorem negative : 225 * 2 * 56 * 64 = 112*120^2 := by decide
theorem repair : 1+120+135 = 256 := by decide
#print axioms descend
#print axioms obstruction
#print axioms frameGap
#print axioms exactMix
#print axioms sharpGrowth
#print axioms strict
end Integration29
