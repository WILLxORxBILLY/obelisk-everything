import RebuildGate
namespace Provenance
open Compatibility Continuing Act
open Moving (active)
open ObeliskV6.Bridges.QuaternionFourClass (G)
open ObeliskV6.Bridges.ExchangeSelectors.Return (Reads)
set_option maxHeartbeats 2000000
set_option maxRecDepth 12000

-- At release the two occupied entries are the inputs and both other
-- sites are zero by reversible. Use the decoded pair as the record.
def residue (x : Event) := (x.k,x.r,x.u,x.v)
theorem cleanPrice :
    ¬ Reads residue board ∧ Reads (fun x => (residue x,response x)) board ∧
    ∀ (Z : Type) (tag : Event → Z), Reads (fun x => (residue x,tag x)) board →
      tag (witness true) ≠ tag crossedFirst := by
  have eq : residue (witness true) = residue crossedFirst := rfl
  have d : board (witness true) ≠ board crossedFirst := by
    intro h
    exact (by decide : net (witness true) ≠ net crossedFirst) (congrArg extendsNow h)
  refine ⟨fun a => d ((Obelisk.recovery_iff_constant_on_fibres _ _).mp a _ _ eq),?_,?_⟩
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro x y h
    have q : residue x = residue y := congrArg Prod.fst h
    have a : x.r = y.r := congrArg (fun w => w.2.1) q
    have b : x.u = y.u := congrArg (fun w => w.2.2.1) q
    have g : x.v = y.v := congrArg (fun w => w.2.2.2) q
    have e : net x = net y := (Obelisk.recovery_iff_constant_on_fibres _ _).mp
      minimum.2.2.1 x y (congrArg Prod.snd h)
    rw [normal x,normal y,a,b,g,e]
  · intro Z tag a e
    exact d ((Obelisk.recovery_iff_constant_on_fibres _ _).mp a _ _ (Prod.ext eq e))
