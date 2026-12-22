import Profiles
import PortCount
import Rigidity

/-! Connect the intrinsic profiles to the executable exchange word,
and to the earlier four-cell rigidity theorem. -/
namespace Obelisk.Frontier
open Obelisk.One Obelisk.Transfer Obelisk.Transfer.Words
open Obelisk.Grouping.CountFromContrast

theorem flat_decoder {D : RelationOnBags} (h : Compact D) (p w : Word) :
    Rigidity.answer (Rigidity.grid Rigidity.key p w) =
      (Nat.card (Observable D (bag p) (bag w)) : ℤ) :=
  (Rigidity.all_sizes p w).trans (forced D h _ _).2.symm

theorem forced_table {D : RelationOnBags} (h : Compact D)
    (f : Rigidity.Table) (read : List Rigidity.Key → Prop)
    (ok : ∀ p w : Word, p.length*w.length ≤ 4 →
      (read (Rigidity.grid f p w) ↔ D (bag p) (bag w))) :
    ∃ e : Equiv.Perm Rigidity.Key, ∀ i j, f i j = e (Rigidity.key i j) := by
  rw [(compact_iff D).mp h] at ok
  exact Rigidity.four_cells f read ok

theorem on_ports {P : Type} {A : Op P} (h : Axiom A) {i o e : P}
    (io : i ≠ o) (ie : i ≠ e) (oe : o ≠ e)
    (D : RelationOnBags) (d : Compact D) (p w : Word) (x : ℤ × ℤ) :
    Program.run A i o e (Program.counter p w) (Program.encode h i o e x) =
      Program.encode h i o e (x.1,x.2 + Nat.card (Observable D (bag p) (bag w))) := by
  rw [Program.port_count h io ie oe,(forced D d _ _).2]

end Obelisk.Frontier
#print axioms Obelisk.Frontier.flat_decoder
#print axioms Obelisk.Frontier.forced_table
#print axioms Obelisk.Frontier.on_ports
