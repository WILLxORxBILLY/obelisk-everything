import Universal
/-! A single finite alternative. Two counters mod 4 and one mod 3
coordinate per unordered pair of active letters. No calibrated frame
is needed by the decoder. The implementation fixes names for its wires. -/
namespace Shared
open ObeliskV6.Bridges.ReturnRecovery
abbrev Tri := Fin 3
abbrev D := Cell × (L → Tri)
def count (x : Cell) (a : L) : Cell :=
  (if a = 1 then x.1 else x.1+1, if a = 0 then x.2 else x.2+1)
def see (x : Cell) : V := ⟨x.1.val%2 + 2*(x.2.val%2),by omega⟩
def turn (i : L) (x : Tri) (a : L) := if i = a then x else a+1-x
def tick (x : D) (a : L) : D := (count x.1 a,fun i => turn i (x.2 i) a)

theorem counters (x : D) (w : W) : (run tick x w).1 = run count x.1 w := by
  induction w generalizing x with
  | nil => rfl
  | cons a _ ih => exact ih (tick x a)
theorem coord (x : D) (w : W) (i : L) : (run tick x w).2 i = run (turn i) (x.2 i) w := by
  induction w generalizing x with
  | nil => rfl
  | cons a _ ih => exact ih (tick x a)

local instance allCell (P : Cell → Prop) [DecidablePred P] : Decidable (∀ x, P x) :=
  decidable_of_iff (∀ i j : V, P (i,j)) ⟨fun h x => h x.1 x.2, fun h i j => h (i,j)⟩
set_option maxHeartbeats 20000000
set_option synthInstance.maxSize 4096
theorem restore (w : W) (h : ∀ x, run count x w = x) (k : ∀ i x, run (turn i) x w = x) :
    ∀ x, run tick x w = x := by
  intro x
  exact Prod.ext ((counters x w).trans (h _)) (funext fun i => (coord x w i).trans (k i _))
theorem fourthD : Four tick := by
  intro x a
  apply restore
  · revert a; decide +kernel
  · revert a; decide +kernel
def alt : Device D :=
  ⟨((0,0),fun _ => 0),fun x => see x.1,tick,rfl,
    fun x a => (show ∀ y b, see (count y b) = add (see y) b by decide +kernel) x.1 a,revFour fourthD⟩

theorem altStrong : Strong alt := by
  have rep : ∀ y a, run count y [a,a] ≠ y := by decide +kernel
  have test : ∀ i a b : L, i ≠ a → i ≠ b → a ≠ b → ∀ t : Tri,
      run (turn i) t [a,b,i] ≠ t ∧ run (turn i) t [a,b] ≠ run (turn i) t [b,a] ∧
      run (turn i) t [a,b,a,b] ≠ t ∧ ∀ d, run (turn i) t [a,b,i] ≠ run (turn i) t [d,d] := by
    decide +kernel
  have use (x : D) (u v : W) (i : L)
      (ne : run (turn i) (x.2 i) u ≠ run (turn i) (x.2 i) v) :
      run tick x u ≠ run tick x v := by
    intro h
    apply ne
    rw [← coord,← coord,h]
  refine ⟨fourthD,?_,?_⟩
  · intro x a b c i j k
    obtain ⟨t,o,f,_⟩ := test c a b (Ne.symm j) (Ne.symm k) i (x.2 c)
    exact ⟨fun e => rep x.1 a ((counters x [a,a]).symm.trans (congrArg Prod.fst e)),
      use x _ [] c t,use x _ _ c o,use x _ [] c f⟩
  · intro x a b c d i j k
    exact use x _ _ c ((test c a b (Ne.symm j) (Ne.symm k) i (x.2 c)).2.2.2 d)

def sample (i : V) : W :=
  if i = 0 then [] else if i = 1 then [0,0,1,1,2,2] else
  if i = 2 then [0,2,1,0,2,1,0,2,1,2,2] else [0,1,2,0,1,2,0,1,2,2,2]
theorem identical (i : V) (x : D) : run tick x (sample i) = x := by
  apply restore
  · revert i; decide +kernel
  · revert i; decide +kernel
theorem distinctQ : ∀ i, read Q (sample i) = (0,i) := by decide +kernel
theorem prepQ : ∀ i x, run qstep x (sample i) = toggle i x := by decide +kernel
end Shared
