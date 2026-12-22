import Std

/-! The answer is emitted before the reversible update. A fixed starting
state can be reused for separate experiments. The anonymous comparisons
below instead range over all five possible starting states. -/
namespace ChangeQuestion.Five
set_option autoImplicit false

inductive Question | X | Z | Y deriving DecidableEq
inductive State | a | b | c011 | d101 | e110 deriving DecidableEq
open Question State

def states : List State := [a,b,c011,d101,e110]

/-- Columns are X, Z, Y. The first two rows both read 000. -/
def answer : Question → State → Bool
  | X, d101 | X, e110 => true
  | Z, c011 | Z, e110 => true
  | Y, c011 | Y, d101 => true
  | _, _ => false

abbrev Update := Question → State → State
def step : Update
  | X, a => b
  | X, b => c011
  | X, c011 => a
  | _, s => s

def still : Update := fun _ s => s
def undo (q : Question) (s : State) := step q (step q s)

def run (move : Update) : List Question → State → List Bool
  | [], _ => []
  | q::qs, s => answer q s :: run move qs (move q s)

theorem five_states : states.Nodup ∧ states.length = 5 ∧ ∀ s, s ∈ states := by
  refine ⟨by decide, rfl, ?_⟩
  intro s
  cases s <;> decide

theorem reversible (q : Question) (s : State) :
    undo q (step q s) = s ∧ step q (undo q s) = s := by
  cases q <;> cases s <;> decide

theorem repeatable (q : Question) (s : State) :
    answer q (step q s) = answer q s ∧ run step [q,q] s = [answer q s,answer q s] := by
  cases q <;> cases s <;> decide

theorem parity (s : State) : answer Y s = xor (answer X s) (answer Z s) := by
  cases s <;> rfl

theorem all_pairs (q r : Question) (ne : q ≠ r) (i j : Bool) :
    ∃ s, run step [q,r] s = [i,j] := by
  have h : [i,j] ∈ states.map (run step [q,r]) := by
    cases q <;> cases r <;> first | contradiction | (cases i <;> cases j <;> decide)
  obtain ⟨s,_,e⟩ := List.mem_map.mp h
  exact ⟨s,e⟩

theorem singles (s : State) (q : Question) : run step [q] s = run still [q] s := rfl

/-- The relabeling of starting states depends on the first question. -/
theorem pair_reindex (q r : Question) (s : State) :
    run step [q,r] s = run still [q,r] (step q s) := by
  simp only [run,still,(repeatable q s).1]

theorem pair_support (q r : Question) (bits : List Bool) :
    (∃ s, run step [q,r] s = bits) ↔ ∃ s, run still [q,r] s = bits := by
  constructor
  · rintro ⟨s,e⟩
    exact ⟨step q s,(pair_reindex q r s).symm.trans e⟩
  · rintro ⟨s,e⟩
    refine ⟨undo q s,?_⟩
    rw [pair_reindex,(reversible q s).2,e]

/-- Even the multiplicities agree, including for repeated questions. -/
theorem pair_histogram (q r : Question) :
    (states.map (run step [q,r])).Perm (states.map (run still [q,r])) := by
  cases q <;> cases r <;> decide

/-- Every one- and two-question experiment at a agrees with the static
experiment at a. A third question can detect the two silent X updates. -/
theorem delayed :
    (∀ q r, run step [q,r] a = run still [q,r] a) ∧
    run step [X,X,Z] a = [false,false,true] ∧
    run still [X,X,Z] a = [false,false,false] ∧ run step [Z] a = [false] := by
  refine ⟨?_,rfl,rfl,rfl⟩
  intro q r
  cases q <;> cases r <;> rfl

/-- A different length-three word detects motion even without state labels. -/
theorem changed_support :
    run step [Z,X,Y] b = [false,false,true] ∧
    ∀ s, run still [Z,X,Y] s ≠ [false,false,true] := by
  refine ⟨rfl,?_⟩
  intro s
  cases s <;> decide

theorem hidden_twins :
    (∀ q, run step [q] a = run step [q] b) ∧
    run step [X,Z] a ≠ run step [X,Z] b := by
  refine ⟨?_,by decide⟩
  intro q
  cases q <;> rfl

/-- The two experiments Z and XZ separate every pair of starting states. -/
theorem distinguishable (s t : State) (h : s ≠ t) :
    ∃ w : List Question, 1 ≤ w.length ∧ w.length ≤ 2 ∧ run step w s ≠ run step w t := by
  have k : run step [Z] s ≠ run step [Z] t ∨ run step [X,Z] s ≠ run step [X,Z] t := by
    cases s <;> cases t <;> first | contradiction | decide
  rcases k with k|k
  · exact ⟨[Z],by decide,by decide,k⟩
  · exact ⟨[X,Z],by decide,by decide,k⟩

end ChangeQuestion.Five
#print axioms ChangeQuestion.Five.five_states
#print axioms ChangeQuestion.Five.reversible
#print axioms ChangeQuestion.Five.repeatable
#print axioms ChangeQuestion.Five.parity
#print axioms ChangeQuestion.Five.all_pairs
#print axioms ChangeQuestion.Five.singles
#print axioms ChangeQuestion.Five.pair_reindex
#print axioms ChangeQuestion.Five.pair_support
#print axioms ChangeQuestion.Five.pair_histogram
#print axioms ChangeQuestion.Five.delayed
#print axioms ChangeQuestion.Five.changed_support
#print axioms ChangeQuestion.Five.hidden_twins
#print axioms ChangeQuestion.Five.distinguishable
