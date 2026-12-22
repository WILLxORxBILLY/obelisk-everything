import Triangle

/-! Classify histories by the comparisons they can change. No bound
on the available questions or the hidden states. -/
namespace ChangeQuestion.Factor
open Return Triangle
set_option autoImplicit false
variable {Q S V : Type}

/-- The change in a question coordinate, before discarding the common bit. -/
def column (E : Q → Q → Bool) (w : List Q) (j : Q) := parity (E j) w

/-- The part visible in differences. -/
def effect (E : Q → Q → Bool) (w : List Q) (j k : Q) :=
  xor (column E w j) (column E w k)

def offset (E : Q → Q → Bool) (a : Q) (w : List Q) (j : Q) := effect E w j a

theorem add (E : Q → Q → Bool) (w v : List Q) (j : Q) :
    column E (w ++ v) j = xor (column E w j) (column E v j) :=
  parity_append _ _ _

theorem plus (E : Q → Q → Bool) (w v : List Q) (j k : Q) :
    effect E (w ++ v) j k = xor (effect E w j k) (effect E v j k) := by
  unfold effect
  rw [add,add]
  cases column E w j <;> cases column E w k <;> cases column E v j <;> cases column E v k <;> rfl

theorem split (E : Q → Q → Bool) (w : List Q) (j k : Q) :
    effect E w j k = parity (fun i => xor (E j i) (E k i)) w := by
  induction w with
  | nil => rfl
  | cons i w ih =>
    rw [← List.singleton_append, plus, ih]
    simp [effect,column,parity]

theorem gauge (E : Q → Q → Bool) (w v : List Q) :
    effect E w = effect E v ↔ ∃ b : Bool, ∀ j, column E w j = xor (column E v j) b := by
  constructor
  · intro h
    by_cases a : Nonempty Q
    · obtain ⟨a⟩ := a
      refine ⟨xor (column E w a) (column E v a),fun j => ?_⟩
      have e := congrFun (congrFun h j) a
      unfold effect at e
      revert e
      cases column E w j <;> cases column E v j <;> cases column E w a <;> cases column E v a <;> decide
    exact ⟨false,fun j => (a ⟨j⟩).elim⟩
  · rintro ⟨b,h⟩
    funext j k
    unfold effect
    rw [h,h]
    cases b <;> cases column E v j <;> cases column E v k <;> rfl

theorem anchor_iff (E : Q → Q → Bool) (a : Q) (w v : List Q) :
    effect E w = effect E v ↔ offset E a w = offset E a v := by
  have chain (u : List Q) (j k : Q) :
      effect E u j k = xor (offset E a u j) (offset E a u k) := by
    unfold offset effect
    cases column E u j <;> cases column E u k <;> cases column E u a <;> rfl
  exact ⟨fun h => by unfold offset; rw [h],
    fun h => by funext j k; rw [chain w,chain v,h]⟩

variable {M : Machine Q S} {s : S}
theorem observed (st : Stable M s) (co : Coherent M s) (w : List Q) (j k : Q) :
    diff M (go M s w) j k = xor (diff M s j k) (effect (outer M s) w j k) := by
  rw [first,first M s,st,Triangle.sum st co,split,Bool.xor_assoc]

theorem two (st : Stable M s) (co : Coherent M s) (w v : List Q) :
    (∀ j k, diff M (go M s w) j k = diff M (go M s v) j k) ↔
    effect (outer M s) w = effect (outer M s) v := by
  constructor
  · intro h
    funext j k
    have e := h j k
    rw [observed st co,observed st co] at e
    exact Bool.xor_right_inj.mp e
  · intro h j k
    rw [observed st co,observed st co,h]

theorem future (st : Stable M s) (co : Coherent M s) (w v : List Q) :
    Record.Same M (go M s w) (go M s v) ↔ effect (outer M s) w = effect (outer M s) v := by
  constructor
  · intro h
    exact (two st co w v).mp fun j k => h [j,k] [] j k [] rfl
  · intro h _ u i j _ _
    rw [← Return.append,← Return.append,observed st co,observed st co,plus,plus,h]

