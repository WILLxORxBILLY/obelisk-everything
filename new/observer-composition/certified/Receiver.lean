import Std
set_option autoImplicit false
namespace Lifted
-- Positive parity image after the two calibrations. Low bit is the first answer.
abbrev Q := BitVec 5
abbrev T := BitVec 10
def expand (u : Q) : T :=
  (if u[0] then 9 else 0) ^^^ (if u[1] then 66 else 0) ^^^
  (if u[2] then 460 else 0) ^^^ (if u[3] then 656 else 0) ^^^ (if u[4] then 800 else 0)
def extract (d : T) : Q := ((d &&& 7) ||| ((d >>> 1) &&& 24)).truncate 5
def openGate (u : Q) : Bool := (u[0]==u[1]) && !(u[2]||u[3]||u[4])
theorem inverse : ∀ u, extract (expand u) = u := by decide
theorem separates (x y : Q) (h : expand x = expand y) : x = y := by
  rw [← inverse x, h, inverse]
theorem gate : ∀ u, openGate u = true ↔ expand u = 0 ∨ expand u = 75 := by decide

-- Contact experiment. The two extra rows live on the lifted second-leg contacts.
abbrev L := BitVec 8
abbrev V := BitVec 6
def sum (u : L) : V :=
  (if u[0] then 1 else 0) ^^^ (if u[1] then 2 else 0) ^^^
  (if u[2] then 8 else 0) ^^^ (if u[3] then 11 else 0) ^^^
  (if u[4] then 31 else 0) ^^^ (if u[5] then 47 else 0) ^^^
  (if u[6] then 52 else 0) ^^^ (if u[7] then 59 else 0)
def pay (u : L) :=
  (u[0] ^^ u[1] ^^ u[2] ^^ u[3], u[0] ^^ u[1] ^^ u[2] ^^ u[4] ^^ u[5] ^^ u[7])
set_option maxRecDepth 16000
set_option maxHeartbeats 4000000
theorem hidden : ∀ u, sum u = 0 ↔ u = 0 ∨ u = 15 ∨ u = 183 ∨ u = 184 := by decide
theorem exactLift : ∀ u, (sum u = 0 ∧ pay u = (false,false)) ↔ u = 0 := by decide
theorem noOne (f : L → Bool) (h : ∀ a b, f (a ^^^ b) = (f a ^^ f b)) :
    ∃ d, sum d = 0 ∧ d ≠ 0 ∧ f d = false := by
  cases ha : f 15 with
  | false => exact ⟨15, by decide, by decide, ha⟩
  | true =>
    cases hb : f 183 with
    | false => exact ⟨183, by decide, by decide, hb⟩
    | true =>
      refine ⟨15 ^^^ 183, by decide, by decide, ?_⟩
      rw [h, ha, hb]; rfl
theorem changed : sum 15 = 0 ∧ sum (15 &&& 185) = 10 := by decide

-- Receipt sufficiency does not require a chosen representative.
theorem decoder {H A B : Type} [Nonempty B] (view : H → A) (want : H → B) :
    (∃ f : A → B, ∀ h, f (view h) = want h) ↔
    (∀ h k, view h = view k → want h = want k) := by
  classical
  constructor
  · rintro ⟨f,hf⟩ h k he
    rw [← hf h, ← hf k, he]
  · intro hc
    let f (a : A) := if h : ∃ k, view k = a then want h.choose else Classical.choice (inferInstance : Nonempty B)
    refine ⟨f, fun h => ?_⟩
    have hh : ∃ k, view k = view h := ⟨h,rfl⟩
    simp only [f, dite_eq_left hh]
    exact hc _ h hh.choose_spec
#print axioms inverse
#print axioms separates
#print axioms gate
#print axioms hidden
#print axioms exactLift
#print axioms noOne
#print axioms changed
#print axioms decoder
end Lifted
