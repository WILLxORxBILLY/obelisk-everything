import Obelisk.Readings.PortRecovery
namespace Admission
#print axioms Obelisk.recovery_iff_constant_on_fibres
abbrev Point := Bool × Bool
def op (a b c : Point) : Point := ((a.1 ^^ b.1 ^^ c.1), (a.2 ^^ b.2 ^^ c.2))
def old : Point → Bool
| (true,true) => false
| _ => true
def full (_ : Point) := true
def read (_ : Bool) : Unit := ()
def target (w : Bool) := w
def Recovers {X Y Z : Type} (r : X → Y) (t : X → Z) :=
  ∃ d : {y // ∃ x, r x = y} → Z, ∀ x, d ⟨r x,x,rfl⟩ = t x
theorem collision : ¬ Recovers read target := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  intro h
  exact Bool.false_ne_true (h false true rfl)
theorem repair : Recovers (fun w => (read w,target w)) target := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  intro x y h
  exact (Prod.mk.inj h).2
theorem missing : old (false,false) = true ∧ old (true,false) = true ∧
    old (false,true) = true ∧ old (op (false,false) (true,false) (false,true)) = false ∧
    full (op (false,false) (true,false) (false,true)) = true := by decide
theorem closed : ∀ a b c, full a = true → full b = true → full c = true → full (op a b c) = true := by intros; rfl
theorem same_operation : ∀ a b c, op a b c = op a b c := by intros; rfl
end Admission
#print axioms Admission.collision
#print axioms Admission.repair
#print axioms Admission.missing
#print axioms Admission.closed
#print axioms Admission.same_operation
