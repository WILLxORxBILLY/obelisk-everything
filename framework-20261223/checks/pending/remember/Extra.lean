/-
Extra.lean -- limits and repairs for M1 to M4, by the auditor. Lean 4.15.0 core only. No `sorry`.
-/
import Meet
namespace Extra
open Remember Audit12 Meet
variable {V : Type} [Inhabited V] [DecidableEq V] {add : V → V → V} {B : V → V → Bool}

/-! ## 1. present + waiting give the start back (the step the note leaves to the reader) -/
def tot {α : Type} (h : α → Nat) : List α → Nat | [] => 0 | a :: l => h a + tot h l
theorem tot_perm {α : Type} (h : α → Nat) {l m : List α} (p : l.Perm m) : tot h l = tot h m := by
  induction p with
  | nil => rfl
  | cons a _ ih => simp only [tot, ih]
  | swap a b l => simp only [tot]; omega
  | trans _ _ a b => rw [a, b]
theorem flat_tot {α β : Type} (f : α → List β) (q : β → Bool) : ∀ l : List α, (l.flatMap f).countP q = tot (fun a => (f a).countP q) l
  | [] => rfl
  | a :: l => by rw [List.flatMap_cons, List.countP_append, flat_tot f q l]; rfl
theorem tot_map {α β : Type} (g : α → β) (h : β → Nat) : ∀ l : List α, tot h (l.map g) = tot (fun a => h (g a)) l
  | [] => rfl
  | a :: l => by simp only [List.map_cons, tot, tot_map g h l]
/-- number of pairs that would make w, from the list of present meanings alone -/
def fromMeanings (add : V → V → V) (B : V → V → Bool) (w : V) (L : List V) : Nat := tot (fun a => L.countP (fun b => B a b && add a b == w)) L
theorem pairs_from_meanings (first : List V) (l : List (Item × Item)) (w : V) : pairsOf add B first l w = fromMeanings add B w ((world first l).map (mean add first)) := by
  unfold pairsOf pairs fromMeanings
  rw [flat_tot, tot_map]
  congr 1; funext u
  rw [List.countP_map, List.countP_filter, List.countP_map]
  congr 1; funext v
  simp only [Function.comp, makes, Bool.and_comm]
theorem fromMeanings_perm (w : V) {L M : List V} (p : L.Perm M) : fromMeanings add B w L = fromMeanings add B w M := by
  unfold fromMeanings
  rw [tot_perm _ p]; congr 1; funext a; exact p.countP_eq _
