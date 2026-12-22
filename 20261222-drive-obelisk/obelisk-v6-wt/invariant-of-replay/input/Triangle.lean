import Record

/-! Everything here is expressed in successive disagreement bits.
The point of departure for a trial is any prefix from one fixed start.
No state bound, reference representation, or return assumption occurs
in the proof of restoration. -/
namespace ChangeQuestion.Triangle
open Return
set_option autoImplicit false
variable {Q S T : Type} (M : Machine Q S)

/-- In the experiment i j i, the second change. -/
def last (s : S) (i j : Q) := diff M (M.step i s) j i
/-- In the same experiment, the disagreement of the two outer answers. -/
def outer (s : S) (i j : Q) := xor (diff M s i j) (last M s i j)

def Binary (c : Q → Q → Bool) : Prop :=
  ∀ i j k, xor (c i j) (c j k) = c i k

def Coherent (s : S) := ∀ u, Binary (last M (go M s u))
def Stable (s : S) := ∀ u i j, outer M (go M s u) i j = outer M s i j

theorem binary_iff (c : Q → Q → Bool) :
    Binary c ↔ ∃ b : Q → Bool, ∀ i j, c i j = xor (b i) (b j) := by
  constructor
  · intro h
    by_cases ne : Nonempty Q
    · let r := Classical.choice ne
      refine ⟨c r,fun i j => ?_⟩
      have a := h r i j
      revert a
      cases c r i <;> cases c r j <;> cases c i j <;> decide
    exact ⟨fun _ => false,fun i => (ne ⟨i⟩).elim⟩
  · rintro ⟨b,h⟩ i j k
    rw [h,h,h]
    cases b i <;> cases b j <;> cases b k <;> rfl

theorem first (s : S) (i j : Q) : diff M s i j = xor (outer M s i j) (last M s i j) := by
  unfold outer
  cases diff M s i j <;> cases last M s i j <;> rfl

theorem anchor (s : S) (i j : Q) :
    last M (M.step i s) j i = xor (last M s i j) (outer M (M.step i s) j i) := by
  unfold outer
  change _ = xor (diff M (M.step i s) j i) _
  cases diff M (M.step i s) j i <;> cases last M (M.step i s) j i <;> rfl

private theorem cancel (x y z t : Bool) :
    xor (xor x z) (xor y t) = xor (xor x y) (xor z t) := by
  cases x <;> cases y <;> cases z <;> cases t <;> rfl

variable {M} {s : S}
theorem advance (st : Stable M s) (co : Coherent M s) (u : List Q) (i j k : Q) :
    last M (go M s (u ++ [i])) j k =
    xor (last M (go M s u) j k) (xor (outer M s j i) (outer M s k i)) := by
  have line (r : Q) : last M (go M s (u ++ [i])) r i =
      xor (last M (go M s u) i r) (outer M s r i) := by
    rw [← st (u ++ [i]) r i,Return.append,go,go,anchor]
  have after := co (u ++ [i])
  have before := co u
  obtain ⟨b,h⟩ := (binary_iff _).mp after
  obtain ⟨c,g⟩ := (binary_iff _).mp before
  have split : last M (go M s (u ++ [i])) j k =
      xor (last M (go M s (u ++ [i])) j i) (last M (go M s (u ++ [i])) k i) := by
    rw [h,h,h]
    cases b i <;> cases b j <;> cases b k <;> rfl
  rw [split,line,line,cancel,g,g,g]
  cases c i <;> cases c j <;> cases c k <;> rfl

/-- Equal question parities give the same complete future. -/
def parity (f : Q → Bool) : List Q → Bool
  | [] => false
  | i::v => xor (f i) (parity f v)

theorem sum (st : Stable M s) (co : Coherent M s) (w : List Q) (j k : Q) :
    last M (go M s w) j k = xor (last M s j k)
      (parity (fun i => xor (outer M s j i) (outer M s k i)) w) := by
  let f := fun i => xor (outer M s j i) (outer M s k i)
  have aux (v u : List Q) : last M (go M s (u ++ v)) j k =
      xor (last M (go M s u) j k) (parity f v) := by
    induction v generalizing u with
    | nil => simp [parity]
    | cons i v ih =>
      rw [show u ++ i::v = (u ++ [i]) ++ v by simp,ih,advance st co,parity]
      exact Bool.xor_assoc _ _ _
  simpa [go,f] using aux w []

theorem parity_append (f : Q → Bool) (w v : List Q) :
    parity f (w ++ v) = xor (parity f w) (parity f v) := by
  induction w with
  | nil => simp [parity]
  | cons i w ih => rw [List.cons_append,parity,parity,ih,Bool.xor_assoc]

theorem parity_reverse (f : Q → Bool) (w : List Q) : parity f w.reverse = parity f w := by
  induction w with
  | nil => rfl
  | cons i w ih => simp [parity_append,ih,parity,Bool.xor_comm]

theorem same (st : Stable M s) (co : Coherent M s) (w v : List Q)
    (eq : ∀ f : Q → Bool, parity f w = parity f v) :
    Record.Same M (go M s w) (go M s v) := by
  intro a u i j r _
  rw [← Return.append,← Return.append,first,first M (go M s (v ++ u)),
    st,st,sum st co,sum st co,parity_append,parity_append,eq]

theorem replay (st : Stable M s) (co : Coherent M s) (w : List Q) :
    Record.Same M (go M s (w ++ w)) s := by
  apply same st co (w ++ w) []
  intro f
  simp [parity_append,parity]

theorem restore (st : Stable M s) (co : Coherent M s) (w : List Q) :
    Record.Same M (go M s (w ++ w.reverse)) s := by
  apply same st co (w ++ w.reverse) []
  intro f
  simp [parity_append,parity_reverse,parity]

theorem back (st : Stable M s) (co : Coherent M s) : Record.Back M s :=
  fun w => ⟨w.reverse,restore st co w⟩

theorem shared (st : Stable M s) (co : Coherent M s) (B : Machine Q T) (pool : List T)
    (closed : ∀ q c, c ∈ pool → B.step q c ∈ pool)
    (fits : ∀ w, ∃ c ∈ pool, Agrees M B s c w) :
    ∃ c ∈ pool, ∀ w, Agrees M B s c w :=
  Record.shared M B s pool (back st co) closed fits

end ChangeQuestion.Triangle
#print axioms ChangeQuestion.Triangle.binary_iff
#print axioms ChangeQuestion.Triangle.first
#print axioms ChangeQuestion.Triangle.anchor
#print axioms ChangeQuestion.Triangle.advance
#print axioms ChangeQuestion.Triangle.sum
#print axioms ChangeQuestion.Triangle.parity_append
#print axioms ChangeQuestion.Triangle.parity_reverse
#print axioms ChangeQuestion.Triangle.same
#print axioms ChangeQuestion.Triangle.replay
#print axioms ChangeQuestion.Triangle.restore
#print axioms ChangeQuestion.Triangle.back
#print axioms ChangeQuestion.Triangle.shared
