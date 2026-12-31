import Std
namespace Fidelity

-- The four extra rows are the parity masks 3, 29, 46, 54.
def enc (x : BitVec 6) : BitVec 10 :=
  let a := x.getLsbD 0
  let b := x.getLsbD 1
  let c := x.getLsbD 2
  let d := x.getLsbD 3
  let e := x.getLsbD 4
  let f := x.getLsbD 5
  BitVec.ofBool (b ^^ c ^^ e ^^ f) ++ BitVec.ofBool (b ^^ c ^^ d ^^ f) ++
    BitVec.ofBool (a ^^ c ^^ d ^^ e) ++ BitVec.ofBool (a ^^ b) ++ x

def single (x : BitVec 10) : Prop := x &&& (x - 1) = 0

theorem corrected (x y : BitVec 6) (i j : BitVec 10)
    (hi : single i) (hj : single j) (h : enc x ^^^ i = enc y ^^^ j) : x = y := by
  unfold single at *
  unfold enc at h
  bv_decide

-- Conditional transport, including changes of calibration and erasure mask.
theorem transports {X Y Z : Type} (put : X → Y) (read : Y → X)
    (next : X → X) (other : X → Z) (back : Z → X)
    (h : ∀ x, read (put x) = x) (k : ∀ x, back (other x) = x) (x : X) :
    back (other (next (read (put x)))) = next x := by rw [h,k]

theorem noPilotDecoder {X Y P : Type} (U V : X → Y) (a b : X)
    (pilots : P → X) (same : U ∘ pilots = V ∘ pilots)
    (collision : U a = V b) (distinct : a ≠ b) :
    ¬ ∃ d : (P → Y) → Y → X,
        d (U ∘ pilots) (U a) = a ∧ d (V ∘ pilots) (V b) = b := by
  rintro ⟨d,ha,hb⟩
  rw [same,collision,hb] at ha
  exact distinct ha.symm

-- Two slots with a total of at most one false reply.
theorem adaptiveStep (fresh spent truth reply : Bool) :
    ((spent && (truth == reply)) || (fresh && (truth != reply))) =
    (if truth = reply then spent else fresh) := by
  cases truth <;> cases reply <;> simp

-- Algebraic last step of the matched-reference bound. Each rejected
-- transcript cell lies in a row support of size at most ten.
def squares : List Nat → Nat
  | [] => 0
  | n :: ns => n*n + squares ns

theorem transcriptCap (ns : List Nat) (h : ∀ n ∈ ns, n ≤ 10) :
    squares ns ≤ 10 * ns.sum := by
  induction ns with
  | nil => simp [squares]
  | cons x xs ih =>
    have hx := Nat.mul_le_mul_right x (h x (by simp))
    have hh := ih (fun y hy => h y (by simp [hy]))
    simp only [squares,List.sum_cons,Nat.mul_add]
    exact Nat.add_le_add hx hh

theorem sharp (ns : List Nat) (h : ∀ n ∈ ns, n ≤ 10) (s : ns.sum = 20) :
    32 + squares ns ≤ 32 + squares [10,10] := by
  have e := transcriptCap ns h
  rw [s] at e
  exact Nat.add_le_add_left e 32

#print axioms transcriptCap
#print axioms sharp
#print axioms corrected
#print axioms transports
#print axioms noPilotDecoder
#print axioms adaptiveStep
end Fidelity
