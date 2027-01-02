import Std
namespace Interleave

def det (a b c d : Bool) : Bool := (a && d) ^^ (b && c)

-- The two by two test with the second direction carrying the selector.
theorem pairDet (x y s u v : Bool) :
    det (true ^^ (u && x) ^^ v) (u && y) s true =
      (true ^^ v ^^ (u && (x ^^ (s && y)))) := by
  cases x <;> cases y <;> cases s <;> cases u <;> cases v <;> decide

theorem inactive (x y s : Bool) :
    det (true ^^ (false && x) ^^ false) (false && y) s true = true := by
  cases x <;> cases y <;> cases s <;> decide

theorem active (x y r t s p : Bool) (hit : (r ^^ (s && t)) = true) :
    let a := (x ^^ (p && r)) ^^ p
    let c := y ^^ (p && t)
    det (true ^^ a ^^ (x ^^ (s && y))) c s true = true := by
  revert hit
  cases x <;> cases y <;> cases r <;> cases t <;> cases s <;> cases p <;> decide

theorem selector (r t : Bool) (h : r = true ∨ t = true) :
    ∃ s, (r ^^ (s && t)) = true := by
  cases r <;> cases t <;> simp_all

theorem bothPass (u v g : Bool)
    (p0 : det (true ^^ v) false g true = true)
    (p1 : det (true ^^ u ^^ v) false g true = true) : u = false ∧ v = false := by
  revert p0 p1
  cases u <;> cases v <;> cases g <;> decide

-- After the extra test kills aw, the d-list cannot all miss the effective w.
theorem impossible (aw bv : Bool) (ordinary : ((true ^^ bv) && aw) = true)
    (extra : (true ^^ aw) = true) : False := by
  revert ordinary extra
  cases aw <;> cases bv <;> decide

-- Every later edge annihilating a witness preserves its displacement.
theorem survives {V : Type} (add : V → V → V) (g : V → Bool)
    (F : V → V) (v x : V) (fixed : g x = false) :
    add (if g x then add (F x) v else F x) x = add (F x) x := by
  simp [fixed]

theorem slots (m i : Nat) (h : 13 ≤ m) (live : i < (m-9)/4) :
    m ≥ 2*i + m/2 + 7 := by omega

theorem batch (m : Nat) (h : 13 ≤ m) :
    let l := (m-9)/4
    1 ≤ l ∧ 12 ≤ m-l ∧ 4*(m-l-12) ≤ 3*(m-12) ∧
    60*l+46 ≤ 5*m+1+40*l ∧ 5*m+1+40*l ≤ 60*l+61 := by omega

theorem width (k i : Nat) (live : i < k) :
    (4*k+1) ≥ 2*(k+1+i)+1 ∧ (k+1+i) ≥ 2*i+(k-i)+1 := by omega

theorem equality (k m small large : Nat)
    (a : small = 2*(m+1)) (b : large ≥ 2*(m+1+k))
    (c : large ≤ small+2*((2*k+1)/2)) :
    large = 2*(m+1+k) ∧ large-small = (2*k+1)-1 := by omega

#print axioms pairDet
#print axioms inactive
#print axioms active
#print axioms selector
#print axioms bothPass
#print axioms impossible
#print axioms survives
#print axioms slots
#print axioms batch
#print axioms width
#print axioms equality
end Interleave
