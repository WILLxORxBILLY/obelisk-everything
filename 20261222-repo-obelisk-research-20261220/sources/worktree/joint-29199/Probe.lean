import Obelisk

namespace Joint
def ever : List Bool → Bool
  | [] => false
  | a::s => a || ever s
def net : List Bool → Bool
  | [] => false
  | a::s => a ^^ net s

theorem two_laws (op : Bool → Bool → Bool)
    (l : ∀ x, op false x = x) (r : ∀ x, op x false = x) :
    op = Bool.or ∨ op = Bool.xor := by
  have a := l false
  have b := l true
  have c := r true
  cases h : op true true
  · right; funext x y; cases x <;> cases y <;> assumption
  · left; funext x y; cases x <;> cases y <;> assumption

theorem only_two (f : List Bool → Bool) (op : Bool → Bool → Bool)
    (e : f [] = false) (single : ∀ b, f [b] = b)
    (comp : ∀ s t, f (s ++ t) = op (f s) (f t)) :
    f = ever ∨ f = net := by
  have l : ∀ x, op false x = x := by
    intro x
    simpa [e,single] using (comp [] [x]).symm
  have r : ∀ x, op x false = x := by
    intro x
    simpa [e,single] using (comp [x] []).symm
  have recu (a : Bool) (s : List Bool) : f (a::s) = op a (f s) := by
    simpa [single] using comp [a] s
  rcases two_laws op l r with h|h
  · left; funext s; induction s with
    | nil => exact e
    | cons a s ih => rw [recu,ih,h]; rfl
  · right; funext s; induction s with
    | nil => exact e
    | cons a s ih => rw [recu,ih,h]; rfl

def joint (s : List Bool) := (ever s,net s)
theorem complete (f : List Bool → Bool) (op : Bool → Bool → Bool)
    (e : f [] = false) (single : ∀ b, f [b] = b)
    (comp : ∀ s t, f (s ++ t) = op (f s) (f t)) :
    ∃ d : {y // ∃ s, joint s = y} → Bool, ∀ s, d ⟨joint s,s,rfl⟩ = f s := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro s t h
  rcases only_two f op e single comp with a|a
  · rw [a]; exact congrArg Prod.fst h
  · rw [a]; exact congrArg Prod.snd h

theorem replacement (a b c : Bool) :
    joint [a ^^ b, b ^^ c] = joint [a ^^ b, b ^^ a, a ^^ c] := by
  cases a <;> cases b <;> cases c <;> rfl

theorem triangle_or (a b c : Bool)
    (p : (a || b) = (a || (a || c)))
    :
    a = false → b = c := by
  intro e; subst a; exact p

theorem triangle_xor (a b c : Bool)
    (p : (a ^^ b) = (a ^^ (a ^^ c))) : (a ^^ b) = c := by
  cases a <;> cases b <;> cases c <;> simp_all

theorem no_bit (d : Bool → Bool × Bool) (f : List Bool → Bool) :
    ¬ ∀ s, d (f s) = joint s := by
  intro h
  have a := h []
  have b := h [true]
  have c := h [true,true]
  cases e : f [] <;> cases g : f [true] <;> cases k : f [true,true] <;>
    simp [e,g,k,joint,ever,net] at a b c <;> grind
#print axioms two_laws
#print axioms only_two
#print axioms complete
#print axioms replacement
#print axioms triangle_or
#print axioms triangle_xor
#print axioms no_bit
end Joint
