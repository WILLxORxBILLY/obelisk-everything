import Std
namespace Uniform
set_option autoImplicit false
set_option maxRecDepth 100000
set_option maxHeartbeats 32000000

-- Identity of the transported labels along a tour.
def travel (u : Nat) (p : List Nat) : Nat :=
  match p with
  | a::b::t => travel (if u=a then b else if u=b then a else u) (b::t)
  | _ => u
def patch := [0,6,3,1,2,4,3,5,1,0,2,6,1,4,0,3,2,5,0]
def tight := [0,1,3,5,1,4,6,7,2,4,3,7,0,8,5,4,0,2,6,5,2,8,3,6,1,8,6,0,3,2,1,7,8,4,7,5,0]
def bridge := [0,3,5,2,1,4,3,0,2,5,4,1,0]
def edges : List Nat → List (Nat × Nat)
  | a::b::t => (min a b, max a b) :: edges (b::t)
  | _ => []
theorem tours :
    (∀ i : Fin 7, travel i.val patch = i.val) ∧
    (∀ i : Fin 9, travel i.val tight = i.val) ∧
    (∀ i : Fin 6, travel i.val bridge = i.val) ∧
    (edges tight).Nodup ∧ (edges patch).Nodup ∧
    (∀ i j : Fin 7, i < j → ((i.val,j.val) ∈ edges patch ↔ i.val < 4)) ∧
    (∀ i j : Fin 6, i < j → ((edges bridge).count (i.val,j.val) % 2 = 1 ↔
       i.val / 3 = j.val / 3)) := by decide +kernel

-- Four changes of side, expressed in the frame undoing all internal swaps.
theorem square (a b c d : Nat) (ad : a ≠ d)
    (cd : c ≠ d)
    (h : travel d [a,b,c,d,a] ≠ c) : a=c ∨ b=d := by
  by_cases e : a=c
  · exact Or.inl e
  by_cases f : b=d
  · exact Or.inr f
  simp only [travel] at h
  split at h <;> split at h <;> grind

-- Inversion arithmetic of the extremal witness.
def word := [0,1,2,1,3,1,2,4,0,1,2,3,1,4,1,5,2,1,3,4,0,1,4,6,2,1,3,4,5,2,6,1,2,5,0,4,1,2,6,0,4,3,1,2,5,4,1,0,4,3,1,2,6,1,4]
def gamma := [16,28,98,2,3,68,36]
def parity (x : Nat) : Nat :=
  let y := x ^^^ (x >>> 4)
  let z := y ^^^ (y >>> 2)
  (z ^^^ (z >>> 1)) % 2
def act (h : Nat) (t : Nat × Nat) (i : Nat) : Nat × Nat :=
  let z := t.1 &&& gamma[i]!
  if ((h >>> i) % 2) = parity z then t
  else (t.1 ^^^ (1 <<< i), t.2 ^^^ parity (z >>> (i+1)))
def result (h : Nat) := word.foldl (act h) (0,0)
theorem panel : [1,12,14,17,54,86,114].map result =
    [(0,0),(0,0),(0,1),(0,1),(0,0),(0,1),(0,0)] := by decide +kernel
theorem residual : ∀ h : Fin 128, (result h.val).1 = 108 * parity (h.val &&& 108) := by
  decide +kernel
#print axioms tours
#print axioms square
#print axioms panel
#print axioms residual
end Uniform
