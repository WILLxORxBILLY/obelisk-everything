import Encounter

namespace Participation
open Device Four Encounter
set_option autoImplicit false
set_option maxRecDepth 16000
set_option maxHeartbeats 4000000
set_option synthInstance.maxSize 1000
set_option synthInstance.maxHeartbeats 2000000

/-- Positive otherness already obstructs identifying the two endpoints
in any representation that retains their comparison on either endpoint. -/
theorem cannot_merge {V R M : Type} (B : V → V → R) (m : V → M)
    (read : M → V → R) (exactRead : ∀ x y, read (m x) y = B x y)
    {x y : V} (different : B x x ≠ B y x) : m x ≠ m y := by
  intro eq
  apply different
  rw [← exactRead, ← exactRead y, eq]

/-- At any moment when the visible answers agree, exactly one history
changes under e. This fact is about the branch, even if it is undone. -/
theorem branch : ∀ x y : X, past x ≠ past y → outsideBit x = outsideBit y →
    (turn e x = x ∧ turn e y ≠ y) ∨ (turn e x ≠ x ∧ turn e y = y) := by
  decide +kernel

theorem trapped {S : Type} (F : S → S) (x : S) (fixed : F x = x) (n : Nat) :
    F^[n] x = x := by
  induction n with
  | zero => rfl
  | succ n h => rw [Function.iterate_succ_apply, fixed, h]

/-- No charge-only selector can issue e to both histories at an equal
visible answer with unequal old bits and keep both trajectories moving. -/
theorem stall (q : X → X) (x y : X) (oldDiff : past x ≠ past y)
    (same : outsideBit x = outsideBit y) (hx : q x = e) (hy : q y = e) :
    let F := fun z => turn (q z) z
    (∀ n : Nat, F^[n] x = x) ∨ (∀ n : Nat, F^[n] y = y) := by
  dsimp only
  rcases branch x y oldDiff same with h | h
  · left
    exact trapped _ x (by simpa only [hx] using h.1)
  · right
    exact trapped _ y (by simpa only [hy] using h.2)

/-- If a K-free interval hides a difference, skipping one e flips
the parity condition at its closing K. Keep the remaining turns fixed. -/
theorem puncture (u v : List X) (noK : linked ∉ u) (noK' : linked ∉ v)
    (b : Bool) :
    avoids b (u ++ e :: (v ++ [linked])) ↔ ¬ avoids b (u ++ (v ++ [linked])) := by
  induction u generalizing b with
  | cons q u ih =>
    simp only [List.mem_cons, not_or] at noK
    have neq := Ne.symm noK.1
    simp only [List.cons_append,avoids,opens,neq,decide_false,Bool.and_false,true_and]
    exact ih noK.2 _
  | nil =>
    have t : ∀ a : Bool, avoids (!a) (v ++ [linked]) ↔ ¬ avoids a (v ++ [linked]) := by
      clear b
      induction v with
      | nil => intro a; cases a <;> simp [avoids, opens]
      | cons q v ih =>
        simp only [List.mem_cons, not_or] at noK'
        have neq := Ne.symm noK'.1
        intro a
        have inv : toggle (!a) q = !(toggle a q) := by
          unfold toggle
          cases a <;> cases decide (q=e) <;> rfl
        simp only [List.cons_append,avoids,opens,neq,decide_false,Bool.and_false,true_and,inv]
        exact ih noK'.2 _
    have ne : e ≠ linked := by decide +kernel
    have tog : toggle b e = !b := by cases b <;> decide +kernel
    simp only [List.nil_append,avoids,opens,ne,decide_false,Bool.and_false,true_and,tog]
    exact t b

/-- A selector that consults only the four current coordinates and a bit.
It has no input from the register or the initial charge. -/
def choose : X → Bool → X
  | (true,false,false,false,_,_), _ => B
  | (true,true,false,false,_,_), _ => A
  | (false,true,false,false,_,_), _ => C
  | (false,true,true,false,_,_), t => if t then B else e
  | (false,false,true,false,_,_), t => if t then e else linked
  | (false,false,true,true,_,_), _ => C
  | (false,false,false,true,_,_), t => if t then A else e
  | (true,false,false,true,_,_), t => if t then e else linked
  | _, _ => A

abbrev State := X × Bool
def nextState (s : State) : State :=
  let q := choose s.1 s.2
  (turn q s.1, s.2 ^^ decide (q = e))
def displayed (s : State) := outsideBit s.1
def history (s : State) := past s.1
def issue (s : State) := choose s.1 s.2
def leftS : State := (A,false)
def rightS : State := (plus A d,false)
def word := [B,A,C,e,B,e,linked,C,e,A,e,linked]
def block (s : State) := (List.range 12).map (fun n => nextState^[n] s)
def trace12 (s : State) := (block s).map displayed
theorem period :
    nextState^[12] leftS = leftS ∧ nextState^[12] rightS = rightS ∧
    (block leftS).map issue = word ∧ (block rightS).map issue = word ∧
    trace12 leftS = trace12 rightS ∧ history leftS ≠ history rightS := by
  decide +kernel

theorem allUsed : ∀ s ∈ [leftS,rightS], ∀ q ∈ controls,
    ∃ n ∈ List.range 12, issue (nextState^[n] s) = q ∧
      (nextState (nextState^[n] s)).1 ≠ (nextState^[n] s).1 := by
  decide +kernel

theorem legal : ∀ s : State, issue s ∈ controls := by decide +kernel
theorem retained (s : State) : history (nextState s) = history s :=
  retains (issue s) (legal s) s.1

def matchAt (n : Nat) : Prop :=
    displayed (nextState^[n] leftS) = displayed (nextState^[n] rightS) ∧
    history (nextState^[n] leftS) ≠ history (nextState^[n] rightS) ∧
    issue (nextState^[n] leftS) = issue (nextState^[n] rightS)

theorem forever (n : Nat) : matchAt n := by
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    by_cases hn : n < 12
    · have cert : ∀ i : Fin 12, matchAt i.val := by
        unfold matchAt
        decide +kernel
      exact cert ⟨n,hn⟩
    · have decomp : n = (n - 12) + 12 := by omega
      have h := ih (n-12) (by omega)
      unfold matchAt
      rw [decomp]
      simp only [Function.iterate_add_apply, period.1, period.2.1]
      exact h

#print axioms cannot_merge
#print axioms branch
#print axioms stall
#print axioms puncture
#print axioms period
#print axioms allUsed
#print axioms retained
#print axioms forever
end Participation
