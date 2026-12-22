import Residue
import Winding

namespace Join
open Obelisk.One LastDifference
noncomputable section
variable {P : Type} {H : Op P} {p a b : P} {n e : ℕ}

-- A reindexing of the old line. No assumption of a physical next step.
def offset (w : World H p) : World H p :=
  ⟨fun j => w.val (j+1),by
    intro i
    change s H (w.val (i-1+1)) (w.val (i+1+1)) (w.val (i+1)) = p
    rw [show i-1+1=i+1-1 by omega]
    exact w.property (i+1)⟩

-- Even just one active line carrying such an action obliges the decoder
-- to separate more than the two classes available at the boundary.
theorem service (h : Axiom H) (m : Room P) {pos : Fin n → ℤ} (inj : Function.Injective pos)
    (positive : 0 < e) (C : World H p → P → P)
    (w : World H p) (nz : ∀ i, p ≠ w.val i)
    {u v : P} (uv : u ≠ v) (primitive : C w = s H u v)
    (link : LoopStudy.link (turn h p (w.val 0) (s H (w.val 0) (w.val 1) p)) (C w) (C (offset w))) :
    Safe pos e C ↔ 2*e+2 ≤ n := by
  have ne : w.val 0 ≠ w.val 1 := (distinct h m w.property nz).ne (by decide)
  refine ⟨?_,fun size => enoughAll h m inj size C⟩
  intro ok
  by_contra small
  have eq : C w = C (offset w) := by
    by_cases low : n ≤ 2*e
    · exact (nothing pos low C).mp ok _ _
    have r := (residue h (nz 0) (nz 1) ne inj positive (by omega) C).mp ok
    rw [Encounter.Rec,Obelisk.recovery_iff_constant_on_fibres] at r
    exact r _ _ (propext ⟨fun _ => ⟨0,nz (0+1)⟩,fun _ => ⟨0,nz 0⟩⟩)
  rw [← eq,primitive] at link
  exact lostShift h (nz 0) (nz 1) ne uv 1 (by decide) link

-- The target is the very exchange that actually produced the common reply.
def producer (i : ℤ) (w : World H p) := s H (w.val (i-1)) (w.val (i+1))

theorem exactProducer (h : Axiom H) (pa : p ≠ a) (pb : p ≠ b) (ab : a ≠ b)
    {pos : Fin n → ℤ} (inj : Function.Injective pos) (positive : 0 < e) (i : ℤ) :
    Safe pos e (producer (H := H) (p := p) i) ↔ 2*e+2 ≤ n := by
  have m := of_triple pa pb ab
  obtain ⟨w,_,_,nz⟩ := seed h pa pb ab 0
  have diff : w.val (i-1) ≠ w.val (i+1) := (distinct h m w.property nz).ne (by omega)
  apply service h m inj positive _ w nz diff rfl
  intro z
  have step (j : ℤ) : shift H p (w.val 0) (w.val 1) (w.val j) = w.val (j+1) :=
    (translation h m w.property nz 0).1 j
  change shift H p (w.val 0) (w.val 1) (s H (w.val (i-1)) (w.val (i+1)) z) =
    s H (w.val (i-1+1)) (w.val (i+1+1)) (shift H p (w.val 0) (w.val 1) z)
  rw [LastDifference.commute h,step,step]

#print axioms offset
#print axioms service
#print axioms producer
#print axioms exactProducer
end
end Join
