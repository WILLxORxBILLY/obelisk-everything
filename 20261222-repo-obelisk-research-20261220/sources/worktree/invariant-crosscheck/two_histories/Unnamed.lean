import Service
import Mathlib.Data.Set.Finite.Basic
namespace Join
open Obelisk.One LastDifference
noncomputable section
variable {P : Type} {H : Op P} {p a c u v : P} {n e : ℕ}

-- Even forward containment already fails for a finite collection.
theorem orbit (h : Axiom H) (pa : p ≠ a) (pc : p ≠ c) (ac : a ≠ c)
    (uv : u ≠ v) (A : Set (P → P)) (start : s H u v ∈ A)
    (closed : ∀ C ∈ A, LoopStudy.Ad (turn h p a c) C ∈ A) :
    A.Infinite := by
  let F := turn h p a c
  let tag := fun n => LoopStudy.Ad (LoopStudy.tour F n) (s H u v)
  have inj : Function.Injective tag := by
    apply (winding h pa pc ac uv tag).mp
    rw [LoopStudy.Rec,Obelisk.recovery_iff_constant_on_fibres]
    exact fun _ _ eq => eq
  have contain : Set.range tag ⊆ A := by
    rintro _ ⟨i,rfl⟩
    induction i with
    | zero => exact start
    | succ i ih =>
      have eq : tag (i+1) = LoopStudy.Ad F (tag i) := by
        funext z
        change (⇑F)^[i+1] (s H u v ((⇑F.symm)^[i+1] z)) =
          F ((⇑F)^[i] (s H u v ((⇑F.symm)^[i] (F.symm z))))
        rw [Function.iterate_succ_apply',Function.iterate_succ_apply]
      rw [eq]
      exact closed _ ih
  exact (Set.infinite_range_of_injective inj).mono contain

theorem unnamed (h : Axiom H) (m : Room P) {pos : Fin n → ℤ} (inj : Function.Injective pos)
    (positive : 0 < e) (A : World H p → Set (P → P))
    (w : World H p) (nz : ∀ i, p ≠ w.val i)
    (uv : u ≠ v) (member : s H u v ∈ A w) (fin : (A w).Finite)
    (carried : ∀ C ∈ A w,
      LoopStudy.Ad (turn h p (w.val 0) (s H (w.val 0) (w.val 1) p)) C ∈ A (offset w)) :
    Safe pos e A ↔ 2*e+2 ≤ n := by
  have ne : w.val 0 ≠ w.val 1 := (distinct h m w.property nz).ne (by decide)
  refine ⟨?_,fun size => enoughAll h m inj size A⟩
  intro ok
  by_contra small
  have eq : A w = A (offset w) := by
    by_cases low : n ≤ 2*e
    · exact (nothing pos low A).mp ok _ _
    have r := (residue h (nz 0) (nz 1) ne inj positive (by omega) A).mp ok
    rw [Encounter.Rec,Obelisk.recovery_iff_constant_on_fibres] at r
    exact r _ _ (propext ⟨fun _ => ⟨0,nz (0+1)⟩,fun _ => ⟨0,nz 0⟩⟩)
  rw [← eq] at carried
  obtain ⟨ma,_,mp,_⟩ := h.fourth (w.val 0) (w.val 1) p ne (nz 0).symm (nz 1).symm
  exact orbit h (nz 0) mp.symm ma.symm uv _ member carried fin

#print axioms orbit
#print axioms unnamed
end
end Join
