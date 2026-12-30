import Joint

/- The original December 21 semantics, one mode. No step here reuses a stop.
   Site 0 is the low bit. The label list still records every chosen length. -/
namespace Blueprint.Two
open Blueprint.Dec21

abbrev Key := Node 1 2
def first : List (History Key) := [⟨(0,0), [], 1⟩]
def draw (i : Nat) : Step Key := emit fun _ =>
  [⟨0, prefixMask 2 0 0, 0, 1⟩,
   ⟨0, prefixMask 2 0 1, 1, i⟩,
   ⟨0, prefixMask 2 0 2, 2, 1⟩]
def fixture : List (Step Key) :=
  [1,2,3,4,5,6,7,8,9,10,11,12].map draw
def cell (b : BitVec 2) (k : Key) : Bool := k.2 == b
def totals (t : Table Key) :=
  [0,1,2,3].map fun b => readout t (cell b)
def expected : List Total :=
  [⟨132861,11136787200⟩, ⟨132860,10897286400⟩,
   ⟨132860,10897286400⟩, ⟨132860,10657785600⟩]

set_option maxHeartbeats 4000000 in
set_option maxRecDepth 12000 in
theorem four_cells : totals (run (record first) fixture) = expected := by
  decide +kernel

theorem labelled :
    [0,1,2,3].map (fun b => census (enumerate first fixture) (cell b)) = expected := by
  simp only [← exact_readout]
  exact four_cells

set_option maxHeartbeats 4000000 in
set_option maxRecDepth 12000 in
theorem target :
    let t := run (record first) fixture
    readout t (cell 0) = ⟨132861,11136787200⟩ ∧
    readout t (fun k => !(cell 0 k)) = ⟨398580,32452358400⟩ ∧
    (readout t (cell 0)).count % 2 = 1 ∧
    force t (fun _ => true) (cell 0) = .free := by
  decide +kernel

#print axioms four_cells
#print axioms labelled
#print axioms target
end Blueprint.Two
