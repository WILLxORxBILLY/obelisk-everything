import Init

/- Report 11. Peak two on correlated support. These lemmas are independent
   of the geometry, except for the final four successful joins. -/
namespace Peak
set_option autoImplicit false
set_option maxHeartbeats 4000000
set_option maxRecDepth 3000
variable {α : Type}

def paired (a b c d : α) : Prop :=
  (a = b ∧ c = d) ∨ (a = c ∧ b = d) ∨ (a = d ∧ b = c)
def two (a b c d : α) : Prop :=
  (a=b ∨ a=c ∨ b=c) ∧ (a=b ∨ a=d ∨ b=d) ∧
  (a=c ∨ a=d ∨ c=d) ∧ (b=c ∨ b=d ∨ c=d)

/-- Four repeated experiments. The fixed-actor action is injective.
    The upper bound concerns the image on this support alone. -/
theorem update (f : α → α → α) (h : ∀ i, Function.Injective (f i))
    {a b c d i j k l : α} (ha : paired i j k l) (ht : paired a b c d)
    (p : two (f i a) (f j b) (f k c) (f l d)) :
    paired (f i a) (f j b) (f k c) (f l d) := by
  have inj : ∀ i x y, f i x = f i y → x = y := fun i _ _ e => h i e
  unfold paired at *
  unfold two at p
  grind

/- Every new wire value is a function of previously available wires.
   Allow arbitrary reuse and arbitrary fan-out for this lower bound. -/
inductive Wire : α → α → α → α → Prop
  | input {a b c d} (ok : paired a b c d) : Wire a b c d
  | step (f : α → α → α) (h : ∀ i, Function.Injective (f i))
      {a b c d i j k l} (actor : Wire i j k l) (target : Wire a b c d)
      (p : two (f i a) (f j b) (f k c) (f l d)) :
      Wire (f i a) (f j b) (f k c) (f l d)

theorem preserve {a b c d : α} (w : Wire a b c d) : paired a b c d := by
  induction w with
  | input ok => exact ok
  | step f h _ _ p ia it => exact update f h ia it p

theorem repeated {a b : α} (w : Wire a b b b) : a = b := by
  have p := preserve w
  unfold paired at p
  grind

theorem rect (x y : α) : Wire x x y y ∧ Wire x y x y :=
  ⟨.input (.inl ⟨rfl,rfl⟩), .input (.inr (.inl ⟨rfl,rfl⟩))⟩

def bit (x : Nat) (i : Nat) := if x.testBit i then 2 else 1
theorem witness :
    11089 ^^^ 11553 ^^^ 3665 ^^^ 3617 = 1536 ∧
    (bit 11089 9,bit 11553 9,bit 3665 9,bit 3617 9) = (2,1,2,2) := by decide

theorem cannotJoin : ¬ Wire (bit 11089 9) (bit 11553 9) (bit 3665 9) (bit 3617 9) := by
  intro w
  have p := preserve w
  change paired 2 1 2 2 at p
  unfold paired at p
  omega
#print axioms update
#print axioms preserve
#print axioms repeated
#print axioms rect
#print axioms witness
#print axioms cannotJoin
end Peak
