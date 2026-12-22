import Init
namespace Fusion
def rephase {V : Type} (c : V → V → Bool) (q : V → Bool) (mul : V → V → V)
    (x y : V) := ((c x y ^^ q x) ^^ q y) ^^ q (mul x y)

theorem cancelGauge (a b i j k : Bool) :
    ((((a ^^ i) ^^ j) ^^ k) ^^ (((b ^^ j) ^^ i) ^^ k)) = (a ^^ b) := by
  cases a <;> cases b <;> cases i <;> cases j <;> cases k <;> rfl

theorem invariant {V : Type} (c : V → V → Bool) (q : V → Bool) (mul : V → V → V)
    (h : ∀ x y, mul x y = mul y x) (x y : V) :
    (rephase c q mul x y ^^ rephase c q mul y x) = (c x y ^^ c y x) := by
  unfold rephase
  rw [h y x]
  exact cancelGauge _ _ _ _ _

def dot : List (Bool × Bool) → Bool
  | [] => false
  | (a,b)::t => (a && b) ^^ dot t

def parity : List (Bool × Bool) → Bool
  | [] => false
  | (a,_)::t => a ^^ parity t

def compressed (u : Bool) : List (Bool × Bool) → Bool
  | [] => false
  | (a,b)::t => (a && (b ^^ u)) ^^ compressed u t

theorem coordinate (a b u c d : Bool) :
    ((a && (b ^^ u)) ^^ (c ^^ (d && u))) = (((a && b) ^^ c) ^^ ((a ^^ d) && u)) := by
  cases a <;> cases b <;> cases u <;> cases c <;> cases d <;> rfl

theorem removeLast (u : Bool) (l : List (Bool × Bool)) :
    compressed u l = (dot l ^^ (parity l && u)) := by
  induction l with
  | nil => cases u <;> rfl
  | cons a t ih =>
    cases a with
    | mk x y =>
      rw [compressed,ih,dot,parity]
      exact coordinate x y u _ _

theorem costTransfer (s m : Nat) (h : 2*m ≤ s+s) : m ≤ s := by omega

end Fusion
#print axioms Fusion.cancelGauge
#print axioms Fusion.invariant
#print axioms Fusion.coordinate
#print axioms Fusion.removeLast
#print axioms Fusion.costTransfer
