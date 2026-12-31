import Std
namespace Pulse
variable {I W : Type}

-- The preceding coverage argument gives a single actor at each root.
-- A preimage and a local delta are the only arguments to the read.
def change (hit : W → Bool) (incoming : W) : Option W :=
  if hit incoming then some incoming else none

theorem readWord (hit : W → Bool) (incoming expected : W)
    (valid : hit expected = true) :
    change hit incoming = some expected ↔ incoming = expected := by
  constructor
  · intro h
    unfold change at h
    split at h
    · exact Option.some.inj h
    · contradiction
  · rintro rfl
    simp [change, valid]

inductive Origin (I W : Type) where
  | live (i : I)
  | old (p : W)
  | absent

def observe (code : I → W) (hit : W → Bool) : Origin I W → Option W
  | .live j => change hit (code j)
  | .old w => change hit w
  | .absent => none

def allowed (stock : W → Prop) : Origin I W → Prop
  | .old w => stock w
  | _ => True

-- Characterization with all singleton alternatives. On permutation-only
-- routes an equal-code rival is realized by swapping the two senders.
theorem exact (code : I → W) (hits : I → W → Bool)
    (valid : ∀ i, hits i (code i) = true) (stock : W → Prop) :
    (∀ i o, allowed stock o → observe code (hits i) o = some (code i) → o = .live i) ↔
    ((∀ i j, code i = code j → i = j) ∧ ∀ i, ¬ stock (code i)) := by
  constructor
  · intro h
    constructor
    · intro i j e
      have t := h j (.live i) trivial ((readWord _ _ _ (valid j)).2 e)
      exact Origin.live.inj t
    · intro i hi
      have t := h i (.old (code i)) hi ((readWord _ _ _ (valid i)).2 rfl)
      contradiction
  · rintro ⟨inj, fresh⟩ i o adm obs
    cases o with
    | absent => contradiction
    | live j =>
      have e := (readWord _ (code j) _ (valid i)).1 obs
      rw [inj _ _ e]
    | old w =>
      have e := (readWord _ w _ (valid i)).1 obs
      subst w
      exact False.elim (fresh i adm)

theorem dirty (old pulse : Bool) : ((old ^^ pulse) ^^ old) = pulse := by
  cases old <;> cases pulse <;> rfl

-- A k-element challenge alphabet with a common denominator t.
def weight : List Nat → Nat
  | [] => 0
  | x::xs => x + weight xs
theorem upper (xs : List Nat) (b : Nat) (h : ∀ x ∈ xs, x ≤ b) :
    weight xs ≤ xs.length * b := by
  induction xs with
  | nil => simp [weight]
  | cons x xs ih =>
    have v := h x (by simp)
    have u := ih (by intro t ht; exact h t (by simp [ht]))
    simp only [weight,List.length_cons,Nat.add_mul,Nat.one_mul]
    omega

theorem sharp (b k : Nat) : weight (List.replicate k b) = k*b := by
  induction k with
  | zero => simp [weight]
  | succ k ih => simp [List.replicate_succ, weight, ih,Nat.add_mul,Nat.add_comm]

#print axioms readWord
#print axioms exact
#print axioms dirty
#print axioms upper
#print axioms sharp
end Pulse
