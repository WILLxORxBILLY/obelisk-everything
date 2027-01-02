import FusionErasure
import Interference

/-! Take the generator literally as exchange of the two visible records.
We compare continuing together with composing the first record with
an independently supplied record. -/
namespace Erasure
open Resolve Junction Cross Med TwistStudy
open Obelisk.Readings.MixedWrites.Persistent (State)
def swaps (f : Placement) := ∀ i, f (turn i) = ((f i).2,(f i).1)
def reuse (a b : Fin 4) (f : Placement) (h : State) (i : K4) (p : Bool) :=
  relative a b ((f i).1,p) h
variable {t : Fin 2} {a b : Fin 4} {f : Placement} (B : Box t) (s r : Bool)
  {X : Type} (T : X → X) (x : X)

theorem exchangeRows (z : swaps f) (i : K4) :
    f i = if bit i then ((f 0).2,(f 0).1) else f 0 := by
  have w : ∀ j : K4, j = 0 ∨ j = 1 ∨ j = 2 ∨ j = 3 := by decide
  have p : f 1 = ((f 0).2,(f 0).1) := z 0
  have q : f 2 = ((f 1).2,(f 1).1) := z 1
  have u : f 3 = ((f 2).2,(f 2).1) := z 2
  rcases w i with e|e|e|e <;> subst i
  · rfl
  · exact p
  · rw [q,p]; rfl
  · rw [u,q,p]; rfl

theorem swapUniform (z : swaps f) : uniform f := by
  intro i
  rw [exchangeRows z i]
  cases bit i <;> simp [parity,Bool.xor_comm]

theorem reusable (k : active a b) (z : swaps f) (h : State) (d : Fourth T) :
    predicts (act T x) (reuse a b f h) ↔ T x ≠ x ∨ (f 0).1 = (f 0).2 := by
  unfold predicts
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro m
    by_cases e : T x = x
    · have y := congrFun (m 0 1 ((fixed T x e 0).trans (fixed T x e 1).symm)) false
      have w := (relative_iff a b a b k k ((f 0).1,false) ((f 1).1,false) h h).mp y
      have p : f 1 = ((f 0).2,(f 0).1) := z 0
      exact .inr (by simpa [parity,p] using w)
    · exact .inl e
  · intro m i j e
    have y : (f i).1 = (f j).1 := by
      rw [exchangeRows z i,exchangeRows z j]
      rcases m with l|l
      · rw [orbitBit T x d l e]
      · cases bit i <;> cases bit j <;> simp [l]
    unfold reuse
    rw [y]

theorem exchangeResult (k : active a b) (z : swaps f) (h : State)
    (g : Bulk) (bl : Blind g) (m : Matches g (Contact.repr t)) (d : Fourth T) :
    (joint B s r T x a b f h ↔ Matches g zero ∨ T x ≠ x) ∧
    ((joint B s r T x a b f h ∧ predicts (act T x) (reuse a b f h)) ↔
      T x ≠ x ∨ (Matches g zero ∧ (f 0).1 = (f 0).2)) := by
  have u := swapUniform z
  have l : joint B s r T x a b f h ↔ Matches g zero ∨ T x ≠ x := by
    rw [fullCriterion B s r T x k f h d,← ((Contact.normal g bl).2 t m).2]
    exact ⟨And.left,fun e => ⟨e,fun i j _ => (u i).trans (u j).symm⟩⟩
  refine ⟨l,?_⟩
  rw [l,reusable T x k z h d]
  grind

def opposite (i : K4) := (bit i,!bit i)
theorem realizedSwap (k : active a b) (h : State) :
    swaps opposite ∧
    (∀ i, run (board a b (opposite i).1 (opposite i).2 h) exchange =
      board a b (opposite (turn i)).1 (opposite (turn i)).2 h) ∧
    (joint B s r id () a b opposite h ↔ t = 0) ∧
    ¬ predicts (act id ()) (reuse a b opposite h) ∧
    (joint B s r Bool.not false a b opposite h ∧
      predicts (act Bool.not false) (reuse a b opposite h)) := by
  have z : swaps opposite := by intro i; simp [opposite,bitNext]
  have w : Fourth Bool.not := by intro v; cases v <;> rfl
  refine ⟨z,fun i => ?_,?_,?_,?_,?_⟩
  · rw [swapRecords k,z]
  · rw [singletonRule B s r k _ h,and_iff_left (swapUniform z)]
  · rw [reusable id () k z h (fun _ => rfl)]
    decide
  · rw [fullCriterion B s r Bool.not false k _ h w]
    have c := swapUniform z
    exact ⟨.inr (by decide),fun i j _ => (c i).trans (c j).symm⟩
  · exact (reusable _ _ k z h w).mpr (.inl (by decide))
end Erasure
#print axioms Erasure.exchangeRows
#print axioms Erasure.swapUniform
#print axioms Erasure.reusable
#print axioms Erasure.exchangeResult
#print axioms Erasure.realizedSwap