theorem same_amounts_perm {first first' : List V} {l l' : List (Item × Item)} (h : ∀ w, presentOf add first l w = presentOf add first' l' w) :
    ((world first l).map (mean add first)).Perm ((world first' l').map (mean add first')) := by
  rw [List.perm_iff_count]; intro w
  have := h w; unfold presentOf at this
  show List.countP (· == w) _ = List.countP (· == w) _
  rw [List.countP_map, List.countP_map]; exact this
/-- **Same present amounts and same waiting amount of w: same start amount of w.** -/
theorem start_from_present_and_waiting {first first' : List V} {l l' : List (Item × Item)} (r : Runs add B first l) (r' : Runs add B first' l')
    (h : ∀ w, presentOf add first l w = presentOf add first' l' w) (w : V) (k : waitingOf add B first l w = waitingOf add B first' l' w) : startOf add first w = startOf add first' w := by
  have a := run_allowed r; have b := run_allowed r'
  have x := balance l a.1 a.2 w; have y := balance l' b.1 b.2 w
  have e : pairsOf add B first l w = pairsOf add B first' l' w := by rw [pairs_from_meanings, pairs_from_meanings]; exact fromMeanings_perm w (same_amounts_perm h)
  have := h w; omega
/-- **What is present, by meaning alone, still bounds the start.** -/
theorem start_bounds {first : List V} {l : List (Item × Item)} (r : Runs add B first l) (w : V) :
    startOf add first w ≤ presentOf add first l w ∧ presentOf add first l w ≤ startOf add first w + pairsOf add B first l w := by
  have a := run_allowed r
  have x := balance l a.1 a.2 w
  refine ⟨?_, by omega⟩
  unfold startOf presentOf world; rw [List.countP_append]; exact Nat.le_add_right _ _

/-! ## 2. If each comparison is performed both ways, the present amounts keep the start's parity for ever -/
def bothWays (l : List (Item × Item)) : List (Item × Item) := l.flatMap (fun p => [p, (p.2, p.1)])
theorem parity (comm : ∀ x y, add x y = add y x) (first : List V) (w : V) : ∀ l : List (Item × Item),
    presentOf add first (bothWays l) w = startOf add first w + 2 * l.countP (makes add first w) := by
  intro l
  have e : ∀ l : List (Item × Item), (bothWays l).countP (makes add first w) = 2 * l.countP (makes add first w) := by
    intro l; induction l with
    | nil => rfl
    | cons p l ih =>
      have s : makes add first w (p.2, p.1) = makes add first w p := by unfold makes; rw [comm]
      have : bothWays (p :: l) = p :: (p.2, p.1) :: bothWays l := rfl
      rw [this, List.countP_cons, List.countP_cons, List.countP_cons, ih, s]; split <;> omega
  unfold presentOf world startOf; rw [List.countP_append, List.countP_map, ← e l]; rfl
theorem parity_kept (comm : ∀ x y, add x y = add y x) (first : List V) (w : V) (l : List (Item × Item)) : presentOf add first (bothWays l) w % 2 = startOf add first w % 2 := by
  rw [parity comm]; omega
/-- **so {x, y} and {x, x, y} never hold the same amounts, whatever is done, if every comparison is performed both ways** -/
theorem never_meet (l l' : List (Item × Item)) : presentOf a1 startA (bothWays l) 1 ≠ presentOf a1 startB (bothWays l') 1 := by
  intro e
  have p := parity_kept (add := a1) (by decide) startA 1 l; have q := parity_kept (add := a1) (by decide) startB 1 l'
  rw [e, q] at p; revert p; decide

/-! ## 3. The "smallest example" is not the smallest -/
def acts2 : List (Item × Item) := [(.start 0, .start 1), (.start 1, .made (.start 0) (.start 1))]
def acts1 : List (Item × Item) := [(.start 0, .start 2)]
/-- {x, y} after two acts and {x, x, y} after one act: both hold 2 x, 1 y, 1 (x + y) -/
theorem meet_sooner : (∀ w, presentOf a1 startA acts2 w = presentOf a1 startB acts1 w) ∧ presentOf a1 startA acts2 1 = 2 ∧ presentOf a1 startA acts2 2 = 1 ∧ presentOf a1 startA acts2 3 = 1 ∧
    acts2.Nodup ∧ Allowed a1 B1 startA acts2 ∧ acts1.Nodup ∧ Allowed a1 B1 startB acts1 := by unfold Allowed; decide
/-- {x, y} after one act and {x, y, x + y} after none -/
theorem meet_soonest : (∀ w, presentOf a1 startA [(.start 0, .start 1)] w = presentOf a1 [1, 2, 3] [] w) ∧ Allowed a1 B1 startA [(.start 0, .start 1)] := by unfold Allowed; decide

/-! ## 4. The amounts do not say which kind of pair is still undone; but they do name a meaning that can be made -/
/-- **With one item of each meaning present, every ordered kind of pair (a, b) may already be used up.** So no rule that reads the amounts and names the two meanings always names an undone pair. -/
theorem any_kind_may_be_used_up : ∀ a b : Fin 4, B1 a b = true →
    (∀ w : Fin 4, presentOf a1 [a, b] [(.start 0, .start 1)] w = if w = 0 then 0 else 1) ∧ Allowed a1 B1 [a, b] [(.start 0, .start 1)] ∧
    (∀ p, p ∈ pairs a1 B1 [a, b] [(.start 0, .start 1)] → mean a1 [a, b] p.1 = a → mean a1 [a, b] p.2 = b → p ∈ [(Item.start 0, Item.start 1)]) := by
  unfold Allowed; decide
/-- the premises of M3 are met by one pair -/
theorem rules1 : Rules a1 B1 := ⟨by decide, by decide, by decide, by decide⟩
def S1 : List (Fin 4) := [1, 2, 3]
theorem good_nonzero {first : List (Fin 4)} (h : ∀ i, i < first.length → first.getD i default ≠ 0) : ∀ x, Good a1 B1 first x → mean a1 first x ∈ S1
  | .start i, g => by
    have k := h i g
    show first.getD i default ∈ S1
    revert k; generalize first.getD i default = v; revert v; decide
  | .made u v, g => by
    show a1 (mean a1 first u) (mean a1 first v) ∈ S1
    have k := g.2.2
    revert k; generalize mean a1 first u = p; generalize mean a1 first v = q; revert p q; decide
theorem reachA : Reach a1 B1 startA S1 where
  only := good_nonzero (by decide)
  all := by
    intro w hw
    rcases (by revert w; decide : ∀ w, w ∈ S1 → w = 1 ∨ w = 2 ∨ w = 3) w hw with e | e | e
    · exact ⟨.start 0, show (0:Nat) < 2 by decide, by rw [e]; decide⟩
    · exact ⟨.start 1, show (1:Nat) < 2 by decide, by rw [e]; decide⟩
    · exact ⟨.made (.start 0) (.start 1), ⟨show (0:Nat) < 2 by decide, show (1:Nat) < 2 by decide, by decide⟩, by rw [e]; decide⟩
  other := by decide
theorem reachB : Reach a1 B1 startB S1 where
  only := good_nonzero (by decide)
  all := by
    intro w hw
    rcases (by revert w; decide : ∀ w, w ∈ S1 → w = 1 ∨ w = 2 ∨ w = 3) w hw with e | e | e
    · exact ⟨.start 0, show (0:Nat) < 3 by decide, by rw [e]; decide⟩
    · exact ⟨.start 2, show (2:Nat) < 3 by decide, by rw [e]; decide⟩
    · exact ⟨.made (.start 0) (.start 2), ⟨show (0:Nat) < 3 by decide, show (2:Nat) < 3 by decide, by decide⟩, by rw [e]; decide⟩
  other := by decide
theorem one_pair_meets : ∃ K0, ∀ K, K0 ≤ K → ∃ m m', Runs a1 B1 startA m ∧ Runs a1 B1 startB m' ∧ (∀ w, w ∈ S1 → presentOf a1 startA m w = K) ∧ (∀ w, presentOf a1 startA m w = presentOf a1 startB m' w) := they_can_meet rules1 (by decide) (by decide) reachA reachB

/-- the listed orders in `they_meet` can really be done as listed, one act after another, and so can the shorter ones -/
theorem listed_orders_are_runs : Runs a1 B1 startA actsA ∧ Runs a1 B1 startB actsB ∧ Runs a1 B1 startA acts2 ∧ Runs a1 B1 startB acts1 :=
  ⟨.act (l := [(.start 0, .start 1), (.start 1, .start 0)]) (.act (l := [(.start 0, .start 1)]) (.act (l := []) .nil (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide),
   .act (l := [(.start 0, .start 2)]) (.act (l := []) .nil (by decide) (by decide)) (by decide) (by decide),
   .act (l := [(.start 0, .start 1)]) (.act (l := []) .nil (by decide) (by decide)) (by decide) (by decide),
   .act (l := []) .nil (by decide) (by decide)⟩

/-! ## 5. Same amounts, but one meaning can be made next in one world and not in the other -/
theorem same_amounts_other_futures : (∀ w, presentOf a1 [1, 2] [(.start 0, .start 1), (.start 1, .start 0)] w = presentOf a1 [1, 2, 3, 3] [] w) ∧
    waitingOf a1 B1 [1, 2] [(.start 0, .start 1), (.start 1, .start 0)] 3 = 0 ∧ waitingOf a1 B1 [1, 2, 3, 3] [] 3 = 2 := by decide
/-- the balance needs no rule about otherness at all: it holds for any table B and any operation add -/
theorem balance_is_bookkeeping (add : V → V → V) (B : V → V → Bool) (first : List V) (l : List (Item × Item)) (nd : l.Nodup) (ok : Allowed add B first l) (w : V) :
    presentOf add first l w + waitingOf add B first l w = startOf add first w + pairsOf add B first l w := balance l nd ok w

#print axioms start_from_present_and_waiting
#print axioms start_bounds
#print axioms parity_kept
#print axioms never_meet
#print axioms meet_sooner
#print axioms meet_soonest
#print axioms any_kind_may_be_used_up
#print axioms one_pair_meets
#print axioms listed_orders_are_runs
#print axioms same_amounts_other_futures
end Extra
