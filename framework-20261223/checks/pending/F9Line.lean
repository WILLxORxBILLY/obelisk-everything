/- Audit 7. Two facts for "The line". Lean 4.15.0 core. No sorry, no native_decide. Definitions as in One.lean. -/
namespace Line
variable {V : Type} (add : V → V → V) (B : V → V → Bool)
structure Laws : Prop where
  silent : ∀ x, B x x = false
  sym : ∀ x y, B x y = B y x
  addR : ∀ x y z, B x (add y z) = xor (B x y) (B x z)
def turn (a x : V) : V := if B a x then add x a else x
def go (y : V) : List (Option V) → V
  | [] => y
  | some c :: w => turn add B c (go y w)
  | none :: w => turn add B y (go y w)
def asks (w : List (Option V)) (y : V) : Bool := B y (go add B y w)
variable {add B}
theorem reads_turn (L : Laws add B) (z a x : V) : B z (turn add B a x) = xor (B z x) (B a x && B z a) := by
  unfold turn; cases h : B a x <;> simp [L.addR]
/-- One journey asks "a and c" for ANY two silent items a, c, on any table: a, c, y, a, y, a, c. Only a, c and y act.
    Up to equal readings their moves make at most S3 for each y (S4 if a and c can be told apart elsewhere). Both are solvable. -/
theorem silent_and (L : Laws add B) (a c y : V) (h : B a c = false) :
    asks add B [some c, some a, none, some a, none, some c, some a] y = (B a y && B c y) := by
  have h' : B c a = false := by rw [L.sym]; exact h
  simp only [asks, go, reads_turn L, L.silent, h, h', L.sym y a, L.sym y c]
  cases B a y <;> cases B c y <;> rfl
/-- On one pair, asked only about its two items (F22: "probes = items of U"), "a, then b" answers 1 on both: the constant. -/
theorem constant_on_pair (L : Laws add B) (a b : V) (h : B a b = true) :
    asks add B [some b, some a] a = true ∧ asks add B [some b, some a] b = true := by
  have h' : B b a = true := by rw [L.sym]; exact h
  constructor <;> simp [asks, go, reads_turn L, L.silent, h, h']
#print axioms silent_and
#print axioms constant_on_pair
end Line
