import Std
namespace Integration26
-- If every query except the addressed one agrees with blank, a changed
-- predecessor must itself be paying that address.
theorem inverseLocal {X I A : Type} (tap : X → Option I) (blank : X → X)
    (step : I → A → X → X)
    (locality : ∀ i a x, tap x ≠ some i → step i a x = blank x)
    (bj : ∀ x y, blank x = blank y → x = y)
    (inj : ∀ i a x y, step i a x = step i a y → x = y)
    (i : I) (a : A) (x y : X) (e : step i a x = blank y) :
    x = y ∨ (tap x = some i ∧ tap y = some i) := by
  by_cases h : x = y
  · exact Or.inl h
  right
  constructor
  · by_cases t : tap x = some i
    · exact t
    · exact False.elim (h (bj _ _ ((locality i a x t).symm.trans e)))
  · by_cases t : tap y = some i
    · exact t
    · exact False.elim (h (inj i a _ _ (e.trans (locality i a y t).symm)))

-- Every row supplies a capacity. The minimum is the largest of three obstructions.
theorem threshold (p l d h k : Nat) (ld : l ≤ d) (hd : 2*d ≤ h)
    (choice : p = min d (max l ((h-k+1)/2))) :
    h-p-min k (h-2*p) = max (h-d-k) (max ((h-k+1)/2) l) := by
  omega

-- At a tight 21-cell label the first two tests in opposite directions
-- would both have to address the unique full-length support.
theorem firstPair (p q : Nat) (capP : p ≤ 20) (_capQ : q ≤ 20)
    (f : q = 21 ∨ (q = 19 ∧ p = 1))
    (r : p = 21 ∨ (p = 19 ∧ q = 1)) : False := by omega

-- Sum the two oriented triangular work profiles.
def tri (j : Nat) := j*(j+1)/2
def work (n k : Nat) := k * tri (n/k) + n%k * (n/k+1)
def hist : List Nat := [1,5,24,74,100,112,100,84,56,28]
def credit (j t : Nat) := (hist.zipIdx.map (fun z => z.1 * min j (t-4-2*z.2))).sum
theorem base : 2*work 584 28 - 56 = 12712 := by decide
theorem visits : work 236 28 + work 584 28 - 28 = 7472 := by decide
theorem short : credit 21 100 = 12264 := by decide
theorem middle : credit 23 38 = 12604 := by decide
theorem below : credit 24 37 = 12540 := by decide
theorem edge : credit 40 36 = 12442 := by decide
theorem interior (n : Nat) :
    12712 + (n-584)*42 > 12604 + (n-584)*40 := by omega
#print axioms inverseLocal
#print axioms threshold
#print axioms firstPair
end Integration26
