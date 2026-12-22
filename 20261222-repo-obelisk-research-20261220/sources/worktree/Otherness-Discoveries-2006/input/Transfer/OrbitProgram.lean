import Anchors
import Shears

/-! Lifting the two reversible programs to the port table itself.
Only the two register actions below are executed. The integer indices
are proof coordinates on the orbit of the initial pair. -/
namespace Obelisk.Transfer.Program
open Obelisk.One Anchors
noncomputable section
variable {P : Type} {H : Op P} (h : Axiom H) {i o e : P}

def nextPort (H : Op P) (i o a x : P) := s H i a (s H i o x)
def control (H : Op P) (i o : P) (xy : P × P) := (xy.1, nextPort H i o xy.1 xy.2)
def advance (H : Op P) (i o e : P) (xy : P × P) := (nextPort H i o e xy.1, xy.2)
def back (H : Op P) (i o a x : P) := s H i o (s H i a x)
def undoControl (H : Op P) (i o : P) (xy : P × P) := (xy.1, back H i o xy.1 xy.2)
def undoAdvance (H : Op P) (i o e : P) (xy : P × P) := (back H i o e xy.1, xy.2)

def T (i o e : P) := act h i e * act h i o
def atStep (i o e : P) (n : ℤ) := ((T h i o e)^n) o
def encode (i o e : P) (z : ℤ × ℤ) :=
  (atStep h i o e z.1, atStep h i o e (2*z.2))

private def Carries (H : Op P) (w : Equiv.Perm P) :=
  ∀ a b z, w (s H a b z) = s H (w a) (w b) (w z)

private theorem carries_mul {f g : Equiv.Perm P} (a : Carries H f) (b : Carries H g) :
    Carries H (f*g) := by
  intro x y z
  simp only [Equiv.Perm.mul_apply,b x y z,a (g x) (g y) (g z)]

private theorem carries_pow (i o e : P) (n : ℤ) :
    Carries H (T h i o e ^ n) := by
  have oneAct (a b : P) : Carries H (act h a b) := ((axiom_iff H).mp h).carry a b
  induction n using Int.induction_on with
  | zero => rw [zpow_zero]; exact fun _ _ _ => rfl
  | succ n ih =>
    rw [zpow_add,zpow_one]
    exact carries_mul ih (carries_mul (oneAct i e) (oneAct i o))
  | pred n ih =>
    rw [zpow_sub,zpow_one]
    have inv : T h i o e = act h i e * act h i o := rfl
    have he : (T h i o e)⁻¹ = act h i o * act h i e := by
      rw [inv,mul_inv_rev,act_inv,act_inv]
    rw [he]
    exact carries_mul ih (carries_mul (oneAct i o) (oneAct i e))

private theorem reverse (i o e : P) (n : ℤ) :
    act h i o * (T h i o e ^ n) * (act h i o)⁻¹ = (T h i o e ^ n)⁻¹ := by
  have rev : act h i o * T h i o e * (act h i o)⁻¹ = (T h i o e)⁻¹ := by
    rw [T,← mul_assoc,mul_assoc _ (act h i o),mul_inv_cancel,mul_one,
      mul_inv_rev,act_inv,act_inv]
  rw [← conj_zpow,rev,inv_zpow]

variable (io : i ≠ o) (ie : i ≠ e) (oe : o ≠ e)
include io ie oe

theorem injective : Function.Injective (encode h i o e) := by
  have k : Function.Injective (atStep h i o e) := orbit_inj h io ie oe io.symm
  intro x y eq
  have a : x.1 = y.1 := k (congrArg Prod.fst eq)
  have b : 2*x.2 = 2*y.2 := k (congrArg Prod.snd eq)
  exact Prod.ext a (by omega)

private theorem holds (n : ℤ) : ((T h i o e)^n) i = i := by
  have law := (axiom_iff H).mp h
  have m := of_triple io ie oe
  have E : T h i o e i = i := by
    simp only [T,Equiv.Perm.mul_apply,act_apply,law.anchor m i o io,law.anchor m i e ie]
  induction n using Int.induction_on with
  | zero => rw [zpow_zero]; rfl
  | succ n ih => rw [zpow_add,zpow_one,Equiv.Perm.mul_apply,E,ih]
  | pred n ih =>
    have I : (T h i o e)⁻¹ i = i := by
      exact (congrArg (fun z => (T h i o e)⁻¹ z) E.symm).trans ((T h i o e).symm_apply_apply i)
    rw [zpow_sub,zpow_one,Equiv.Perm.mul_apply,I,ih]

/-- Replacing the fixed outer anchor by the first register gives twice
its orbit displacement on the other register, with no counting in the rule. -/
theorem substitution (n : ℤ) : act h i (atStep h i o e n) * act h i o = T h i o e ^ (2*n) := by
  let w := T h i o e ^ n
  have wi : w i = i := holds h io ie oe n
  have equiv : act h i (atStep h i o e n) = w * act h i o * w⁻¹ := by
    apply Equiv.ext
    intro x
    have eq := carries_pow h i o e n i o (w⁻¹ x)
    change w (s H i o (w⁻¹ x)) = s H (w i) (w o) (w (w⁻¹ x)) at eq
    rw [wi,show w (w⁻¹ x) = x from w.apply_symm_apply x] at eq
    exact eq.symm
  have inv : act h i o * w⁻¹ * act h i o = w := by
    have eq := reverse h i o e (-n)
    rw [zpow_neg,inv_inv,act_inv] at eq
    exact eq
  rw [equiv,two_mul,zpow_add,mul_assoc w,mul_assoc w,inv]

theorem forward (z : ℤ × ℤ) :
    advance H i o e (encode h i o e z) = encode h i o e (Shears.V z) ∧
    control H i o (encode h i o e z) = encode h i o e (Shears.U z) := by
  constructor
  · refine Prod.ext ?_ rfl
    change (T h i o e * T h i o e ^ z.1) o = (T h i o e ^ (z.1+1)) o
    rw [add_comm,zpow_add,zpow_one]
  · refine Prod.ext rfl ?_
    change ((act h i (atStep h i o e z.1) * act h i o) * T h i o e ^ (2*z.2)) o =
      (T h i o e ^ (2*(z.2+z.1))) o
    rw [substitution h io ie oe,← zpow_add]
    congr 2
    ring

theorem backward (z : ℤ × ℤ) :
    undoAdvance H i o e (encode h i o e z) = encode h i o e (Shears.Vinv z) ∧
    undoControl H i o (encode h i o e z) = encode h i o e (Shears.Uinv z) := by
  have law := (axiom_iff H).mp h
  have unV (p : P × P) : undoAdvance H i o e (advance H i o e p) = p := by
    simp [undoAdvance,advance,back,nextPort,law.twice]
  have unU (p : P × P) : undoControl H i o (control H i o p) = p := by
    simp [undoControl,control,back,nextPort,law.twice]
  have d := Shears.undo z
  have v := (forward h io ie oe (Shears.Vinv z)).1
  have u := (forward h io ie oe (Shears.Uinv z)).2
  rw [d.2.2.2] at v
  rw [d.2.1] at u
  rw [← v,unV,v,← u,unU]
  exact ⟨rfl,rfl⟩

end
end Obelisk.Transfer.Program
#print axioms Obelisk.Transfer.Program.injective
#print axioms Obelisk.Transfer.Program.substitution
#print axioms Obelisk.Transfer.Program.forward
#print axioms Obelisk.Transfer.Program.backward
