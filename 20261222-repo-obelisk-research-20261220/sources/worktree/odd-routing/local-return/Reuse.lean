import Memory
namespace LocalReturn
open Future
open Separate (Law)
open Obelisk.Readings.MixedWrites.Persistent (V F xor)
def field (i : Fin 3) := decide (i.val < 2)
def pairPlan : Plan field where
  src i := if i = 0 then some (1,2) else if i = 1 then some (0,2) else none
  legal := by
    intro d i j h
    split at h
    · rename_i e;subst d;cases h;unfold Opp;decide
    · split at h
      · rename_i e;subst d;cases h;unfold Opp;decide
      · contradiction
def opening (h : Fin 3 → V) : Board (Fin 3) :=
  fun i => (if i = 0 then 2 else if i = 1 then 0 else 1,h i)

-- One initial active target breaks the implication, with no external seed
-- beyond the two participants. Even freshly re-reading after the first birth
-- cannot protect a later simultaneous double retirement.
theorem reuse (k : Law) (h : Fin 3 → V) :
    let s := opening h
    let u := tick k pairPlan s 1
    let v := snap k pairPlan u
    Offer pairPlan s 1 ∧ Live field u ∧
    (u 1).1 = 3 ∧ (v 0).1 = 0 ∧ (v 1).1 = 0 ∧ ¬Walk k field v s := by
  intro s u v
  have z : (u 0).1 = 2 := rfl
  have f : (u 2).1 = 1 := rfl
  have l : (u 1).1 = 3 := by
    change (k.add (0,h 1) (F 2 1)).1 = 3
    rw [k.showAdd];exact (by decide : xor 0 (F 2 1) = 3)
  have a : (v 0).1 = 0 := by
    change (k.add (u 0) (F (u 1).1 (u 2).1)).1 = 0
    rw [k.showAdd,z,l,f];decide
  have b : (v 1).1 = 0 := by
    change (k.add (u 1) (F (u 0).1 (u 2).1)).1 = 0
    rw [k.showAdd,z,l,f];decide
  have live : Live field s := ⟨0,2,by unfold Opp;decide,(by decide : (2:V) ≠ 0),(by decide : (1:V) ≠ 0)⟩
  refine ⟨⟨fun e => e rfl,0,2,rfl,?_,?_⟩,⟨0,2,by unfold Opp;decide,?_,?_⟩,l,a,b,?_⟩
  · exact (by decide : (2:V) ≠ 0)
  · exact (by decide : (1:V) ≠ 0)
  · rw [z];decide
  · rw [f];decide
  · intro w
    obtain ⟨i,j,o,x,y⟩ := (serialFacts w).1 live
    have r (d : Fin 3) (nz : (v d).1 ≠ 0) : d = 2 := by
      rcases (show d = 0 ∨ d = 1 ∨ d = 2 from (by decide : ∀ d : Fin 3, d = 0 ∨ d = 1 ∨ d = 2) d) with rfl|rfl|e
      · exact (nz a).elim
      · exact (nz b).elim
      · exact e
    exact apart o ((r i x).trans (r j y).symm)
