import Std
namespace Flux
set_option autoImplicit false
set_option maxRecDepth 100000
set_option maxHeartbeats 80000000

-- Scalar rank ledger. The one-dimensional quotient at the seam loses at most one.
theorem resident (H pre loss seam post loss' finish h d : Int)
    (before : seam = H + pre - loss) (first : d ≤ loss)
    (after : finish ≤ seam + post - loss') (more : 0 ≤ loss')
    (terminal : H - h - 1 ≤ finish) :
    d - h - 1 ≤ pre + post := by omega

-- Disjoint outward payments and the truncated inversion potential.
theorem cut (S k U D I F A C P h n q b M : Int)
    (initial : C-P ≤ I) (exit : P-n*(h+q) ≤ F)
    (middle : C-(b+h+1)*k ≤ A) (disjoint : I+F+A ≤ U)
    (potential : U-D ≤ h*k+2*M*(q+1)) (cost : U+D ≤ S) :
    4*C-2*n*(h+q)-2*M*(q+1) ≤ S+(2*b+3*h+2)*k := by
  have eq : (2*b+3*h+2)*k = 2*((b+h+1)*k)+h*k := by grind
  have eq' : 2*n*(h+q) = 2*(n*(h+q)) := by grind
  rw [eq,eq']
  omega

-- One certified integer step, also when the linear cut alone is weaker than zero.
theorem step (S k L a G t : Int) (ha : 1 ≤ a) (_hk : 0 ≤ k)
    (prior : L ≤ S) (localBound : G ≤ S+a*k)
    (price : a*(t-1) < G-L) :
    L+t ≤ S+k := by
  have aux : 0 ≤ (a-1)*(S-L) := Int.mul_nonneg (by omega) (by omega)
  have ht : t-1 < k+(S-L) := by
    apply Int.lt_of_not_ge
    intro bad
    have v := Int.mul_le_mul_of_nonneg_left bad (show 0 ≤ a by omega)
    grind
  omega

-- Iterate an arbitrary finite certificate of local gains.
theorem certificate (A L gain coeff rhs : Nat → Int) (start : L 0 ≤ A 0)
    (mono : ∀ i, A i ≤ A (i+1)) (pos : ∀ i, 1 ≤ coeff i)
    (cutAt : ∀ i, rhs i ≤ A i + coeff i * (A (i+1) - A i))
    (gainAt : ∀ i, coeff i * (gain i - 1) < rhs i - L i)
    (update : ∀ i, L (i+1) ≤ L i + gain i) (n : Nat) :
    L n ≤ A n := by
  induction n with
  | zero => exact start
  | succ n ih =>
    have d := mono n
    have h := step _ _ _ _ _ _ (pos n) (by omega) ih (cutAt n) (gainAt n)
    have e := update n
    omega
#print axioms resident
#print axioms cut
#print axioms certificate

def parity (x : Nat) : Nat :=
  let x := x ^^^ (x >>> 8)
  let y := x ^^^ (x >>> 4)
  let z := y ^^^ (y >>> 2)
  (z ^^^ (z >>> 1)) % 2
def act (gamma : List Nat) (h : Nat) (t : Nat × Nat) (i : Nat) : Nat × Nat :=
  let z := t.1 &&& gamma[i]!
  if ((h >>> i) % 2) = parity z then t
  else (t.1 ^^^ (1 <<< i), t.2 ^^^ parity (z >>> (i+1)))


def word := [3, 7, 8, 9, 10, 1, 3, 7, 8, 9, 4, 1, 3, 7, 8, 0, 2, 1, 3, 5, 2, 1, 4, 6, 2, 1, 3, 7, 3, 1, 2, 6, 4, 1, 2, 5, 3, 1, 2, 0, 8, 7, 3, 1, 4, 9, 8, 7, 3, 1, 10, 9, 8, 7, 3, 7, 8, 9, 10, 2, 1, 3, 1, 2, 7, 8, 9, 4, 2, 1, 3, 1, 2, 7, 8, 3, 5, 2, 1, 4, 6, 2, 1, 3, 7, 3, 1, 2, 6, 4, 1, 2, 5, 3, 0, 1, 3, 5, 2, 1, 4, 6, 2, 1, 3, 7, 3, 1, 2, 6, 4, 1, 2, 5, 3, 1, 0, 8, 7, 2, 1, 3, 1, 2, 4, 9, 8, 7, 2, 1, 3, 1, 2, 10, 9, 8, 7, 0, 1, 4, 0, 1, 2, 3, 1, 4, 1, 3, 2, 1, 0, 4, 2, 1, 3, 1, 2]
def gamma := [16, 28, 98, 130, 3, 68, 36, 264, 640, 1280, 512]
def probes : List Nat := [16, 3, 31, 113, 157, 53, 85, 405, 789, 1045, 1557]
def starts := [1,31,46,51]
def rotate (i : Nat) := word.drop i ++ word.take i
def response (y i : Nat) := (rotate i).foldl (act gamma y) (0,0)
def code (y : Nat) := starts.foldr (fun i z => (response y i).2 + 2*z) 0
theorem decoder :
    probes.map code = [0,2,5,1,10,12,14,4,11,8,6] ∧
    (probes.map code).Nodup ∧
    (starts.all fun i => probes.all fun h => (response h i).1 == 0) = true := by
  decide +kernel
#print axioms decoder
end Flux
