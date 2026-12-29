import OneOpposite

/-! Crossings of single readings in OneOpposite.lean at 7c929b8e.
The input and the carried actor both retain the whole reading. -/
namespace Charged
open OneOpposite OneOpposite.Reading
set_option autoImplicit false

variable {S : Type}

/-- The first actor is t. The second actor c carries it to step c t. -/
def Cross (step : S → S → S) : Prop :=
  ∀ c s t, step c (step t s) = step (step c t) (step c s)

def run (step : S → S → S) (x : S) (suffix : List S) : S :=
  suffix.foldl (fun s a => step a s) x

/-- Questions may inspect the entire final reading, including its sign. -/
def Answers (step : S → S → S) : Prop :=
  ∀ (O : Type) (ask : S → O) (c s t : S) (suffix : List S),
    ask (run step (step c (step t s)) suffix) =
    ask (run step (step (step c t) (step c s)) suffix)

theorem answers_iff (step : S → S → S) : Answers step ↔ Cross step := by
  constructor
  · intro h c s t
    exact h S id c s t []
  · intro h O ask c s t suffix
    rw [h c s t]

variable (R : Reading)

/-- Comparison transport uses the meaning law alone, including silent cases. -/
theorem compare_second (c s t : R.S) :
    R.ot (R.turn c s) (R.turn c t) = R.ot s t := by
  unfold turn
  cases a : R.ot s c <;> cases b : R.ot t c
  · rfl
  · rw [if_neg (by decide), if_pos rfl, ot_op' b, ot_symm t s, ot_symm c s, a]
    cases R.ot s t <;> rfl
  · rw [if_pos rfl, if_neg (by decide), ot_op a, ot_symm c t, b]
    cases R.ot s t <;> rfl
  · rw [if_pos rfl, if_pos rfl, ot_op a, ot_op' b, ot_op' b,
        ot_symm t s, ot_symm c s, a, b, ot_self]
    cases R.ot s t <;> rfl

theorem compare_first (c s t : R.S) :
    R.ot (R.turnFirst c s) (R.turnFirst c t) = R.ot s t := by
  have same (x : R.S) : R.m (R.turnFirst c x) = R.m (R.turn c x) := by
    unfold turnFirst turn
    cases a : R.ot x c with
    | false => rfl
    | true =>
      have b : R.ot c x = true := (ot_symm c x).trans a
      rw [if_pos rfl, if_pos rfl, R.m_op c x b, R.m_op x c a, R.comm]
  rw [← compare_second R c s t]
  unfold ot
  rw [same, same]

/-- Exactly the second field of Reading.Carries. -/
theorem second_iff :
    (∀ c s t, R.ot s t = true →
      R.turn c (R.op s t) = R.op (R.turn c s) (R.turn c t)) ↔ Cross R.turn := by
  constructor
  · intro h c s t
    rw [turn.eq_def R t s, turn.eq_def R (R.turn c t) (R.turn c s), compare_second]
    cases a : R.ot s t with
    | false => rfl
    | true => exact h c s t a
  · intro h c s t a
    have e := h c s t
    rw [turn.eq_def R t s, turn.eq_def R (R.turn c t) (R.turn c s), compare_second,
        if_pos a, if_pos a] at e
    exact e

/-- The first field uses c on the first side of every firing. -/
theorem first_iff :
    (∀ c s t, R.ot s t = true →
      R.turnFirst c (R.op s t) = R.op (R.turnFirst c s) (R.turnFirst c t)) ↔
      Cross R.turnFirst := by
  constructor
  · intro h c s t
    rw [turnFirst.eq_def R t s, turnFirst.eq_def R (R.turnFirst c t) (R.turnFirst c s), compare_first]
    cases a : R.ot s t with
    | false => rfl
    | true => exact h c t s ((ot_symm t s).trans a)
  · intro h c s t a
    have e := h c t s
    have b := (ot_symm t s).trans a
    rw [turnFirst.eq_def R s t, turnFirst.eq_def R (R.turnFirst c s) (R.turnFirst c t), compare_first,
        if_pos b, if_pos b] at e
    exact e

theorem carries_iff : R.Carries ↔ Answers R.turn ∧ Answers R.turnFirst := by
  constructor
  · intro h
    exact ⟨(answers_iff _).mpr ((second_iff R).mp h.second),
           (answers_iff _).mpr ((first_iff R).mp h.first)⟩
  · intro h
    exact ⟨(second_iff R).mpr ((answers_iff _).mp h.1),
           (first_iff R).mpr ((answers_iff _).mp h.2)⟩

theorem charged (W : Signed) :
    Answers W.reading.turn ∧ Answers W.reading.turnFirst :=
  (carries_iff W.reading).mp (the_sign_meets_it W)

/-- Signed.fire already returns its first input on a silent comparison. -/
theorem turn_fire (W : Signed) (c s : W.T) :
    W.reading.turn c s = W.fire s c := by
  change (if W.B s.1.1 c.1.1 = true then W.fire s c else s) = W.fire s c
  cases h : W.B s.1.1 c.1.1 with
  | true => rfl
  | false =>
    rw [if_neg (by decide)]
    unfold Signed.fire
    rw [dif_neg (no h)]

theorem fire_cross (W : Signed) (c s t : W.T) :
    W.fire (W.fire s t) c = W.fire (W.fire s c) (W.fire t c) := by
  have p := (second_iff W.reading).mp (the_sign_meets_it W).second c s t
  rw [turn_fire, turn_fire, turn_fire, turn_fire, turn_fire] at p
  exact p

theorem fire_answers (W : Signed) : Answers (fun c s : W.T => W.fire s c) :=
  (answers_iff _).mpr (fire_cross W)

#print axioms compare_second
#print axioms compare_first
#print axioms second_iff
#print axioms first_iff
#print axioms answers_iff
#print axioms carries_iff
#print axioms charged
#print axioms turn_fire
#print axioms fire_cross
#print axioms fire_answers
end Charged
