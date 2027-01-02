import Std
namespace Flag

structure State where
  h : Bool
  r : Bool
  s : Bool
  t : Bool
  deriving Repr, DecidableEq

def good (p : State) : Prop :=
  if p.h then p.r = false ∧ (p.s || p.t) = true
  else p.t = false ∧ (p.s = true → p.r = true)
def seen (p : State) : Bool := p.h ^^ p.r
def start (x y w : Bool) : State := ⟨x || y,w,x,y⟩
def advance (p : State) (u q r : Bool) : State :=
  ⟨seen p || u, r, p.t ^^ q, p.s⟩

theorem base (x y z w : Bool) (eq : (x || y) = (z && !w)) :
    good (start x y w) ∧ seen (start x y w) = (x || y || z || w) := by
  cases x <;> cases y <;> cases z <;> cases w <;> simp_all [start,good,seen]

theorem step (p : State) (u q r : Bool) (ok : good p)
    (eq : (seen p || u) = ((p.h ^^ q) && !r)) :
    good (advance p u q r) ∧ seen (advance p u q r) = (seen p || u || q || r) := by
  obtain ⟨h,w,s,t⟩ := p
  cases h <;> cases w <;> cases s <;> cases t <;> cases u <;> cases q <;> cases r <;>
    simp_all [good,advance,seen]

structure Row where
  u : Bool
  q : Bool
  r : Bool

def agree (p : State) : List Row → Prop
  | [] => True
  | a::tail => (seen p || a.u) = ((p.h ^^ a.q) && !a.r) ∧
      agree (advance p a.u a.q a.r) tail
def run (p : State) : List Row → State
  | [] => p
  | a::tail => run (advance p a.u a.q a.r) tail
def anyBit : List Row → Bool
  | [] => false
  | a::tail => a.u || a.q || a.r || anyBit tail

theorem cascade (p : State) (l : List Row) (ok : good p) (eq : agree p l) :
    good (run p l) ∧ seen (run p l) = (seen p || anyBit l) := by
  induction l generalizing p with
  | nil => simp [anyBit,run,ok]
  | cons a l ih =>
    rw [agree] at eq
    have H := step p a.u a.q a.r ok eq.1
    have R := ih _ H.1 eq.2
    exact ⟨R.1, by rw [run, R.2,H.2,anyBit]; simp only [Bool.or_assoc]⟩

def delta (p : State) (v : Bool) : Bool :=
  let X := seen p
  let Y := p.t ^^ p.r
  (((X ^^ p.s) && Y) ^^ p.s ^^ Y) ^^ ((X && (Y ^^ v)) ^^ v)

theorem finish (p : State) (v : Bool) (ok : good p) :
    delta p v = (seen p || v) := by
  obtain ⟨h,w,s,t⟩ := p
  cases h <;> cases w <;> cases s <;> cases t <;> cases v <;>
    simp_all [good,delta,seen]

theorem separation (x y z w v : Bool) (l : List Row)
    (eq : (x || y) = (z && !w)) (matching : agree (start x y w) l) :
    delta (run (start x y w) l) v = (x || y || z || w || anyBit l || v) := by
  have b := base x y z w eq
  have h := cascade _ _ b.1 matching
  rw [finish _ v h.1,h.2,b.2]
end Flag
#print axioms Flag.cascade
#print axioms Flag.separation
