import Count
import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.LinearAlgebra.Finsupp.LSum

/-! The relation can be presented before choosing any detector. We work
modulo additive cancellation and cancellation of common repetitions. -/
namespace Forcing.Reconstruction.Copies
noncomputable section

abbrev Ledger := Bag →₀ ℚ

def token (x : Bag) : Ledger := Finsupp.single x 1
def move (z a b : Bag) : Ledger :=
  token (a+b) + token (a-b) - (token (z+H a) + token (z+H b))

def relations (z : Bag) : Submodule ℚ Ledger :=
  Submodule.span ℚ (Set.range fun p : Bag × Bag => move z p.1 p.2)

def size : Ledger →ₗ[ℚ] ℚ := Finsupp.linearCombination ℚ fun _ => (1:ℚ)
def value (z : Bag) : Ledger →ₗ[ℚ] ℚ :=
  Finsupp.linearCombination ℚ fun v => (count z v : ℚ)

theorem size_token (v : Bag) : size (token v) = 1 := by
  simp [token,size,Finsupp.linearCombination_single]

theorem value_token (z v : Bag) : value z (token v) = (count z v : ℚ) := by
  simp [token,value,Finsupp.linearCombination_single]

theorem move_mem (z a b : Bag) : move z a b ∈ relations z :=
  Submodule.subset_span ⟨(a,b),rfl⟩

theorem preserved (z : Bag) : relations z ≤ LinearMap.ker size ⊓ LinearMap.ker (value z) := by
  apply Submodule.span_le.mpr
  rintro _ ⟨⟨a,b⟩,rfl⟩
  constructor
  · change size (move z a b) = 0
    simp [move,size_token]
  · change value z (move z a b) = 0
    simp only [move,map_sub,map_add,value_token]
    apply sub_eq_zero.mpr
    exact_mod_cast count_law z a b

private theorem coefficient {z : Bag} (nz : z ≠ 0) (f : Ledger →ₗ[ℚ] ℚ)
    (vanish : ∀ t ∈ relations z, f t = 0) :
    ∃ c : ℝ, ∀ t : Ledger, (f t : ℝ) =
      (size t : ℝ) * (f (token 0) : ℝ) + (value z t : ℝ) * c := by
  have law : Law z (fun v => (f (token v) : ℝ)) := by
    intro a b
    have e := vanish _ (move_mem z a b)
    rw [move,map_sub,map_add,map_add,sub_eq_zero] at e
    simpa only [Rat.cast_add] using congrArg (fun q : ℚ => (q : ℝ)) e
  obtain ⟨c,e⟩ := gain nz law
  refine ⟨c/2,fun t => ?_⟩
  induction t using Finsupp.induction_linear with
  | zero => simp
  | add u v hu hv =>
    simp only [map_add,Rat.cast_add,hu,hv]
    ring
  | single v a =>
    have r : (f (token v) : ℝ) = (f (token 0) : ℝ) + (count z v : ℝ)*(c/2) := by
      rw [count_real]
      have g := e v
      unfold response at g
      linarith only [g]
    rw [show Finsupp.single v a = a • token v by simp [token]]
    simp only [map_smul,size_token,value_token,smul_eq_mul,Rat.cast_mul,Rat.cast_one,
      Rat.cast_intCast,r]
    ring

/-- Exact classification of all consequences in the rational span.
After subtracting the offset, only one independent class remains. -/
theorem complete {z : Bag} (nz : z ≠ 0) (t : Ledger) :
    t ∈ relations z ↔ size t = 0 ∧ value z t = 0 := by
  constructor
  · intro h
    exact (show _ ∧ _ from (preserved z h))
  · rintro ⟨a,b⟩
    apply (Submodule.Quotient.mk_eq_zero (relations z)).mp
    apply (Module.forall_dual_apply_eq_zero_iff ℚ _).mp
    intro f
    let g := f.comp (relations z).mkQ
    have kill : ∀ t ∈ relations z, g t = 0 := by
      intro r hr
      simp only [g,LinearMap.comp_apply,Submodule.mkQ_apply,
        (Submodule.Quotient.mk_eq_zero (relations z)).mpr hr,map_zero]
    obtain ⟨c,e⟩ := coefficient nz g kill
    have q := e t
    rw [a,b] at q
    change g t = 0
    exact_mod_cast (show (g t : ℝ) = 0 by simpa using q)

theorem distinguish {z : Bag} (nz : z ≠ 0) (a b : Bag) :
    token a - token b ∈ relations z ↔ count z a = count z b := by
  simp [complete nz,map_sub,size_token,value_token,sub_eq_zero]

theorem nontrivial {z : Bag} (nz : z ≠ 0) :
    token (flipPair z) - token 0 ∉ relations z := by
  rw [distinguish nz,count_zero]
  exact count_live nz

end
end Forcing.Reconstruction.Copies
#print axioms Forcing.Reconstruction.Copies.complete
#print axioms Forcing.Reconstruction.Copies.distinguish
#print axioms Forcing.Reconstruction.Copies.nontrivial
