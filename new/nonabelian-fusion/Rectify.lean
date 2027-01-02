import Primary
/- Transfer of grades along a stratum from a trivalent refinement.
Use a common flat frame for the two systems, and align grade indices
by subtracting the minimal sector grade. -/
noncomputable section
set_option autoImplicit false
open Hodge Module
namespace Rectify
variable {E I J Y : Type} [AddCommGroup E] [Module ℂ E] [Fintype I] [Fintype J]

def diagonal (A B : Splitting I E) (x : E) : E := ∑ i, A.proj i (B.proj i x)

theorem align (A B : Y → Splitting I E) (o : Y)
    (agree : ∀ i, (A o).proj i = (B o).proj i)
    (parallel : ∀ t x, diagonal (A t) (B t) x = diagonal (A o) (B o) x)
    (t : Y) (j : I) : (A t).proj j = (B t).proj j := by
  have idn (x : E) : diagonal (A t) (B t) x = x := by
    rw [parallel]
    unfold diagonal
    simp only [agree, Splitting.idem, Splitting.total]
  have eq (x : E) : (A t).proj j ((B t).proj j x) = (B t).proj j x := by
    have h := idn ((B t).proj j x)
    unfold diagonal at h
    rw [Finset.sum_eq_single j, Splitting.idem] at h
    · exact h
    · intros i _ ne
      rw [(B t).disjoint i j ne,map_zero]
    · simp
  ext x
  have h := congrArg ((A t).proj j) (idn x)
  unfold diagonal at h
  rw [map_sum, Finset.sum_eq_single j,Splitting.idem,eq] at h
  · exact h.symm
  · exact fun i _ ne => (A t).disjoint j i ne.symm _
  · simp

/-- Sector criterion for the full corrected subspace. H is the ambient
increasing filtration. localGrade is the active tensor filtration. -/
theorem reconstruct (P : Splitting J E) (H W : ℕ → Submodule ℂ E)
    (L : J → ℕ → Submodule ℂ E) (shift : J → ℕ)
    (stable : ∀ s j x, x ∈ H j → P.proj s x ∈ H j)
    (hod : ∀ s j, (H j).map (P.proj s) = L s (j + shift s))
    (raw : ∀ s j, (W j).map (P.proj s) = L s j) (j : ℕ) :
    H j = ⨆ s, (W (j + shift s)).map (P.proj s) := by
  have eq (s : J) : (W (j+shift s)).map (P.proj s) = (H j).map (P.proj s) := by
    rw [hod,raw]
  simp_rw [eq]
  apply le_antisymm
  · intro x hx
    rw [← P.total x]
    apply Submodule.sum_mem
    intro s _
    exact (le_iSup (fun t => (H j).map (P.proj t)) s :
      (H j).map (P.proj s) ≤ _) (Submodule.mem_map.mpr ⟨x,hx,rfl⟩)
  · apply iSup_le
    rintro s _ ⟨v,hv,rfl⟩
    exact stable s j v hv

/-- f counts incident vacuum flags. At an entirely vacuum component
the trivalent refinement has f-2 failures. -/
theorem losses {V : Type} [Fintype V] (f empty : V → ℕ) (vac : ℕ)
    (twice : ∑ v, f v = 2*vac) (stable : ∀ v, 3*empty v ≤ f v) :
    (∑ v, empty v) ≤ vac ∧
      ∑ v, (f v - 2*empty v) = 2*(vac - ∑ v, empty v) := by
  have a : 3 * ∑ v, empty v ≤ 2*vac := by
    rw [Finset.mul_sum,← twice]
    exact Finset.sum_le_sum fun v _ => stable v
  refine ⟨by omega,?_⟩
  have add : (∑ v, (f v - 2*empty v)) + 2 * (∑ v, empty v) = 2*vac := by
    rw [Finset.mul_sum,← Finset.sum_add_distrib,← twice]
    apply Finset.sum_congr rfl
    intro v _
    have := stable v
    omega
  omega

/-- Parameterize the common sector generators by b. The degree at a
vertex contributes to the cost on both sides, with different normal costs. -/
def upto {B : Type} (v : B → E) (deg : B → ℕ) (n j : ℕ) :=
  Submodule.span ℂ {x | ∃ b, n + deg b ≤ j ∧ v b = x}

theorem restore {B : Type} (P : Splitting J E) (H W : ℕ → Submodule ℂ E)
    (v : J → B → E) (deg : J → B → ℕ) (cost shift : J → ℕ)
    (bound : ∀ s, shift s ≤ cost s)
    (stable : ∀ s j x, x ∈ H j → P.proj s x ∈ H j)
    (hod : ∀ s j, (H j).map (P.proj s) = upto (v s) (deg s) (cost s - shift s) j)
    (raw : ∀ s j, (W j).map (P.proj s) = upto (v s) (deg s) (cost s) j) (j : ℕ) :
    H j = ⨆ s, (W (j + shift s)).map (P.proj s) := by
  refine reconstruct P H W (fun s => upto (v s) (deg s) (cost s)) shift stable ?_ raw j
  intro s k
  rw [hod]
  have h := bound s
  have eq (b : B) : (cost s - shift s + deg s b ≤ k) ↔
      cost s + deg s b ≤ k + shift s := by omega
  simp only [upto,eq]

#print axioms align
#print axioms reconstruct
#print axioms losses
#print axioms restore
end Rectify
