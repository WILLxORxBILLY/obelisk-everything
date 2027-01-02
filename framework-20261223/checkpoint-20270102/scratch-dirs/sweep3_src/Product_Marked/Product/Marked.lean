import Product.Quotient

/-! Vanishing of the marked syndrome is equivalent to vanishing of the full
    syndrome, so the two displayed lists also have equal row spaces. -/
namespace Phantom.Product
open Matrix Finset Classical
noncomputable section
variable {Q M S R T : Type} [Fintype Q] [Fintype S] [Fintype R]
variable (C : Base S R T) (B : Matrix M Q F) (P : Set Q)

def masked (p : Word Q M T S) : Word Q M T S :=
  (fun q => if q ∈ P then p.1 q else 0, p.2)

def maskedLin : Word Q M T S →ₗ[F] Word Q M T S where
  toFun := masked P
  map_add' p p' := by
    refine Prod.ext ?_ rfl
    funext q
    by_cases h : q ∈ P <;> simp [masked, h]
  map_smul' a p := by
    refine Prod.ext ?_ rfl
    funext q
    by_cases h : q ∈ P <;> simp [masked, h]

def markedLin := (maskedLin P).comp (d₂Lin C B)

theorem masked_zero_iff (hd : ∀ c, B *ᵥ c = 0 → (∀ q ∈ P, c q = 0) → c = 0)
    (p : Word Q M S R) : masked P (d₂ C B p) = 0 ↔ d₂ C B p = 0 := by
  constructor
  · intro h
    refine detect_cycle C B P hd p ?_ (congrArg Prod.snd h)
    intro q hq
    have hh := congrFun (congrArg Prod.fst h) q
    simpa [masked, hq, d₂] using hh
  · intro h
    rw [h]
    exact (maskedLin P).map_zero

theorem marked_rows (hd : ∀ c, B *ᵥ c = 0 → (∀ q ∈ P, c q = 0) → c = 0) :
    LinearMap.range (markedLin C B P).dualMap = LinearMap.range (d₂Lin C B).dualMap := by
  have hk : LinearMap.ker (markedLin C B P) = LinearMap.ker (d₂Lin C B) := by
    ext p
    exact masked_zero_iff C B P hd p
  rw [LinearMap.range_dualMap_eq_dualAnnihilator_ker (K := F) (markedLin C B P),
    LinearMap.range_dualMap_eq_dualAnnihilator_ker (K := F) (d₂Lin C B), hk]

variable [Fintype M] [Fintype T]

theorem zlogical_iff_marked (hd : ∀ c, B *ᵥ c = 0 → (∀ q ∈ P, c q = 0) → c = 0)
    (z : Word Q M S R) :
    ZLogical C B z ↔ (∀ t, pair z (d₃ C B t) = 0) ∧
      ¬ ∃ w : Word Q M T S, ∀ p, pair z p = pair w (masked P (d₂ C B p)) := by
  have he : (∃ w : Word Q M T S, ∀ p, pair z p = pair w (masked P (d₂ C B p))) ↔
      ∀ p, d₂ C B p = 0 → pair z p = 0 := by
    constructor
    · rintro ⟨w, hw⟩ p hp
      rw [hw, (masked_zero_iff C B P hd p).mpr hp]
      exact (pairLin w).map_zero
    · intro hz
      have ha : pairLin z ∈ LinearMap.range (markedLin C B P).dualMap := by
        rw [marked_rows C B P hd,
          LinearMap.range_dualMap_eq_dualAnnihilator_ker (K := F) (d₂Lin C B),
          Submodule.mem_dualAnnihilator]
        exact hz
      obtain ⟨g, hg⟩ := ha
      obtain ⟨w, hw⟩ := dual_word g
      refine ⟨w, ?_⟩
      intro p
      change pairLin z p = _
      rw [← hg, LinearMap.dualMap_apply, hw]
      rfl
  rw [zlogical_iff_rows, rows_iff, he]

end
end Phantom.Product
