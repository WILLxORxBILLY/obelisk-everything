import Stops
import Mathlib.Data.Fintype.BigOperators
namespace Passage.Blueprint.Stops
set_option autoImplicit false

inductive Side | isYes | isNo | both | neither

def classify (y z : Nat) : Side :=
  if y = 0 then (if z = 0 then .neither else .isNo)
  else (if z = 0 then .isYes else .both)

def yes (n : Nat) := (Finset.univ.filter (@Hit n)).card
def no (n : Nat) := (Finset.univ.filter (fun t : Draw n => ¬ Hit t)).card

theorem counts (n : Nat) : yes n = n.factorial ∧ no n = (n+1)^n - n.factorial := by
  have eq := exact_count n
  rw [Fintype.card_subtype] at eq
  refine ⟨eq,?_⟩
  have tot := Finset.card_filter_add_card_filter_not (s:=Finset.univ) (@Hit n)
  rw [eq,Finset.card_univ] at tot
  have card : Fintype.card (Draw n) = (n+1)^n := by
    simp [Draw]
  rw [card] at tot
  unfold no
  omega

theorem both (n : Nat) (h : 0 < n) : classify (yes n) (no n) = .both := by
  have y : 0 < yes n := (counts n).1.symm ▸ Nat.factorial_pos n
  have z : 0 < no n := by
    apply Finset.card_pos.mpr
    refine ⟨fun _ => 0,Finset.mem_filter.mpr ⟨Finset.mem_univ _,?_⟩⟩
    intro hit
    have p := hit ⟨n-1,by omega⟩
    simp [above,show n-(n-1)=1 by omega] at p
  simp [classify,y.ne',z.ne']

theorem even (n : Nat) (h : 2 ≤ n) : yes n % 2 = 0 := by
  rw [(counts n).1]
  exact Nat.mod_eq_zero_of_dvd (Nat.dvd_factorial (by decide : 0 < 2) h)

#print axioms counts
#print axioms both
#print axioms even
end Passage.Blueprint.Stops
