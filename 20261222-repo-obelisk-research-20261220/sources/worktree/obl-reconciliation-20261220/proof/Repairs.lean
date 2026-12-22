import Init
set_option autoImplicit false
namespace Repairs
-- Encoding a selected vector on either side of a pairing.
variable {U V : Type}
def gate {A : Type} (z a : A) (x : Bool) := if x then a else z
theorem join (B : U → V → Bool) (zero a : U) (nil b : V)
    (l : ∀ y, B zero y = false) (r : ∀ x, B x nil = false)
    (edge : B a b = true) (x y : Bool) :
    ((x ^^ y) ^^ B (gate zero a x) (gate nil b y)) = (x || y) := by
  cases x <;> cases y <;> simp [gate,l,r,edge]
theorem nand (x z : Bool) : (true ^^ (x && z)) = !(x && z) := by
  cases x <;> cases z <;> decide
theorem disj (x y : Bool) : ((x ^^ y) ^^ (x && y)) = (x || y) := by
  cases x <;> cases y <;> decide
def first (p : U → Bool) : List U → Option U
  | [] => none
  | a :: t => if p a then some a else first p t
def scan (p : U → Bool) : List U → Bool
  | [] => false
  | a :: t => (p a ^^ scan p t) ^^ (p a && scan p t)
theorem exists_iff (p : U → Bool) (xs : List U) :
    scan p xs = true ↔ ∃ u ∈ xs, p u = true := by
  induction xs with
  | nil => simp [scan]
  | cons x xs ih => rw [scan,disj]; simp [ih]
theorem found (p : U → Bool) (xs : List U) :
    (first p xs).isSome = scan p xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih => cases h : p x <;> simp [first,scan,h,ih]
theorem different (B : V → U → Bool) (x y : V) (xs : List U)
    (all : ∀ z, z ∈ xs) :
    scan (fun z => B x z ^^ B y z) xs = true ↔ B x ≠ B y := by
  rw [exists_iff]
  constructor
  · rintro ⟨u,_,h⟩ e
    simp [e] at h
  · intro h
    apply Classical.byContradiction
    intro h'
    apply h
    funext u
    have hu : ¬ (B x u ^^ B y u) = true := fun e => h' ⟨u,all u,e⟩
    cases f : B x u <;> cases g : B y u <;> simp_all
def parity : List Bool → Bool
  | [] => false
  | a :: t => a ^^ parity t
theorem cut_degree (b : Bool) (xs : List Bool) :
    parity (xs.map (fun t => b ^^ t)) =
    ((b && parity (xs.map (fun _ => true))) ^^ parity xs) := by
  induction xs with
  | nil => simp [parity]
  | cons a t ih =>
    simp only [List.map_cons,parity,ih]
    cases b <;> cases a <;> cases parity t <;> cases parity (t.map (fun _ => true)) <;> decide
theorem odd_even (b : Bool) (xs : List Bool)
    (odd : parity (xs.map (fun _ => true)) = true) (even : parity xs = false) :
    parity (xs.map (fun t => b ^^ t)) = b := by
  rw [cut_degree,odd,even]
  cases b <;> decide
theorem triangle (a b c : Bool) : ((a ^^ b) ^^ (b ^^ c)) ^^ (c ^^ a) = false := by
  cases a <;> cases b <;> cases c <;> decide
end Repairs
#print axioms Repairs.join
#print axioms Repairs.nand
#print axioms Repairs.disj
#print axioms Repairs.exists_iff
#print axioms Repairs.found
#print axioms Repairs.different
#print axioms Repairs.cut_degree
#print axioms Repairs.odd_even
#print axioms Repairs.triangle
