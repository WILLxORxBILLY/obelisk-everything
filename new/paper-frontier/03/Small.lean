-- Lean 4.15.0, core only
namespace Frontier03

def Latin {A B C : Type} (f : A → B → C) : Prop :=
  (∀ a b b', f a b = f a b' → b = b') ∧
  (∀ b a a', f a b = f a' b → a = a')

theorem binaryLatin (f : Bool → Bool → Bool) (h : Latin f) (a b : Bool) :
    f a b = xor (f false false) (xor a b) := by
  have h₁ := h.1 false false true
  have h₂ := h.2 false false true
  have h₃ := h.1 true false true
  cases a <;> cases b <;>
    cases h00 : f false false <;> cases h01 : f false true <;>
    cases h10 : f true false <;> cases h11 : f true true <;>
    simp_all

theorem seam (a b c : Bool) :
    xor (xor a b) (xor b c) = xor c a ∧
    xor (!a) (!b) = xor a b := by
  cases a <;> cases b <;> cases c <;> decide

-- Boolean encoding of signs. The triples are assumed compatible at each
-- multiplication (prefix, next letter). Extend the triangle test to all lengths.
theorem composePhases {A : Type} (p q r : A → Bool)
    (l : List A) (h : ∀ t ∈ l, xor (p t) (q t) = r t) :
    xor (l.foldr (fun t s => xor (p t) s) false)
        (l.foldr (fun t s => xor (q t) s) false) =
        l.foldr (fun t s => xor (r t) s) false := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    have e := h a (by simp)
    have tail := ih (fun t ht => h t (by simp [ht]))
    have interchange (a b c d : Bool) :
        xor (xor a b) (xor c d) = xor (xor a c) (xor b d) := by
      cases a <;> cases b <;> cases c <;> cases d <;> decide
    simp only [List.foldr_cons, interchange (p a) _ (q a) _, e, tail]

abbrev G := Bool × Bool
def cross (x y : G) := xor (x.1 && y.2) (x.2 && y.1)
def phase (x y u v : G) := xor (cross x v) (cross y u)

theorem twoSite (x y : G) : phase x y x y = false := by
  rcases x with ⟨a,b⟩
  rcases y with ⟨c,d⟩
  cases a <;> cases b <;> cases c <;> cases d <;> decide

def o : G := (false,false)
def e1 : G := (true,false)
def e2 : G := (false,true)
theorem threeSite : xor (phase e1 o o e2) (phase o o e2 o) ≠ phase e1 o o o := by
  decide

#print axioms binaryLatin
#print axioms seam
#print axioms composePhases
#print axioms twoSite
#print axioms threeSite
end Frontier03
