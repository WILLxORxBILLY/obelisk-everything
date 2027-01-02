import Std
namespace Contact
-- tau translates the target by the live actor. f is its preserved comparison.
variable {V : Type} (tau : V → V) (f : V → Bool)
def sense (s : V × Bool) : V × Bool := (s.1, s.2 ^^ f s.1)
def write (s : V × Bool) : V × Bool := (if s.2 then tau s.1 else s.1, s.2)

theorem borrow (inv : ∀ x, tau (tau x) = x) (same : ∀ x, f (tau x) = f x)
    (x : V) (b : Bool) :
    write tau (sense f (write tau (sense f (x,b)))) =
      ((if f x then tau x else x),b) := by
  cases b <;> cases e : f x <;> simp [write, sense, same, inv, e]

theorem converse (h : ∀ x b, write tau (sense f (write tau (sense f (x,b)))) =
    ((if f x then tau x else x),b)) (x : V) : f (tau x) = f x := by
  have z := congrArg Prod.snd (h x (!f x))
  cases e : f x <;> simp [write,sense,e] at z <;> exact z

def wheel (a b z : Bool) := z ^^ (a && b)
theorem contact (a b z : Bool) : wheel a b (wheel a b z) = z := by decide +revert
theorem invariantPair (a b x y : Bool) :
    ((a && (y ^^ b)) ^^ (b && (x ^^ a))) = ((a && y) ^^ (b && x)) := by decide +revert
theorem physical (q : Fin 4) (e : Bool) :
  (((q.val + e.toNat) % 4) % 2 == 1) = ((q.val % 2 == 1) ^^ e) := by decide +revert
theorem twiceAround (q n : Nat) (h : n%2=0) : (q+n+n)%4=q%4 := by omega

def rows := [22,41,73,134,97,146,148,104]
def cols := [1,2,64,128,20,73,40,146]
def dot (x y : Nat) :=
  (List.range 8).foldl (fun b i => b ^^ (x.testBit i && y.testBit i)) false
def bank (x y : Nat) :=
  (List.range 8).foldl (fun b i => b ^^ (x.testBit i && dot rows[i]! y)) false
set_option maxHeartbeats 3000000
theorem basis (i j : Fin 8) :
    bank cols[i.val]! cols[j.val]! = ((i.val ^^^ 1) == j.val) := by decide +revert
#print axioms borrow
#print axioms converse
#print axioms contact
#print axioms invariantPair
#print axioms physical
#print axioms twiceAround
#print axioms basis
end Contact

namespace PairOnly
variable {V : Type} (f : V → Bool) (change : V → V)
-- In pivot coordinates z is one bit, r is the tail. change XORs the fixed actor tail.
def fan (s : Bool × V) := (s.1, if s.1 then change s.2 else s.2)
def middle (s : Bool × V) := (s.1 ^^ f s.2, s.2)
theorem conjugate (invol : ∀ x, change (change x) = x) (b : Bool) (r : V) :
   fan change (middle f (fan change (b,r))) =
     let d := f (if b then change r else r)
     (b ^^ d, if d then change r else r) := by
  cases b <;> simp [fan,middle] <;> split <;> simp_all

-- Contribution of a paired coordinate, for either nonpivot actor choice.
theorem contribution (a b x y z : Bool) :
    ((a && (y ^^ (z && b))) ^^ (b && (x ^^ (z && a)))) =
      ((a && y) ^^ (b && x)) := by decide +revert
theorem atPivot (b y z : Bool) :
   (y ^^ (z && b)) = (y ^^ (b && z)) := by decide +revert
#print axioms conjugate
#print axioms contribution
#print axioms atPivot
end PairOnly
