import Std
set_option autoImplicit false
namespace Interface
variable {V I R Aux : Type}

-- Evaluate a proposed positive production tree. Validity is checked separately.
inductive Term (V : Type) where
  | given (x : V)
  | make (x y : Term V)

def value (add : V → V → V) : Term V → V
  | .given x => x
  | .make x y => add (value add x) (value add y)

def made : Term V → Bool
  | .given _ => false
  | .make _ _ => true

def valid (add : V → V → V) (B : V → V → Bool) : Term V → Prop
  | .given _ => True
  | .make x y => valid add B x ∧ valid add B y ∧ B (value add x) (value add y) = true

-- Changing the boundary by presenting the root as a new input.
-- Invariance under this operation is exactly factorization through value.
theorem cut (add : V → V → V) (report : Term V → R) :
    (∀ t, report t = report (.given (value add t))) ↔
    ∃ f : V → R, ∀ t, report t = f (value add t) := by
  constructor
  · exact fun h => ⟨fun x => report (.given x),h⟩
  · rintro ⟨f,h⟩ t
    rw [h, h (.given _)]
    rfl

structure Frame (V : Type) where
  add : V → V → V
  B : V → V → Bool
  cancel : ∀ x y, add (add x y) y = x
  repeatable : ∀ x y, B x y = true → B (add x y) y = true

def choose (x y : I → V) (m : I → Bool) (i : I) : Term V :=
  if m i then .make (.make (.given (x i)) (.given (y i))) (.given (y i))
  else .given (x i)

theorem histories (A : Frame V) (x y : I → V)
    (pos : ∀ i, A.B (x i) (y i)=true) (m : I → Bool) :
    (∀ i, valid A.add A.B (choose x y m i)) ∧
    (fun i => value A.add (choose x y m i)) = x ∧
    (fun i => made (choose x y m i)) = m := by
  refine ⟨?_,?_,?_⟩
  · intro i
    cases e : m i <;> simp [choose,e,valid,value,pos i,A.repeatable _ _ (pos i)]
  · funext i
    cases e : m i <;> simp [choose,e,value,A.cancel]
  · funext i
    cases e : m i <;> simp [choose,e,made]

-- Every local record (even a whole tree of future answers) factors
-- through the payload. Recovering the mask requires injective side data.
theorem extra (A : Frame V) (x y : I → V)
    (pos : ∀ i, A.B (x i) (y i)=true)
    (localData : (I → V) → R) (side : (I → Bool) → Aux)
    (decode : R → Aux → (I → Bool))
    (exactRead : ∀ m, decode (localData (fun i => value A.add (choose x y m i)))
      (side m) = m) :
    ∀ m n, side m = side n → m=n := by
  intro m n eq
  have h := exactRead m
  have k := exactRead n
  rw [(histories A x y pos m).2.1,eq] at h
  rw [(histories A x y pos n).2.1] at k
  exact h.symm.trans k

#print axioms cut
#print axioms histories
#print axioms extra
end Interface
