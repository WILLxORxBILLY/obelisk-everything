import Binary
namespace Directions
set_option maxHeartbeats 12000000
set_option maxRecDepth 16384
set_option synthInstance.maxSize 8192

def octQ : Quad 8 := (combine (combine (combine (combine (lin 0) (lin 1)) (combine (lin 2) (combine (lin 3) (lin 4)))) (combine (combine (lin 5) (lin 6)) (combine (lin 7) (combine (prod 0 1) (prod 0 4))))) (combine (combine (combine (prod 0 7) (prod 1 2)) (combine (prod 1 5) (combine (prod 2 3) (prod 2 6)))) (combine (combine (prod 3 4) (prod 3 7)) (combine (prod 4 5) (combine (prod 5 6) (prod 6 7))))))
def octD (i : Fin 8) : Vec 8 := ([124,248,241,227,199,143,31,62] : List (Vec 8))[i.val]!
def octTree : Nat := 0x56000057000000004755470037005600000043453556004537003735270000570000000036000042004656360057000000460036260037322736002617000000475447003700000053000037000047000043000000470057463700000053470037000000274750004337402700003732273300231737000000270017070055000000464636550042340036362600000035000056000000002536260016004646360052000046000000004500004636002652424700362600160000000654004535003335250034000000242515453551000000440035254100251500050034322433002314340000002400140433230013000000032212000211010000

theorem oct_unit : ∀ j : Fin 8, octQ.Q (unitV j) = true := by decide +kernel
theorem oct_dual : ∀ i j : Fin 8, octQ.B (octD i) (unitV j) = delta i j := by decide +kernel
theorem oct_sep : ∀ i : Fin (2^8), nonzeroTest octQ (BitVec.ofFin i) = true := by decide +kernel
theorem oct_check : ∀ i : Fin (2^8), ok octQ octTree (by decide) (BitVec.ofFin i) = true := by decide +kernel
theorem oct_size : ((List.finRange (2^8)).filter fun i => octQ.Q (BitVec.ofFin i)).length = 136 :=
  by decide +kernel
def oct : Frame (make octQ) (Fin 8) where
  e := unitV
  d := octD
  unit := oct_unit
  dual := oct_dual
  sep := separated _ oct_sep
  full := generate _ octTree (by decide) oct_unit oct_check

theorem oct_norms : ∀ i, (make octQ).Q (oct.d i) = false := by decide +kernel
theorem oct_all (i : Fin 8) : Recover (read oct i) Subtype.val :=
  (recover_iff oct i).mpr (oct_norms i)

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms oct_unit
#print axioms oct_dual
#print axioms oct_sep
#print axioms oct_check
#print axioms oct_size
#print axioms oct_norms
#print axioms oct_all
end Directions
