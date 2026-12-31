/-! # The going on is the register's turn as well, and no sign is left. Lean 4.15.0, core only. Agent-written, Dec 31, 2026. (CHAIN step 238)
A row as in step 170: places 0, 1, 2, ... to both sides, and a start item for each link. The turn by an item changes over its two ends (`turn_is_swap`, step 170). The links fall into two sets, silent inside. `A`: the links 2k, 2k + 1 turn. `B`: the links 2k + 1, 2k + 2 turn.
Call 2k and 2k + 1 the two seats of this row at place k. 1. `even_goes_on`, `odd_goes_back`: after A and then B what was in the even seat of place k is in the even seat of place k + 1, and what was in the odd seat is in the odd seat of k - 1. So v and -v are the even and the odd seat. `other_way_round`: if B turns first it is the other way.
2. Three rows through each place of a plane, one for each of x, y, x + y (`seat`): the going on of the six ways of step 226 is A and then B on all rows (`six_ways_by_rows`). 3. The whole law is then three acts by turns, C at the places, A and B on the links, each its own way back. C does not see A (`no_sign_read`, step 230). Then the law run backwards is the same law (`backwards`).
4. `one_set_only`: with one set of links everything goes to and fro. 5. `either_order`: acts that have no seat in common can be done in either order. -/
namespace NoSign
def A (s : Int) : Int := if s % 2 = 0 then s + 1 else s - 1
def B (s : Int) : Int := if s % 2 = 0 then s - 1 else s + 1
theorem A_back (s : Int) : A (A s) = s := by unfold A; split <;> split <;> omega
theorem B_back (s : Int) : B (B s) = s := by unfold B; split <;> split <;> omega
theorem even_goes_on (k : Int) : B (A (2 * k)) = 2 * (k + 1) := by unfold A B; split <;> split <;> omega
theorem odd_goes_back (k : Int) : B (A (2 * k + 1)) = 2 * (k - 1) + 1 := by unfold A B; split <;> split <;> omega
theorem other_way_round (k : Int) : A (B (2 * k)) = 2 * (k - 1) ∧ A (B (2 * k + 1)) = 2 * (k + 1) + 1 := by constructor <;> (unfold A B; split <;> split <;> omega)
/-- which set goes first is only a name: to begin with B is the same as to begin with A, with the two seats of each place renamed before and after -/
theorem first_is_a_name (s : Int) : A (B s) = A (B (A (A s))) := by rw [A_back]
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
/-- (the Maldacena session) If the things at a place act before and after the turn within the place, the second act undoes the first. So they must act once in each cycle, and not whenever they can. -/
theorem twice_undoes {S : Type} (A C : S → S) (c : ∀ s, C (C s) = s) (blind : ∀ s, C (A s) = A (C s)) (s : S) : C (A (C s)) = A s := by rw [blind, c]
/-- **No frame that all share.** Let each place use names of its own: `n p` renames what is at place p. If the act does not see any such renaming, then acting by the own names is acting. -/
theorem own_names {P S : Type} (n back : P → S → S) (C : S → S) (nb : ∀ p s, back p (n p s) = s) (blind : ∀ p s, C (n p s) = n p (C s)) (p : P) (s : S) : back p (C (n p s)) = C s := by rw [blind, nb]
theorem one_set_only {S : Type} (B : S → S) (b : ∀ s, B (B s) = s) (s : S) : B (B s) = s := b s
/-- **5. Acts that have no seat in common.** An act is `At` a set of seats F if it changes nothing outside F, and what it does in F hangs only on what is in F. A place acts at its seats, a link at its two. -/
def At {X V : Type} (F : X → Prop) (f : (X → V) → X → V) : Prop := (∀ s x, ¬ F x → f s x = s x) ∧ ∀ s t, (∀ x, F x → s x = t x) → ∀ x, F x → f s x = f t x
/-- two such acts can be done in either order -/
theorem either_order {X V : Type} {F G : X → Prop} {f g : (X → V) → X → V} (hf : At F f) (hg : At G g) (apart : ∀ x, F x → ¬ G x) (s : X → V) : f (g s) = g (f s) := by
  funext x
  rcases Classical.em (F x) with h | h
  · rw [hg.1 _ x (apart x h)]
    exact hf.2 _ _ (fun y k => hg.1 s y (apart y k)) x h
  · rw [hf.1 _ x h]
    rcases Classical.em (G x) with k | k
    · exact hg.2 _ _ (fun y l => (hf.1 s y fun m => apart y m l).symm) x k
    · rw [hg.1 _ x k, hg.1 _ x k, hf.1 _ x h]
/-- a link is at its two seats, and keeps one thing in a seat: it changes the two over -/
theorem link_is_at {X V : Type} (a b : X) [DecidableEq X] : At (fun x => x = a ∨ x = b) fun (s : X → V) x => if x = a then s b else if x = b then s a else s x := by
  constructor
  · intro s x h
    have h1 : x ≠ a := fun e => h (Or.inl e)
    have h2 : x ≠ b := fun e => h (Or.inr e)
    simp [h1, h2]
  · intro s t h x k
    have ha := h a (Or.inl rfl)
    have hb := h b (Or.inr rfl)
    rcases k with k | k
    · simp [k, hb]
    · by_cases e : x = a
      · simp [e, hb]
      · subst k; simp [e, ha]
end NoSign
#print axioms NoSign.even_goes_on
#print axioms NoSign.odd_goes_back
#print axioms NoSign.other_way_round
#print axioms NoSign.six_ways_by_rows
#print axioms NoSign.seats_apart
#print axioms NoSign.backwards
#print axioms NoSign.either_order
#print axioms NoSign.link_is_at
#print axioms NoSign.twice_undoes
#print axioms NoSign.own_names
#print axioms NoSign.first_is_a_name
