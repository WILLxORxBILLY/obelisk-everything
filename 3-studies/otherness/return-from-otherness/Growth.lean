import Order

/-! A symmetric distinction table with no distinguished vertex, silent
vertex, named orientation or private register. Neighborhood inclusion
recovers a successor relation from the table. One permissible dynamics
uses that relation on a positive answer. -/
namespace ChangeQuestion.Growth
open ChangeQuestion.Return ChangeQuestion.Order
set_option autoImplicit false

abbrev S := Bool × Int
def D (p q : S) : Bool := decide (p.1 ≠ q.1 ∧ 0 ≤ p.2 + q.2)
def next (p : S) : S := (p.1,p.2+1)
def witness (p : S) : S := (!p.1,-p.2)
def extend (p t : S) : Prop := ∀ r, D r p = true → D r t = true
def lt (p t : S) := extend p t ∧ ¬ extend t p
def cover (p t : S) := lt p t ∧ ∀ u, lt p u → lt u t → False

theorem distinction (p q : S) : D p p = false ∧ D p q = D q p ∧ D (witness p) p = true := by
  simp [D,witness,ne_comm,Int.add_comm]; omega

theorem inclusion (p t : S) : extend p t ↔ p.1 = t.1 ∧ p.2 ≤ t.2 := by
  constructor
  · intro h
    have e := h (witness p) (distinction p p).2.2
    simp only [D,witness] at e
    grind
  · intro h r
    simp only [D,decide_eq_true_eq]
    grind

theorem strict (p t : S) : lt p t ↔ p.1 = t.1 ∧ p.2 < t.2 := by
  rw [lt,inclusion,inclusion]
  grind

/-- The update uses only the unique cover in the order of answer sets. -/
theorem definable (p t : S) : cover p t ↔ t = next p := by
  constructor
  · rintro ⟨l,no⟩
    rw [strict] at l
    have gap := no (next p) ((strict ..).mpr ⟨rfl,by simp [next]; omega⟩)
    rw [strict] at gap
    apply Prod.ext <;> simp only [next] at * <;> grind
  · rintro rfl
    refine ⟨(strict ..).mpr ⟨rfl,by simp [next]; omega⟩,?_⟩
    intro u a b
    rw [strict] at a b
    simp only [next] at b
    omega

def machine : Machine S S where
  answer := D
  step q p := if D q p then next p else p

theorem rule (q p t : S) :
    machine.step q p = t ↔
      (D q p = true ∧ cover p t) ∨ (D q p = false ∧ t = p) := by
  rw [definable]
  cases e : D q p <;> simp [machine,e] <;> exact eq_comm

theorem repeatable (q p : S) : D q (machine.step q p) = D q p := by
  change D q (if D q p then next p else p) = _
  split
  · rename_i e
    exact ((inclusion p (next p)).mpr ⟨rfl,by simp [next]; omega⟩ q e).trans e.symm
  · rfl

theorem respects (g : Symmetry D) (p t : S) :
    extend (g.act p) (g.act t) ↔ extend p t := by
  constructor
  · intro h r e
    have a := h (g.act r) (by rw [g.keep]; exact e)
    rwa [g.keep] at a
  · intro h r
    rw [← g.right r,g.keep,g.keep]
    exact h _

theorem natural (g : Symmetry D) (p : S) : next (g.act p) = g.act (next p) := by
  have move (s t : S) : lt (g.act s) (g.act t) ↔ lt s t := by
    rw [lt,lt,respects,respects]
  apply Eq.symm
  apply (definable _ _).mp
  obtain ⟨a,b⟩ := (definable p (next p)).mpr rfl
  refine ⟨(move ..).mpr a,?_⟩
  intro u
  rw [← g.right u,move,move]
  exact b _

theorem equivariant (g : Symmetry D) (q p : S) :
    machine.step (g.act q) (g.act p) = g.act (machine.step q p) := by
  simp only [machine,g.keep,natural]
  split <;> rfl

/-- Translation on one shore goes with opposite translation on the other. -/
def slide (b : Bool) (n : Int) (p : S) : S :=
  (p.1, if p.1 = b then p.2+n else p.2-n)
def shift (b : Bool) (n : Int) : Symmetry D where
  act := slide b n
  undo := slide b (-n)
  left p := by apply Prod.ext <;> simp [slide] <;> split <;> omega
  right p := by apply Prod.ext <;> simp [slide] <;> split <;> omega
  keep p q := by
    rcases p with ⟨i,r⟩
    rcases q with ⟨j,s⟩
    cases i <;> cases j <;> cases b <;> simp [D,slide] <;> omega

