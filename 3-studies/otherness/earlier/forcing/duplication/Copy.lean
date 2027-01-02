import Axiom

/-!
Reversible copying after admitting registers and the update
(a,b,z) ↦ (a,b,S_ab z). A register holding an anchor may be read
again. The one-port axiom alone says nothing about this interface.
-/
namespace Obelisk.Duplication
open Obelisk.One Function Classical
noncomputable section

variable {P : Type}

abbrev Registers (P : Type) := P × P × P × P × P

/-- Fixed ports i,o,e are read-only controls. The five registers are
input x, target z and three scratch registers c,y,d. Every update uses
one fixed reference and just one live register as anchors. -/
def circuit (H : Op P) (i o e : P) : Registers P → Registers P
  | (x,z,c,y,d) =>
    let c' := s H o x c
    let y' := s H i c' y
    let r := s H o y' d
    let d' := s H o x r
    let z' := s H e d' z
    let r' := s H o x d'
    let d'' := s H o y' r'
    let y'' := s H i c' y'
    let z'' := s H i c' z'
    let c'' := s H o x c'
    (x,z'',c'',y'',d'')

/-- Running exactly the same updates in reverse order. -/
def undo (H : Op P) (i o e : P) : Registers P → Registers P
  | (x,z,c,y,d) =>
    let c' := s H o x c
    let z' := s H i c' z
    let y' := s H i c' y
    let r := s H o y' d
    let d' := s H o x r
    let z'' := s H e d' z'
    let r' := s H o x d'
    let d'' := s H o y' r'
    let y'' := s H i c' y'
    let c'' := s H o x c'
    (x,z'',c'',y'',d'')

variable {H : Op P} (h : Axiom H)
include h

/-- Even on arbitrary scratch inputs, the full circuit is a permutation. -/
theorem reversible (i o e : P) :
    LeftInverse (undo H i o e) (circuit H i o e) ∧
    RightInverse (undo H i o e) (circuit H i o e) := by
  have k := (axiom_iff H).mp h
  constructor <;> rintro ⟨x,z,c,y,d⟩ <;> simp only [circuit,undo,k.twice]

theorem bijective (i o e : P) : Bijective (circuit H i o e) :=
  ⟨(reversible h i o e).1.injective,(reversible h i o e).2.surjective⟩

variable {i o e : P} (io : i ≠ o) (ie : i ≠ e) (oe : o ≠ e)
include io

/-- The first two updates read x correctly except at i. -/
theorem center_read (x : P) (hx : x ≠ i) : s H i (s H o x i) o = x := by
  by_cases ox : o = x
  · subst x
    simp
  · exact (h.fourth o x i ox io.symm hx).2.2.2.2.1

include ie oe

/-- The selected target exchange is an involution on the initialized slice.
The exceptional case uses the reciprocal pair e, S_io e. -/
theorem on_clean (x z : P) :
    circuit H i o e (x,z,i,o,e) =
      (x, if x = i then s H e (s H i o e) z else s H i (s H o x i) z, i,o,e) := by
  classical
  have k := (axiom_iff H).mp h
  by_cases hx : x = i
  · subst x
    have oi : s H o i i = i :=
      (k.sym o i i).trans (k.anchor (of_triple io ie oe) i o io)
    simp [circuit,oi,k.twice,k.sym o i]
  · simp only [circuit,k.twice]
    simp [center_read h io x hx,hx,k.twice]

theorem copy (x : P) : circuit H i o e (x,o,i,o,e) = (x,x,i,o,e) := by
  classical
  rw [on_clean h io ie oe]
  by_cases hx : x = i
  · subst x
    simp [(h.fourth i o e io ie oe).2.2.2.2.2.1]
  · simp [hx,center_read h io x hx]

theorem uncopy (x : P) : circuit H i o e (x,x,i,o,e) = (x,o,i,o,e) := by
  have k := (axiom_iff H).mp h
  have eq : circuit H i o e (circuit H i o e (x,o,i,o,e)) = (x,o,i,o,e) := by
    rw [on_clean h io ie oe,on_clean h io ie oe]
    split <;> simp [k.twice]
  rwa [copy h io ie oe] at eq

end
end Obelisk.Duplication
#print axioms Obelisk.Duplication.reversible
#print axioms Obelisk.Duplication.bijective
#print axioms Obelisk.Duplication.on_clean
#print axioms Obelisk.Duplication.copy
#print axioms Obelisk.Duplication.uncopy
