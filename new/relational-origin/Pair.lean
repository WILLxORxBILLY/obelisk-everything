import Std
namespace Pair

-- Displacements are in a totally silent space. Qv is its inclusion.
structure Port (V L : Type) where
  B : V → V → Bool
  add : V → V → V
  Q : L → V
  linear : ∀ u v x, B (add u v) x = (B u x ^^ B v x)
  sym : ∀ v w, B v w = B w v
  silent : ∀ s t, B (Q s) (Q t) = false

variable {V L : Type} (P : Port V L)
theorem cross (x y : V) (s t : L) :
    (P.B (P.add x (P.Q s)) (P.add y (P.Q t)) ^^ P.B x y) =
      (P.B (P.Q s) y ^^ P.B (P.Q t) x) := by
  rw [P.linear, P.sym x, P.linear, P.sym y x, P.sym (P.Q s), P.linear, P.silent,
    P.sym y (P.Q s)]
  cases P.B x y <;> cases P.B (P.Q s) y <;> cases P.B (P.Q t) x <;> decide

-- Variables in order 000,100,010,110,001,101,011,111. t is a common bin count.
def Uniform (a b c d e f g h t : Int) : Prop :=
  (a+e=t ∧ b+f=t ∧ c+g=t ∧ d+h=t) ∧
  (a+b=t ∧ c+d=t ∧ e+f=t ∧ g+h=t) ∧
  (a+h=t ∧ b+g=t ∧ c+f=t ∧ d+e=t)

theorem all_weights (a b c d e f g h t : Int) :
    Uniform a b c d e f g h t ↔
      a=d ∧ a=f ∧ a=g ∧ b=c ∧ b=e ∧ b=h ∧ a+b=t := by
  unfold Uniform
  omega

-- The signed parity contrast of the ordered pair counts.
theorem square (e o : Nat) :
    (e*e + o*o : Int) - ((e:Int)*o + (o:Int)*e) = ((e:Int)-o)*((e:Int)-o) := by
  simp only [Int.sub_mul, Int.mul_sub]
  omega

-- At k=2 every nonempty set of probe columns reduces to these possibilities.
def first (u v _w : Bool) := (u,v)
def second (_u v w : Bool) := (v,w)
def third (u v w : Bool) := (u ^^ v,v ^^ w)
def parity (u v w : Bool) := (u ^^ v ^^ w)

theorem involutions : ∀ u v w : Bool,
    first u v (!w) = first u v w ∧ second (!u) v w = second u v w ∧
    third (!u) (!v) (!w) = third u v w ∧
    parity u v (!w) ≠ parity u v w ∧ parity (!u) v w ≠ parity u v w ∧
    parity (!u) (!v) (!w) ≠ parity u v w := by decide

#print axioms cross
#print axioms all_weights
#print axioms square
#print axioms involutions
end Pair
