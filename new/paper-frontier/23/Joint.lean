import Std

namespace Joint
set_option autoImplicit false
set_option maxHeartbeats 3000000

-- Abstract sign rephasing. The sign of the empty product is zero.
variable {V : Type} (add : V → V → V) (zero : V)
    (eta : V → V → Bool) (F : V → V) (eps : V → Bool)
def total : List V → V
  | [] => zero
  | x :: xs => add x (total xs)
def phase : List V → Bool
  | [] => false
  | x :: xs => eta x (total add zero xs) ^^ phase xs
def signs : List V → Bool
  | [] => false
  | x :: xs => eps x ^^ signs xs

theorem mapTotal (h : F zero = zero) (g : ∀ x y, F (add x y) = add (F x) (F y))
    (xs : List V) :
    total add zero (xs.map F) = F (total add zero xs) := by
  induction xs with
  | nil => exact h.symm
  | cons x xs ih => simp only [List.map_cons,total,ih,g]

theorem telescope (h : F zero = zero) (g : ∀ x y, F (add x y) = add (F x) (F y))
    (e : eps zero = false)
    (c : ∀ x y, eps (add x y) = (eps x ^^ eps y ^^ eta x y ^^ eta (F x) (F y)))
    (xs : List V) :
    (signs eps xs ^^ phase add zero eta xs ^^ phase add zero eta (xs.map F))
    = eps (total add zero xs) := by
  induction xs with
  | nil => simpa [total,signs,phase] using e.symm
  | cons x xs ih =>
    simp only [List.map_cons,total,signs,phase,mapTotal add zero F h g]
    rw [c,← ih]
    generalize signs eps xs = a
    generalize eps x = b
    generalize phase add zero eta xs = d
    generalize phase add zero eta (List.map F xs) = f
    generalize eta x (total add zero xs) = i
    generalize eta (F x) (F (total add zero xs)) = j
    revert a b d f i j
    decide +kernel

-- Parity of the cross determinant from the even-lattice constraint.
theorem wedge (a b c d : Int)
    (ha : a = 1 ∨ a = -1) (hb : b = 1 ∨ b = -1)
    (hc : c = 1 ∨ c = -1) (hd : d = 1 ∨ d = -1)
    (even : (a+b+c+d)%4 = 0) : a*d-b*c = 0 := by
  rcases ha with rfl|rfl <;> rcases hb with rfl|rfl <;>
    rcases hc with rfl|rfl <;> rcases hd with rfl|rfl <;> first | rfl | contradiction | omega

-- Exchange of the two roots under an involutive shear negates the wedge.
theorem killed (a b t : Int) (inv : a*b=1) (fix : -(a*b)*t=t) : t=0 := by
  rw [inv] at fix
  omega

-- Three two-point orbits suffice. Every character kills some involution.
theorem klein (a b : Bool) : a = false ∨ b = false ∨ (a ^^ b) = false := by
  revert a b
  decide +kernel

-- Compressed mass bookkeeping. No exact coarse protocol may use the zero block.
theorem exactGrade (a b c n : Nat) (tot : a+b+c=n)
    (perfect : a*348364016 + (b+c)*348364800 = n*348364800) :
    a=0 := by omega

theorem thresholds (m : Nat) (hm : 2 ≤ m) :
    min (2*(m/2)+1) (2*((m-1)/2)+2) = m ∧
    2*(m/2)+1 = m + (1-m%2) := by omega

theorem numbers :
    (348364800 - 348364016 = 28*28) ∧
    (348364016 + 120^2*2903040 + 135^2*2580480 + 784 = 89181388800) ∧
    (135*2580480 = 120*2903040) ∧
    (348364800*256=89181388800) ∧ (28+7*(-4:Int)=0) := by decide +kernel

-- Tight window counting with a lex-minimal shortest representative.
theorem extend (p l x y : Nat) (hp : 6 ≤ p) (hl : p+1+(p-1-x) ≤ l)
    (hy : 2 ≤ y) : 19 < p+l+x+y+1 := by omega

theorem tight (l x y f : Nat) (lo : 3 ≤ x) (hi : x ≤ 4)
    (hy : 2 ≤ y) (hl : 6+(4-x) ≤ l) (hf : 1 ≤ f)
    (cap : 5+l+x+y+1+f ≤ 19) :
    l=10-x ∧ y=2 ∧ f=1 := by omega

theorem isolate (b c d e : Nat) (h : 4+b+c+d+e ≤ 9)
    (hb : 1 ≤ b) (hc : 1 ≤ c) (hd : 1 ≤ d) (he : 1 ≤ e) :
    b ≤ 2 ∧ c ≤ 2 ∧ d ≤ 2 ∧ e ≤ 2 := by omega

#print axioms telescope
#print axioms wedge
#print axioms exactGrade
#print axioms thresholds
#print axioms tight
end Joint