theorem diagnostic (st : Stable M s) (co : Coherent M s) (a : Q) (w v : List Q) :
    Record.Same M (go M s w) (go M s v) ↔
    ∀ j, diff M (go M s w) j a = diff M (go M s v) j a := by
  rw [future st co,anchor_iff _ a]
  constructor
  · intro h j
    rw [observed st co,observed st co]
    exact congrArg (xor _) (congrFun h j)
  · intro h
    funext j
    have e := h j
    rw [observed st co,observed st co] at e
    exact Bool.xor_right_inj.mp e

/-- The quantity that survives common continuations. -/
def gap (E : Q → Q → Bool) (w v : List Q) := effect E (w ++ v)

theorem read_gap (st : Stable M s) (co : Coherent M s) (w v : List Q) (i j : Q) :
    gap (outer M s) w v i j = xor (diff M (go M s w) i j) (diff M (go M s v) i j) := by
  rw [gap,plus,observed st co,observed st co]
  cases diff M s i j <;> cases effect (outer M s) w i j <;> cases effect (outer M s) v i j <;> rfl

theorem conserve (E : Q → Q → Bool) (w v a b : List Q) :
    gap E (w ++ a) (v ++ b) = gap E w v ↔ effect E a = effect E b := by
  have bit (j k : Q) : gap E (w ++ a) (v ++ b) j k = gap E w v j k ↔
      effect E a j k = effect E b j k := by
    unfold gap
    rw [plus,plus,plus,plus]
    cases effect E w j k <;> cases effect E v j k <;> cases effect E a j k <;> cases effect E b j k <;> decide
  exact ⟨fun h => by funext j k; exact (bit j k).mp (by rw [h]),
    fun h => by funext j k; exact (bit j k).mpr (by rw [h])⟩

def Observable (M : Machine Q S) (s : S) (f : List Q → List Q → V) : Prop :=
  ∀ w v a b, Record.Same M (go M s w) (go M s a) →
    Record.Same M (go M s v) (go M s b) → f w v = f a b

theorem universal (st : Stable M s) (co : Coherent M s) (f : List Q → List Q → V) :
    (Observable M s f ∧ ∀ w v a, f (w ++ a) (v ++ a) = f w v) ↔
    ∃ g : (Q → Q → Bool) → V, ∀ w v, f w v = g (gap (outer M s) w v) := by
  let E := outer M s
  classical
  constructor
  · rintro ⟨obs,move⟩
    let repr (d : Q → Q → Bool) :=
      if h : ∃ u, effect E u = d then Classical.choose h else []
    have rep (w : List Q) : effect E (repr (effect E w)) = effect E w := by
      have a : ∃ u, effect E u = effect E w := ⟨w,rfl⟩
      unfold repr
      rw [dite_eq_left a]
      exact Classical.choose_spec a
    refine ⟨fun d => f (repr d) [],fun w v => ?_⟩
    rw [← move w v v]
    apply obs
    · exact (future st co _ _).mpr (rep (w ++ v)).symm
    · exact Triangle.replay st co v
  · rintro ⟨g,h⟩
    constructor
    · intro w v a b p q
      have x := (future st co _ _).mp p
      have y := (future st co _ _).mp q
      rw [h,h]
      apply congrArg g
      funext j k
      rw [gap,gap,plus,plus,x,y]
    · intro w v a
      rw [h,h,(conserve _ _ _ _ _).mpr rfl]

end ChangeQuestion.Factor
#print axioms ChangeQuestion.Factor.add
#print axioms ChangeQuestion.Factor.plus
#print axioms ChangeQuestion.Factor.split
#print axioms ChangeQuestion.Factor.gauge
#print axioms ChangeQuestion.Factor.anchor_iff
#print axioms ChangeQuestion.Factor.observed
#print axioms ChangeQuestion.Factor.two
#print axioms ChangeQuestion.Factor.future
#print axioms ChangeQuestion.Factor.diagnostic
#print axioms ChangeQuestion.Factor.read_gap
#print axioms ChangeQuestion.Factor.conserve
#print axioms ChangeQuestion.Factor.universal