def flip : Symmetry D where
  act p := (!p.1,p.2)
  undo p := (!p.1,p.2)
  left p := by simp
  right p := by simp
  keep p q := by simp [D]

theorem homogeneous (p t : S) : ∃ g : Symmetry D, g.act p = t := by
  by_cases e : p.1 = t.1
  · exact ⟨shift p.1 (t.2-p.2),by apply Prod.ext <;> simp [shift,slide,e] <;> omega⟩
  · refine ⟨(shift t.1 (t.2-p.2)).comp flip,?_⟩
    have f : (!p.1) = t.1 := by grind
    apply Prod.ext <;> simp only [Symmetry.comp,flip,shift,slide,f,ite_true] <;> omega

theorem forward (p : S) (w : List S) : extend p (go machine p w) := by
  induction w generalizing p with
  | nil => exact fun _ e => e
  | cons q w ih =>
    have one : extend p (machine.step q p) := by
      rw [inclusion]
      simp only [machine,next]
      split <;> simp <;> omega
    exact fun r e => ih _ r (one r e)

/-- Separate any two states using only an adjacent disagreement.
Choose an opening question silent on both, then a distinguishing column. -/
theorem separated (p t : S) (agree : ∀ q r, diff machine p q r = diff machine t q r) :
    p = t := by
  let q : S := (false, -max p.2 t.2 - 1)
  have ep : D q p = false := by simp [D,q]; omega
  have et : D q t = false := by simp [D,q]; omega
  have eq (r : S) : D r p = D r t := by
    simpa [diff,machine,ep,et] using agree q r
  have a := (inclusion p t).mp (fun r h => (eq r).symm.trans h)
  have b := (inclusion t p).mp (fun r h => (eq r).trans h)
  exact Prod.ext a.1 (by omega)

/-- One positive comparison excludes return forever. One fixed two-letter
test, chosen before the continuation, detects all these failures. -/
theorem loss (p : S) (w : List S) :
    let t := go machine p (witness p :: w)
    lt p t ∧ diff machine p p (witness (next p)) = false ∧
      diff machine t p (witness (next p)) = true := by
  let t := go machine p (witness p :: w)
  have e : t = go machine (next p) w := by simp [t,go,machine,(distinction p p).2.2]
  have inc : extend (next p) t := by rw [e]; exact forward _ _
  have a := (inclusion ..).mp inc
  have st : lt p t := (strict ..).mpr ⟨a.1,by simp only [next] at a; omega⟩
  have b : D p t = false := by simp [D,← (strict ..).mp st |>.1]
  have c : D (witness (next p)) p = false := by simp [D,witness,next]; omega
  have d := inc _ (distinction (next p) (next p)).2.2
  exact ⟨st,by simp [diff,machine,(distinction p p).1,c],
    by change diff machine t _ _ = _; simp [diff,machine,b,d]⟩

theorem no_return (p : S) : ¬ Returns machine p ∧
    ¬ (∀ w, ∃ v, ∀ u, Agrees machine machine p (go machine p (w ++ v)) u) := by
  constructor
  · intro h
    obtain ⟨v,e⟩ := h [witness p]
    have a := (strict ..).mp (loss p v).1
    change go machine p (witness p :: v) = p at e
    rw [e] at a
    omega
  · intro h
    obtain ⟨v,a⟩ := h [witness p]
    have e := a [p,witness (next p)] [] p (witness (next p)) [] rfl
    change diff machine p p (witness (next p)) = diff machine (go machine p (witness p :: v)) p (witness (next p)) at e
    rw [(loss p v).2.1,(loss p v).2.2] at e
    contradiction

end ChangeQuestion.Growth
#print axioms ChangeQuestion.Growth.distinction
#print axioms ChangeQuestion.Growth.inclusion
#print axioms ChangeQuestion.Growth.definable
#print axioms ChangeQuestion.Growth.rule
#print axioms ChangeQuestion.Growth.repeatable
#print axioms ChangeQuestion.Growth.equivariant
#print axioms ChangeQuestion.Growth.homogeneous
#print axioms ChangeQuestion.Growth.separated
#print axioms ChangeQuestion.Growth.loss
#print axioms ChangeQuestion.Growth.no_return
