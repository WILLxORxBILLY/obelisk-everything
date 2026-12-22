import Realization

set_option autoImplicit false
set_option maxRecDepth 4096
namespace CommonProbe.Preparation
open CommonProbe
open scoped BigOperators

section Marginals
variable {A E : Type} [DecidableEq A] [DecidableEq E]

/-- The common normalization is omitted. The traced coordinate identifies
    the two branches whenever its two basis labels differ. -/
def amp (a₀ a₁ : A) (e₀ e₁ : E) (phase : ℂ) (a : A) (e : E) : ℂ :=
  if e = e₀ then (if a = a₀ then 1 else 0)
  else if e = e₁ then (if a = a₁ then phase else 0)
  else 0

theorem kernel_same (a₀ a₁ : A) (e₀ e₁ : E) (phase : ℂ)
    (unit : phase * star phase = 1) (a b : A) (e : E) :
    amp a₀ a₁ e₀ e₁ phase a e * star (amp a₀ a₁ e₀ e₁ phase b e) =
      amp a₀ a₁ e₀ e₁ 1 a e * star (amp a₀ a₁ e₀ e₁ 1 b e) := by
  by_cases zero : e = e₀
  · simp [amp,zero]
  by_cases one : e = e₁
  · simp only [amp, ite_eq_right zero, ite_eq_left one]
    by_cases left : a = a₁ <;> by_cases right : b = a₁ <;> simp_all
  · simp [amp,zero,one]

def reduced [Fintype E] (a₀ a₁ : A) (e₀ e₁ : E) (phase : ℂ) (a b : A) : ℂ :=
  ∑ e, amp a₀ a₁ e₀ e₁ phase a e * star (amp a₀ a₁ e₀ e₁ phase b e)

/-- For a proper qubit subset take e₀ and e₁ to be the all-zero and
    all-one strings on its nonempty complement. -/
theorem marginal_same [Fintype E] (a₀ a₁ : A) (e₀ e₁ : E) (phase : ℂ)
    (unit : phase * star phase = 1) :
    reduced a₀ a₁ e₀ e₁ phase = reduced a₀ a₁ e₀ e₁ 1 := by
  funext a b
  apply Finset.sum_congr rfl
  intro e _
  exact kernel_same a₀ a₁ e₀ e₁ phase unit a b e

theorem minus_marginal [Fintype E] (a₀ a₁ : A) (e₀ e₁ : E) :
    reduced a₀ a₁ e₀ e₁ (-1) = reduced a₀ a₁ e₀ e₁ 1 :=
  marginal_same a₀ a₁ e₀ e₁ (-1) (by simp)

theorem local_expectation [Fintype A] [Fintype E] (a₀ a₁ : A) (e₀ e₁ : E)
    (phase : ℂ) (unit : phase * star phase = 1) (M : A → A → ℂ) :
    (∑ a, ∑ b, M a b * reduced a₀ a₁ e₀ e₁ phase b a) =
      ∑ a, ∑ b, M a b * reduced a₀ a₁ e₀ e₁ 1 b a := by
  rw [marginal_same a₀ a₁ e₀ e₁ phase unit]

theorem diagonal_same (a₀ a₁ : A) (e₀ e₁ : E) (phase : ℂ)
    (unit : phase * star phase = 1) (a : A) (e : E) :
    amp a₀ a₁ e₀ e₁ phase a e * star (amp a₀ a₁ e₀ e₁ phase a e) =
      amp a₀ a₁ e₀ e₁ 1 a e * star (amp a₀ a₁ e₀ e₁ 1 a e) :=
  kernel_same a₀ a₁ e₀ e₁ phase unit a a e
end Marginals

/-- In the phase basis both ready states are fixed by the same gate. -/
theorem ready_fixed (mode : Bool) :
    controlledStep (mode,((0 : Profile),(0 : Profile))) = (mode,(0,0)) := by
  cases mode <;> decide +kernel

/-- These interventions act on the visible registers. Each gate use and
    each visible update leaves the phase sector fixed. -/
inductive Action where
  | applyGate
  | visible (update : Registers → Registers)

def act (a : Action) (p : Bool × Registers) : Bool × Registers :=
  match a with
  | .applyGate => controlledStep p
  | .visible f => (p.1, f p.2)

def history (actions : List Action) (p : Bool × Registers) : Bool × Registers :=
  actions.foldl (fun current a => act a current) p

theorem phase_conserved (actions : List Action) (p : Bool × Registers) :
    (history actions p).1 = p.1 := by
  induction actions generalizing p with
  | nil => rfl
  | cons a actions ih =>
    change (history actions (act a p)).1 = p.1
    rw [ih]
    cases a <;> rfl

/-- The inference about the ground space uses the variational definition
    of a minimum and does not depend on a particular Hamiltonian. -/
theorem same_energy_minimum {S R : Type} [LE R] (energy : S → R) {x y : S}
    (ground : ∀ s, energy x ≤ energy s) (same : energy x = energy y) :
    ∀ s, energy y ≤ energy s := by
  rw [← same]
  exact ground

#print axioms marginal_same
#print axioms local_expectation
#print axioms diagonal_same
#print axioms ready_fixed
#print axioms phase_conserved
#print axioms same_energy_minimum
end CommonProbe.Preparation
