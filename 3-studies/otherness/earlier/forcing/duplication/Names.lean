import Mathlib.Data.Fintype.Card
import Crossed
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.FinCases

/-! The integer formulas here are the original signed record H and the four
marks in forcing/reduction/{Copies,Names}.lean. Only possible versus
impossible is kept. No rule reflecting equality of fused copies is used. -/
namespace Obelisk.Duplication.Names

abbrev Bag := Fin 4 → ℤ
def H (v : Bag) : Bag := ![-v 2-v 3, v 3-v 2, v 0+v 1, v 0-v 1]
def isMark : Bag := ![1,0,0,0]
def isntMark : Bag := ![0,1,0,0]
def bothMark : Bag := ![0,0,1,0]
def neitherMark : Bag := ![0,0,0,1]

def Valid (z : Bag) (Q : Bag → Prop) : Prop :=
  ∀ a b, (Q (a+b) ∨ Q (a-b)) ↔ (Q (z+H a) ∨ Q (z+H b))

variable {Q : Bag → Prop} {z : Bag} (h : Valid z Q)
include h

theorem one (x : Bag) : Q x ↔ Q (z+H x) ∨ Q z := by
  have hz : H 0 = 0 := by funext j; fin_cases j <;> decide
  simpa only [add_zero, sub_zero, or_self, hz] using h x 0

theorem join (x y : Bag) : Q (x+y) ∨ Q (x-y) ↔ Q x ∨ Q y := by
  constructor
  · intro pair
    rcases (h x y).mp pair with a | b
    · exact .inl ((one h x).mpr (.inl a))
    · exact .inr ((one h y).mpr (.inl b))
  · intro pair
    by_cases zz : Q z
    · exact .inl ((one h _).mpr (.inr zz))
    apply (h x y).mpr
    exact pair.imp (fun a => ((one h _).mp a).resolve_right zz)
      (fun b => ((one h _).mp b).resolve_right zz)

theorem fill (x : Bag) : Q (H x) ↔ Q x := by
  by_cases zz : Q z
  · exact iff_of_true ((one h _).mpr (.inr zz)) ((one h _).mpr (.inr zz))
  have add (p : Bag) : Q (z+p) → Q p := fun hit =>
    ((join h z p).mp (.inl hit)).resolve_left zz
  have sub (p : Bag) : Q p → Q (z+p) := by
    intro hit
    have hs : Q ((z+p)-z) := by rwa [add_sub_cancel_left]
    exact ((join h (z+p) z).mp (.inr hs)).resolve_right zz
  exact ⟨fun hit => (one h _).mpr (.inl (sub _ hit)),
    fun hit => add _ (((one h _).mp hit).resolve_right zz)⟩

theorem balance :
    Q isMark ∨ Q isntMark ↔ Q bothMark ∨ Q neitherMark := by
  rw [← fill h isMark, ← fill h isntMark,
    show H isMark = bothMark + neitherMark by funext j; fin_cases j <;> decide,
    show H isntMark = bothMark - neitherMark by funext j; fin_cases j <;> decide]
  exact join h _ _

/-- An independent two-output test with the stated responses is incompatible
with the single-detector exchange. -/
theorem crossed (a : ¬Q isMark) (b : ¬Q isntMark) : ¬Q bothMark ∧ ¬Q neitherMark :=
  not_or.mp (mt (balance h).mpr (not_or.mpr ⟨a,b⟩))

end Obelisk.Duplication.Names
#print axioms Obelisk.Duplication.Names.join
#print axioms Obelisk.Duplication.Names.fill
#print axioms Obelisk.Duplication.Names.balance
#print axioms Obelisk.Duplication.Names.crossed
