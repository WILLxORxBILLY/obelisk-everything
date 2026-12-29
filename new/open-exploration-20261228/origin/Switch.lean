import Std

/- A type that can be represented by one group, or is invisible to all
   grouped switches. We use Bool-valued comparisons throughout. -/
namespace Switch
variable {I G : Type} [DecidableEq G]

inductive Item (I : Type) where
  | atom : I → Item I
  | sum : Item I → Item I → Item I

abbrev Table (I : Type) := I → I → Bool

def row (D : Table I) : I → Item I → Bool
  | i, .atom j => D i j
  | i, .sum y z => row D i y ^^ row D i z

def test (D : Table I) : Item I → Item I → Bool
  | .atom i, y => row D i y
  | .sum x z, y => test D x y ^^ test D z y

def add (D E : Table I) : Table I := fun i j => D i j ^^ E i j
def pull (g : I → G) (K : Table G) : Table I := fun i j => K (g i) (g j)
def diff (i j : G) := i != j

private theorem shuffle : ∀ a b c d : Bool, ((a ^^ b) ^^ (c ^^ d)) = ((a ^^ c) ^^ (b ^^ d)) := by decide

theorem row_add (D E : Table I) (i : I) (t : Item I) :
    row (add D E) i t = (row D i t ^^ row E i t) := by
  induction t with
  | atom => rfl
  | sum _ _ a b => simp only [row,a,b]; exact shuffle _ _ _ _

theorem test_add (D E : Table I) (s t : Item I) :
    test (add D E) s t = (test D s t ^^ test E s t) := by
  induction s with
  | atom i => exact row_add D E i t
  | sum _ _ a b => simp only [test,a,b]; exact shuffle _ _ _ _

def color (g : I → G) : Item I → Option G
  | .atom i => some (g i)
  | .sum x y => match color g x, color g y with
    | none,t | t,none => t
    | some _,some _ => none

-- "none" in the last line will be used only when the two groups agree.
def Clean (g : I → G) : Item I → Prop
  | .atom _ => True
  | .sum x y => Clean g x ∧ Clean g y ∧ test (pull g diff) x y = false

def eval (K : Table G) : Option G → Option G → Bool
  | some a, some b => K a b
  | _, _ => false

def lin (f : I → Bool) : Item I → Bool
  | .atom i => f i
  | .sum x y => lin f x ^^ lin f y

def readC (f : G → Bool) : Option G → Bool
  | none => false
  | some i => f i

def Good (g : I → G) (t : Item I) :=
  ∀ (f : G → Bool), lin (f ∘ g) t = readC f (color g t)

theorem as_lin (D : Table I) (x y : Item I) :
    test D x y = lin (fun i => lin (D i) y) x := by
  induction x with
  | atom i =>
    simp only [test,lin]
    induction y with
    | atom => rfl
    | sum _ _ a b => simp only [row,lin,a,b]
  | sum _ _ a b => simp only [test,lin,a,b]

omit [DecidableEq G] in
theorem evaluate (g : I → G) (x y : Item I) (a : Good g x) (b : Good g y)
    (K : Table G) : test (pull g K) x y = eval K (color g x) (color g y) := by
  have h : (fun i => lin (pull g K i) y) = (fun j => readC (K j) (color g y)) ∘ g :=
    funext fun i => b (K (g i))
  rw [as_lin,h,a]
  cases color g x <;> cases color g y <;> rfl

theorem reduce (g : I → G) (x : Item I) (h : Clean g x) : Good g x := by
  induction x with
  | atom => intro f; rfl
  | sum x y a b =>
    obtain ⟨hx,hy,e⟩ := h
    have px := a hx
    have py := b hy
    rw [evaluate g x y px py] at e
    intro f
    rw [lin,px,py,color]
    cases ex : color g x <;> cases ey : color g y <;>
      simp [ex,ey,eval,diff,readC] at e ⊢
    grind

theorem invisible (g : I → G) (x y : Item I) (hx : Clean g x) (hy : Clean g y)
    (D : Table I) (h : test (add D (pull g diff)) x y = test D x y)
    (K : Table G) (quiet : ∀ i, K i i = false) :
    test (add D (pull g K)) x y = test D x y := by
  have a := reduce g x hx
  have b := reduce g y hy
  rw [test_add,evaluate g x y a b] at h ⊢
  cases e : color g x <;> cases f : color g y <;>
    simp [e,f,eval,diff] at h ⊢
  grind

#print axioms invisible
end Switch
