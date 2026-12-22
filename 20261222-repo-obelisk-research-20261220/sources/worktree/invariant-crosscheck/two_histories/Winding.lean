import LoopStudy
import Shared

namespace Join
open Obelisk.One LastDifference
noncomputable section
variable {P Y : Type} {H : Op P} {p a b c u v : P}

-- No chart. The loop that transports a correction in BACKREACTION
-- is exactly the edge shift of a line with a single common reply.
theorem identify (h : Axiom H) (pa : p ≠ a) (pc : p ≠ c) (ac : a ≠ c) :
    ∃ r : ℤ → P, Uniform H p r ∧ Function.Injective r ∧
      r 0 = a ∧ r 1 = s H p c a ∧
      (∀ i, edge H p r i = LoopStudy.loop H p a c) ∧
      ∀ i, LoopStudy.loop H p a c (r i) = r (i+1) := by
  obtain ⟨bp,_,ba,_,mc,_⟩ := h.fourth p c a pc pa ac.symm
  obtain ⟨r,U,z,o⟩ := through h pa bp.symm ba.symm
  have m := of_triple pa pc ac
  have nz := away h m U (z := 0) (by rwa [z])
  have at0 : edge H p r 0 = LoopStudy.loop H p a c := by
    change shift H p (r 0) (r 1) = _
    rw [z,o]
    unfold shift LoopStudy.loop
    rw [mc]
  refine ⟨r,U,distinct h m U nz,z,o,fun i => (agreement h m U nz i 0).trans at0,?_⟩
  rw [← at0]
  exact (translation h m U nz 0).1

theorem freeLoop (h : Axiom H) (pa : p ≠ a) (pc : p ≠ c) (ac : a ≠ c) :
    Function.Injective (fun i : ℕ => (LoopStudy.loop H p a c)^[i] a) := by
  obtain ⟨r,_,inj,start,_,_,step⟩ := identify h pa pc ac
  have atN (i : ℕ) : (LoopStudy.loop H p a c)^[i] a = r i := by
    induction i with
    | zero => exact start.symm
    | succ i ih => rw [Function.iterate_succ_apply',ih,step,Int.natCast_succ]
  intro i j eq
  exact Int.ofNat_inj.mp (inj ((atN i).symm.trans (eq.trans (atN j))))

theorem obstructs (h : Axiom H) (pa : p ≠ a) (pc : p ≠ c) (ac : a ≠ c)
    (uv : u ≠ v) (k : ℕ) (pos : k ≠ 0) :
    ¬ LoopStudy.Comm ((LoopStudy.loop H p a c)^[k]) (s H u v) :=
  LoopStudy.no_repeat h pa pc ac (freeLoop h pa pc ac) k pos uv

def turn (h : Axiom H) (p a c : P) : P ≃ P where
  toFun := LoopStudy.loop H p a c
  invFun := LoopStudy.loop H p c a
  left_inv := by intro x; simp only [LoopStudy.loop,((axiom_iff H).mp h).twice]
  right_inv := by intro x; simp only [LoopStudy.loop,((axiom_iff H).mp h).twice]

theorem winding (h : Axiom H) (pa : p ≠ a) (pc : p ≠ c) (ac : a ≠ c)
    (uv : u ≠ v) (record : ℕ → Y) :
    LoopStudy.Rec record (fun n => LoopStudy.Ad (LoopStudy.tour (turn h p a c) n) (s H u v)) ↔
      Function.Injective record := by
  have k := LoopStudy.exact_memory (turn h p a c) (s H u v) (obstructs h pa pc ac uv) record
  unfold LoopStudy.Rec at *
  rw [Obelisk.recovery_iff_constant_on_fibres] at k ⊢
  exact k

-- Applying this to the edge computed from an actual uniform line requires
-- only p, an oriented neighboring pair and the chosen exchange.
theorem lostShift (h : Axiom H) (pa : p ≠ a) (pb : p ≠ b) (ab : a ≠ b)
    (uv : u ≠ v) (k : ℕ) (pos : k ≠ 0) :
    ¬ LoopStudy.Comm ((shift H p a b)^[k]) (s H u v) := by
  obtain ⟨ma,_,mp,_⟩ := h.fourth a b p ab pa.symm pb.symm
  exact obstructs h pa mp.symm ma.symm uv k pos

#print axioms identify
#print axioms freeLoop
#print axioms obstructs
#print axioms turn
#print axioms winding
#print axioms lostShift
end
end Join
