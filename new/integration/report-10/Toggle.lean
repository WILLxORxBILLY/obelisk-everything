import Std
namespace Toggle

-- A call changes a sign between endpoints, even if other calls share a vertex.
def acc (x : Bool) (a : List Bool) := a.foldl (fun u v => u != v) x

theorem accSign (a : List Bool) (x y : Bool) :
    (acc x a != acc y a) = (x != y) := by
  induction a generalizing x y with
  | nil => rfl
  | cons b a ih =>
    change (acc (x != b) a != acc (y != b) a) = _
    rw [ih]
    cases x <;> cases y <;> cases b <;> rfl

def run (step : α → Bool) (x : Bool) (w : List α) := acc x (w.map step)

theorem edgeWord (left right exact : α → Bool)
    (h : ∀ a, (left a != right a) = exact a)
    (x y : Bool) (w : List α) :
    (run left x w != run right y w) = run exact (x != y) w := by
  induction w generalizing x y with
  | nil => rfl
  | cons a w ih =>
    change (run left (x != left a) w != run right (y != right a) w) =
      run exact ((x != y) != exact a) w
    rw [ih, ← h]
    congr 1
    cases x <;> cases y <;> cases left a <;> cases right a <;> decide

theorem reverseFlag : ∀ x a : Bool, ((x != a) != a) = x := by decide

-- Strict half threshold and at most two independent loop characters.
theorem qubitOrbit (h m b : Nat) (small : b ≤ 2) (energy : 2*m+b < 2*h) :
    2*(m+b) ≤ 2*h := by omega
theorem largeOrbit (h m b : Nat) (energy : 2*m+b < 2*h) :
    2*(m+b) ≤ 4*h := by omega
theorem oddOrbit (h m : Nat) (energy : 2*m < 2*h) :
    2*m ≤ 3*h := by omega

-- Exact arithmetic of the signal induction, given the projection inequalities.
def wt (s a c f extra : Int) := s+2*a-2-c-2*f+extra

theorem carryBound (s a c f extra : Int) (u : 0 ≤ a-f) (v : 0 ≤ extra)
    (cap : c ≤ s+(a-f)) : -2 ≤ wt s a c f extra := by
  unfold wt
  omega
theorem atTwo (s a c f extra : Int) (u : 0 ≤ a-f) (v : 0 ≤ extra)
    (cap : c ≤ s+(a-f)) (h : wt s a c f extra = -2) :
    a=f ∧ c=s ∧ extra=0 := by
  unfold wt at h
  omega
theorem atOne (s a c f extra : Int) (u : 0 ≤ a-f) (v : 0 ≤ extra)
    (cap : c ≤ s+(a-f)) (h : wt s a c f extra = -1) :
    a=f ∨ (a=f+1 ∧ c=s+1) := by
  unfold wt at h
  omega

theorem reciprocalCount (n r k : Nat) (bound : (2*r-1)*k ≤ 2*n) (hr : 3 ≤ r) :
    k ≤ 2*n/(2*r-1) := by
  rw [Nat.le_div_iff_mul_le (by omega)]
  rw [Nat.mul_comm]
  exact bound

theorem compressed (hubs s dims banks : Nat) (pos : 0 < hubs)
    (one : hubs ≤ s) (core : dims ≤ 2*(hubs-1)) (leaf : banks ≤ s) :
    dims+banks ≤ 3*s-2 := by omega

theorem twoSquared (x y : Int) :
    (2*x-y)^2-(y^2-x^2) = x*(5*x-4*y) := by
  simp only [Int.pow_succ, Int.pow_zero, Int.one_mul,
    Int.mul_sub, Int.sub_mul, Int.mul_assoc, Int.mul_left_comm x 5,
    Int.mul_left_comm x 4, Int.mul_comm y x, Int.mul_left_comm x 2,
    Int.mul_left_comm y 2]
  omega
theorem threshold (t q : Nat) (h : t+2*q=14) :
    (5*t ≤ 4*q ↔ 5 ≤ q) := by omega
theorem seven (n : Nat) (h : n=7) :
    2*n-(n-1)/2=11 ∧ 2*n-2*n/5=12 := by omega

theorem residualBlock :
    2*2+1*1=5 ∧ 2*1+1*2=4 ∧ 2*2=4 ∧ 5*4=4*5 := by decide

def labels : List Nat := [0,0,9,17,34,66,1,1,2,2,4]
def pairs : List (Nat × Nat) :=
  [(0,6),(1,6),(0,8),(1,8),(1,10),(2,6),(2,7),(3,6),(3,7),(4,8),(4,9),(5,8),(5,9)]
theorem edgeMasks :
    pairs.map (fun ij => labels[ij.1]! ^^^ labels[ij.2]!) =
      [1,1,2,2,4,8,8,16,16,32,32,64,64] := by decide
end Toggle
#print axioms Toggle.accSign
#print axioms Toggle.edgeWord
#print axioms Toggle.reverseFlag
#print axioms Toggle.qubitOrbit
#print axioms Toggle.largeOrbit
#print axioms Toggle.oddOrbit
#print axioms Toggle.carryBound
#print axioms Toggle.atTwo
#print axioms Toggle.atOne
#print axioms Toggle.reciprocalCount
#print axioms Toggle.compressed
#print axioms Toggle.twoSquared
#print axioms Toggle.threshold
#print axioms Toggle.seven
#print axioms Toggle.residualBlock
#print axioms Toggle.edgeMasks
