import Obelisk
#print axioms Obelisk.recovery_iff_constant_on_fibres

-- No assumptions on the menus beyond existence of the two branch minimizers.
theorem separable {L R : Type} (f : L → Nat) (g : R → Nat)
    (l : L) (r : R) (hl : ∀ a, f l ≤ f a) (hr : ∀ b, g r ≤ g b) :
    ∀ a b, f l + g r ≤ f a + g b := fun a b => Nat.add_le_add (hl a) (hr b)

theorem twoProbe {X Q : Type} (test : Q → X → Bool) (q a b : Q) (x : X) :
    Obelisk.BinarySign.choose (test q x) (test b x) (test a x) =
    test (if test q x then b else a) x := by
  rw [Obelisk.BinarySign.choose_eq]
  split <;> rfl

theorem pulse (p q r s : Bool) :
    Obelisk.BinarySign.crossing (p != q) (r != s) =
    ((p != q) && (r != s)) :=
  Obelisk.BinarySign.crossing_eq_and _ _

def lead (x y : Nat) := if x = 1 then y else x
theorem lead_assoc (x y z : Nat) : lead (lead x y) z = lead x (lead y z) := by
  unfold lead
  split <;> simp_all

theorem lowerBound {Q : Type} (low high : Q → Nat)
    (cost : Q → Nat) (att : ∀ i, cost i = low i + high i)
    (root : Q) (best : ∀ i, cost root ≤ cost i) (q : Q) (a b : Nat)
    (left : low q ≤ a) (right : high q ≤ b) : cost root ≤ a+b :=
  Nat.le_trans (best q) (by rw [att]; exact Nat.add_le_add left right)
#print axioms separable
#print axioms twoProbe
#print axioms pulse
#print axioms lead_assoc
#print axioms lowerBound
