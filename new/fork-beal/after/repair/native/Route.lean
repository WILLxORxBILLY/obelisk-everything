import Init
set_option autoImplicit false
namespace PrefixRouter

def flip (a b : Bool) := a && !b

/-- Forward and inverse both use the swap bit computed on the original slots. -/
def slot (a b i : Bool) := i ^^ flip a b

theorem inverse (a b i : Bool) : slot a b (slot a b i) = i := by
  cases a <;> cases b <;> cases i <;> rfl

def atSlot (a b i : Bool) := if i then b else a

theorem sortedPair (a b i : Bool) :
    atSlot a b (slot a b i) = atSlot (a && b) (a || b) i := by
  cases a <;> cases b <;> cases i <;> rfl

/-- Evacuating one half is possible precisely when both positions never leak together.
    Here leakage means omission zero. -/
theorem clearHalf {X : Type} (g : X → Bool → Bool) :
    (∀ x, g x (slot (g x false) (g x true) true) = true) ↔
    (∀ x, g x false = true ∨ g x true = true) := by
  apply forall_congr'
  intro x
  have lift : ∀ i, g x i = atSlot (g x false) (g x true) i := by intro i; cases i <;> rfl
  rw [lift (slot _ _ _)]
  rw [sortedPair]
  exact Iff.of_eq (Bool.or_eq_true _ _)

theorem routeLoss :
    (false && true, false || true) = (true && false, true || false) ∧
    flip false true ≠ flip true false := by decide

abbrev Four := Bool × Bool × Bool × Bool

def comparePair (x y : Bool) := (x && y, x || y)

def network (a b c d : Bool) : Four :=
  let (r,s) := comparePair a b
  let (t,u) := comparePair c d
  let (i,j) := comparePair r t
  let (k,l) := comparePair s u
  let (m,n) := comparePair k j
  (i,m,n,l)

def bank (a b c d : Bool) : Four :=
  let p := a ^^ ((a ^^ b) && (a ^^ c))
  let q := d && (a ^^ b ^^ c)
  let low := a ^^ b ^^ c ^^ d
  let mid := p ^^ q
  let high := p && q
  let cubic := low && mid
  (high, cubic ^^ high, mid ^^ high, low ^^ mid ^^ cubic ^^ high)

def ones (a b c d : Bool) := a.toNat + b.toNat + c.toNat + d.toNat

def threshold (n : Nat) : Four :=
  (decide (4 ≤ n), decide (3 ≤ n), decide (2 ≤ n), decide (1 ≤ n))

theorem equivalent (a b c d : Bool) : bank a b c d = network a b c d := by
  cases a <;> cases b <;> cases c <;> cases d <;> rfl

theorem sorted (a b c d : Bool) : network a b c d = threshold (ones a b c d) := by
  cases a <;> cases b <;> cases c <;> cases d <;> rfl

/-- The central two slots are clear of any colour occurring at most once. -/
theorem middleClear (a b c d z : Bool)
    (h : ones (a == z) (b == z) (c == z) (d == z) ≤ 1) :
    (network a b c d).2.1 ≠ z ∧ (network a b c d).2.2.1 ≠ z := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases z <;>
    first | decide | exact False.elim (by revert h; decide)

def det (u v : Bool × Bool) := (u.1 && v.2) ^^ (u.2 && v.1)

/-- Pair coefficients of one product of affine forms cannot all be one. -/
theorem polar :
    ∀ u v w z : Bool × Bool,
      ¬ (det u v ∧ det u w ∧ det u z ∧ det v w ∧ det v z ∧ det w z) := by
  rintro ⟨a,b⟩ ⟨c,d⟩ ⟨e,f⟩ ⟨g,h⟩
  revert a b c d e f g h
  decide


theorem capacity (counts : List Nat) (e : Nat) :
    counts.sum ≤ counts.length * e + (counts.map (fun n => n - e)).sum := by
  induction counts with
  | nil => simp
  | cons a l ih =>
    simp only [List.sum_cons, List.length_cons, List.map_cons, Nat.succ_mul]
    omega

theorem certificate (counts : List Nat) (e B J : Nat)
    (detected : min B (counts.length * e + J) < counts.sum) :
    ¬ (counts.sum ≤ B ∧ (counts.map (fun n => n - e)).sum ≤ J) := by
  have h := capacity counts e
  omega

#print axioms capacity
#print axioms certificate
#print axioms inverse
#print axioms sortedPair
#print axioms clearHalf
#print axioms routeLoss
#print axioms equivalent
#print axioms sorted
#print axioms middleClear
#print axioms polar
end PrefixRouter
