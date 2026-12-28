import Obelisk.Readings.BinarySign
open Obelisk.BinarySign
def unpack (i : Nat) : Word 1 :=
  ⟨fun _ => i.testBit 3, fun _ => i.testBit 2, ⟨i%4, Nat.mod_lt _ (by decide)⟩⟩
def pack (w : Word 1) : Nat :=
  (if w.x 0 then 8 else 0) + (if w.z 0 then 4 else 0) + w.p.val
#eval IO.println (String.intercalate " " ((List.range 256).map fun i =>
  toString (pack ((unpack (i/16)).mul (unpack (i%16))))))
