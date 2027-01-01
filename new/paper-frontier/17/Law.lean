import Std
namespace Transit
set_option autoImplicit false
set_option maxRecDepth 100000
set_option maxHeartbeats 90000000

-- Every paid step can raise a potential by at most one.
def triangle : Nat → Nat
  | 0 => 0
  | n+1 => n+1 + triangle n
theorem triangular (n : Nat) : 2 * triangle n = n * (n+1) := by
  induction n with
  | zero => rfl
  | succ n h =>
    rw [triangle, Nat.mul_add, h, Nat.succ_mul n (n+1+1), Nat.mul_add n (n+1) 1]
    omega
theorem crossing (f : Nat → Nat) (n m : Nat)
    (start : f 0 = 0) (finish : f n = triangle m)
    (step : ∀ i, i < n → f (i+1) ≤ f i + 1) : m * (m+1) ≤ 2*n := by
  have h : ∀ j, j ≤ n → f j ≤ j := by
    intro j
    induction j with
    | zero => simp [start]
    | succ i ih =>
      intro a
      exact Nat.le_trans (step i a) (Nat.succ_le_succ (ih (by omega)))
  rw [← triangular, ← finish]
  exact Nat.mul_le_mul_left _ (h n (by omega))
-- Bilinear coordinate of the sum over the seven nonempty subsets.
theorem seven (a b c d e f r s : Bool) :
    ((a && d) ^^ (b && e) ^^ (c && f) ^^
     ((a ^^ b ^^ r) && (d ^^ e ^^ s)) ^^
     ((a ^^ c ^^ r) && (d ^^ f ^^ s)) ^^
     ((b ^^ c ^^ r) && (e ^^ f ^^ s)) ^^
     ((a ^^ b ^^ c) && (d ^^ e ^^ f))) = (r && s) := by
  revert a b c d e f r s
  decide +kernel
#print axioms crossing
#print axioms seven

def parity (x : Nat) : Nat :=
  let x := x ^^^ (x >>> 8)
  let y := x ^^^ (x >>> 4)
  let z := y ^^^ (y >>> 2)
  (z ^^^ (z >>> 1)) % 2
def act (gamma : List Nat) (h : Nat) (t : Nat × Nat) (i : Nat) : Nat × Nat :=
  let z := t.1 &&& gamma[i]!
  if ((h >>> i) % 2) = parity z then t
  else (t.1 ^^^ (1 <<< i), t.2 ^^^ parity (z >>> (i+1)))

namespace A
def word := [3, 4, 7, 0, 8, 2, 3, 6, 8, 1, 2, 8, 3, 5, 7, 8, 2, 3, 8, 6, 2, 1, 8, 0, 7, 5, 3, 8, 4, 0, 7, 3, 2, 8, 0, 7, 6, 2, 1, 4, 0, 8, 3, 5, 7, 0, 8, 2, 3, 6, 7, 8, 1, 2, 8, 5, 3, 8, 4, 0, 7, 3, 2, 8, 6, 2, 1, 8, 5, 3, 8, 0, 7, 4, 0]
def gamma := [144, 288, 320, 384, 1, 258, 4, 9, 46]
def probes : List Nat := [1, 18, 23, 81, 92, 215, 240, 476, 498]
def result (h : Nat) := word.foldl (act gamma h) (0,0)
theorem panel : word.length = 75 ∧ probes.map result =
    [(0, 0), (0, 0), (0, 0), (0, 0), (0, 0), (0, 1), (0, 1), (0, 0), (0, 1)] ∧
    (List.range 9).map (fun i => probes.foldl
      (fun a h => if h >>> i % 2 = 1 then a ^^^ h else a) 0) = gamma := by decide +kernel
theorem residual : ∀ h : Fin 512, (result h.val).1 = 498 * parity (h.val &&& 498) := by
  decide +kernel
#print axioms panel
#print axioms residual
end A

namespace B
def word := [1, 2, 7, 0, 4, 8, 3, 6, 7, 0, 1, 5, 7, 1, 8, 2, 3, 7, 8, 6, 3, 8, 0, 7, 4, 1, 0, 7, 3, 2, 8, 5, 1, 7, 3, 0, 7, 1, 4, 0, 5, 6, 7, 1, 8, 2, 3, 7, 0, 4, 8, 3, 6, 7, 1, 8, 0, 7, 3, 2, 8, 5, 1, 7, 6, 3, 8, 0, 7, 4, 1, 0, 7, 5, 3]
def gamma := [144, 160, 320, 384, 1, 2, 260, 11, 76]
def probes : List Nat := [1, 20, 23, 49, 56, 183, 240, 440, 500]
def result (h : Nat) := word.foldl (act gamma h) (0,0)
theorem panel : word.length = 75 ∧ probes.map result =
    [(0, 1), (0, 0), (0, 1), (0, 0), (0, 0), (0, 1), (0, 0), (0, 0), (0, 0)] ∧
    (List.range 9).map (fun i => probes.foldl
      (fun a h => if h >>> i % 2 = 1 then a ^^^ h else a) 0) = gamma := by decide +kernel
theorem residual : ∀ h : Fin 512, (result h.val).1 = 500 * parity (h.val &&& 500) := by
  decide +kernel
#print axioms panel
#print axioms residual
end B
end Transit
