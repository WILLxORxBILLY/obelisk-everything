import Charts

namespace Blueprint19
set_option autoImplicit false
set_option maxHeartbeats 5000000

/-- A binary carrier's bits must separate any family of distinguishable defect rows.
    No linearity assumption on the residual map is needed for this implication. -/
theorem defectBound {m k : Nat} {I : Type}
    (K : I → I → Bool) (P : Pairing k) (F : I → W k)
    (realizes : ∀ x y, K x y = P (F x) (F y))
    (w : W m → I) (different : ∀ i j, (∀ y, K (w i) y = K (w j) y) → i = j) :
    m ≤ k := by
  have inject : ∀ i j, (F (w i)).toNat = (F (w j)).toNat → i = j := by
    intro i j h
    apply different i j
    intro y
    rw [realizes,realizes,BitVec.eq_of_toNat_eq h]
  have bound := coverage (fun i => (F (w i)).toNat) inject (List.range (2^k))
    (fun i => List.mem_range.mpr (F (w i)).isLt)
  rw [List.length_range] at bound
  exact (Nat.pow_le_pow_iff_right (by decide : 1 < 2)).mp bound

def samples (i : W 4) : W 6 :=
  (if i.getLsbD 0 then 1 else 0) ^^^ (if i.getLsbD 1 then 4 else 0) ^^^
  (if i.getLsbD 2 then 8 else 0) ^^^ (if i.getLsbD 3 then 16 else 0)

def K (x y : W 6) := B6 x y ^^ B6 (D6 x) (D6 y)

theorem enough (i j : W 4) (h : ∀ y, K (samples i) y = K (samples j) y) : i = j := by
  have e : ∀ y, dot6 (Delta6 (samples i)) y = dot6 (Delta6 (samples j)) y := by
    intro y
    rw [← (defect _ _).1, ← (defect _ _).1]
    exact h _
  have a := e 1
  have b := e 4
  have c := e 8
  have d := e 16
  clear h e
  unfold dot6 Delta6 samples at *
  bv_decide

theorem needFour {k : Nat} (P : Pairing k) (F : W 6 → W k)
    (isometry : ∀ x y, B6 x y = (B6 (D6 x) (D6 y) ^^ P (F x) (F y))) : 4 ≤ k := by
  apply defectBound K P F _ samples enough
  intro x y
  unfold K
  rw [isometry x y]
  exact (by decide : ∀ a b : Bool, ((a ^^ b) ^^ a) = b) _ _

theorem cleanImpossible {k : Nat} (P : Pairing k) (F : W 6 → W k)
    (isometry : ∀ x y, B6 x y = (B6 (D6 x) (D6 y) ^^ P (F x) (F y)))
    (clean : ∀ x, F x = 0) : False := by
  have h := enough 0 1 (by
    intro y
    unfold K
    rw [isometry (samples 0) y,isometry (samples 1) y,clean (samples 0),clean (samples 1)]
    exact (by decide : ∀ a b d : Bool, ((a ^^ d) ^^ a) = ((b ^^ d) ^^ b)) _ _ _)
  revert h
  decide

theorem bareImpossible (word : List (W 6)) (h : ∀ x, run B6 word x = D6 x) : False := by
  have hx := form6.isometry word 1 4
  rw [h,h] at hx
  revert hx
  decide

/-- The observation can project away arbitrarily many auxiliary coordinates. -/
theorem priceSix {r} (B : Pairing r) (word : List (W r))
    (input : W 6 → W r) (π : W r → W 6)
    (linear : ∀ u v, π (u ^^^ v) = π u ^^^ π v)
    (entry : ∀ x, π (input x) = x)
    (exit : ∀ x, π (run B word (input x)) = D6 x) : 5 ≤ word.length := by
  apply lengthBound B word (fun i : W 5 => input (i.setWidth 6)) π
    (fun i => i.setWidth 6 ^^^ D6 (i.setWidth 6))
  · intro i
    rw [linear,entry,exit]
  · intro i j h
    unfold D6 at h
    bv_decide

theorem priceEight (word : List (W 8)) (h : ∀ x, run B8 word x = D8 x) :
    4 ≤ word.length := by
  apply lengthBound B8 word (fun i : W 4 => i.setWidth 8) id
    (fun i => i.setWidth 8 ^^^ D8 (i.setWidth 8))
  · intro i
    rw [h]
    rfl
  · intro i j e
    unfold D8 mul8 at e
    bv_decide

def movers (i : W 7) : W 10 :=
  (i.setWidth 10 &&& 31) ||| ((i.setWidth 10 &&& 96) <<< 1)

theorem priceFull (word : List (W 10)) (h : ∀ x, run B10 word x = full x) :
    7 ≤ word.length := by
  apply lengthBound B10 word movers id (fun i => movers i ^^^ full (movers i))
  · intro i
    rw [h]
    rfl
  · intro i j e
    unfold full movers at e
    bv_decide

#print axioms defectBound
#print axioms enough
#print axioms needFour
#print axioms cleanImpossible
#print axioms bareImpossible
#print axioms priceSix
#print axioms priceEight
#print axioms priceFull
end Blueprint19
