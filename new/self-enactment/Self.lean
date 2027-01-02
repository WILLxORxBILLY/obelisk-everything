import Std
namespace SelfAct

-- Only the needed consequences of alternating bilinearity and XOR.
def turn {V : Type} (B : V → V → Bool) (add : V → V → V) (s x : V) : V :=
  if B s x then add x s else x

theorem exchange {V : Type} (B : V → V → Bool) (add : V → V → V)
    (zero : ∀ x, B x x = false)
    (lin : ∀ x y z, B (add x y) z = xor (B x z) (B y z))
    (symm : ∀ x y, B x y = B y x)
    (left : ∀ x y, add x (add x y) = y) (right : ∀ x y, add y (add x y) = x)
    (x y : V) (hot : B x y = true) :
    let s := add x y
    turn B add s s = s ∧ turn B add s x = y ∧ turn B add s y = x := by
  have h := symm y x
  dsimp [turn]
  rw [zero, lin, zero, h, hot, lin, hot, zero, left, right]
  exact ⟨rfl,rfl,rfl⟩

theorem hotUnique (f : Bool → Bool) :
    (f true = true ∧ f false ≠ false) ↔ (∀ b, f b = true) := by
  constructor
  · intro h b
    cases b with
    | true => exact h.1
    | false =>
      cases e : f false with
      | true => rfl
      | false => exact False.elim (h.2 e)
  · intro h
    simp [h]

-- Any rule whose nonempty conclusion requires a performed input preserves silence.
theorem silent {E : Type} (F : (E → Prop) → E → Prop)
    (need : ∀ S e, F S e → ∃ x, S x) :
    F (fun _ => False) = (fun _ => False) := by
  funext e
  apply propext
  constructor
  · intro h
    obtain ⟨_,h0⟩ := need _ e h
    exact h0
  · intro h
    exact h.elim

-- Equivariance at a symmetric input on a transitive event space.
theorem constant {E : Type} (G : (E → E) → Prop)
    (trans : ∀ i j, ∃ g, G g ∧ g i = j)
    (F : (E → Bool) → E → Bool)
    (eqv : ∀ g, G g → ∀ x i, F (fun j => x (g j)) i = F x (g i))
    (b : Bool) (i j : E) :
    F (fun _ => b) i = F (fun _ => b) j := by
  obtain ⟨g,h,rfl⟩ := trans i j
  exact eqv g h (fun _ => b) i

-- Any self-starting scalar rule, read as delayed update, admits an unbounded
-- past with active cuts arbitrarily far back. Nat here indexes backwards.
theorem prior (f : Bool → Bool) (start : f false = true) :
    ∃ past : Nat → Bool, (∀ n, f (past (n+1)) = past n) ∧
      ∀ n, ∃ j, n < j ∧ past j = true := by
  cases h : f true with
  | true =>
    exact ⟨fun _ => true, fun _ => h, fun n => ⟨n+1, by omega, rfl⟩⟩
  | false =>
    let p : Nat → Bool := Nat.rec (motive := fun _ => Bool) true (fun _ x => !x)
    have step (n) : p (n+1) = !p n := rfl
    refine ⟨p, ?_, ?_⟩
    · intro n
      rw [step]
      cases p n <;> assumption
    · intro n
      cases e : p (n+1) with
      | true => exact ⟨n+1, by omega, e⟩
      | false => exact ⟨n+2, by omega, by rw [step (n+1),e]; rfl⟩

-- A binary convolution is a sum of commuting involutive shifts.
variable {G : Type}
def mix (r : G → G → G) (w : List G) (x : G → Bool) (i : G) :=
  w.foldr (fun a y => xor (x (r a i)) y) false

theorem combine (r : G → G → G) (w : List G) (x y : G → Bool) (i : G) :
    mix r w (fun k => xor (x k) (y k)) i = xor (mix r w x i) (mix r w y i) := by
  induction w with
  | nil => rfl
  | cons a w ih =>
    change xor (xor (x (r a i)) (y (r a i))) (mix r w (fun k => xor (x k) (y k)) i) = xor (xor (x (r a i)) (mix r w x i)) (xor (y (r a i)) (mix r w y i))
    rw [ih]
    cases x (r a i) <;> cases y (r a i) <;> cases mix r w x i <;> cases mix r w y i <;> rfl

theorem shift (r : G → G → G) (comm : ∀ a b i, r a (r b i) = r b (r a i))
    (w : List G) (x : G → Bool) (a i : G) :
    mix r w (fun k => x (r a k)) i = mix r w x (r a i) := by
  induction w with
  | nil => rfl
  | cons b w ih =>
    change xor (x (r a (r b i))) (mix r w (fun k => x (r a k)) i) = xor (x (r b (r a i))) (mix r w x (r a i))
    rw [comm a b i,ih]

theorem square (r : G → G → G) (comm : ∀ a b i, r a (r b i) = r b (r a i))
    (inv : ∀ a i, r a (r a i) = i) (w : List G) (x : G → Bool) (i : G) :
    mix r w (mix r w x) i = (if w.length % 2 = 1 then x i else false) := by
  induction w with
  | nil => rfl
  | cons a w ih =>
    change xor (xor (x (r a (r a i))) (mix r w x (r a i)))
      (mix r w (fun k => xor (x (r a k)) (mix r w x k)) i) = _
    rw [combine, shift r comm w x a i, inv, ih, List.length_cons]
    by_cases h : w.length % 2 = 1
    · rw [if_pos h, if_neg (by omega)]
      cases x i <;> cases mix r w x (r a i) <;> rfl
    · rw [if_neg h, if_pos (by omega)]
      cases x i <;> cases mix r w x (r a i) <;> rfl

#print axioms exchange
#print axioms hotUnique
#print axioms silent
#print axioms constant
#print axioms prior
#print axioms square
end SelfAct
