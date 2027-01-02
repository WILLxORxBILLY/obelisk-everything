import Std
namespace PhysicalLoop
abbrev Grade := BitVec 8
def total : List Grade → Grade
  | [] => 0
  | x::xs => x ^^^ total xs

def diffs (start : Grade) : List Grade → List Grade
  | [] => []
  | v::vs => (start ^^^ v) :: diffs v vs

def finish (start : Grade) : List Grade → Grade
  | [] => start
  | v::vs => finish v vs

theorem telescope (vs : List Grade) (start : Grade) :
    total (diffs start vs) = start ^^^ finish start vs := by
  induction vs generalizing start with
  | nil => simp [diffs, total, finish]
  | cons v vs ih =>
    simp only [diffs,total,finish,ih]
    simp [BitVec.xor_assoc]
    rw [← BitVec.xor_assoc]
    simp

def parity : List Bool → Bool
  | [] => false
  | x::xs => x ^^ parity xs

theorem sign (edges : List Grade) (f : Grade → Bool)
    (lin : ∀ a b, f (a ^^^ b) = (f a ^^ f b)) :
    f (total edges) = parity (edges.map f) := by
  induction edges with
  | nil =>
    have h := lin 0 0
    simp only [total,List.map_nil,parity]
    simpa using h
  | cons x xs ih => simp only [total,List.map_cons,parity,lin,ih]

theorem closed (edges : List Grade) (panel : List (Grade → Bool))
    (sep : ∀ a, (∀ f ∈ panel, f a = false) → a = 0)
    (lin : ∀ f ∈ panel, ∀ a b, f (a ^^^ b) = (f a ^^ f b))
    (pass : ∀ f ∈ panel, parity (edges.map f) = false) :
    total edges = 0 := by
  apply sep
  intro f hf
  rw [sign edges f (lin f hf),pass f hf]

-- If edge collision exceeds 5/8, an atom of weight m ≥ n/2
-- with the remaining mass ≤ n-m has weight strictly above 3n/4.
theorem triangle (n m c : Nat) (major : n ≤ 2*m)
    (bound : c ≤ m*m+(n-m)*(n-m)) (hit : 5*(n*n) < 8*c)
    (cap : m ≤ n) : 3*n < 4*m := by
  apply Classical.byContradiction
  intro h
  have d : 2*m-n ≤ n-(2*m-n) := by omega
  have z := Nat.mul_le_mul d d
  have lab : n = (2*m-n) + 2*(n-m) := by omega
  have lab2 : m = (2*m-n) + (n-m) := by omega
  generalize 2*m-n = x at *
  generalize n-m = y at *
  rw [lab] at hit
  rw [lab2] at bound
  rw [lab] at z
  simp only [Nat.add_sub_cancel_left] at z
  simp only [Nat.add_mul,Nat.mul_add,Nat.mul_assoc,Nat.mul_left_comm x 2] at z hit bound
  have hxy := Nat.mul_le_mul_left x (show x ≤ 2*y by omega)
  rw [Nat.mul_left_comm x 2 y] at hxy
  rw [Nat.mul_left_comm y 2 y] at z hit
  rw [Nat.mul_comm y x] at hit bound
  omega

#print axioms telescope
#print axioms closed
#print axioms triangle
end PhysicalLoop
