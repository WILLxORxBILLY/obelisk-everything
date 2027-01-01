import Mathlib.Algebra.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring
import Mathlib.Tactic
/-! # To turn one link. Lean 4.15.0, Mathlib. Agent-written, Jan 1, 2027. (CHAIN step 330)
A thing is a start thing or [p, q]. `turn c d` puts [d, c] for [c, d] and [c, d] for [d, c], wherever they stand in a thing, and changes nothing else.
1. `turn_turn`, `same_depth`, `same_mean`   twice is nothing; depth and meaning stay. So it permutes the things of one depth and meaning.
2. `part`, `others_stay`   what was a part is a part after it; and every other [e, f] with e, f no deeper than c or d is the same as before.
3. `even_out`      so over any things that `turn` only permutes, the sign of the link c d, times anything that the other links give, adds up to 0. A ring has such a link, the deepest. So over the things of one depth every ring is as often plus as minus. -/
namespace Bend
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
theorem others_stay (c d e f : T S) (he : depth e ≤ max (depth c) (depth d)) (hf : depth f ≤ max (depth c) (depth d)) (h : ¬(e = c ∧ f = d)) (h' : ¬(e = d ∧ f = c)) : turn c d (join e f) = join e f := by
  simp only [turn, if_neg h, if_neg h']; rw [low c d e he, low c d f hf]
/-- the sign of a link for one who holds the parts of t: plus for [c, d] alone, minus for [d, c] alone, 0 for both or none -/
noncomputable def link (c d t : T S) : ℤ := (if In (join c d) t then 1 else 0) - (if In (join d c) t then 1 else 0)
theorem link_turns (c d t : T S) : link c d (turn c d t) = - link c d t := by
  have a := part_iff c d (join c d) t; have b := part_iff c d (join d c) t; rw [turn_link] at a; rw [turn_twin] at b
  simp only [link, a, b]; ring
theorem link_stays (c d e f t : T S) (he : depth e ≤ max (depth c) (depth d)) (hf : depth f ≤ max (depth c) (depth d)) (h : ¬(e = c ∧ f = d)) (h' : ¬(e = d ∧ f = c)) : link e f (turn c d t) = link e f t := by
  have a := part_iff c d (join e f) t; have b := part_iff c d (join f e) t
  rw [others_stay c d e f he hf h h'] at a; rw [others_stay c d f e hf he (fun k => h' ⟨k.2, k.1⟩) (fun k => h ⟨k.2, k.1⟩)] at b
  simp only [link, a, b]
/-- **Every ring evens out over the things of one depth** -/
theorem even_out (c d : T S) (W : Finset (T S)) (closed : ∀ t ∈ W, turn c d t ∈ W) (F : T S → ℤ) (stays : ∀ t, F (turn c d t) = F t) : ∑ t ∈ W, link c d t * F t = 0 := by
  have e : ∑ t ∈ W, link c d t * F t = ∑ t ∈ W, -(link c d t * F t) :=
    Finset.sum_bij' (fun t _ => turn c d t) (fun t _ => turn c d t) closed closed (fun t _ => turn_turn c d t) (fun t _ => turn_turn c d t) (fun t _ => by rw [link_turns, stays]; ring)
  rw [Finset.sum_neg_distrib] at e; omega
end Bend
#print axioms Bend.turn_turn
#print axioms Bend.same_depth
#print axioms Bend.same_mean
#print axioms Bend.link_stays
#print axioms Bend.even_out
