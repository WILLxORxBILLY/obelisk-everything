import Std
namespace Roles

-- Equal rows constrain differences, even when the table has no linear structure.
theorem silent {X : Type} (H B : X → X → Bool)
    (recov : ∀ x y, B x y = (H x y ^^ H y x))
    (a b c d : X) (h : ∀ y, H a y = H b y) (k : ∀ y, H c y = H d y) :
    (B a c ^^ B b c) = (B a d ^^ B b d) := by
  simp only [recov, h, k, Bool.xor_assoc]
  generalize H b c = p
  generalize H b d = q
  generalize H d a = r
  generalize H d b = s
  decide +revert

-- The common difference between two reciprocal solutions descends to both partitions.
theorem connected {X R C : Type} (row : X → R) (col : X → C)
    (link : ∀ x y, ∃ u v, row u = row x ∧ row v = row y ∧ col u = col v)
    (f : X → Bool) (hr : ∀ x y, row x = row y → f x = f y)
    (hc : ∀ x y, col x = col y → f x = f y) (x y : X) : f x = f y := by
  obtain ⟨u,v,hu,hv,h⟩ := link x y
  exact (hr u x hu).symm.trans ((hc u v h).trans (hr v y hv))

theorem correct {X : Type} (q raw : X → Bool) (B : X → X → Bool)
    (add : X → X → X) (v : X)
    (pol : ∀ x y, raw (add x y) = ((raw x ^^ raw y) ^^ B x y))
    (sym : ∀ x y, B x y = B y x) (err : ∀ x, raw x = (q x ^^ B v x))
    (sing : raw v = false) (x : X) :
    raw (if B v x then add x v else x) = q x := by
  cases e : B v x <;> simp [pol, sing, err x, sym x v, e]

-- Central square is read by a reciprocal component.
theorem diagonal {X : Type} (D : X → X → Bool)
    (H : X → X → Bool) (add : X → X → X)
    (polar : ∀ x y, H x y = (D x y ^^ D y x))
    (l : ∀ x y z, D (add x y) z = (D x z ^^ D y z))
    (r : ∀ x y z, D x (add y z) = (D x y ^^ D x z))
    (x y : X) : D (add x y) (add x y) =
      ((D x x ^^ D y y) ^^ H x y) := by
  rw [l, r, r, polar]
  generalize D x x = a
  generalize D x y = b
  generalize D y x = c
  generalize D y y = d
  decide +revert

-- Independent transport of one tick on either argument forces the sum index.
theorem serial {X : Type} (pulse : Nat → X) (delay : X → X)
    (mul : X → X → X) (tick : ∀ i, delay (pulse i) = pulse (i+1))
    (left : ∀ x y, mul (delay x) y = delay (mul x y))
    (right : ∀ x y, mul x (delay y) = delay (mul x y))
    (unit : mul (pulse 0) (pulse 0) = pulse 0) (i j : Nat) :
    mul (pulse i) (pulse j) = pulse (i+j) := by
  induction i with
  | zero =>
    induction j with
    | zero => exact unit
    | succ j ih =>
      rw [← tick j, right, ih, tick]
      congr 1 <;> omega
  | succ i ih =>
    rw [← tick i, left, ih, tick, Nat.succ_add]

-- Each nonzero element of an anisotropic plane has charge one.
-- A third independent such vector would make the triple sum singular.
theorem noThird (a b c ab ac bc : Bool)
    (ha : a = true) (hb : b = true) (hc : c = true)
    (hab : ((a ^^ b) ^^ ab) = true)
    (hac : ((a ^^ c) ^^ ac) = true)
    (hbc : ((b ^^ c) ^^ bc) = true) :
    (((((a ^^ b) ^^ c) ^^ ab) ^^ ac) ^^ bc) = false := by decide +revert

theorem removeCenter (c a b : Bool) : ((c ^^ a) ^^ (c ^^ b)) = (a ^^ b) := by
  decide +revert

theorem extract {X : Type} (accum : Nat → X) (readout : X → Bool)
    (letter : Nat → Bool) (step : ∀ i, readout (accum (i+1)) =
      (readout (accum i) ^^ letter i)) (i : Nat) :
    (readout (accum (i+1)) ^^ readout (accum i)) = letter i := by
  rw [step, Bool.xor_comm]
  simp

#print axioms silent
#print axioms connected
#print axioms correct
#print axioms diagonal
#print axioms serial
#print axioms noThird
#print axioms removeCenter
#print axioms extract

theorem sweepCharge {V : Type} (Q : V → Bool) (B : V → V → Bool)
    (add : V → V → V) (T : V → V)
    (polar : ∀ x y, Q (add x y) = ((Q x ^^ Q y) ^^ B x y))
    (fixed : ∀ x, Q (T x) = Q x)
    (x : V) : B x (T x) = Q (add x (T x)) := by
  rw [polar, fixed]
  simp

theorem thirdOrder {V : Type} (Q : V → Bool) (B : V → V → Bool)
    (add : V → V → V) (T : V → V)
    (polar : ∀ x y, Q (add x y) = ((Q x ^^ Q y) ^^ B x y))
    (fixed : ∀ x, Q (T x) = Q x)
    (three : ∀ x, T (T x) = add x (T x))
    (x : V) : B x (T x) = Q x := by
  rw [sweepCharge Q B add T polar fixed, ← three, fixed, fixed]

theorem uniqueRecovery {V : Type} (T : V → V) (add : V → V → V)
    (linear : ∀ x y, T (add x y) = add (T x) (T y))
    (cancel : ∀ x y a b, add x a = add y b → add x y = add a b)
    (zero : V) (silent : ∀ x, T x = x → x = zero)
    (separate : ∀ x y, add x y = zero → x = y) (x y : V)
    (h : add x (T x) = add y (T y)) : x = y := by
  apply separate
  apply silent
  rw [linear]
  exact (cancel x y _ _ h).symm

#print axioms sweepCharge
#print axioms thirdOrder
#print axioms uniqueRecovery
end Roles
