import Std
namespace Dense

-- Surplus localizes the mismatch. Integer inequalities after code Kneser,
-- triorthogonality, and the 07 bound on each stabilizer block.
theorem localize (n l h s t : Nat)
    (kneser : 3*l ≤ n+h) (components : 2*l+6*h ≤ n)
    (cost : n ≤ 2*l+s) (cap : s ≤ t) : 6*l ≤ 7*t := by omega

theorem count (n l h s common r : Nat)
    (size : 2*common+n = 2*r+s) (span : r ≤ l+common)
    (block : 2*l+h ≤ n) : h ≤ s := by omega

theorem smallCore (r t b cover bad kept : Nat)
    (size : cover+bad+kept = r+t) (a : cover ≤ 2*b)
    (c : bad ≤ b) : r ≤ kept+3*b := by omega

-- Characteristic two makes the binary dot form a rank-one correction.
def tri (a b c : Bool) : Bool × Bool × Bool := (b ^^ c, a ^^ b, a ^^ b ^^ c)
def dot3 (x y : Bool × Bool × Bool) :=
   (x.1 && y.1) ^^ (x.2.1 && y.2.1) ^^ (x.2.2 && y.2.2)
theorem block (a b c : Bool) :
    let t := tri a b c
    (t.1 ^^ t.2.2, t.1 ^^ t.2.1 ^^ t.2.2, t.2.1 ^^ t.2.2) = (a,b,c) := by
  cases a <;> cases b <;> cases c <;> rfl

theorem pair (p q f x y g : Bool) :
    dot3 (p ^^ f,p ^^ q ^^ f,q ^^ f) (x ^^ g,x ^^ y ^^ g,y ^^ g) =
    ((p && y) ^^ (q && x) ^^ (f && g)) := by
  cases p <;> cases q <;> cases f <;> cases x <;> cases y <;> cases g <;> rfl

-- The top-right block of the composed triangular maps.
theorem verify {V : Type} (add : V → V → V)
    (cancel : ∀ a b c, add (add a b) c = a ↔ b = c)
    (assoc : ∀ a b c, add (add a b) c = add a (add b c))
    (inj : ∀ a b c, add a b = add a c ↔ b = c)
    (A B C : V → V) (lin : ∀ x y, A (add x y) = add (A x) (A y))
    (x y z : V) :
    add (add (add x (A y)) (C z)) (A (add y (B z))) = x ↔ C z = A (B z) := by
  rw [lin, assoc x (A y) (C z), cancel, inj]

-- Pivot check on an alleged missing column. Reconstruct the whole
-- residual after arbitrarily wrong tentative rows.
theorem repair (entry trial recovered : Bool)
    (decode : recovered = (entry ^^ trial)) : (trial ^^ recovered) = entry := by
  rw [decode]
  cases entry <;> cases trial <;> rfl

theorem projection {X : Type} (P Q : X → X) (sum : X → X → X)
    (split : ∀ x, sum (P x) (Q x) = x)
    (candidate : X → X) (fix : ∀ x, candidate (Q x) = Q x)
    (kill : ∀ x, candidate (P x) = P (Q x))
    (comp : ∀ x, sum (P (Q x)) (Q x) = Q x)
    (lin : ∀ a b, candidate (sum a b) = sum (candidate a) (candidate b))
    (x : X) : candidate x = Q x := by
  calc
    candidate x = candidate (sum (P x) (Q x)) := congrArg _ (split x).symm
    _ = Q x := by rw [lin, kill, fix, comp]

theorem noGhost (u v hidden : Bool) (measured : (u ^^ hidden) = v) :
    (u = v ↔ hidden = false) := by
  cases u <;> cases v <;> cases hidden <;> simp_all

#print axioms localize
#print axioms count
#print axioms smallCore
#print axioms block
#print axioms pair
#print axioms verify
#print axioms repair
#print axioms projection
#print axioms noGhost
end Dense
