import Four
import Obelisk.Recovery

namespace Encounter
open Device Four
set_option autoImplicit false
set_option maxRecDepth 16000
set_option maxHeartbeats 4000000
set_option synthInstance.maxSize 1000
set_option synthInstance.maxHeartbeats 2000000

def controls := [A,B,C,linked,e]
def offset (odd : Bool) (z : X) := plus z (if odd then plus d e else d)
def toggle (odd : Bool) (q : X) := odd ^^ decide (q=e)
def opens (odd : Bool) (q : X) := odd && decide (q=linked)
def avoids : Bool → List X → Prop
 | _, [] => True
 | b, q::w => opens b q = false ∧ avoids (toggle b q) w
def readings : X → List X → List Bool
 | z, [] => [outsideBit z]
 | z, q::w => outsideBit z :: readings (turn q z) w

theorem silent : ∀ (b : Bool) (x : X), outsideBit (offset b x) = outsideBit x := by
  decide +kernel
theorem before : ∀ q ∈ controls, ∀ b : Bool, ∀ x : X, opens b q = false →
    turn q (offset b x) = offset (toggle b q) (turn q x) := by decide +kernel
theorem first : ∀ q ∈ controls, ∀ b : Bool, ∀ x : X, opens b q = true →
    outsideBit (turn q (offset b x)) ≠ outsideBit (turn q x) := by decide +kernel

theorem head (x : X) (w : List X) :
    (readings x w).head? = some (outsideBit x) := by cases w <;> rfl

/-- Exact criterion on every finite prefix of any schedule. -/
theorem iff_avoids (w : List X) (valid : ∀ q ∈ w, q ∈ controls) (b : Bool) (x : X) :
    readings (offset b x) w = readings x w ↔ avoids b w := by
  induction w generalizing x b with
  | nil => simp [readings,silent,avoids]
  | cons q w ih =>
    have v := valid q (by simp)
    have rest : ∀ r ∈ w, r ∈ controls := fun r hr => valid r (List.mem_cons_of_mem q hr)
    simp only [readings,silent,List.cons.injEq,true_and,avoids]
    cases eq : opens b q with
    | false => rw [before q v b x eq,ih rest]; simp
    | true =>
      have ne := first q v b x eq
      constructor
      · intro h
        have hh := congrArg List.head? h
        rw [head,head] at hh
        exact (ne (Option.some.inj hh)).elim
      · simp

theorem retains : ∀ q ∈ controls, ∀ x : X, past (turn q x) = past x := by decide +kernel
theorem kept (w : List X) (valid : ∀ q ∈ w, q ∈ controls) (x : X) :
    past (run w x) = past x := by
  induction w generalizing x with
  | nil => rfl
  | cons q w ih =>
    exact (ih (fun r hr => valid r (List.mem_cons_of_mem q hr)) (turn q x)).trans
      (retains q (valid q (by simp)) x)

theorem commutes : ∀ q ∈ [A,B,C], ∀ x : X,
    turn e (turn q x) = turn q (turn e x) := by decide +kernel

theorem cancel (w : List X) (inert : ∀ q ∈ w, q ∈ [A,B,C]) (x : X) :
    turn e (run w (turn e x)) = run w x := by
  induction w generalizing x with
  | nil => exact (by decide +kernel : ∀ z : X, turn e (turn e z) = z) x
  | cons q w ih =>
    change turn e (run w (turn q (turn e x))) = run w (turn q x)
    rw [← commutes q (inert q (by simp))]
    exact ih (fun r hr => inert r (List.mem_cons_of_mem q hr)) _

/- An observation is the historical bit XOR two transported site marks.
The historical bit is the parity of all six mobile marks. -/
section
variable {P : Type}
def parity (v : P → Bool) (xs : List P) := (xs.map v).foldr xor false
def signature (slots : List P) (E : Set (P × P)) (v : P → Bool) : E → Bool :=
  fun t => parity v slots ^^ v t.val.1 ^^ v t.val.2

theorem linear (v w : P → Bool) (xs : List P) :
    parity (fun i => v i ^^ w i) xs = (parity v xs ^^ parity w xs) := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    change ((v a ^^ w a) ^^ parity (fun i => v i ^^ w i) xs) =
      ((v a ^^ parity v xs) ^^ (w a ^^ parity w xs))
    rw [ih]
    exact (by decide +kernel : ∀ a b c d : Bool,
      ((a ^^ b) ^^ (c ^^ d)) = ((a ^^ c) ^^ (b ^^ d))) _ _ _ _

theorem obstruction (slots : List P) (E : Set (P × P)) :
    (∃ v w : P → Bool, signature slots E v = signature slots E w ∧
      parity v slots ≠ parity w slots) ↔
    ∃ c : P → Bool, parity c slots = true ∧ ∀ t : E, c t.val.1 ≠ c t.val.2 := by
  have z : ∀ xs : List P, parity (fun _ => false) xs = false := by
    intro xs
    induction xs with
    | nil => rfl
    | cons a xs ih =>
      change (false ^^ parity (fun _ => false) xs) = false
      rw [ih]
      rfl
  constructor
  · rintro ⟨v,w,s,ne⟩
    refine ⟨fun i => v i ^^ w i,?_,?_⟩
    · rw [linear]
      exact (by decide +kernel : ∀ a b : Bool, a ≠ b → (a ^^ b) = true) _ _ ne
    · intro t
      exact (by decide +kernel : ∀ a b c d e f : Bool, a ≠ b →
        (a ^^ c ^^ d) = (b ^^ e ^^ f) → (c ^^ e) ≠ (d ^^ f)) _ _ _ _ _ _ ne (congrFun s t)
  · rintro ⟨c,pc,cut⟩
    refine ⟨c,fun _ => false,?_,by rw [pc,z]; decide⟩
    funext t
    simp only [signature,pc,z]
    exact (by decide +kernel : ∀ a b : Bool, a ≠ b →
      (true ^^ a ^^ b) = (false ^^ false ^^ false)) _ _ (cut t)
end
#print axioms iff_avoids
#print axioms kept
#print axioms cancel
#print axioms obstruction
end Encounter
