import Std
namespace Dimension

-- A nonzero binary functional cannot have its 1-fibre contained in the
-- 1-fibre of a different binary linear functional.
theorem chooseDirection {V : Type} (add : V → V → V) (b d : V → Bool)
    (hb : ∀ x y, b (add x y) = (b x ^^ b y))
    (hd : ∀ x y, d (add x y) = (d x ^^ d y))
    (hits : ∃ v, b v = true) (diff : ∃ v, d v ≠ b v) :
    ∃ v, b v = true ∧ d v = false := by
  obtain ⟨x,hx⟩ := hits
  obtain ⟨y,hy⟩ := diff
  cases hx' : d x with
  | false => exact ⟨x,hx,hx'⟩
  | true =>
    cases hy' : b y with
    | false =>
      have h : d y = true := by cases e : d y <;> simp_all
      exact ⟨add x y, by simp [hb,hx,hy'], by simp [hd,hx',h]⟩
    | true =>
      exact ⟨y,hy',by cases e : d y <;> simp_all⟩

theorem carryCost (used paid debt next remaining newDebt : Nat)
    (h : used+debt ≤ paid) (step : remaining+1 = next)
    (triangle : newDebt ≤ remaining+debt) :
    used+1+newDebt ≤ paid+next := by omega

-- If the old functional and the sensor agree on an onto endpoint, they coincide.
theorem cutContradiction {V : Type} (F : V → V) (a b : V → Bool)
    (onto : ∀ y, ∃ x, F x = y) (diff : ∃ y, a y ≠ b y)
    (fixed : ∀ x, a (F x) = b (F x)) : False := by
  obtain ⟨y,hy⟩ := diff
  obtain ⟨x,rfl⟩ := onto y
  exact hy (fixed x)

theorem disclosureRoom (n k r l : Nat) (cap : 2*r ≤ n+1)
    (fresh : k < r) (columns : l ≤ k) : k+1+l ≤ n := by omega

-- Values of b,x,y on a column. The stored column hits just y.
def pairing (a v : Nat) : Bool :=
  (((a &&& v) &&& 1) != 0) ^^ (((a &&& v) &&& 2) != 0) ^^ (((a &&& v) &&& 4) != 0)

def applyStep (a v t : Nat) := if pairing a t then t ^^^ v else t

-- In canonical coordinates apply the explicit six successive additive
-- frame differences to an original input. Verify all five sensor values,
-- pointwise restoration and injectivity on the seven nonzero inputs
-- (linearity makes trivial kernel sufficient).
def narrow (s : Nat) : Bool :=
  let t := applyStep 3 3 s
  let u := if pairing 3 s then t ^^^ 7 else t
  let v := if pairing 5 s then u ^^^ 7 else u
  let w := if pairing 6 s then v ^^^ 7 else v
  let z := if pairing 7 s then w ^^^ 3 else w
  let ret := if pairing 4 s then z ^^^ 3 else z
  (s == 0 || (t != 0 && u != 0 && v != 0 && w != 0 && z != 0)) &&
    pairing 1 t == pairing 2 s && pairing 1 u == pairing 1 s &&
    pairing 1 v == pairing 4 s && pairing 1 w == pairing 2 s &&
    pairing 1 z == pairing 5 s && ret == s

theorem narrowWord : ∀ s : Fin 8, narrow s.val = true := by decide

-- The four closing edge rows 5,6,7,4 have only the constant relation.
theorem forcedRelation (i j k l : Bool) :
    ((if i then 5 else 0 : Nat) ^^^ (if j then 6 else 0) ^^^
      (if k then 7 else 0) ^^^ (if l then 4 else 0)) = 0 →
      i=j ∧ j=k ∧ k=l := by
  cases i <;> cases j <;> cases k <;> cases l <;> decide

#print axioms chooseDirection
#print axioms carryCost
#print axioms cutContradiction
#print axioms disclosureRoom
#print axioms narrowWord
#print axioms forcedRelation
end Dimension

namespace Dimension
-- Front and back constraints on the shared first and last direction.
theorem endpointConflict (yh bh : Bool) (sensor : bh = true)
    (first : yh = false) (last : (yh ^^ bh) = false) : False := by
  simp [sensor, first] at last

-- At an intermediate step the chosen index is either already visited,
-- or its single detection survives in the unvisited sum.
theorem partitionHit (visited : Bool) :
    ((true ^^ visited) ^^ (!visited)) = false := by
  cases visited <;> decide

theorem threshold (r k n : Nat) (size : r=k+1) (fits : r ≤ n) :
    (n-k ≤ k ↔ n < 2*r-1) ∧ (n-k > k ↔ n ≥ 2*r-1) := by omega

#print axioms endpointConflict
#print axioms partitionHit
#print axioms threshold
end Dimension
