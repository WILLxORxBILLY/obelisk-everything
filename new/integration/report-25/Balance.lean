import Std
namespace Obelisk25

-- Group widths in descending orientation order. Truncation at k private labels.
def need (k : Nat) (a : List (Nat × Nat)) : Nat :=
  (a.map fun z => z.1 + z.2 - k).sum
def stock (a : List (Nat × Nat)) : Nat :=
  (a.map fun z => z.1 + z.2).sum
def cap (k : Nat) (a : List (Nat × Nat)) :=
  ∀ z ∈ a, z.2 ≤ z.1 ∧ z.1 ≤ k

-- If any truncation is positive, its excess can use only the first b slots.
theorem excess (k : Nat) (a : List (Nat × Nat)) (ha : cap k a) :
    need k a ≤ k * (a.filter (fun z => k < z.1 + z.2)).length ∧
    need k a + k * (a.filter (fun z => k < z.1 + z.2)).length ≤ stock a := by
  induction a with
  | nil => simp [need,stock]
  | cons z l ih =>
    have g := ha z (by simp)
    have h := ih (fun y hy => ha y (by simp [hy]))
    by_cases c : k < z.1 + z.2
    · simp [need,stock,c,Nat.mul_succ] at h ⊢
      omega
    · simp [need,stock,c] at h ⊢
      omega

theorem enough (k b : Nat) (a : List (Nat × Nat)) (ha : cap k a)
    (h : stock a ≤ (2*b+1)*k) : need k a ≤ b*k := by
  have G := excess k a ha
  let n := (a.filter (fun z => k < z.1 + z.2)).length
  by_cases c : n ≤ b
  · rw [Nat.mul_comm b k]
    exact Nat.le_trans G.1 (Nat.mul_le_mul_left k c)
  · have u : k * (b+1) ≤ k * n := Nat.mul_le_mul_left k (by omega)
    change need k a ≤ k*n ∧ need k a + k*n ≤ stock a at G
    rw [Nat.add_mul, Nat.mul_assoc, Nat.one_mul] at h
    rw [Nat.mul_succ,Nat.mul_comm k b] at u
    omega

-- Saving one more test past the imbalance costs two singleton assignments.
theorem singles (H M T k : Nat) (mh : H ≤ 2*M)
    (a : M ≤ T+k) (b : H ≤ 2*T+k) :
    (M-T) + ((M-T) - (2*M-H)) ≤ k := by omega

theorem signSplit (x y : Nat) (h : y ≤ x) :
    2*x = (x+y) + (x-y) := by omega

-- Rectangular response law on general context and unsigned key types.
variable {X Y W : Type}
def answer [DecidableEq Y] (i : W → Y) (s : W → Bool)
    (port : X → Y) (change : X → Bool) (w : W) (q : X) : Option Bool :=
    if i w = port q then some (s w ^^ change q) else none

theorem one [DecidableEq Y] (i : W → Y) (s : W → Bool) (p : X → Y) (r : X → Bool)
    (w v : W) (q : X) (yes : i w = p q)
    (same : answer i s p r w q = answer i s p r v q) :
    answer i s p r w = answer i s p r v := by
  by_cases eq : i v = p q
  · have e : s w = s v := by simpa [answer,yes,eq] using same
    funext x
    simp [answer,yes,eq,e]
  · simp [answer,yes,eq] at same

def price (b : Nat) := max 28 (max ((584+b)/(b+1)) ((820+2*b)/(2*b+1)))
theorem start : price 0 = 820 := by decide
theorem middle : price 1 = 292 := by decide
theorem below : price 19 = 30 := by decide
theorem exactCap : price 20 = 28 := by decide
theorem blocked : 4*28*16*121 = 112*44*44 := by decide
theorem positive : 24+96+156+136+73 = 485 := by decide
#print axioms excess
#print axioms enough
#print axioms singles
#print axioms signSplit
#print axioms one
#print axioms start
#print axioms middle
#print axioms below
#print axioms exactCap
#print axioms blocked
#print axioms positive
end Obelisk25
