import Std
namespace Discovery
variable {I X : Type}
inductive Query (I : Type) where
  | input (i : I)
  | one
  | other (a b : Query I)
  | change (a b : Query I)

def eval (s : I → Bool) : Query I → Bool
  | .input i => s i
  | .one => true
  | .other a b => xor (eval s a) (eval s b)
  | .change a b => eval s a && eval s b

theorem local_eval (q : Query I) (s t : I → Bool) (h : ∀ i, s i = t i) :
    eval s q = eval t q := by rw [funext h]

-- The truth of global coverage cannot be output as a uniform column.
theorem no_global (q : Query Unit) :
    ¬ (∀ (a : Bool → Bool) (x : Bool),
      (eval (fun _ => a x) q = true ↔ ∀ y z, a y = a z)) := by
  intro h
  have c := (h (fun _ => false) false).mpr (fun _ _ => rfl)
  have bad := (h id false).mp c false true
  contradiction

def delta (f : Bool → Bool) : Bool := xor (f false) (f true)
theorem response (f : Bool → Bool) (b : Bool) :
    f b = xor (f false) (delta f && b) := by
  unfold delta
  cases b <;> cases f false <;> cases f true <;> rfl

-- Exact inverse image of a partially demanded output under u ↦ a + b*u.
theorem pull (P : X → Prop) (a b u t : X → Bool) :
    (∀ x, P x → xor (a x) (b x && u x) = t x) ↔
    (∀ x, P x → b x = false → a x = t x) ∧
    (∀ x, P x → b x = true → u x = xor (a x) (t x)) := by
  constructor
  · intro h
    constructor
    · intro x hx e
      simpa [e] using h x hx
    · intro x hx e
      have k := h x hx
      rw [e] at k
      cases ha : a x <;> cases hu : u x <;> cases ht : t x <;> simp_all
  · rintro ⟨l,r⟩ x hx
    cases e : b x with
    | false => simp [l x hx e]
    | true => simp [r x hx e]
end Discovery
#print axioms Discovery.no_global
#print axioms Discovery.response
#print axioms Discovery.pull
