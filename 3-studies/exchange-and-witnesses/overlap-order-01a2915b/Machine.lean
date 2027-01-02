import StandardComplexity
open ObeliskStandardComplexity
namespace CutDFA
def dtm_5_acc : List Bool := [false, true, true, false]
def dtm_5 : ObeliskStandardComplexity.DTM where
  numStates := 3
  workSyms := 0
  numTapes := 0
  isAccept q := dtm_5_acc.getD q.1 false
  trans q inS _ wRead :=
    if q.1 == 0 && inS == ObeliskStandardComplexity.InSym.startMarker then
      some (⟨1, by decide⟩, ObeliskStandardComplexity.Move.right, ObeliskStandardComplexity.Move.stay, fun _ => (⟨0, by decide⟩, ObeliskStandardComplexity.Move.stay))
    else if q.1 == 1 && inS == ObeliskStandardComplexity.InSym.zero then
      some (⟨1, by decide⟩, ObeliskStandardComplexity.Move.right, ObeliskStandardComplexity.Move.stay, fun _ => (⟨0, by decide⟩, ObeliskStandardComplexity.Move.stay))
    else if q.1 == 1 && inS == ObeliskStandardComplexity.InSym.one then
      some (⟨2, by decide⟩, ObeliskStandardComplexity.Move.right, ObeliskStandardComplexity.Move.stay, fun _ => (⟨0, by decide⟩, ObeliskStandardComplexity.Move.stay))
    else if q.1 == 2 && inS == ObeliskStandardComplexity.InSym.zero then
      some (⟨3, by decide⟩, ObeliskStandardComplexity.Move.right, ObeliskStandardComplexity.Move.stay, fun _ => (⟨0, by decide⟩, ObeliskStandardComplexity.Move.stay))
    else if q.1 == 2 && inS == ObeliskStandardComplexity.InSym.one then
      some (⟨2, by decide⟩, ObeliskStandardComplexity.Move.right, ObeliskStandardComplexity.Move.stay, fun _ => (⟨0, by decide⟩, ObeliskStandardComplexity.Move.stay))
    else if q.1 == 3 && inS == ObeliskStandardComplexity.InSym.zero then
      some (⟨3, by decide⟩, ObeliskStandardComplexity.Move.right, ObeliskStandardComplexity.Move.stay, fun _ => (⟨0, by decide⟩, ObeliskStandardComplexity.Move.stay))
    else if q.1 == 3 && inS == ObeliskStandardComplexity.InSym.one then
      some (⟨3, by decide⟩, ObeliskStandardComplexity.Move.right, ObeliskStandardComplexity.Move.stay, fun _ => (⟨0, by decide⟩, ObeliskStandardComplexity.Move.stay))
    else none

inductive Phase where | before | after | lost
open Phase
def advance : Phase → Bool → Phase
 | before,false => before
 | before,true => after
 | after,true => after
 | after,false => lost
 | lost,_ => lost
def state : Phase → Fin 4
 | before => 1
 | after => 2
 | lost => 3
def ok : Phase → Bool
 | lost => false
 | _ => true
def legal (x : BitString) := ok (x.foldl advance before)
theorem dtm_5_scan (x : BitString) :
    ∀ (rem idx : Nat) (_hEq : idx + rem = x.length) (q : Phase) (cfg : dtm_5.Config),
      cfg.state = state q →
      cfg.inPos = idx + 1 →
      let cfg' := dtm_5.runFrom x [] rem cfg
      dtm_5.isHalted x [] cfg' = true ∧
        cfg'.state = state ((x.drop idx).foldl advance q) := by
  intro rem
  induction rem with
  | zero =>
    intro idx hEq q cfg hSt hPos
    have hIdx : idx = x.length := by omega
    subst hIdx
    have hNone : x[x.length]? = none := List.getElem?_eq_none (Nat.le_refl _)
    simp only [DTM.runFrom, List.drop_length, List.foldl_nil]
    refine ⟨?_, hSt⟩
    unfold DTM.isHalted dtm_5 readInput
    rw [hPos]
    dsimp only
    rw [hNone]
    cases q <;> simp [state] at hSt <;> rw [hSt] <;> decide
  | succ m ih =>
    intro idx hEq q cfg hSt hPos
    have hLt : idx < x.length := by omega
    have hSome : x[idx]? = some x[idx] := List.getElem?_eq_getElem hLt
    have hDrop : x.drop idx = x[idx] :: x.drop (idx + 1) := List.drop_eq_getElem_cons hLt
    simp only [DTM.runFrom, hDrop, List.foldl_cons]
    have hStep :
        (dtm_5.step x [] cfg).state = state (advance q x[idx]) ∧
        (dtm_5.step x [] cfg).inPos = (idx + 1) + 1 := by
      unfold DTM.step dtm_5 readInput
      rw [hPos]
      dsimp only
      rw [hSome]
      cases q <;> cases x[idx] <;> simp [state] at hSt ⊢ <;> rw [hSt] <;> exact ⟨rfl, rfl⟩
    exact ih (idx + 1) (by omega) (advance q x[idx]) (dtm_5.step x [] cfg) hStep.1 hStep.2

/-- `dtm_5` halts and decides `legal` within linear time `polyBound 2 1 n = 2(n + 1)` on every `x ∈ {0, 1}*`. -/
theorem dtm_5_decides_legal :
    dtm_5.decidesInTime (polyBound 2 1) legal := by
  intro x
  have hStep0 :
      (dtm_5.step x [] dtm_5.initConfig).state = state before ∧
      (dtm_5.step x [] dtm_5.initConfig).inPos = 1 :=
    ⟨rfl, rfl⟩
  have hScan := dtm_5_scan x x.length 0 (Nat.zero_add _) before
    (dtm_5.step x [] dtm_5.initConfig) hStep0.1 hStep0.2
  dsimp only at hScan
  have hRun1 : dtm_5.runSteps x [] (x.length + 1) =
      dtm_5.runFrom x [] x.length (dtm_5.step x [] dtm_5.initConfig) := by
    unfold DTM.runSteps
    rw [Nat.add_comm, DTM.runFrom_add]
    rfl
  have hLe : x.length + 1 ≤ polyBound 2 1 x.length := by
    simp only [polyBound, Nat.pow_one]
    omega
  rw [← hRun1] at hScan
  obtain ⟨hEqCfg, hHaltBound⟩ := DTM.halted_mono hLe hScan.1
  refine ⟨hHaltBound, ?_⟩
  rw [hEqCfg, hScan.2]
  simp only [List.drop_zero, legal]
  cases x.foldl advance before <;> rfl

/-- `legal` belongs to uniform textbook `ClassP`. -/
theorem legal_in_ClassP : legal ∈ ClassP :=
  ⟨dtm_5, 2, 1, dtm_5_decides_legal⟩


end CutDFA
#print axioms CutDFA.dtm_5_scan
#print axioms CutDFA.dtm_5_decides_legal
#print axioms CutDFA.legal_in_ClassP
