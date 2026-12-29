import Origin

/-! Four fourth-power experiments, given cyclic return. All products
in the experiments fire. No carrying assumption is used to close the table. -/
namespace BareReturn
open TwoIsForced TwoIsForced.Reading
set_option autoImplicit false

variable (R : Reading)

def Round := ∀ s t, R.m s ≠ R.m t → R.op t (R.op s t) = s
def Four (s t : R.S) := R.op (R.op (R.op (R.op s t) t) t) t = s
def Probes := Four R R.X R.Y ∧ Four R R.Y R.X ∧
              Four R R.Y (R.op R.X R.Y) ∧ Four R R.X (R.op R.Y R.X)
def Table := ∀ (i j : M), i ≠ j → ∀ (a b : Bool),
    R.op (val R i a) (val R j b) = val R (third i j) ((a ^^ b) ^^ sign i j)

variable {R}
theorem changes {s t : R.S} (o : R.m s ≠ R.m t) : R.m (R.op s t) ≠ R.m t := by
  rw [R.m_op s t o]
  exact (third_ne o).2.1

theorem same_double (h : Round R) {s t : R.S} (o : R.m s ≠ R.m t) (q : Four R s t) :
    R.op (R.op s t) t = R.op t (R.op t s) := by
  have k := h _ _ (changes (changes (changes o)))
  unfold Four at q
  rw [q] at k
  rw [k,h _ _ (changes (changes o))]

theorem close (h : Round R) (test : Probes R) : Table R := by
  obtain ⟨q1,q2,q3,q4⟩ := test
  have diff {i j : M} (o : i ≠ j) (a b : Bool) : R.m (val R i a) ≠ R.m (val R j b) := by
    rw [m_val,m_val]; exact o
  have rotate {i j : M} (o : i ≠ j) (a b : Bool) {w : R.S}
      (eq : R.op (val R i a) (val R j b) = w) :
      R.op (val R j b) w = val R i a := by rw [← eq]; exact h _ _ (diff o a b)
  have xy : R.op (val R .x false) (val R .y false) = val R .z false := rfl
  have yx : R.op (val R .y false) (val R .x false) = val R .z true := rfl
  have yz := rotate (by decide) false false xy
  have zx := rotate (by decide) false false yz
  have xZ := rotate (by decide) false false yx
  have Zy := rotate (by decide) false true xZ
  have zy : R.op (val R .z false) (val R .y false) = val R .x true := rfl
  have xz : R.op (val R .x false) (val R .z false) = val R .y true := rfl
  have yX := rotate (by decide) false false zy
  have Xz := rotate (by decide) false true yX
  have zY := rotate (by decide) false false xz
  have Yx := rotate (by decide) false true zY
  have yZ : R.op (val R .y false) (val R .z true) = val R .x true :=
    (same_double h (diff (by decide : M.x ≠ .y) false false) q1).symm
  have ZX := rotate (by decide) false true yZ
  have Xy := rotate (by decide) true true ZX
  have Zx : R.op (val R .z true) (val R .x false) = val R .y true :=
    same_double h (diff (by decide : M.y ≠ .x) false false) q2
  have xY := rotate (by decide) true false Zx
  have YZ := rotate (by decide) false true xY
  have zX : R.op (val R .z false) (val R .x true) = val R .y true := by
    have k := same_double h (diff (by decide : M.y ≠ .z) false false) q3
    rw [yz,xz,zy] at k
    exact k.symm
  have XY := rotate (by decide) false true zX
  have Yz := rotate (by decide) true true XY
  have ZY : R.op (val R .z true) (val R .y true) = val R .x true := by
    have k := same_double h (diff (by decide : M.x ≠ .z) false true) q4
    rw [xZ,yZ,Zx] at k
    exact k.symm
  have YX := rotate (by decide) true true ZY
  have XZ := rotate (by decide) true true YX
  intro i j o a b
  cases i <;> cases j <;> first | exact absurd rfl o | (cases a <;> cases b <;> assumption)

/-- Round already entails two-sided maker recovery. -/
theorem recover (h : Round R) (s t u : R.S)
    (a : R.m s ≠ R.m t) (b : R.m s ≠ R.m u) :
    (R.op s t = R.op s u → t = u) ∧ (R.op t s = R.op u s → t = u) := by
  have rotate (x : R.S) (k : R.m s ≠ R.m x) : R.op (R.op s x) s = x := by
    have p := h _ _ (Ne.symm (changes k))
    rw [h s x k] at p
    exact p
  constructor
  · intro e
    rw [← rotate t a,e,rotate u b]
  · intro e
    rw [← h t s a.symm,e,h u s b.symm]

#print axioms changes
#print axioms same_double
#print axioms close
#print axioms recover
end BareReturn
