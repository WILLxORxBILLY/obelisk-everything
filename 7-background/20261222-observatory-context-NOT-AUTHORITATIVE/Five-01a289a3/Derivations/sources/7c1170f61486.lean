import Binary
namespace Directions
set_option maxHeartbeats 12000000
set_option maxRecDepth 16384
set_option synthInstance.maxSize 8192

def cubeQ : Quad 8 := (combine (combine (combine (combine (lin 0) (lin 1)) (combine (lin 2) (combine (lin 3) (lin 4)))) (combine (combine (lin 5) (lin 6)) (combine (lin 7) (combine (prod 0 5) (prod 0 6))))) (combine (combine (combine (prod 0 7) (prod 1 4)) (combine (prod 1 6) (combine (prod 1 7) (prod 2 4)))) (combine (combine (prod 2 5) (prod 2 7)) (combine (prod 3 4) (combine (prod 3 5) (prod 3 6))))))
def cubeD (i : Fin 8) : Vec 8 := ([224,208,176,112,14,13,11,7] : List (Vec 8))[i.val]!
def cubeTree : Nat := 0x55475647000057450000000037400054004751004700570044000037004100424200003737000032320000272700005252000047470057000037440000420043003741003700003500273100270000004337433700000000342734270000000000000000000032222217211717070053530056000036004646004400004300420036003500264100360031002600000042360000342642360000342600000000000033232316000000002116160600000000413534254135342500000000000033230000231500002215000015050033002300230014002200140014000400444500460000034700000200010000

theorem cube_unit : ∀ j : Fin 8, cubeQ.Q (unitV j) = true := by decide +kernel
theorem cube_dual : ∀ i j : Fin 8, cubeQ.B (cubeD i) (unitV j) = delta i j := by decide +kernel
theorem cube_sep : ∀ i : Fin (2^8), nonzeroTest cubeQ (BitVec.ofFin i) = true := by decide +kernel
theorem cube_check : ∀ i : Fin (2^8), ok cubeQ cubeTree (by decide) (BitVec.ofFin i) = true := by decide +kernel
theorem cube_size : ((List.finRange (2^8)).filter fun i => cubeQ.Q (BitVec.ofFin i)).length = 120 :=
  by decide +kernel
def cube : Frame (make cubeQ) (Fin 8) where
  e := unitV
  d := cubeD
  unit := cube_unit
  dual := cube_dual
  sep := separated _ cube_sep
  full := generate _ cubeTree (by decide) cube_unit cube_check

theorem cube_norms : ∀ i, (make cubeQ).Q (cube.d i) = true := by decide +kernel
theorem cube_loss : ¬ win cube := (blind_iff _).mp cube_norms
theorem cube_repair (i : Fin 8) :
    ¬ Recover (read cube i) Subtype.val ∧
    Recover (fun x : World cube i => (read cube i x,(make cubeQ).B x.val (cube.e i))) Subtype.val :=
  ⟨fun h => cube_loss ⟨i,h⟩,one_bit cube i⟩
theorem cube_two : ¬ win cube ∧ ¬ one cube ∧ two cube :=
  two_sharp cube cube_norms (by unfold support; decide +kernel)
    (i:=0) (j:=5) (k:=2) (by decide +kernel) (by decide +kernel) (by decide)

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms cube_unit
#print axioms cube_dual
#print axioms cube_sep
#print axioms cube_check
#print axioms cube_size
#print axioms cube_norms
#print axioms cube_loss
#print axioms cube_repair
#print axioms cube_two
end Directions
