import Factor
import Realize

/-! A question record has two boundaries. We distinguish the first
comparison across a cut from comparisons wholly inside the future.
Retaining the raw answers has an additional, exactly measurable cost. -/
namespace ChangeQuestion.Layer
open Return Triangle Factor Realize
set_option autoImplicit false
variable {Q S : Type} {M : Machine Q S} {s : S}

def x (M : Machine Q S) (r : Q) (p : S) (j : Q) := last M p j r
def h (M : Machine Q S) (r : Q) (p : S) (j : Q) := xor (M.answer j p) (x M r p j)
def frame (M : Machine Q S) (r : Q) (p : S) := (x M r p,h M r p)

theorem path (st : Stable M s) (co : Coherent M s) (r : Q) (w : List Q) (j : Q) :
    x M r (go M s w) j = xor (x M r s j) (effect (outer M s) w j r) := by
  rw [x,x,Triangle.sum st co,Factor.split]

theorem x_iff (st : Stable M s) (co : Coherent M s) (r : Q) (w v : List Q) :
    x M r (go M s w) = x M r (go M s v) ↔ Record.Same M (go M s w) (go M s v) := by
  rw [future st co,anchor_iff _ r]
  constructor
  · intro e
    funext j
    have a := congrFun e j
    rw [path st co,path st co] at a
    exact Bool.xor_right_inj.mp a
  · intro e
    funext j
    rw [path st co,path st co]
    exact congrArg (xor _) (congrFun e j)

theorem coding (co : Coherent M s) (r : Q) (w : List Q) (i j : Q) :
    last M (go M s w) i j = xor (x M r (go M s w) i) (x M r (go M s w) j) := by
  obtain ⟨g,e⟩ := (binary_iff _).mp (co w)
  rw [x,x,e,e,e]
  cases g i <;> cases g j <;> cases g r <;> rfl

/-- Reading one more question j across the cut after i. -/
theorem seam (st : Stable M s) (co : Coherent M s) (w : List Q) (i j : Q) :
    diff M (go M s w) i j =
      xor (last M (go M s (w ++ [i])) i j) (skew (outer M s) i j) := by
  rw [advance st co,Realize.diagonal st co,first,st,skew,Bool.false_xor]
  generalize last M (go M s w) i j = a
  cases a <;> cases outer M s i j <;> cases outer M s j i <;> rfl

theorem transition (st : Stable M s) (co : Coherent M s) (r : Q) (w : List Q) (i j : Q) :
    h M r (go M s (w ++ [i])) j =
    xor (h M r (go M s w) i) (xor (skew (outer M s) i j) (outer M s r i)) := by
  have a := seam st co w i j
  rw [coding co r] at a
  have b : x M r (go M s (w ++ [i])) i =
      xor (x M r (go M s w) i) (outer M s r i) := by
    rw [x,x,advance st co,Realize.diagonal st co,Bool.false_xor]
  rw [b,diff] at a
  have e : M.answer j (go M s (w ++ [i])) = M.answer j (M.step i (go M s w)) := by
    rw [Return.append,go,go]
  rw [← e] at a
  unfold h
  generalize M.answer i (go M s w) = c at *
  generalize M.answer j (go M s (w ++ [i])) = d at *
  generalize x M r (go M s w) i = f at *
  generalize x M r (go M s (w ++ [i])) j = g at *
  generalize skew (outer M s) i j = k at *
  generalize outer M s r i = z at *
  revert a
  cases c <;> cases d <;> cases f <;> cases g <;> cases k <;> cases z <;> decide

def dbl (w : List Q) (i : Q) := (w ++ [i]) ++ [i]

theorem double_h (st : Stable M s) (co : Coherent M s) (r : Q) (w : List Q) (i j : Q) :
    h M r (go M s (dbl w i)) j =
      xor (h M r (go M s w) i) (skew (outer M s) i j) := by
  rw [dbl,transition st co,transition st co,skew_diag,Bool.false_xor]
  generalize h M r (go M s w) i = b
  cases b <;> cases skew (outer M s) i j <;> cases outer M s r i <;> rfl

