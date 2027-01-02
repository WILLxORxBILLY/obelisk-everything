import Obelisk.Recovery
set_option autoImplicit false
namespace Anticipation

-- Local reduction for the two matched snapshots. The unbounded field
-- calculation in verify.py supplies the windows and neighbouring outputs.
def marks (w : Nat) : Bool :=
  [19,24,25,26,27,31,48,56,91,97,101,105,147,195,225,451].contains w
def adjust (a b : Nat) : Bool := marks a || marks b
def wire (q : Bool) := if q then adjust 441 630 else adjust 48 48
def output (q : Bool) := true ^^ true ^^ true ^^ wire q
def flank (q a : Bool) : Nat := if true ^^ q ^^ a then 1 else 0
def word (q l r : Bool) := 48 + 6 * flank q l + 384 * flank q r
def loss (q l r : Bool) := adjust (word q l r) (word q r l)
def warning (q : Bool) := loss q false false

theorem twoSteps : ∀ q l r, loss q l r = ((! (l == q)) && (! (r == q))) := by
  decide
theorem advance : ∀ q, output q = warning q ∧
    loss q (output q) (output q) = false ∧
    loss q (!(output q)) (!(output q)) = true := by
  decide

def localRead (_ : Bool) := (true,false,false,true,true,true)
def CanRead {Y : Type} (r : Bool → Y) :=
  ∃ decode : {y // ∃ x, r x = y} → Bool, ∀ x, decode ⟨r x,x,rfl⟩ = warning x

theorem collision : ¬ CanRead localRead := by
  intro h
  have eq := (Obelisk.recovery_iff_constant_on_fibres localRead warning).mp h false true rfl
  exact (by decide : warning false ≠ warning true) eq

theorem minimum {Y : Type} (s : Bool → Y) :
    CanRead (fun x => (localRead x, s x)) ↔ s false ≠ s true := by
  unfold CanRead
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h eq
    exact (by decide : warning false ≠ warning true) (h false true (Prod.ext rfl eq))
  · intro h x y eq
    have hs : s x = s y := congrArg Prod.snd eq
    cases x <;> cases y
    · rfl
    · exact (h hs).elim
    · exact (h hs.symm).elim
    · rfl

theorem existingBit : CanRead (fun x => (localRead x, wire x)) :=
  (minimum wire).mpr (by decide)

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms twoSteps
#print axioms advance
#print axioms collision
#print axioms minimum
#print axioms existingBit
end Anticipation
