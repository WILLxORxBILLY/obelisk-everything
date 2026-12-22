import Machine
import FourGates

/-! The signed letters come from the two slots. A sole filled slot
advances its channel. Two filled slots shear their respective channels.
Here and there choose forward or undo. -/
namespace Obelisk.Transfer.Program
open Obelisk.One Obelisk.Grouping Obelisk.Grouping.Orbit
open Obelisk.Paired (Mark)
open Obelisk.Transfer.Shears
noncomputable section

def skip : Code := .join .U .uBack

def slot : Mark → Mark → Code
  | .pair, _ => skip
  | .here, .pair => .V
  | .there, .pair => .vBack
  | .here, _ => .U
  | .there, _ => .uBack

def emit : Words.Word → Code × Code
  | [] => (skip,skip)
  | p :: w => (.join (slot (marks p).1 (marks p).2) (emit w).1,
               .join (slot (marks p).2 (marks p).1) (emit w).2)

theorem skip_effect : denote skip = 1 := mul_inv_cancel u

theorem letter_effect (p : Atom) :
    (denote (slot (marks p).1 (marks p).2),denote (slot (marks p).2 (marks p).1)) =
    Words.letter p := by
  obtain ⟨i,k⟩ := p
  cases i <;> cases k <;> simp [Words.letter,Words.positive,marks,slot,skip_effect,denote]

theorem emitted (w : Words.Word) :
    (denote (emit w).1,denote (emit w).2) = Words.run w := by
  induction w with
  | nil => rw [emit,Words.run]; simp [skip_effect]
  | cons p w ih =>
    rw [Words.run,← letter_effect,← ih]
    rfl

def read (p q : Words.Word) :=
  Code.join (loop (emit p).1 (emit q).1) (loop (emit p).2 (emit q).2)

theorem compiled (p q : Words.Word) :
    denote (read p q) = Shears.central (Bags.B (Words.bag p) (Words.bag q)) := by
  rw [read,denote,denote_loop,denote_loop,← Words.comparison,Words.compareWords,← emitted,← emitted]

variable {P : Type} {H : Op P} (h : Axiom H) {i o e : P}
variable (io : i ≠ o) (ie : i ≠ e) (oe : o ≠ e)
include h io ie oe

theorem letters (w v : Words.Word) (z : ℤ × ℤ) :
    run H i o e (read w v) (encode h i o e z) =
    encode h i o e (z.1,z.2 + Bags.B (Words.bag w) (Words.bag v)) := by
  rw [execute h io ie oe,compiled,translates]

theorem port_profile (w v : Words.Word) :
    (∀ q, run H i o e (read w q) (o,o) = run H i o e (read v q) (o,o)) ↔
    Words.bag w = Words.bag v := by
  have base : (o,o) = encode h i o e (0,0) := by simp [encode,atStep]
  constructor
  · intro eq
    apply (Words.four w v).mp
    intro j
    have same := eq [rep j]
    rw [base,letters h io ie oe, letters h io ie oe] at same
    have result := congrArg Prod.snd (injective h io ie oe same)
    simpa only [Words.interaction_eq,zero_add] using result
  · intro eq q
    rw [base,letters h io ie oe,letters h io ie oe,eq]

/- Uniform grid for comparing all four instructions, before restricting
the second register to the even orbit reachable by the chosen chain. -/
omit h io ie oe in
def both (h : Axiom H) (i o e : P) (z : ℤ × ℤ) :=
  (atStep h i o e z.1, atStep h i o e z.2)

omit h io ie oe in
def gate (H : Op P) (i o e : P) : FourGates.Gate → P × P → P × P
  | .Vx => advance H i o e
  | .Vy => Prod.swap ∘ advance H i o e ∘ Prod.swap
  | .Uxy => control H i o
  | .Uyx => Prod.swap ∘ control H i o ∘ Prod.swap

theorem all_four (g : FourGates.Gate) (z : ℤ × ℤ) :
    gate H i o e g (both h i o e z) = both h i o e (FourGates.step g z) := by
  have v (n : ℤ) : nextPort H i o e (atStep h i o e n) = atStep h i o e (n+1) := by
    change (T h i o e * T h i o e ^ n) o = (T h i o e ^ (n+1)) o
    rw [add_comm,zpow_add,zpow_one]
  have u (m n : ℤ) :
      nextPort H i o (atStep h i o e m) (atStep h i o e n) = atStep h i o e (n+2*m) := by
    change ((Anchors.act h i (atStep h i o e m) * Anchors.act h i o) * T h i o e ^ n) o =
      (T h i o e ^ (n+2*m)) o
    rw [substitution h io ie oe,← zpow_add,add_comm]
  cases g <;> simp [gate,both,advance,control,FourGates.step,v,u]

end
end Obelisk.Transfer.Program
#print axioms Obelisk.Transfer.Program.emitted
#print axioms Obelisk.Transfer.Program.compiled
#print axioms Obelisk.Transfer.Program.letters
#print axioms Obelisk.Transfer.Program.port_profile
#print axioms Obelisk.Transfer.Program.all_four
