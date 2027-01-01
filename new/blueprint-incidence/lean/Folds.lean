import Std
namespace Folds28

theorem exchange (a b : Bool) :
    let p := a ^^ b
    let r := b ^^ p
    (p ^^ r, r) = (b,a) := by cases a <;> cases b <;> decide

theorem singleFoldPinned (a b u v : Bool) (localSum : a = b)
    (terminal : (a ^^ u) = (b ^^ v)) : u = v := by
  revert a b u v
  decide

def image {A B : Type} (f : A → B) (ok : A → Prop) (b : B) :=
  ∃ a, ok a ∧ f a = b

-- A flexible extra position can choose either bit without changing the fold.
theorem flexibleImage {A B : Type} (legal : A → Prop) (query : A → B)
    (sign : A → Bool) (b : B) (t : Bool) :
    (∃ x u, legal x ∧ (query x, sign x ^^ u) = (b,t)) ↔
    image query legal b := by
  constructor
  · rintro ⟨x,u,h,hEq⟩
    exact ⟨x,h,congrArg Prod.fst hEq⟩
  · rintro ⟨x,h,hEq⟩
    refine ⟨x,sign x ^^ t,h,?_⟩
    rw [hEq]
    cases sign x <;> cases t <;> rfl

-- Terminal values with a rigid extra position differ by a fixed offset.
theorem rigidImage (c s t : Bool) : (s ^^ c = t ^^ c) ↔ s = t := by
  cases c <;> cases s <;> cases t <;> decide

-- One padding site has 2 rigid shapes and 1 flexible. Two have 4 rigid and 5 with flexibility.
def onePad (raw marked : Nat) := 2*marked + 2*raw
def twoPads (raw marked : Nat) := 4*marked + 5*(2*raw)

theorem eliminateTerminal (raw marked : Nat) :
    twoPads raw marked = 2 * onePad raw marked + 6 * raw := by
  unfold twoPads onePad
  omega

theorem recover (raw marked : Nat) :
    (twoPads raw marked - 2 * onePad raw marked) / 6 = raw := by
  rw [eliminateTerminal]
  omega

def tri (a b c : Bool) := (a ^^ c, a ^^ b, b ^^ c)
theorem oddCycle : tri false false false = tri true true true := by decide
theorem augmentedTriangle (a b c x y z : Bool)
    (h : tri a b c = tri x y z) (p : (a ^^ b ^^ c) = (x ^^ y ^^ z)) :
    a = x ∧ b = y ∧ c = z := by
  revert a b c x y z
  decide
end Folds28
