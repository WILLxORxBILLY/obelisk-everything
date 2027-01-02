import Std

namespace Protection
-- Square of the signed reference turn. Adding the actor flips η on hits.
def step (hit η s : Bool) := s ^^ (hit && η)

theorem referenceSquare (h b s : Bool) :
    step h (b ^^ h) (step h b s) = (s ^^ h) := by
  cases h <;> cases b <;> cases s <;> rfl

-- (j,p,t,e), where j and t survive the conditional command.
def contact (j p t e : Bool) := e ^^ (j && (t ^^ p))

theorem jointSquare (j p t e : Bool) :
    contact j (p ^^ j) t (contact j p t e) = (e ^^ j) := by
  cases j <;> cases p <;> cases t <;> cases e <;> rfl

theorem conditionalObstruction :
    ¬ ∃ f : Bool → Bool → Bool, ∀ p t, f true p = contact true p t false := by
  rintro ⟨f,h⟩
  have bad := (h false true).symm.trans (h false false)
  contradiction

-- Finite-difference feed-forward for an injected CCZ, including branch phase.
def cubic (a b c : Bool) := a && b && c
def fix (a b c i j k : Bool) :=
  cubic i b c ^^ cubic a j c ^^ cubic a b k ^^ cubic i j c ^^
  cubic i b k ^^ cubic a j k ^^ cubic i j k
theorem injection (a b c i j k : Bool) :
    (cubic (a ^^ i) (b ^^ j) (c ^^ k) ^^ fix a b c i j k) = cubic a b c := by
  revert a b c i j k
  decide

-- Projection along a chosen difference row. No linear-algebra library needed.
theorem projection {V : Type} (zero d : V) (plus : V → V → V)
    (f : V → Bool) (hd : f d = true) (hf : ∀ x, f (plus x d) = !(f x))
    (self : plus d d = zero) (cancel : ∀ x, plus (plus x d) d = x) :
    let p := fun x => if f x then plus x d else x
    (∀ x, f (p x) = false) ∧ p d = zero ∧
    (∀ x, p (p x) = p x) ∧ (∀ x, p (plus x d) = p x) := by
  dsimp only
  refine ⟨?_, by simp [hd,self], ?_, ?_⟩
  all_goals
    intro x
    cases h : f x <;> simp [h,hf,cancel]

theorem cutCost (d a b w l : Nat) (ha : a ≤ (w-1)*l) (hb : b ≤ (w-1)*l)
    (hd : d ≤ a+b) : d ≤ 2*((w-1)*l) := by omega

#print axioms referenceSquare
#print axioms jointSquare
#print axioms conditionalObstruction
#print axioms injection
#print axioms projection
#print axioms cutCost
end Protection
