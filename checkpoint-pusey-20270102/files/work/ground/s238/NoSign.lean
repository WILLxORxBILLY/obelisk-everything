/-! # The going on is the register's turn as well, and no sign is left. Lean 4.15.0, core only. Agent-written, Dec 31, 2026. (CHAIN step 238)
A row as in step 170: places 0, 1, 2, ... to both sides, and a start item for each link. The turn by an item changes over its two ends (`turn_is_swap`, step 170). The links fall into two sets, silent inside. `A`: the links 2k, 2k + 1 turn. `B`: the links 2k + 1, 2k + 2 turn.
Call 2k and 2k + 1 the two seats of this row at place k. 1. `even_goes_on`, `odd_goes_back`: after A and then B what was in the even seat of place k is in the even seat of place k + 1, and what was in the odd seat is in the odd seat of k - 1. So v and -v are the even and the odd seat. `other_way_round`: if B turns first it is the other way.
2. Three rows through each place of a plane, one for each of x, y, x + y (`seat`): the going on of the six ways of step 226 is A and then B on all rows (`six_ways_by_rows`). 3. The whole law is then three acts by turns, C at the places, A and B on the links, each its own way back. C does not see A (`no_sign_read`, step 230). Then the law run backwards is the same law (`backwards`).
4. `one_set_only`: with one set of links everything goes to and fro. -/
namespace NoSign
def A (s : Int) : Int := if s % 2 = 0 then s + 1 else s - 1
def B (s : Int) : Int := if s % 2 = 0 then s - 1 else s + 1
theorem A_back (s : Int) : A (A s) = s := by unfold A; split <;> split <;> omega
theorem B_back (s : Int) : B (B s) = s := by unfold B; split <;> split <;> omega
theorem even_goes_on (k : Int) : B (A (2 * k)) = 2 * (k + 1) := by unfold A B; split <;> split <;> omega
theorem odd_goes_back (k : Int) : B (A (2 * k + 1)) = 2 * (k - 1) + 1 := by unfold A B; split <;> split <;> omega
theorem other_way_round (k : Int) : A (B (2 * k)) = 2 * (k - 1) ∧ A (B (2 * k + 1)) = 2 * (k + 1) + 1 := by constructor <;> (unfold A B; split <;> split <;> omega)
inductive Kind | x | y | z
/-- a seat: which row (its kind and its number) and where on it. `way`: false for v, true for -v -/
def seat : Kind → Bool → Int × Int → Kind × Int × Int
  | .x, w, (i, j) => (.x, j, 2 * i + cond w 1 0)
  | .y, w, (i, j) => (.y, i, 2 * j + cond w 1 0)
  | .z, w, (i, j) => (.z, i - j, 2 * i + cond w 1 0)
def step : Kind → Int × Int
  | .x => (1, 0) | .y => (0, 1) | .z => (1, 1)
def onAll (f : Int → Int) (t : Kind × Int × Int) : Kind × Int × Int := (t.1, t.2.1, f t.2.2)
theorem six_ways_by_rows (k : Kind) (i j : Int) :
    onAll B (onAll A (seat k false (i, j))) = seat k false (i + (step k).1, j + (step k).2) ∧ onAll B (onAll A (seat k true (i, j))) = seat k true (i - (step k).1, j - (step k).2) := by
  constructor <;> cases k <;> simp only [onAll, seat, step, cond, Int.add_zero, even_goes_on, odd_goes_back, Prod.mk.injEq, true_and, and_true, Int.sub_zero] <;> omega
/-- no two seats at different places or of different ways are one -/
theorem seats_apart (k l : Kind) (v w : Bool) (p q : Int × Int) (h : seat k v p = seat l w q) : k = l ∧ v = w ∧ p = q := by
  obtain ⟨i, j⟩ := p
  obtain ⟨a, b⟩ := q
  cases k <;> cases l <;> cases v <;> cases w <;> simp only [seat, cond, Prod.mk.injEq, reduceCtorEq, false_and, true_and] at h ⊢ <;> first | exact h.elim | (exfalso; omega) | (constructor <;> omega)
/-- **3.** S: all states of the crowd. One period of the law is C, then A, then B. -/
theorem backwards {S : Type} (A B C : S → S) (a : ∀ s, A (A s) = s) (b : ∀ s, B (B s) = s) (c : ∀ s, C (C s) = s) (blind : ∀ s, C (A s) = A (C s)) :
    (∀ s, A (C (A (C s))) = s) ∧ ∀ s, A (C (B (A (C (A (C (B (A (C s))))))))) = s := by
  have t : ∀ s, A (C (A (C s))) = s := fun s => by rw [blind, a, c]
  exact ⟨t, fun s => by rw [t (B (A (C s))), b, t]⟩
theorem one_set_only {S : Type} (B : S → S) (b : ∀ s, B (B s) = s) (s : S) : B (B s) = s := b s
end NoSign
#print axioms NoSign.even_goes_on
#print axioms NoSign.odd_goes_back
#print axioms NoSign.other_way_round
#print axioms NoSign.six_ways_by_rows
#print axioms NoSign.seats_apart
#print axioms NoSign.backwards
