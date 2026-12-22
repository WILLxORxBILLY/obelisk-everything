import Obelisk
namespace PortThree
open Obelisk.One
variable {P : Type} {H : Op P}
def moves (H : Op P) (x y : P) : Prop := ∃ z, s H x y z ≠ z
theorem comparison (h : Axiom H) {a b c : P} (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) (x y : P) :
    moves H x y ↔ x ≠ y := by
  constructor
  · rintro ⟨z,k⟩ rfl
    simp [s] at k
  · intro ne
    have room := of_triple ab ac bc
    obtain ⟨z,xz,yz⟩ := room x y ne
    refine ⟨z,?_⟩
    intro fixed
    have law := (axiom_iff H).mp h
    exact ((law.fixed room x y ne z).mp fixed).elim (fun e => xz e.symm) (fun e => yz e.symm)

def closure (R : P → P → Prop) := ∀ x y, R x y → ∃ z, ∀ t, R z t ↔ (R x t ↔ ¬ R y t)

theorem noClosure (h : Axiom H) {a b c : P} (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) :
    ¬ closure (moves H) := by
  have comp := comparison h ab ac bc
  let d := s H a b c
  have fourth := h.fourth a b c ab ac bc
  have da : d ≠ a := fourth.1
  have db : d ≠ b := fourth.2.1
  have dc : d ≠ c := fourth.2.2.1
  intro closed
  obtain ⟨z,g⟩ := closed a b ((comp a b).mpr ab)
  have ga := g a
  have gb := g b
  have gc := g c
  have gd := g d
  simp only [comp] at ga gb gc gd
  have zc : z = c := by
    apply Classical.byContradiction
    intro ne
    exact ((gc.mp ne).1 ac) bc
  have zd : z = d := by
    apply Classical.byContradiction
    intro ne
    exact ((gd.mp ne).1 (Ne.symm da)) (Ne.symm db)
  exact dc (zd.symm.trans zc)
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.One.Axiom.fourth
#print axioms comparison
#print axioms noClosure
end PortThree