theorem double_x (st : Stable M s) (co : Coherent M s) (r : Q) (w : List Q) (i : Q) :
    x M r (go M s (dbl w i)) = x M r (go M s w) :=
  (x_iff st co r _ _).mpr (twice_same st co w i)

/-- In the two trials ii and iijjkk ii the observable future agrees,
but an odd triangle complements every raw answer. -/
theorem cycle (st : Stable M s) (co : Coherent M s) (r : Q) (w : List Q) (i j k : Q)
    (bad : xor (skew (outer M s) i j) (skew (outer M s) j k) ≠ skew (outer M s) i k) :
    let a := go M s (dbl w i)
    let b := go M s (dbl (dbl (dbl (dbl w i) j) k) i)
    x M r a = x M r b ∧ ∀ t, h M r b t = !(h M r a t) := by
  dsimp only
  constructor
  · simp only [double_x st co]
  · intro t
    simp only [double_h st co,skew_symm _ k i]
    generalize h M r (go M s w) i = u
    generalize skew (outer M s) i t = v
    generalize skew (outer M s) i j = a at *
    generalize skew (outer M s) j k = b at *
    generalize skew (outer M s) i k = c at *
    revert bad
    cases a <;> cases b <;> cases c <;> cases u <;> cases v <;> decide

/-- Equal frames are exactly equality of all future raw answers. -/
def Raw (M : Machine Q S) (p t : S) := ∀ w i, M.answer i (go M p w) = M.answer i (go M t w)

theorem raw_iff (st : Stable M s) (co : Coherent M s) (r : Q) (w v : List Q) :
    Raw M (go M s w) (go M s v) ↔ frame M r (go M s w) = frame M r (go M s v) := by
  rw [frame,frame,Prod.mk.injEq]
  constructor
  · intro all
    have eq : x M r (go M s w) = x M r (go M s v) := by
      funext j
      unfold x last diff
      exact congr (congrArg xor (all [j] r)) (all [j,r] j)
    exact ⟨eq, funext fun j => by rw [h,h,eq]; exact congrArg (fun b => xor b _) (all [] j)⟩
  · rintro ⟨a,b⟩
    have same := (x_iff st co r w v).mp a
    intro u
    cases u with
    | nil =>
      intro j
      have eq := congrFun b j
      rw [h,h,a] at eq
      exact Bool.xor_left_inj.mp eq
    | cons i u =>
      intro j
      have start : M.answer i (go M s w) = M.answer i (go M s v) := by
        have eq := congrFun b i
        rw [h,h,a] at eq
        exact Bool.xor_left_inj.mp eq
      have lift (p t : S) (v : List Q) (same : Record.Same M p t)
          (q : Q) (e : M.answer q p = M.answer q t) :
          ∀ j, M.answer j (go M p (q::v)) = M.answer j (go M t (q::v)) := by
        induction v generalizing p t q with
        | nil =>
          intro j
          have eq := same [q,j] [] q j [] rfl
          simp only [diff,go,e] at eq
          exact Bool.xor_right_inj.mp eq
        | cons m v ih =>
          have eq := same [q,m] [] q m [] rfl
          simp only [diff,go,e] at eq
          exact ih (M.step q p) (M.step q t) (Record.stable M same [q]) m
            (Bool.xor_right_inj.mp eq)
      exact lift _ _ u same i start j

end ChangeQuestion.Layer
#print axioms ChangeQuestion.Layer.path
#print axioms ChangeQuestion.Layer.x_iff
#print axioms ChangeQuestion.Layer.coding
#print axioms ChangeQuestion.Layer.seam
#print axioms ChangeQuestion.Layer.transition
#print axioms ChangeQuestion.Layer.double_h
#print axioms ChangeQuestion.Layer.double_x
#print axioms ChangeQuestion.Layer.cycle
#print axioms ChangeQuestion.Layer.raw_iff
