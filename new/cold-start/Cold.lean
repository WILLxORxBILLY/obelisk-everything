import Std

namespace Cold
variable {I : Type}
abbrev Vec (I : Type) := I → Bool
abbrev Form (I : Type) := I → I → Bool

def pulse (M : Form I) (h : Vec I) (i : I) : Vec I :=
  fun j => h j ^^ (M j i && h i)
def bitStep (b : Vec I) (h : Vec I) (r : Bool) (i : I) :=
  r ^^ (b i && h i)

theorem invert (M : Form I) (h : Vec I) (i : I) (d : M i i = false) :
    pulse M (pulse M h i) i = h := by
  funext j
  simp only [pulse,d]
  cases h i <;> cases h j <;> cases M j i <;> rfl

theorem linear (M : Form I) (a c : Vec I) (i : I) :
    pulse M (fun j => a j ^^ c j) i =
    fun j => pulse M a i j ^^ pulse M c i j := by
  funext j
  simp only [pulse]
  cases a i <;> cases c i <;> cases M j i <;> cases a j <;> cases c j <;> rfl

def silent (M : Form I) (b : Vec I) (h : Vec I) : List I → Prop
  | [] => True
  | i :: rest => bitStep b h false i = false ∧ silent M b (pulse M h i) rest

def fires (M : Form I) (h : Vec I) (j : I) : List I → Prop
  | [] => False
  | i :: rest => (i = j ∧ h i = true) ∨ fires M (pulse M h i) j rest

theorem allTimes (M : Form I) (b h : Vec I) (w : List I) :
    silent M b h w ↔ ∀ j, fires M h j w → b j = false := by
  induction w generalizing h with
  | nil => simp [silent,fires]
  | cons i l ih =>
    simp only [silent,ih,fires]
    constructor
    · rintro ⟨ha,hb⟩ j (⟨rfl,hj⟩|hj)
      · simpa [bitStep,hj] using ha
      · exact hb j hj
    · intro f
      refine ⟨?_,fun j q => f j (.inr q)⟩
      cases e : h i
      · simp [bitStep,e]
      · simp [bitStep,e,f i (.inl ⟨rfl,e⟩)]

theorem unitWitness [DecidableEq I] (M : Form I) (h : Vec I) (j : I) (w : List I) :
    silent M (fun i => decide (i = j)) h w ↔ ¬ fires M h j w := by
  rw [allTimes]
  constructor
  · intro a f
    have u := a j f
    simp at u
  · intro a i b
    exact decide_eq_false (fun e => a (e ▸ b))

theorem swapCell (a b c d : Bool) :
    ((a ^^ b) ^^ (b ^^ c), b ^^ c, (c ^^ d) ^^ (b ^^ c)) =
    (a ^^ c, c ^^ b, b ^^ d) := by
  cases a <;> cases b <;> cases c <;> cases d <;> rfl

variable {V : Type} (T : V → V → V)
def crossing (a b : V) := (T a b,a)
def undo (a b : V) := (b,T b a)
theorem restores (h : ∀ a b, T a (T a b) = b) (a b : V) :
    undo T (crossing T a b).1 (crossing T a b).2 = (a,b) := by
  simp [undo,crossing,h]

-- Move each fresh item through a fixed slot. The second operand is
-- the slot content. The ejected item is kept for recursive recovery.
def scan (read : V → Bool) (s : V) : List V → List Bool × List V
  | [] => ([read s],[s])
  | x :: xs =>
    let t := scan read (crossing T x s).2 xs
    (read s :: t.1, (crossing T x s).1 :: t.2)

theorem row (read : V → Bool) (s : V) (xs : List V) :
    (scan T read s xs).1 = (s::xs).map read := by
  induction xs generalizing s with
  | nil => rfl
  | cons x xs ih => simp [scan,crossing,ih]

-- The inverse walks back from the final slot, using the recovered tail.
def back : List V → List V
  | [] => []
  | z :: zs =>
    match back zs with
    | [] => [z]
    | x :: xs => T x z :: x :: xs

theorem recover (h : ∀ a b, T a (T a b) = b) (read : V → Bool) (s : V) (xs : List V) :
    back T (scan T read s xs).2 = s :: xs := by
  induction xs generalizing s with
  | nil => rfl
  | cons x xs ih =>
    simp only [scan,crossing]
    rw [back,ih]
    simp [h]

#print axioms invert
#print axioms linear
#print axioms allTimes
#print axioms unitWitness
#print axioms swapCell
#print axioms restores
#print axioms row
#print axioms recover
end Cold
