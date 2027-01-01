import Mathlib.Algebra.BigOperators.Group.Finset
import Mathlib.Data.Real.Basic
import Mathlib.Tactic
/-! # Each way once, for every measure that does not ask who came first. Lean 4.15.0, Mathlib. Agent-written, Jan 1, 2027. (CHAIN step 338)
A thing is a start thing or [p, q]. `turn c d` puts [d, c] for [c, d] and [c, d] for [d, c], wherever they stand (from Bend.lean, step 330; repeated here so that this file stands alone).
1. `untouched`   a thing that holds neither [c, d] nor [d, c] is not changed.
2. `apart`       a link e f with no [c, d] and no [d, c] inside e or f, and that is not c d itself, keeps its sign, whatever its depth.
3. `each_way`    W: things; w: any weight on them. Let W and w be the same after every turn of the links. Let no link stand inside another. Then all ways to give the signs, that differ only by turning, have the same weight.
4. `same_count`  depth, size, and every count that treats the two makers alike, is the same after a turn.
5. `tied`        if [c, d] is a maker in the link e f, then who holds the link e f holds [c, d]. So for links inside one another it fails.
6. `same_layer`  a thing no deeper than c or d holds no twin of the link c d. So links of one depth never stand inside one another (step 342). -/
namespace Alike
open Classical
variable {S : Type*}
inductive T (S : Type*) | start (s : S) | join (p q : T S)
open T
def depth : T S → ℕ | start _ => 0 | join p q => max (depth p) (depth q) + 1
def mean {V : Type*} [AddCommMonoid V] (m : S → V) : T S → V | start s => m s | join p q => mean m p + mean m q
/-- r is a part of t, or t itself -/
def In (r : T S) : T S → Prop | start s => r = start s | join p q => r = join p q ∨ In r p ∨ In r q
noncomputable def turn (c d : T S) : T S → T S
  | start s => start s
  | join p q => if p = c ∧ q = d then join d c else if p = d ∧ q = c then join c d else join (turn c d p) (turn c d q)
theorem in_depth (r : T S) : ∀ t, In r t → depth r ≤ depth t
  | start _, h => by rw [show r = _ from h]
  | join p q, h => by
    rcases h with h | h | h
    · rw [h]
    · have := in_depth r p h; simp only [depth]; omega
    · have := in_depth r q h; simp only [depth]; omega
theorem in_self : ∀ t : T S, In t t | start _ => rfl | join _ _ => Or.inl rfl
theorem low (c d : T S) : ∀ t, depth t ≤ max (depth c) (depth d) → turn c d t = t
  | start _, _ => rfl
  | join p q, h => by
    simp only [depth] at h
    have a : ¬(p = c ∧ q = d) := by rintro ⟨rfl, rfl⟩; omega
    have b : ¬(p = d ∧ q = c) := by rintro ⟨rfl, rfl⟩; omega
    simp only [turn, if_neg a, if_neg b]; rw [low c d p (by omega), low c d q (by omega)]
theorem same_depth (c d : T S) : ∀ t, depth (turn c d t) = depth t
  | start _ => rfl
  | join p q => by
    unfold turn; split_ifs with h h'
    · rw [h.1, h.2]; simp only [depth, max_comm]
    · rw [h'.1, h'.2]; simp only [depth, max_comm]
    · simp only [depth, same_depth c d p, same_depth c d q]
theorem same_mean {V : Type*} [AddCommMonoid V] (m : S → V) (c d : T S) : ∀ t, mean m (turn c d t) = mean m t
  | start _ => rfl
  | join p q => by
    unfold turn; split_ifs with h h'
    · rw [h.1, h.2]; simp only [mean, add_comm]
    · rw [h'.1, h'.2]; simp only [mean, add_comm]
    · simp only [mean, same_mean m c d p, same_mean m c d q]
theorem turn_link (c d : T S) : turn c d (join c d) = join d c := by simp [turn]
theorem turn_twin (c d : T S) : turn c d (join d c) = join c d := by
  unfold turn; split_ifs with h h'
  · rw [h.1, h.2]
  · rfl
  · exact absurd ⟨rfl, rfl⟩ h'
