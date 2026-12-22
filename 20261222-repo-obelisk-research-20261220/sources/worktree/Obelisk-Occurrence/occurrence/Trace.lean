import Occurrence
set_option autoImplicit false
namespace Occurrence
open Recursive
variable {A : Type}

/-! A trace is an explicitly added coordinate. The answer coordinate remains the
same algebra as before. Nothing here identifies the trace with physical time. -/

def asked : Plan A → Bool
  | .out _ => false
  | .ask _ _ _ _ => true

def record (D : A → A → Bool) (p : Plan A) : Bool × Bool :=
  (run D p, asked p)

def answer (r : Bool × Bool) : Bool := r.1
def trace (r : Bool × Bool) : Bool := r.2

def productOtherness (x y : Bool × Bool) : Bool × Bool :=
  (xor x.1 y.1, xor x.2 y.2)

theorem same_answer_different_trace [DecidableEq A] (D : A → A → Bool)
    (a b : A) :
    record D (.out false) = (false, false) ∧
    record D (active a b (.out false)) = (false, true) := by
  simp [record, asked, active, run]

theorem answer_projection_erases_trace [DecidableEq A] (D : A → A → Bool)
    (a b : A) :
    answer (record D (.out false)) =
      answer (record D (active a b (.out false))) := by
  simp [answer, record, active, run]

theorem no_answer_decoder [DecidableEq A] (D : A → A → Bool) (a b : A) :
    ¬ ∃ decode : Bool → Bool,
      ∀ p : Plan A, decode (run D p) = asked p := by
  rintro ⟨decode, h⟩
  have h₀ := h (.out false)
  have h₁ := h (active a b (.out false))
  simp [active, run, asked] at h₀ h₁
  exact Bool.noConfusion (h₀.symm.trans h₁)

theorem one_trace_bit_suffices [DecidableEq A] (D : A → A → Bool) :
    ∃ decode : (Bool × Bool) → Bool,
      ∀ p : Plan A, decode (record D p) = asked p := by
  refine ⟨trace, ?_⟩
  intro p
  rfl

theorem trace_is_otherness [DecidableEq A] (D : A → A → Bool) (a b : A) :
    productOtherness (record D (.out false))
      (record D (active a b (.out false))) = (false, true) := by
  simp [productOtherness, record, active, run, asked]

/- The second coordinate is the smallest possible extension in the binary case.
   A one-valued trace cannot separate the two plans, while one Boolean bit does. -/
theorem one_state_trace_impossible [DecidableEq A] (_D : A → A → Bool) (a b : A)
    (u : Unit → Bool) :
    ¬ (u () = asked (Plan.out (A := A) false) ∧
       u () = asked (active a b (Plan.out (A := A) false))) := by
  simp [asked, active]

#print axioms same_answer_different_trace
#print axioms no_answer_decoder
#print axioms one_trace_bit_suffices
#print axioms trace_is_otherness
end Occurrence
