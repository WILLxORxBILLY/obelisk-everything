import Std

namespace Obelisk.BinarySign

def exchange (cell : Bool × Bool) : Bool × Bool := (!cell.1, cell.2)
def conditional (cell : Bool × Bool) : Bool × Bool :=
  (cell.1, cell.2 ^^ cell.1)

def crossing (z x : Bool) : Bool :=
  let e := if x then exchange (false,false) else (false,false)
  let l := if z then conditional e else e
  let s := if z then conditional (false,false) else (false,false)
  let r := if x then exchange s else s
  l.2 ^^ r.2

theorem fourMoves (cell : Bool × Bool) :
    exchange (conditional (exchange (conditional cell))) = (cell.1,!cell.2) := by
  obtain ⟨p,m⟩ := cell
  cases p <;> cases m <;> decide

theorem crossing_eq_and (z x : Bool) : crossing z x = (z && x) := by
  cases z <;> cases x <;> decide

def choose (test yes no : Bool) : Bool := no ^^ crossing test (yes ^^ no)

theorem choose_eq (test yes no : Bool) : choose test yes no = (if test then yes else no) := by
  cases test <;> cases yes <;> cases no <;> decide

abbrev Mask (n : Nat) := Fin n → Bool
def xor {n : Nat} (a b : Mask n) : Mask n := fun i => a i ^^ b i

def dot : {n : Nat} → Mask n → Mask n → Bool
  | 0, _, _ => false
  | _+1,a,b => crossing (a 0) (b 0) ^^ dot (fun i => a i.succ) (fun i => b i.succ)

theorem crossing_right (z x y : Bool) :
    crossing z (x ^^ y) = (crossing z x ^^ crossing z y) := by
  cases z <;> cases x <;> cases y <;> decide

theorem xor_shuffle (a b c d : Bool) :
    ((a ^^ b) ^^ (c ^^ d)) = ((a ^^ c) ^^ (b ^^ d)) := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem dot_right {n : Nat} (z x y : Mask n) :
    dot z (xor x y) = (dot z x ^^ dot z y) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [dot, xor]
    rw [crossing_right]
    rw [show (fun i : Fin n => x i.succ ^^ y i.succ) =
      xor (fun i => x i.succ) (fun i => y i.succ) from rfl, ih]
    exact xor_shuffle _ _ _ _

theorem crossing_symm (z x : Bool) : crossing z x = crossing x z := by
  cases z <;> cases x <;> decide

theorem dot_symm {n : Nat} (a b : Mask n) : dot a b = dot b a := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [dot]
    rw [crossing_symm (a 0) (b 0), ih]

theorem dot_left {n : Nat} (a b z : Mask n) :
    dot (xor a b) z = (dot a z ^^ dot b z) := by
  rw [dot_symm (xor a b) z, dot_right, dot_symm z a, dot_symm z b]

def phase (b : Bool) : Fin 4 := if b then 2 else 0

theorem phase_xor (a b : Bool) : phase (a ^^ b) = phase a + phase b := by
  cases a <;> cases b <;> decide

structure Word (n : Nat) where
  x : Mask n
  z : Mask n
  p : Fin 4

def Word.mul {n : Nat} (left right : Word n) : Word n :=
  ⟨xor left.x right.x,xor left.z right.z,left.p + right.p + phase (dot left.z right.x)⟩

def Word.act {n : Nat} (w : Word n) (input : Mask n) (p : Fin 4) : Mask n × Fin 4 :=
  (xor w.x input, w.p + phase (dot w.z input) + p)

theorem xor_assoc' (a b c : Bool) : ((a ^^ b) ^^ c) = (a ^^ (b ^^ c)) := by
  cases a <;> cases b <;> cases c <;> decide

theorem finite_phase (p q r a b c : Fin 4) :
    (p + q + a) + (b + c) + r = p + (a + b) + (q + c + r) := by
  apply Fin.ext
  simp only [Fin.val_add]
  omega

theorem compiled_action {n : Nat} (a b : Word n) (input : Mask n) (p : Fin 4) :
    (a.mul b).act input p = a.act (b.act input p).1 (b.act input p).2 := by
  apply Prod.ext
  · funext i
    exact xor_assoc' _ _ _
  · simp only [Word.act, Word.mul, dot_right, dot_left, phase_xor]
    exact finite_phase _ _ _ _ _ _

theorem finite_assoc (p q r a b c : Fin 4) :
    p + q + a + r + (b + c) = p + (q + r + c) + (a + b) := by
  apply Fin.ext
  simp only [Fin.val_add]
  omega

theorem grouping {n : Nat} (a b c : Word n) : (a.mul b).mul c = a.mul (b.mul c) := by
  have hx : xor (xor a.x b.x) c.x = xor a.x (xor b.x c.x) := by
    funext i
    exact xor_assoc' _ _ _
  have hz : xor (xor a.z b.z) c.z = xor a.z (xor b.z c.z) := by
    funext i
    exact xor_assoc' _ _ _
  simp only [Word.mul, dot_left, dot_right, phase_xor, hx, hz]
  congr 1
  exact finite_assoc _ _ _ _ _ _

#print axioms fourMoves
#print axioms compiled_action
#print axioms grouping
#print axioms choose_eq

end Obelisk.BinarySign
