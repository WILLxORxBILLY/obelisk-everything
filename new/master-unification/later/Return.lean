import Std
namespace Later
def danger (x y : Bool) : Bool := (x != y) != (x && y)
theorem period (a b : Bool) :
    (∀ x y : Bool, ((x != a) && (y != b)) = (x && y)) ↔ danger a b = false := by
  cases a <;> cases b <;> decide
theorem split (x y : Bool) : danger x y = (x || y) := by
  cases x <;> cases y <;> decide
def fold (l : List Bool) := l.foldr (fun x y => x != y) false
theorem lost (l r : List Bool) (x : Bool) :
    fold (l ++ (!x) :: r) = !(fold (l ++ x :: r)) := by
  induction l with
  | nil => cases x <;> simp [fold]
  | cons a l ih =>
    change (a != fold (l ++ (!x) :: r)) = !(a != fold (l ++ x :: r))
    rw [ih]
    cases a <;> simp
theorem minority (n : Nat) (hn : n ≥ 7) : ¬ (2^n ∣ 64) := by
  have hh : (128:Nat) ∣ 2^n := by
    obtain ⟨j,h⟩ := Nat.exists_eq_add_of_le hn
    rw [h,Nat.pow_add]
    exact ⟨2^j, rfl⟩
  exact fun h => (by decide : ¬ (128:Nat) ∣ 64) (Nat.dvd_trans hh h)
theorem horizon (d : Nat) (v : Nat → Nat) (a : v 0 ≥ 1)
    (b : ∀ i, v i ≤ d) :
    ∃ i < d, v (i+1) ≤ v i := by
  apply Classical.byContradiction
  intro h
  have grow : ∀ i ≤ d, i+1 ≤ v i := by
    intro i
    induction i with
    | zero => omega
    | succ i ih =>
      intro z
      have f : ¬ v (i+1) ≤ v i := fun u => h ⟨i,by omega,u⟩
      omega
  have := grow d (by omega)
  have := b d
  omega
theorem errorCircle (e c s : Rat) (h : c*c + s*s = 1) :
    (e*s)^2 = e*(1-c)*(2*e-e*(1-c)) := by
  have k := congrArg (fun x : Rat => (e*e)*x) h
  grind
theorem variance (e u v : Rat) :
    e - (u*u*e+(1-u)*(1-u)*e+2*u*(1-u)*v) = u*(1-u)*(2*e-2*v) := by grind
theorem matrixUnit (r x : Rat) (h : (r*(r-1)+1)*x - r*r*x = 0) : x=r*x := by grind
theorem common (r : Nat) (h : r ≥ 3) : r*(r-1)+1 < r*r := by
  have : r = r-1+1 := by omega
  have z : r*r = r*(r-1)+r := by
    calc
      _ = r*(r-1+1) := by exact congrArg (fun n => r*n) this
      _ = _ := by rw [Nat.mul_add,Nat.mul_one]
  omega
#print axioms period
#print axioms split
#print axioms lost
#print axioms minority
#print axioms horizon
#print axioms errorCircle
#print axioms variance
#print axioms matrixUnit
#print axioms common
end Later
