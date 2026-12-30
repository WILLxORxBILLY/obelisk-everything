import Regroup
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Fintype.Sigma

/-! Equality of the literal counts for two different agreement preparations,
including the case of counting unpadded raw completions. -/
set_option autoImplicit false
noncomputable section
namespace Regroup
open Finset

variable {ι : Type*} [Fintype ι]
def total (m : ι → ℕ) (n : ℕ) := ∑ i, m i ^ n

theorem total_cast (m : ι → ℕ) (n : ℕ) :
    ↑(total m n) = mass (fun i => (m i : ℝ)) n := by
  unfold total mass
  push_cast
  rfl

theorem capacity {m : ι → ℕ} (hp : ∀ i, 0 < m i) (n : ℕ) :
    total m (n+1)^2 ≤ total m n * total m (n+2) ∧
    (total m (n+1)^2 = total m n * total m (n+2) ↔ ∀ i j, m i = m j) := by
  have h := slack (p:=fun i => (m i:ℝ)) (fun i => by exact_mod_cast hp i) n
  simp only [← total_cast] at h
  exact_mod_cast h

theorem literal_count :
    (286+8*(512:ℕ)^2)*(286+8*512^4) =
      (286+8*512^3)^2+286*8*512^2*511^2 := by decide +kernel

/-- A complete block is specified by the common retained record and
an ordered tuple of its raw completions, repetitions permitted. -/
abbrev Block (m : ι → ℕ) (n : ℕ) := Σ i, (Fin n → Fin (m i))

theorem block_size (m : ι → ℕ) (n : ℕ) : Fintype.card (Block m n) = total m n := by
  simp only [Block,total,Fintype.card_sigma,Fintype.card_fun,Fintype.card_fin]

/-- Even unrestricted reversible repacking, with a common finite auxiliary,
requires uniform completion sizes. The existence direction addresses
cardinality alone. -/
theorem repack {m : ι → ℕ} (hp : ∀ i, 0 < m i) (n : ℕ)
    (Aux : Type*) [Fintype Aux] [Nonempty Aux] :
    Nonempty ((Aux × Block m (n+1) × Block m (n+1)) ≃
              (Aux × Block m n × Block m (n+2))) ↔ ∀ i j, m i = m j := by
  rw [← Fintype.card_eq]
  simp only [Fintype.card_prod,block_size]
  rw [mul_right_inj' Fintype.card_pos.ne', ← sq]
  exact (capacity hp n).2

#print axioms total_cast
#print axioms capacity
#print axioms literal_count
#print axioms block_size
#print axioms repack
end Regroup
