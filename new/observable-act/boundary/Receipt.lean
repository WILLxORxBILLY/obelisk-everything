import Std
set_option maxHeartbeats 16000000
set_option maxRecDepth 12000

/- Original actor subspace. Bits 0,1,2,3 are A,B,C,D coefficients.
   x is the vector of the four current evaluations against X.
   No actuator or receipt bit is assumed in these definitions. -/
namespace Receipt
abbrev V := BitVec 4

def dot (u v : V) : Bool :=
  let t := u &&& v
  (t.getLsbD 0 ^^ t.getLsbD 1) ^^ (t.getLsbD 2 ^^ t.getLsbD 3)
def row (u : V) : V := if dot u 15 then u ^^^ 15 else u
def b (u v : V) : Bool := dot (row u) v
def turn (a w : V) : V := if b a w then w ^^^ a else w
def advance (a x : V) : V := if dot x a then x ^^^ row a else x
def mark (w : V) : Bool :=
  let a := w.getLsbD 0
  let b' := w.getLsbD 1
  let c := w.getLsbD 2
  let d := w.getLsbD 3
  (((a ^^ b') && (a ^^ c)) ^^ (d && (a ^^ b' ^^ c))) ^^ (b' ^^ c ^^ d)

theorem incidence (a x w : V) :
    dot (advance a x) (turn a w) = dot x w := by
  decide +revert

theorem polar (a w : V) :
    mark (a ^^^ w) = (mark a ^^ mark w ^^ b a w) := by
  decide +revert

theorem ovoid (a w : V) (ha : a ≠ 0) (hw : w ≠ 0) (hne : a ≠ w)
    (h : mark a = false) (k : mark w = false) : b a w = true := by
  decide +revert

theorem paid (a w : V) (h : mark a = true) : mark (turn a w) = mark w := by
  decide +revert

theorem stationary (x a w : V) (h : mark a = false) (nz : a ≠ 0)
    (hx : dot x a = false) (hw : mark w = false) (hot : dot x w = true) :
    advance a x = x ∧ turn a w ≠ w ∧ mark (turn a w) = true := by
  decide +revert

-- seen is a ghost used by the theorem. The enabledness check reads mark w.
inductive Path : V → V → Bool → Prop where
  | start : Path 5 14 false
  | ordinary {x w seen a} : Path x w seen → mark a = true →
      Path (advance a x) (turn a w) seen
  | silent {x w seen a} : Path x w seen → mark a = false → a ≠ 0 →
      dot x a = false → mark w = false → Path (advance a x) (turn a w) true

theorem exact {x w seen} (p : Path x w seen) :
    dot x w = true ∧ mark w = seen := by
  induction p with
  | start => decide
  | ordinary p ha ih => exact ⟨(incidence ..).trans ih.1, (paid _ _ ha).trans ih.2⟩
  | silent p ha hn hx hw ih =>
      exact ⟨(incidence ..).trans ih.1,(stationary _ _ _ ha hn hx hw ih.1).2.2⟩

theorem noSecond {x w} (p : Path x w true) : mark w ≠ false := by
  rw [(exact p).2]; decide

#print axioms incidence
#print axioms polar
#print axioms ovoid
#print axioms paid
#print axioms stationary
#print axioms exact
#print axioms noSecond
end Receipt
