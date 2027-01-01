import Std

namespace Join
structure Space (V : Type) where
  add : V → V → V
  B : V → V → Bool
  sym : ∀ x y, B x y = B y x
  alt : ∀ x, B x x = false
  lin : ∀ x y z, B (add x y) z = (B x z ^^ B y z)
  comm : ∀ x y, add x y = add y x
  assoc : ∀ x y z, add (add x y) z = add x (add y z)
  cancel : ∀ x y, add (add x y) y = x
variable {V : Type} (s : Space V)
def T (x y : V) := if s.B x y then s.add x y else y
def P (x y : V) (zero : V) := if s.B x y then s.add x y else zero

theorem flipped (x y z : V) : s.B x (s.add y z) = (s.B x y ^^ s.B x z) := by
  rw [s.sym,s.lin,s.sym y,s.sym z]

theorem edge (x y : V) : T s x y = T s y x ↔ s.B x y = true ∨ x = y := by
  cases h : s.B x y
  · simp [T,s.sym y x,h,eq_comm]
  · simp [T,s.sym y x,h,s.comm x y]

def openTest (x y z : V) := T s (T s x y) z = T s x (T s y z)
def triangleTest (x y z : V) := T s (T s x y) (T s z y) = T s x z

theorem distinctSum {x y : V} (h : s.B x y = true) : s.add x y ≠ y := by
  intro e
  have b := congrArg (fun u => s.B u y) e
  simp [s.lin,h,s.alt] at b

theorem bothLive {x y z : V} (p : s.B x y = true) (q : s.B y z = true) :
    (openTest s x y z ↔ s.B x z = false) ∧
    (triangleTest s x y z ↔ s.B x z = true) := by
  have r : s.B z y = true := by rw [s.sym,q]
  have d := distinctSum s q
  have ct : s.add (s.add x y) (s.add z y) = s.add x z := by
    rw [s.assoc, s.comm z y, ← s.assoc y]
    rw [s.comm (s.add y y) z, ← s.assoc z,s.cancel]
  have eq : s.add (s.add x y) (s.add y z) = s.add x z := by rw [s.comm y z,ct]
  cases h : s.B x z <;>
    simp [openTest,triangleTest,T,p,q,r,s.lin,flipped,s.alt,h,s.assoc x y z,eq,s.comm z y,d,Ne.symm d]

theorem liveOrEqual {x y z : V}
    (a : T s x y = T s y x) (b : T s y z = T s z y)
    (c : openTest s x y z ∨ triangleTest s x y z) :
    (s.B x y = true ∧ s.B y z = true) ∨ (x=y ∧ y=z) := by
  rw [edge] at a b
  rcases a with p|rfl <;> rcases b with q|rfl
  · exact .inl ⟨p,q⟩
  · have d := distinctSum s (x:=y) (y:=x) (by rw [s.sym,p])
    rw [s.comm y x] at d
    rcases c with c|c <;>
      simp [openTest,triangleTest,T,p,s.alt,s.lin,s.cancel,Ne.symm d] at c
  · have d := distinctSum s q
    have r : s.B z x = true := by rw [s.sym,q]
    have f : s.add x (s.add x z) = z := by
      rw [s.comm x (s.add x z),s.comm x z,s.cancel]
    rcases c with c|c <;>
      simp [openTest,triangleTest,T,q,r,s.alt,flipped,s.comm z x,f,d,Ne.symm d] at c
  · exact .inr ⟨rfl,rfl⟩

-- A rank-one Boolean function cannot vanish on all three of u,v,u+v
-- if the alternating cross term is nonzero.
theorem polar (a b c d : Bool) (x : (a && c) = false) (y : (b && d) = false)
    (z : ((a ^^ b) && (c ^^ d)) = false) : ((a && d) ^^ (b && c)) = false := by
  revert x y z
  cases a <;> cases b <;> cases c <;> cases d <;> decide

inductive Tree (I : Type) where
| leaf (i : I)
| node (l r : Tree I)
variable {I : Type} (zero : V) (v : I → V)
def raw : Tree I → V
| .leaf i => v i
| .node x y => s.add (raw x) (raw y)
def actual : Tree I → V
| .leaf i => v i
| .node x y => P s (actual x) (actual y) zero
def success : Tree I → Bool
| .leaf _ => true
| .node x y => success x && success y && s.B (raw s v x) (raw s v y)
theorem absorbing (h : ∀ x, s.B zero x = false) (t : Tree I) :
    actual s zero v t = if success s v t then raw s v t else zero := by
  induction t with
  | leaf i => rfl
  | node l r hl hr =>
    have z : ∀ x, s.B x zero = false := fun x => by rw [s.sym,h]
    cases p : success s v l <;> cases q : success s v r <;>
      simp [actual,success,raw,hl,hr,p,q,P,h,z]

theorem terminal (h : ∀ x, s.B zero x = false) (l r : Tree I) :
    s.B (actual s zero v l) (actual s zero v r) = success s v (.node l r) := by
  have z : ∀ x, s.B x zero = false := fun x => by rw [s.sym,h]
  rw [absorbing s zero v h,absorbing s zero v h]
  cases p : success s v l <;> cases q : success s v r <;> simp [success,p,q,h,z]

#print axioms edge
#print axioms bothLive
#print axioms liveOrEqual
#print axioms polar
#print axioms absorbing
#print axioms terminal
end Join
