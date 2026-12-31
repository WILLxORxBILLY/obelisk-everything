import Std

/- This file proves discrete interface lemmas, without a time parameter.
   The geometric realization and asymptotic estimates are in the written proof. -/
namespace Apex

def parity (a b c : Bool) := (a ^^ b) ^^ c

def Match (a b c A B C : Bool) :=
  ∃ x y z : Bool, (a ^^ x ^^ y) = A ∧ (b ^^ y ^^ z) = B ∧ (c ^^ z ^^ x) = C

/-- Private name changes can intertwine the two triangles exactly at equal holonomy. -/
theorem seam : ∀ a b c A B C : Bool,
    Match a b c A B C ↔ parity a b c = parity A B C := by
  unfold Match parity
  decide +kernel

/-- A common read followed by one actuator cannot separate a tied pair. -/
theorem cut {X R Y : Type} (load : X → R) (act : R → Y) (x y : X)
    (h : load x = load y) : act (load x) = act (load y) :=
  congrArg act h

/-- Covers is necessary and sufficient for a menu of deterministic replies.
    The supplied witness chooses an actual member of each attained fibre. -/
theorem decoder {X R K Y : Type} (load : X → R) (view : X → K → Y)
    (rep : R → X) (pick : ∀ x, load (rep (load x)) = load x) :
    (∃ f : R → K → Y, ∀ x k, f (load x) k = view x k) ↔
    (∀ x y, load x = load y → ∀ k, view x k = view y k) := by
  constructor
  · rintro ⟨f, hf⟩ x y h k
    exact (hf x k).symm.trans ((congrArg (fun r => f r k) h).trans (hf y k))
  · intro h
    exact ⟨fun r k => view (rep r) k, fun x => h _ _ (pick x)⟩

def response (b probe : Bool) := b ^^ probe

theorem responseIff {R : Type} (load : Bool → R) :
    (∀ b c, load b = load c → ∀ x, response b x = response c x) ↔
    load false ≠ load true := by
  constructor
  · intro h tie
    have eq := h false true tie false
    cases eq
  · intro h b c e x
    cases b <;> cases c
    · rfl
    · exact False.elim (h e)
    · exact False.elim (h e.symm)
    · rfl

/-- Every joint row on two binary controls is tied to the other three
    by equality of the first OR of the second input. -/
theorem joint (f : Bool → Bool → Bool)
    (first : ∀ a b c, f a b = f a c)
    (second : ∀ a b c, f a c = f b c)
    (a b x y : Bool) : f a b = f x y :=
  (first a b y).trans (second a x y)

/-- Per-side nonzero leading coefficients only force equality if they
    are actually related. Here the ratio equation is cross-multiplied. -/
def bitValue (b : Bool) (p : Nat) := if b then p else 0

theorem leading (b c : Bool) (p q : Nat) (hp : 0 < p) (hq : 0 < q)
    (h : bitValue b p * q = bitValue c q * p) : b = c := by
  cases b <;> cases c
  · rfl
  · have nz := Nat.mul_pos hq hp
    change 0 * q = q * p at h
    exact False.elim ((Nat.ne_of_gt nz) (h.symm.trans (Nat.zero_mul q)))
  · have nz := Nat.mul_pos hp hq
    change p * q = 0 * p at h
    exact False.elim ((Nat.ne_of_gt nz) (h.trans (Nat.zero_mul p)))
  · rfl

set_option synthInstance.maxSize 2048
inductive Three where
  | p | q | r
  deriving DecidableEq

instance (f : Three → Prop) [inst : ∀ a, Decidable (f a)] : Decidable (∀ a, f a) :=
  if h : f .p ∧ f .q ∧ f .r then
    isTrue (fun a => by cases a; exact h.1; exact h.2.1; exact h.2.2)
  else isFalse (fun g => h ⟨g .p, g .q, g .r⟩)

/-- In a triple of two-port sets, the union of a genuine star needs
    four distinct labels. No member of a three-name type can furnish four. -/
theorem noSmallStar : ∀ a b c d : Three, a = b ∨ a = c ∨ a = d ∨
    b = c ∨ b = d ∨ c = d := by decide +kernel

theorem arms : ∀ u v : Bool, (u ^^ v) = true → (u && v) = false := by decide

#check seam
#print axioms seam
#print axioms cut
#print axioms decoder
#print axioms responseIff
#print axioms joint
#print axioms leading
#print axioms noSmallStar
#print axioms arms
end Apex
