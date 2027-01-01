import Std
namespace Factor
variable {S : Type} [Mul S]

-- Right product on a positive hit. Pure rejection on a miss.
structure Law (S : Type) [Mul S] where
  hit : S → S → Bool
  sym : ∀ a b, hit a b = hit b a
  alt : ∀ a, hit a a = false
  sum : ∀ a b c, hit a (b*c) = (hit a b ^^ hit a c)
  quiet : ∀ a b, hit a b = false → a*b = b*a
  assoc : ∀ x y z : S, (x*y)*z = x*(y*z)

variable (p : Law S)
def act (a x : S) := if p.hit a x then x*a else x
def run (l r : S) (w : List S) : S × S := w.foldl
  (fun u a => (act p a u.1, act p a u.2)) (l,r)
def applyWord (x : S) (w : List S) := w.foldl (fun y a => act p a y) x
def effective (x : S) : List S → Prop
  | [] => True
  | a::w => p.hit a x = true ∧ effective (x*a) w

theorem one {l r a : S} (h : p.hit a (l*r) = true) :
    (p.hit a l = true ∧ p.hit a r = false) ∨
    (p.hit a l = false ∧ p.hit a r = true) := by
  rw [p.sum] at h
  cases e : p.hit a l <;> cases f : p.hit a r <;> simp_all

theorem factor {l r a : S} (h : p.hit a (l*r) = true) :
    act p a l * act p a r = (l*r)*a := by
  rcases one p h with ⟨hl,hr⟩ | ⟨hl,hr⟩
  · simp only [act,hl,hr,if_true,Bool.false_eq_true,if_false]
    rw [p.assoc,p.quiet a r hr,p.assoc]
  · simp [act,hl,hr,p.assoc]

theorem common (a l r : S) :
    p.hit (act p a l) (act p a r) = p.hit l r := by
  have left : ∀ b c, p.hit (b*a) c = (p.hit b c ^^ p.hit a c) := by
    intro b c
    rw [p.sym,p.sum,p.sym c b,p.sym c a]
  have ar : p.hit a (r*a) = p.hit a r := by simp [p.sum,p.alt]
  cases hl : p.hit a l <;> cases hr : p.hit a r <;>
    simp [act,hl,hr,left,ar,p.sum,p.alt,p.sym l a]

theorem whole (w : List S) (l r : S) (h : effective p (l*r) w) :
    (run p l r w).1 = applyWord p l w ∧
    (run p l r w).1 * (run p l r w).2 = applyWord p (l*r) w ∧
    p.hit (run p l r w).1 (run p l r w).2 = p.hit l r := by
  induction w generalizing l r with
  | nil => exact ⟨rfl,rfl,rfl⟩
  | cons a w ih =>
    obtain ⟨ha,hw⟩ := h
    have f := factor p ha
    have u := ih (act p a l) (act p a r) (by rw [f]; exact hw)
    rw [f,common] at u
    have e : act p a (l*r) = (l*r)*a := by simp [act,ha]
    rw [← e] at u
    exact u

-- An actor that hits both factors would falsely fire on a logical miss.
def guarded (l r : Bool) : Bool × Bool :=
  let c := l && r
  (l ^^ c, r ^^ c)

theorem exclusive (l r : Bool) :
    guarded l r = if l ^^ r then (l,r) else (false,false) := by
  cases l <;> cases r <;> decide

theorem nonlinear :
    ¬ ∃ c a b : Bool, ∀ x y, (guarded x y).1 = (c ^^ (a && x) ^^ (b && y)) := by
  decide

-- Payload-only apparatus that admits all effective calls and makes
-- zero physical hits on every miss. A common hub and a parked marker
-- then have identical rail codes. Exchanging them is unobservable.
theorem noParkedRead {I R : Type} (code : I → R) (hub leaf : I)
    (silent : code hub = code leaf) (read : R → Bool)
    (distinguish : read (code hub) ≠ read (code leaf)) : False :=
  distinguish (congrArg read silent)

-- Unique nonconstant binary factors on a transitive occupied block,
-- on an unmarked vacant block, and at a single marked vacancy.
-- Each row is reduced modulo complement by setting occupied to zero.
def column (free mark : Bool) : Bool × Bool := (free,mark)
theorem forcedSplit (f₁ m₁ f₂ m₂ : Bool)
    (hitFree : (f₁ ^^ f₂) = true) (hitMark : (m₁ ^^ m₂) = true)
    (keepsMark : (f₁ != m₁ || f₂ != m₂) = true) :
    ((column f₁ m₁ = (false,true) ∧ column f₂ m₂ = (true,false)) ∨
    (column f₁ m₁ = (true,false) ∧ column f₂ m₂ = (false,true))) := by
  cases f₁ <;> cases m₁ <;> cases f₂ <;> cases m₂ <;> simp_all [column]

#print axioms forcedSplit
#print axioms one
#print axioms factor
#print axioms common
#print axioms whole
#print axioms exclusive
#print axioms nonlinear
end Factor

namespace Exchange
-- The four relevant readers. s is the accumulated central phase of a
-- positive subword, written in ascending normal order. r tracks the
-- parities of retained letters. The initial rail is an arbitrary prefix.
structure Row where
  a : Bool
  b : Bool
  c : Bool
  d : Bool
  deriving DecidableEq, Repr

def step (i : Nat) (z : Row × Row × Bool) : Row × Row × Bool :=
  let (h,r,s) := z
  match i with
  | 1 => if h.a then (⟨true,!h.b,!h.c,!h.d⟩,⟨!r.a,r.b,r.c,r.d⟩,s ^^ r.b ^^ r.c ^^ r.d) else z
  | 2 => if h.b then (⟨!h.a,true,!h.c,!h.d⟩,⟨r.a,!r.b,r.c,r.d⟩,s ^^ r.c ^^ r.d) else z
  | 3 => if h.c then (⟨!h.a,!h.b,true,!h.d⟩,⟨r.a,r.b,!r.c,r.d⟩,s ^^ r.d) else z
  | _ => if h.d then (⟨!h.a,!h.b,!h.c,true⟩,⟨r.a,r.b,r.c,!r.d⟩,s) else z

def tour := [1,3,2,1,3,2,1,4,2,1,4,2]
def init (x y : Bool) : Row × Row × Bool :=
  (⟨x,y,false,false⟩,⟨false,false,false,false⟩,false)
theorem hidden : ∀ x y : Bool, tour.foldl (fun z i => step i z) (init x y) = init x y := by
  decide
theorem moved : tour.foldl (fun k i => if k == 0 then i else if k == i then 0 else k) 0 = 3 := by
  decide

#print axioms hidden
#print axioms moved
end Exchange
