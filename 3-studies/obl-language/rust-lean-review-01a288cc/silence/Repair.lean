import Dihedral
open Obelisk.Transfer.Anchors Obelisk.Transfer.Dihedral Obelisk.One
namespace ReplyRepair
noncomputable section
open Classical
variable {P : Type} {H : Op P} (h : Axiom H) {i o e : P}
local notation "F" => (act h i o)
local notation "G" => (act h i e)
local notation "T" => (G * F)

def branch (x f g : Equiv.Perm P) : Bool := decide (K x f ≠ K x g)

variable (io : i ≠ o) (ie : i ≠ e) (oe : o ≠ e)
include io ie oe

theorem readings (n : ℤ) :
    K (T^n) F = T^(2*n) ∧ K (T^n*F) F = T^(2*n) ∧
    branch (T^n) F G = false ∧ branch (T^n*F) F G = true := by
  have ff := square h i o
  have gg := square h i e
  have a := at_F ff gg n
  have b : K (T^n*F) F = T^(2*n) := by
    simpa using response_ff ff gg n 0
  have c : K (T^n) G = T^(2*n) := by
    simpa only [zpow_one,mul_assoc G F F,ff,mul_one] using response_sf ff gg n 1
  have d : K (T^n*F) G = T^(2*(n-1)) := by
    simpa only [zpow_one,mul_assoc G F F,ff,mul_one] using response_ff ff gg n 1
  have ne : T^(2*n) ≠ T^(2*(n-1)) := by
    intro eq
    have bad := free_shift h io ie oe eq
    omega
  exact ⟨a,b,by simp [branch,a,c],by simp [branch,b,d,ne]⟩

theorem exact_record {x y : Equiv.Perm P} (hx : x ∈ words F G) (hy : y ∈ words F G)
    (eq : K x F = K y F) (bit : branch x F G = branch y F G) : x = y := by
  have nf := normal (square h i o) (square h i e)
  obtain ⟨n,hn⟩ := (nf x).mp hx
  obtain ⟨m,hm⟩ := (nf y).mp hy
  obtain ⟨a,b,c,d⟩ := readings h io ie oe n
  obtain ⟨p,q,r,s'⟩ := readings h io ie oe m
  rcases hn with rfl|rfl <;> rcases hm with rfl|rfl <;>
    simp only [a,b,c,d,p,q,r,s'] at eq bit
  all_goals try contradiction
  all_goals
    have en := free_shift h io ie oe eq
    have nm : n = m := by omega
    rw [nm]

/-- Every reply has two possible realizations. A surrounding program
    distinguishes them even if only final silence is observable. -/
theorem necessary (n : ℤ) :
    K (T^n) F = K (T^n * F) F ∧
    ∃ l r : Equiv.Perm P, l ∈ words F G ∧ r ∈ words F G ∧
      K (l * (T^n) * r) F = 1 ∧ K (l * (T^n * F) * r) F ≠ 1 := by
  obtain ⟨a,b,_,_⟩ := readings h io ie oe n
  have g := second_mem F G
  have mem := (words F G).inv_mem (power_mem F G n)
  refine ⟨a.trans b.symm,G * (T^n)⁻¹,G,(words F G).mul_mem g mem,g,?_,?_⟩
  · rw [mul_assoc G _ (T^n),inv_mul_cancel,mul_one,square]
    exact (quiet ..).mpr (Commute.one_left _)
  · rw [mul_assoc G _ (T^n * F),inv_mul_cancel_left]
    exact (quiet ..).not.mpr (noncommute h io ie oe)

#print axioms readings
#print axioms exact_record
#print axioms necessary
end
end ReplyRepair