theorem turn_turn (c d : T S) : ∀ t, turn c d (turn c d t) = t
  | start _ => rfl
  | join p q => by
    by_cases h : p = c ∧ q = d
    · rw [h.1, h.2, turn_link, turn_twin]
    by_cases h' : p = d ∧ q = c
    · rw [h'.1, h'.2, turn_twin, turn_link]
    have hc := low c d c (le_max_left _ _); have hd := low c d d (le_max_right _ _); have ip := turn_turn c d p; have iq := turn_turn c d q
    have e : turn c d (join p q) = join (turn c d p) (turn c d q) := by simp only [turn, if_neg h, if_neg h']
    have a : ¬(turn c d p = c ∧ turn c d q = d) := fun k => h ⟨by rw [← ip, k.1, hc], by rw [← iq, k.2, hd]⟩
    have b : ¬(turn c d p = d ∧ turn c d q = c) := fun k => h' ⟨by rw [← ip, k.1, hd], by rw [← iq, k.2, hc]⟩
    rw [e]; simp only [turn, if_neg a, if_neg b]; rw [ip, iq]
theorem part (c d r : T S) : ∀ t, In r t → In (turn c d r) (turn c d t)
  | start s, h => by rw [show r = _ from h]; exact in_self _
  | join p q, h => by
    rcases h with h | h | h
    · rw [h]; exact in_self _
    all_goals
      by_cases k : p = c ∧ q = d
      · obtain ⟨rfl, rfl⟩ := k; have lo := in_depth r _ h
        rw [turn_link, low p q r (by omega)]; first | exact Or.inr (Or.inr h) | exact Or.inr (Or.inl h)
      by_cases k' : p = d ∧ q = c
      · obtain ⟨rfl, rfl⟩ := k'; have lo := in_depth r _ h
        rw [turn_twin, low q p r (by omega)]; first | exact Or.inr (Or.inr h) | exact Or.inr (Or.inl h)
      have e : turn c d (join p q) = join (turn c d p) (turn c d q) := by simp only [turn, if_neg k, if_neg k']
      rw [e]; first | exact Or.inr (Or.inl (part c d r p h)) | exact Or.inr (Or.inr (part c d r q h))
theorem part_iff (c d r t : T S) : In (turn c d r) (turn c d t) ↔ In r t := ⟨fun h => by have := part c d _ _ h; rwa [turn_turn, turn_turn] at this, part c d r t⟩
/-- the sign of a link for one who holds the parts of t: plus for [c, d] alone, minus for [d, c] alone, 0 for both or none -/
noncomputable def link (c d t : T S) : ℤ := (if In (join c d) t then 1 else 0) - (if In (join d c) t then 1 else 0)
theorem link_turns (c d t : T S) : link c d (turn c d t) = - link c d t := by
  have a := part_iff c d (join c d) t; have b := part_iff c d (join d c) t; rw [turn_link] at a; rw [turn_twin] at b
  simp only [link, a, b]; ring
theorem untouched (c d : T S) : ∀ t, ¬ In (join c d) t → ¬ In (join d c) t → turn c d t = t
  | start _, _, _ => rfl
  | join p q, h, h' => by
    have a : ¬(p = c ∧ q = d) := by rintro ⟨rfl, rfl⟩; exact h (Or.inl rfl)
    have b : ¬(p = d ∧ q = c) := by rintro ⟨rfl, rfl⟩; exact h' (Or.inl rfl)
    simp only [turn, if_neg a, if_neg b]
    rw [untouched c d p (fun k => h (Or.inr (Or.inl k))) (fun k => h' (Or.inr (Or.inl k))), untouched c d q (fun k => h (Or.inr (Or.inr k))) (fun k => h' (Or.inr (Or.inr k)))]
/-- a count that is read off the two makers by a rule F -/
def count (F : ℕ → ℕ → ℕ) (z : ℕ) : T S → ℕ | start _ => z | join p q => F (count F z p) (count F z q)
/-- **Every count that treats the two makers alike is the same after a turn** -/
theorem same_count (F : ℕ → ℕ → ℕ) (z : ℕ) (sym : ∀ a b, F a b = F b a) (c d : T S) : ∀ t, count F z (turn c d t) = count F z t
  | start _ => rfl
  | join p q => by
    unfold turn; split_ifs with h h'
    · rw [h.1, h.2]; simp only [count]; exact sym _ _
    · rw [h'.1, h'.2]; simp only [count]; exact sym _ _
    · simp only [count, same_count F z sym c d p, same_count F z sym c d q]
/-- no twin of the link c d stands in t -/
def Free (c d t : T S) : Prop := ¬ In (join c d) t ∧ ¬ In (join d c) t
theorem apart (c d e f t : T S) (he : Free c d e) (hf : Free c d f) (h : ¬(e = c ∧ f = d)) (h' : ¬(e = d ∧ f = c)) : link e f (turn c d t) = link e f t := by
  have x : turn c d (join e f) = join e f := by simp only [turn, if_neg h, if_neg h']; rw [untouched c d e he.1 he.2, untouched c d f hf.1 hf.2]
  have y : turn c d (join f e) = join f e := by simp only [turn, if_neg (fun k : f = c ∧ e = d => h' ⟨k.2, k.1⟩), if_neg (fun k : f = d ∧ e = c => h ⟨k.2, k.1⟩)]; rw [untouched c d e he.1 he.2, untouched c d f hf.1 hf.2]
  have a := part_iff c d (join e f) t; have b := part_iff c d (join f e) t; rw [x] at a; rw [y] at b
  simp only [link, a, b]
variable {I : Type*} [Fintype I]
noncomputable def flip (A : Finset I) (r : I → ℤ) : I → ℤ := fun i => if i ∈ A then - r i else r i
/-- **Each way has the same weight** -/
theorem each_way (c d : I → T S) (far : ∀ i j, j ≠ i → Free (c i) (d i) (c j) ∧ Free (c i) (d i) (d j) ∧ ¬(c j = c i ∧ d j = d i) ∧ ¬(c j = d i ∧ d j = c i))
    (W : Finset (T S)) (w : T S → ℝ) (closed : ∀ i, ∀ t ∈ W, turn (c i) (d i) t ∈ W) (alike : ∀ i t, w (turn (c i) (d i) t) = w t) (A : Finset I) :
    ∀ r : I → ℤ, ∑ t ∈ W.filter (fun t => ∀ j, link (c j) (d j) t = r j), w t = ∑ t ∈ W.filter (fun t => ∀ j, link (c j) (d j) t = flip A r j), w t := by
  have one : ∀ i r, ∑ t ∈ W.filter (fun t => ∀ j, link (c j) (d j) t = r j), w t = ∑ t ∈ W.filter (fun t => ∀ j, link (c j) (d j) t = flip {i} r j), w t := by
    intro i r
    have go : ∀ r' : I → ℤ, ∀ t, t ∈ W.filter (fun t => ∀ j, link (c j) (d j) t = r' j) → turn (c i) (d i) t ∈ W.filter (fun t => ∀ j, link (c j) (d j) t = flip {i} r' j) := by
      intro r' t ht; rw [Finset.mem_filter] at ht ⊢; refine ⟨closed i t ht.1, fun j => ?_⟩
      by_cases h : j = i
      · subst h; rw [link_turns, ht.2]; simp [flip]
      · obtain ⟨a, b, e, e'⟩ := far i j h; rw [apart _ _ _ _ t a b e e', ht.2]; simp [flip, h]
    have two : flip {i} (flip {i} r) = r := by funext j; by_cases h : j = i <;> simp [flip, h]
    exact Finset.sum_bij' (fun t _ => turn (c i) (d i) t) (fun t _ => turn (c i) (d i) t) (fun t ht => go r t ht) (fun t ht => by have := go _ t ht; rwa [two] at this) (fun t _ => turn_turn _ _ t) (fun t _ => turn_turn _ _ t) (fun t _ => (alike i t).symm)
  induction A using Finset.induction_on with
  | empty => intro r; simp [flip]
  | insert hi ih =>
    rename_i i A
    intro r; rw [ih r, one i (flip A r)]
    have e : flip {i} (flip A r) = flip (insert i A) r := by
      funext j; by_cases h : j = i
      · subst h; simp [flip, hi]
      · simp [flip, h]
    rw [e]
theorem in_trans (a b : T S) (ab : In a b) : ∀ t, In b t → In a t
  | start s, h => by rw [show b = _ from h] at ab; exact ab
  | join p q, h => by
    rcases h with h | h | h
    · rw [h] at ab; exact ab
    · exact Or.inr (Or.inl (in_trans a b ab p h))
    · exact Or.inr (Or.inr (in_trans a b ab q h))
/-- **Links of one depth never stand inside one another** -/
theorem same_layer (c d e : T S) (h : depth e ≤ max (depth c) (depth d)) : Free c d e := by
  constructor <;> intro k <;> have := in_depth _ _ k <;> simp only [depth] at this <;> omega
/-- **One link inside another ties them** -/
theorem tied (c d f t : T S) (h : link (join c d) f t ≠ 0) : In (join c d) t := by
  by_cases a : In (join (join c d) f) t
  · exact in_trans (join c d) (join (join c d) f) (show _ ∨ _ ∨ _ from Or.inr (Or.inl (in_self _))) t a
  by_cases b : In (join f (join c d)) t
  · exact in_trans (join c d) (join f (join c d)) (show _ ∨ _ ∨ _ from Or.inr (Or.inr (in_self _))) t b
  · exact absurd (by simp [link, a, b]) h
end Alike
#print axioms Alike.apart
#print axioms Alike.each_way
#print axioms Alike.same_count
#print axioms Alike.tied
#print axioms Alike.same_layer
