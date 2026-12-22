import Init
/-! Exact mixed-test threshold in the normalized 16-table family.
The affine sign choices are independent. The target is (-,+,+,-).
Core Lean only. All finite case checks use direct kernel reduction. -/
namespace Otherness.Sharp
set_option maxHeartbeats 0
set_option maxRecDepth 20000

abbrev Letter := Fin 8
abbrev Choice := Fin 16
/-- Letters 0,1,2,3 are a,b,s,t. Adding 4 reverses the letter. -/
structure Test where
  i : Letter
  j : Letter
  k : Letter
  l : Letter
/-- A=1 and B=5 allow exact simultaneous zero testing of two coordinate
sums in any rectangle of area at most four. -/
theorem exact_packing (x y : Int) (lo : -4 ≤ x) (hi : x ≤ 4) :
    x + 5*y = 0 ↔ x = 0 ∧ y = 0 := by omega

def sign (c : Choice) (p : Nat) : Int := if c.val / p % 2 = 0 then -1 else 1

def unsigned (c : Choice) (i j : Nat) : Int :=
  match i,j with
  | 0,1 => 1
  | 0,2 => 5
  | 0,3 => -5
  | 1,0 => sign c 8
  | 1,2 | 1,3 => -5
  | 2,0 => -5 * sign c 4
  | 2,1 | 3,0 | 3,1 => 5 * sign c 4
  | 2,3 => sign c 2
  | 3,2 => sign c 1
  | _,_ => 0

def entry (c : Choice) (i j : Letter) : Int :=
  let v := unsigned c (i.val%4) (j.val%4)
  if i.val / 4 = j.val / 4 then v else -v

def dark (c : Choice) (t : Test) : Bool :=
  (entry c t.i t.k + entry c t.i t.l + entry c t.j t.k + entry c t.j t.l) == 0

def target : Choice := 6
def all : List Choice := List.finRange 16
def survivors (t : Test) : List Choice := all.filter fun c => dark c t == dark target t

def patterns : List (List Choice) := [
  [0, 1, 2, 3, 4, 5, 6, 7],
  [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15],
  [0, 1, 2, 3, 4, 6, 8, 9, 10, 11, 12, 14],
  [0, 1, 2, 3, 4, 6, 8, 9, 10, 11, 13, 15],
  [0, 1, 2, 3, 6, 7, 8, 9, 10, 11, 12, 13],
  [0, 1, 2, 3, 6, 7, 8, 9, 10, 11, 14, 15],
  [0, 1, 4, 5, 6, 7, 8, 9, 12, 13, 14, 15],
  [0, 1, 4, 5, 6, 7, 10, 11, 12, 13, 14, 15],
  [1, 2, 5, 6, 9, 10, 13, 14],
  [1, 3, 4, 5, 6, 7, 8, 10, 12, 13, 14, 15],
  [1, 3, 4, 5, 6, 7, 9, 11, 12, 13, 14, 15],
  [4, 5, 6, 7, 12, 13, 14, 15]
]

/-- On all 4096 ordered signed squares the accepted choices belong to
the list above. Split by the first row letter to bound kernel memory. -/
private theorem classify0 : ∀ j k l : Letter, survivors ⟨0,j,k,l⟩ ∈ patterns := by decide +kernel
private theorem classify1 : ∀ j k l : Letter, survivors ⟨1,j,k,l⟩ ∈ patterns := by decide +kernel
private theorem classify2 : ∀ j k l : Letter, survivors ⟨2,j,k,l⟩ ∈ patterns := by decide +kernel
private theorem classify3 : ∀ j k l : Letter, survivors ⟨3,j,k,l⟩ ∈ patterns := by decide +kernel
private theorem classify4 : ∀ j k l : Letter, survivors ⟨4,j,k,l⟩ ∈ patterns := by decide +kernel
private theorem classify5 : ∀ j k l : Letter, survivors ⟨5,j,k,l⟩ ∈ patterns := by decide +kernel
private theorem classify6 : ∀ j k l : Letter, survivors ⟨6,j,k,l⟩ ∈ patterns := by decide +kernel
private theorem classify7 : ∀ j k l : Letter, survivors ⟨7,j,k,l⟩ ∈ patterns := by decide +kernel
theorem classify (t : Test) : survivors t ∈ patterns := by
  rcases t with ⟨⟨i,hi⟩,j,k,l⟩
  cases i with
  | zero => exact classify0 j k l
  | succ i =>
  cases i with
  | zero => exact classify1 j k l
  | succ i =>
  cases i with
  | zero => exact classify2 j k l
  | succ i =>
  cases i with
  | zero => exact classify3 j k l
  | succ i =>
  cases i with
  | zero => exact classify4 j k l
  | succ i =>
  cases i with
  | zero => exact classify5 j k l
  | succ i =>
  cases i with
  | zero => exact classify6 j k l
  | succ i =>
  cases i with
  | zero => exact classify7 j k l
  | succ i =>
  omega

end Otherness.Sharp
#print axioms Otherness.Sharp.classify
