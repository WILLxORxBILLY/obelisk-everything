import Std

/-!
Local algebra for POLAR.md. Gates calculate with XOR and binary products.
The dimension and tensor arguments are in the accompanying proof.
-/
namespace Obelisk.Polar32

def det (a b c d : Bool) : Bool := (a && d) ^^ (b && c)

/-- The two-row two-column identity before contraction over all minors. -/
theorem cross_minor (a b c d x y z w : Bool) :
    det (det a b x y) (det a b z w) (det c d x y) (det c d z w)
      = (det a b c d && det x y z w) := by
  decide +revert

def three (a b c : Bool) : Bool := (a && b) ^^ (a && c) ^^ (b && c)

/-- A public sign bit on three sites translates the Pfaffian by that bit. -/
theorem three_toggle (a b c s : Bool) :
    three (a ^^ s) (b ^^ s) (c ^^ s) = (three a b c ^^ s) := by
  decide +revert

theorem sign_pair_radical (a b c : Bool) :
    ((a ^^ b) ^^ (a ^^ c) ^^ (b ^^ c)) = false := by
  decide +revert

theorem scalar_kernel (a b c : Bool)
    (h : (a ^^ b) = false) (k : (b ^^ c) = false) : a = b ∧ b = c := by
  decide +revert

/-- One coordinate at which the known residual is one suffices in (3). -/
theorem unique_charged_bit (a x y u f : Bool) (ha : a = true)
    (h : ((x && a) ^^ (u && f)) = ((y && a) ^^ (u && f))) :
    x = y := by
  decide +revert

/-- The reconstruction step in (3), regardless of the size of D. -/
theorem unique_charged {I : Type} (a f : I → Bool) (x y u : Bool)
    (ha : ∃ i, a i = true)
    (h : ∀ i, ((x && a i) ^^ (u && f i)) = ((y && a i) ^^ (u && f i))) :
    x = y := by
  obtain ⟨i, hi⟩ := ha
  exact unique_charged_bit (a i) x y u (f i) hi (h i)

theorem three_budget (s : Nat) (hs : s ≤ 3) : 2^(3-s) * 2^s - 1 = 7 := by
  rw [← Nat.pow_add, Nat.sub_add_cancel hs]

theorem sixteen_excluded {good bad : Nat} (hg : good ≤ 7) (hb : bad ≤ 7) :
    good + bad < 16 := by omega

/-- The native comparison uses four complemented differences. -/
theorem match_product (a b c d : Bool) :
    ((!a && !b) && (!c && !d)) = true ↔
      a = false ∧ b = false ∧ c = false ∧ d = false := by
  decide +revert

/-- Reuse of the first gate in both operands. -/
theorem two_paid (u v a b : Bool) :
    (((a && b) ^^ u) && ((a && b) ^^ v)) =
      (((a && b) && (u ^^ v)) ^^ (a && b) ^^ (u && v)) := by
  decide +revert

#print axioms cross_minor
#print axioms three_toggle
#print axioms unique_charged
#print axioms three_budget
#print axioms sixteen_excluded
#print axioms match_product
#print axioms two_paid

end Obelisk.Polar32
