/-
Twice.lean -- is "each ordered pair once" forced by "an item is its derivation"? Lean 4.15.0 core only. No `sorry`. Any size.
Here the record is a list of OCCURRENCES. Each act names two places in the list and adds one more entry, always, also when it is a repeat.
Nothing here says whether an item is the entry (its occurrence) or the term the entry holds (its derivation).
-/
import Remember
namespace Twice
open Remember
/-- the term at place i -/
def nth (l : List Item) (i : Nat) : Item := (l[i]?).getD (.start 0)
/-- the record after the acts (newest act first); k start items -/
def build (k : Nat) : List (Nat × Nat) → List Item
  | [] => (List.range k).map .start
  | p :: a => build k a ++ [.made (nth (build k a) p.1) (nth (build k a) p.2)]
/-- each act uses two places that are already filled -/
def Valid (k : Nat) : List (Nat × Nat) → Prop
  | [] => True
  | p :: a => (p.1 < (build k a).length ∧ p.2 < (build k a).length) ∧ Valid k a
theorem nth_app {l m : List Item} {i : Nat} (h : i < l.length) : nth (l ++ m) i = nth l i := by
  unfold nth; rw [List.getElem?_append_left h]
theorem nth_mem {l : List Item} {i : Nat} (h : i < l.length) : l[i]? = some (nth l i) := by
  unfold nth; rw [List.getElem?_eq_getElem h]; rfl
theorem inside (k : Nat) : ∀ a, Valid k a → ∀ q, q ∈ a → q.1 < (build k a).length ∧ q.2 < (build k a).length
  | [], _, _, h => by cases h
  | p :: a, v, q, h => by
      have len : (build k (p :: a)).length = (build k a).length + 1 := by simp [build]
      rw [len]
      rcases List.mem_cons.mp h with e | e
      · rw [e]; exact ⟨Nat.lt_succ_of_lt v.1.1, Nat.lt_succ_of_lt v.1.2⟩
      · have := inside k a v.2 q e; exact ⟨Nat.lt_succ_of_lt this.1, Nat.lt_succ_of_lt this.2⟩
/-- the record is the start, then one entry for each act, each read in the final record -/
theorem shape (k : Nat) : ∀ a, Valid k a →
    build k a = (List.range k).map .start ++ a.reverse.map (fun q => .made (nth (build k a) q.1) (nth (build k a) q.2))
  | [], _ => by simp [build]
  | p :: a, v => by
      have ih := shape k a v.2
      have same : ∀ q, q ∈ a.reverse → Item.made (nth (build k (p :: a)) q.1) (nth (build k (p :: a)) q.2) = .made (nth (build k a) q.1) (nth (build k a) q.2) := by
        intro q hq
        have i := inside k a v.2 q (List.mem_reverse.mp hq)
        show Item.made (nth (build k a ++ _) q.1) (nth (build k a ++ _) q.2) = _
        rw [nth_app i.1, nth_app i.2]
      have last : Item.made (nth (build k (p :: a)) p.1) (nth (build k (p :: a)) p.2) = .made (nth (build k a) p.1) (nth (build k a) p.2) := by
        show Item.made (nth (build k a ++ _) p.1) (nth (build k a ++ _) p.2) = _
        rw [nth_app v.1.1, nth_app v.1.2]
      rw [List.reverse_cons, List.map_append, List.map_congr_left same, ← List.append_assoc, ← ih, List.map_singleton, last]; rfl
theorem place_unique {l : List Item} (nd : l.Nodup) {i j : Nat} (hi : i < l.length) (hj : j < l.length) (e : nth l i = nth l j) : i = j :=
  List.getElem?_inj hi nd (by rw [nth_mem hi, nth_mem hj, e])
theorem starts_nodup (k : Nat) : ((List.range k).map Item.start).Nodup := by
  unfold List.Nodup; rw [List.pairwise_map]; exact (List.nodup_range _).imp (fun {a b} h e => h (by cases e; rfl))
