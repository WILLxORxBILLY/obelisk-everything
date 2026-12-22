import Observation
set_option autoImplicit false
namespace Models
abbrev Phase := Fin 4
abbrev Cell := Bool × Phase
abbrev PairCode := Bool × Bool × Phase

def low (p : Phase) := decide (p.val % 2 = 1)
def high (p : Phase) := decide (p.val ≥ 2)
def turn (t : Cell) : Cell := (t.1, t.2 + 1)
def zero : Cell := (false, 0)
def localB (a b : Cell) :=
  high a.2 ^^ high b.2 ^^ (a.1 && low b.2) ^^ (low a.2 && b.1)
def full (a b p q : Cell) := localB a p ^^ localB b q

def pack (a b : Cell) : PairCode := (a.1,b.1,a.2+b.2)
def cross (a b : PairCode) :=
  (a.1 && !b.1 && b.2.1 && !a.2.1) || (a.2.1 && !b.2.1 && b.1 && !a.1)
def joint (a b : PairCode) :=
  high a.2.2 ^^ high b.2.2 ^^ ((a.1 || a.2.1) && low b.2.2) ^^
    (low a.2.2 && (b.1 || b.2.1)) ^^ cross a b
def shared (a b p q : Cell) := joint (pack a b) (pack p q)

theorem sym_diag (a b : PairCode) :
    joint a b = joint b a ∧ joint a a = false := by
  revert a b
  simp only [PairCode,Prod.forall]
  decide +kernel

theorem origin_laws (a b : Cell) :
    full a zero b zero = localB a b ∧ full zero a zero b = localB a b ∧
    shared a zero b zero = localB a b ∧ shared zero a zero b = localB a b := by
  revert a b
  simp only [Cell,Prod.forall]
  decide +kernel

def swap (a : PairCode) : PairCode := (a.2.1,a.1,a.2.2)
def negate (a : PairCode) : PairCode := (a.1,a.2.1,a.2.2+2)
theorem sym_sign (a b : PairCode) :
    joint (swap a) (swap b) = joint a b ∧ joint (negate a) b = !joint a b := by
  revert a b
  simp only [PairCode,Prod.forall]
  decide +kernel

theorem separates (a b : PairCode) (eq : ∀ s, joint a s = joint b s) : a = b := by
  have discr (u v : PairCode) :
      joint u (false,false,0) = joint v (false,false,0) →
      joint u (false,false,1) = joint v (false,false,1) →
      joint u (true,true,0) = joint v (true,true,0) →
      joint u (true,false,0) = joint v (true,false,0) →
      joint u (false,true,0) = joint v (false,true,0) → u = v := by
    revert u v
    simp only [PairCode,Prod.forall]
    decide +kernel
  exact discr a b (eq _) (eq _) (eq _) (eq _) (eq _)

theorem exact (a b c d : Cell) :
    (∀ p q, shared a b p q = shared c d p q) ↔ pack a b = pack c d := by
  constructor
  · intro h
    apply separates
    rintro ⟨x,y,p⟩
    simpa only [shared,pack,Fin.add_zero] using h (x,p) (y,0)
  · intro h p q
    unfold shared
    rw [h]

theorem hidden (a b p q : Cell) :
    shared (turn a) b p q = shared a (turn b) p q := by
  have e : pack (turn a) b = pack a (turn b) := by
    revert a b
    simp only [Cell,PairCode,Prod.forall]
    decide +kernel
  unfold shared
  rw [e]

theorem visible (a b : Cell) :
    ∃ p q, full (turn a) b p q ≠ full a (turn b) p q := by
  have witness (x y : Cell) :
      full (turn x) y zero zero ≠ full x (turn y) zero zero ∨
      full (turn x) y (true,0) zero ≠ full x (turn y) (true,0) zero := by
    revert x y
    simp only [Cell,Prod.forall]
    decide +kernel
  rcases witness a b with h|h
  · exact ⟨_,_,h⟩
  · exact ⟨_,_,h⟩

theorem cost (a b : Cell) :
    (shared a (turn b) (turn a) (turn b) = localB a (turn a)) ↔
    (shared (turn a) b (turn (turn a)) b ≠ localB (turn a) (turn (turn a))) := by
  revert a b
  simp only [Cell,Prod.forall]
  decide +kernel

end Models
#print axioms Models.sym_diag
#print axioms Models.origin_laws
#print axioms Models.sym_sign
#print axioms Models.separates
#print axioms Models.exact
#print axioms Models.hidden
#print axioms Models.visible
#print axioms Models.cost
