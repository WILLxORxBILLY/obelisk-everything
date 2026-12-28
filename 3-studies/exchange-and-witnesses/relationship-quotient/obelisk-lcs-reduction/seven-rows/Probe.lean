import Obelisk
import Obelisk.Readings.BinarySign
namespace SevenRows
set_option maxHeartbeats 8000000
set_option maxRecDepth 10000
def countBits (n : Nat) : Nat → Nat
  | 0 => 0
  | k+1 => n%2 + countBits (n/2) k
def prod (a b : Nat × Nat) : Nat × Nat :=
  ((a.1 + b.1 + 2 * countBits ((a.2 >>> 1) &&& b.2 &&& 21845) 16) % 4, a.2 ^^^ b.2)
def check (row : List (Nat × Nat)) (b : Nat) : Bool :=
  (row.all fun a => prod a a == (0,0) && row.all fun c => prod a c == prod c a) &&
    row.foldl prod (0,0) == (2*b,0)
theorem row0 : check [(0, 1), (0, 4), (0, 20), (0, 80), (0, 256), (0, 1280), (0, 5444), (0, 17492), (0, 21841)] 0 = true := by decide +kernel
#print axioms row0
theorem row1 : check [(0, 1), (0, 512), (0, 2560), (0, 8), (0, 40), (0, 160), (0, 35464), (0, 10408), (0, 43681)] 0 = true := by decide +kernel
#print axioms row1
theorem row2 : check [(0, 4), (0, 20), (0, 80), (0, 512), (0, 2560), (0, 2), (0, 36866), (0, 24578), (2, 63554)] 0 = true := by decide +kernel
#print axioms row2
theorem row3 : check [(0, 256), (0, 1280), (0, 8), (0, 40), (0, 160), (0, 2), (0, 36866), (0, 24578), (2, 62594)] 0 = true := by decide +kernel
#print axioms row3
theorem row4 : check [(0, 5444), (0, 17492), (0, 21841), (0, 35464), (0, 10408), (0, 43681), (2, 63554), (2, 62594)] 1 = true := by decide +kernel
#print axioms row4
theorem row5 : check [(0, 20), (0, 17492), (0, 40), (0, 10408), (0, 2), (0, 24578), (2, 63554), (2, 62594)] 1 = true := by decide +kernel
#print axioms row5
theorem row6 : check [(0, 80), (0, 1280), (0, 21841), (0, 2560), (0, 160), (0, 43681), (0, 36866), (0, 24578)] 1 = true := by decide +kernel
#print axioms row6
def dim (b : Bool) : Nat := if b then 256 else 1
theorem repair :
    (¬ ∃ f : {y : Unit // ∃ _ : Bool, () = y} → Nat, ∀ b : Bool, f ⟨(),b,rfl⟩ = dim b) ∧
    (∃ f : Bool → Nat, ∀ b, f b = dim b) := by
  refine ⟨fun h => ?_,dim,fun _ => rfl⟩
  have eq := (Obelisk.recovery_iff_constant_on_fibres (fun _ : Bool => ()) dim).mp h false true rfl
  exact (by decide +kernel : dim false ≠ dim true) eq
#print axioms repair
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.BinarySign.compiled_action
#print axioms Obelisk.One.Axiom.fourth
open Obelisk.BinarySign
theorem exchange_action (a b : Word 8) (input : Mask 8) (p : Fin 4)
    (same : a.mul b = b.mul a) :
    a.act (b.act input p).1 (b.act input p).2 =
    b.act (a.act input p).1 (a.act input p).2 := by
  rw [← compiled_action, ← compiled_action, same]
#print axioms exchange_action
end SevenRows