/-- **The two premises are one.** The record holds no derivation twice exactly when no ordered pair of places acted twice. -/
theorem once_iff_no_twins (k : Nat) : ∀ a, Valid k a → ((build k a).Nodup ↔ a.Nodup)
  | [], _ => ⟨fun _ => List.nodup_nil, fun _ => starts_nodup k⟩
  | p :: a, v => by
      have ih := once_iff_no_twins k a v.2
      have sh := shape k a v.2
      have key : (build k a).Nodup → (Item.made (nth (build k a) p.1) (nth (build k a) p.2) ∈ build k a ↔ p ∈ a) := by
        intro nd; constructor
        · intro h
          rw [sh, List.mem_append] at h
          rcases h with h | h
          · obtain ⟨_, _, e⟩ := List.mem_map.mp h; cases e
          · obtain ⟨q, hq, e⟩ := List.mem_map.mp h
            rw [← sh] at e
            have hq := List.mem_reverse.mp hq
            have i := inside k a v.2 q hq
            injection e with e1 e2
            have a1 := place_unique nd i.1 v.1.1 e1
            have a2 := place_unique nd i.2 v.1.2 e2
            have : q = p := by cases p; cases q; simp only at a1 a2; rw [a1, a2]
            rw [← this]; exact hq
        · intro h
          rw [sh, ← sh]; rw [sh]
          exact List.mem_append.mpr (.inr (List.mem_map.mpr ⟨p, List.mem_reverse.mpr h, by rw [← sh]⟩))
      constructor
      · intro h
        have h : (build k a ++ [_]).Nodup := h
        unfold List.Nodup at h; rw [List.pairwise_append] at h
        have nd : (build k a).Nodup := h.1
        exact List.nodup_cons.mpr ⟨fun m => h.2.2 _ ((key nd).mpr m) _ (List.mem_singleton.mpr rfl) rfl, ih.mp nd⟩
      · intro h
        have h := List.nodup_cons.mp h
        have nd := ih.mpr h.2
        show (build k a ++ [_]).Nodup
        unfold List.Nodup; rw [List.pairwise_append]
        refine ⟨nd, List.pairwise_singleton _ _, fun x hx y hy e => h.1 ((key nd).mp ?_)⟩
        rw [List.mem_singleton] at hy; rw [← hy, ← e]; exact hx
/-- Same item type, same equality of terms, and still two entries: x, y, and [x, y] performed twice. So the type of terms does not decide it. -/
theorem two_entries_one_term : (build 2 [(0, 1), (0, 1)]).length = 4 ∧ (build 2 [(0, 1), (0, 1)]).eraseDups.length = 3 ∧
    nth (build 2 [(0, 1), (0, 1)]) 2 = nth (build 2 [(0, 1), (0, 1)]) 3 := by decide

/-- the premises are met, and the case is not empty: x, y with [x, y] twice and [y, x] twice -/
theorem repeats_example : Valid 2 [(1, 0), (0, 1), (1, 0), (0, 1)] ∧ ([(1, 0), (0, 1), (1, 0), (0, 1)].map (fun p : Nat × Nat => (p.2, p.1))).Perm [(1, 0), (0, 1), (1, 0), (0, 1)] ∧
    ¬ (build 2 [(1, 0), (0, 1), (1, 0), (0, 1)]).Nodup := by
  refine ⟨by simp [Valid, build], ?_, by decide⟩
  exact (List.Perm.swap _ _ _).trans ((List.Perm.swap _ _ _).cons _ |>.cons _)

/-! ## What does not need the choice: the signed amounts, with repeats allowed -/
variable {V : Type} [Inhabited V] [DecidableEq V] {add : V → V → V} {B : V → V → Bool}
def turnRound (p : Nat × Nat) : Nat × Nat := (p.2, p.1)
/-- signed amount of w among all entries, repeats counted -/
def signed (add : V → V → V) (first : List V) (c : V → V → Int) (l : List Item) (w : V) : Int :=
  sum (l.map (fun x => if mean add first x == w then val add first c x else 0))
/-- **If every pair acted as often one way as the other way, any number of times and in any order, the signed amounts are the start's.** -/
theorem signed_with_repeats (comm : ∀ x y, add x y = add y x) (first : List V) (c : V → V → Int) (T : Turned B c) (a : List (Nat × Nat)) (v : Valid first.length a)
    (pos : ∀ q, q ∈ a → B (mean add first (nth (build first.length a) q.1)) (mean add first (nth (build first.length a) q.2)) = true)
    (even : (a.map turnRound).Perm a) (w : V) :
    signed add first c (build first.length a) w = signed add first c ((List.range first.length).map .start) w := by
  let t : Nat × Nat → Item × Item := fun q => (nth (build first.length a) q.1, nth (build first.length a) q.2)
  have s : signed add first c (build first.length a) w = signed add first c ((List.range first.length).map .start) w + sum (a.reverse.map (fun q => gives add first c w (t q))) := by
    have e := congrArg (fun l => signed add first c l w) (shape first.length a v)
    simp only at e
    rw [e]; unfold signed; rw [List.map_append, sum_app]; congr 1
    rw [List.map_map]; rfl
  have r : sum (a.reverse.map (fun q => gives add first c w (t q))) = sum (a.map (fun q => gives add first c w (t q))) := sum_perm ((List.reverse_perm a).map _)
  have z := sum_perm (even.map (fun q => gives add first c w (t q)))
  have g : a.map ((fun q => gives add first c w (t q)) ∘ turnRound) = a.map (fun q => - gives add first c w (t q)) :=
    List.map_congr_left (fun q hq => gives_swap comm c T w (t q) (pos q hq))
  rw [List.map_map, g, sum_neg] at z
  rw [s, r]; omega
#print axioms once_iff_no_twins
#print axioms two_entries_one_term
#print axioms repeats_example
#print axioms signed_with_repeats
end Twice
