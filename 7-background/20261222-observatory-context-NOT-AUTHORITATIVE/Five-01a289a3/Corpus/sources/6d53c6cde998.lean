import LiveDynamics
import OrderDifference

/-! Identify the operations with the previous development exactly.
The parity dichotomy is proved for arbitrary reusable machines,
independently of the history table enumeration. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff
set_option maxHeartbeats 9000000
set_option synthInstance.maxSize 4096
open Privilege
variable {m : Return.Machine} {x y : Point} {s i j k : Label} {b d : Bool}

abbrev moves (m : Return.Machine) : Moves := step m

theorem native :
    (∀ u v, plus u v = Circuit.xor u v ∧ mix u v = Circuit.F u v ∧ other u v = Two.chi u v) ∧
    (∀ i j, symbol (turn i j) = Two.s (symbol i) (symbol j)) := by decide +kernel

theorem eval_same (m : Return.Machine) (x : Point) (w : Word) :
    eval (moves m) x w = Joint.actual m x w := by
  induction w with
  | nil => rfl
  | cons a w ih => exact congrArg (step m a) ih

theorem abc (r : Reuse m x) : Base (moves m) x := by
  refine ⟨inj m,?_,square m,?_⟩
  · intro i y
    rcases (by decide : ∀ i : Label, i = 0 ∨ i = 1 ∨ i = 2) i with rfl|rfl|rfl
    · exact m.p.1 y
    · exact m.q.1 y
    · exact m.r.1 y
  · intro y
    obtain ⟨w,e⟩ := onto r x y
    exact ⟨w,(eval_same _ _ _).trans e⟩

theorem parity_home (w : Word) : parity w = decide (aa (Joint.home w) = 1) := by
  induction w with
  | nil => rfl
  | cons i w ih =>
    rw [parity,ih]
    exact (by decide +kernel : ∀ i g, (!decide (aa g = 1)) =
      decide (aa (gmul (Joint.mark i) g) = 1)) i (Joint.home w)

theorem fixed_iff (r : Reuse m x) : Fixed (moves m) x ↔ m.Regular := by
  constructor
  · intro a
    have split (i j k : Label) (e : step m i x = step m j (step m k x)) : False := by
      have z := criterion.mp a [i] [j,k] (by rw [eval_same,eval_same]; exact e)
      exact Bool.false_ne_true z.symm
    have each (i j k) : Pass m x i j k :=
      (decode _ _ _ _).mpr ⟨split i j k,split i k j⟩
    exact (classification r).2.1.mp ⟨each _ _ _,each _ _ _,each _ _ _⟩
  · intro h
    apply criterion.mpr
    intro u v e
    rw [eval_same,eval_same] at e
    rw [parity_home,parity_home,(Joint.same m (m.regular_iff.mpr h) x u v).mp e]

theorem parity_append (u v : Word) : parity (u ++ v) = (parity u ^^ parity v) := by
  induction u with
  | nil => simp [parity]
  | cons a u ih =>
    rw [List.cons_append,parity,ih,parity]
    cases parity u <;> cases parity v <;> rfl

theorem doubled (r : Reuse m x) (bad : ¬m.Regular) : Double (moves m) x := by
  have n := mt (fixed_iff r).mp bad
  have diff : ∃ u v, eval (moves m) x u = eval (moves m) x v ∧ parity u ≠ parity v := by
    apply Classical.byContradiction
    intro no
    exact n (criterion.mpr fun u v e => Classical.byContradiction fun k => no ⟨u,v,e,k⟩)
  obtain ⟨u,v,e,q⟩ := diff
  rw [eval_same,eval_same] at e
  intro y b
  obtain ⟨w,l⟩ := onto r (Joint.actual m x u) y
  have a : eval (moves m) x (w ++ u) = y := by rw [eval_same,Auxiliary.at_append]; exact l
  have c : eval (moves m) x (w ++ v) = y := by rw [eval_same,Auxiliary.at_append,← e]; exact l
  rcases (by decide : ∀ i j k b : Bool, i ≠ j → (k ^^ i) = b ∨ (k ^^ j) = b)
      _ _ (parity w) b q with h|h
  · exact ⟨_,a,(parity_append _ _).trans h⟩
  · exact ⟨_,c,(parity_append _ _).trans h⟩

theorem split_record (r : Reuse m x) : Fixed (moves m) x ∨ Double (moves m) x :=
  (Classical.em m.Regular).imp (fixed_iff r).mpr (doubled r)

theorem price (r : Reuse m x) (s : Label) (b d : Bool) :
    (∀ n, FitsIn (observe (moves m) x (s := s)) n ↔ 48 ≤ n) ∧
    (m.Regular → ∀ n, FitsIn (ordered (moves m) x b d (s := s)) n ↔ 48 ≤ n) ∧
    (¬m.Regular → ∀ n, FitsIn (ordered (moves m) x b d (s := s)) n ↔ 96 ≤ n) ∧
    (∀ n, FitsIn (task (moves m) x d (s := s)) n ↔ 96 ≤ n) :=
  ⟨edge_cost (abc r) s,
   fun a => fixed_cost (abc r) ((fixed_iff r).mpr a) s b d,
   fun a => double_cost (abc r) (doubled r a) s b d,unknown_cost (abc r) s d⟩

#print axioms native
#print axioms eval_same
#print axioms abc
#print axioms parity_home
#print axioms fixed_iff
#print axioms parity_append
#print axioms doubled
#print axioms split_record
#print axioms price
end TwistStudy.Memory.React.Formation.Handoff
