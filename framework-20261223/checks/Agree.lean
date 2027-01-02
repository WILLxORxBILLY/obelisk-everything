import Mathlib.Data.Finset.Card
import Mathlib.Data.Finset.Basic
import Mathlib.Tactic
/-! # When do two who meet agree? Lean 4.15.0, Mathlib. Agent-written, Jan 2, 2027. (CHAIN step 406)
S is a past, or any finite set of things, and with each made thing [x, p] it holds x. `first` gives x for [x, p], and nothing for a start thing. A tip is a thing of S with no next thing in S. S agrees if no thing has two next things in S.
1. `never_fewer`   there are at least as many tips as start things.
2. `agree_iff`     there are just as many if and only if S agrees.
3. `goes_on`       if x is other to y, then x is other to what it made of y as well. So in a world that agrees there is always a next act, if a thing of the past may act again.
4. `not_forced`    if p and q are other, [x, p] and [x, q] are other. So a thing is made whose two makers do not agree on x. -/
open Finset
namespace Agree
variable {T : Type*} [DecidableEq T] (S : Finset T) (first : T → Option T)
def starts : Finset T := S.filter fun z => first z = none
def made : Finset T := S.filter fun z => first z ≠ none
def tips : Finset T := S.filter fun x => ∀ z ∈ S, first z ≠ some x
def agrees : Prop := ∀ z ∈ S, ∀ w ∈ S, ∀ x, first z = some x → first w = some x → z = w
theorem split_starts : (starts S first).card + (made S first).card = S.card := filter_card_add_filter_neg_card_eq_card _
theorem image_made (closed : ∀ z ∈ S, ∀ x, first z = some x → x ∈ S) : (made S first).image (fun z => (first z).getD z) = S.filter fun x => ¬ ∀ z ∈ S, first z ≠ some x := by
  ext x; simp only [made, mem_image, mem_filter]; constructor
  · rintro ⟨z, ⟨hz, n⟩, h⟩; obtain ⟨y, hy⟩ := Option.ne_none_iff_exists'.1 n
    rw [hy, Option.getD_some] at h; subst h; exact ⟨closed z hz _ hy, fun k => k z hz hy⟩
  · rintro ⟨_, k⟩; push_neg at k; obtain ⟨z, hz, h⟩ := k; exact ⟨z, ⟨hz, by rw [h]; exact Option.some_ne_none x⟩, by rw [h, Option.getD_some]⟩
theorem split_tips : (tips S first).card + (S.filter fun x => ¬ ∀ z ∈ S, first z ≠ some x).card = S.card := filter_card_add_filter_neg_card_eq_card _
theorem never_fewer (closed : ∀ z ∈ S, ∀ x, first z = some x → x ∈ S) : (starts S first).card ≤ (tips S first).card := by
  have a := split_starts S first; have b := split_tips S first; rw [← image_made S first closed] at b
  have c := card_image_le (s := made S first) (f := fun z => (first z).getD z); omega
theorem agree_iff (closed : ∀ z ∈ S, ∀ x, first z = some x → x ∈ S) : (tips S first).card = (starts S first).card ↔ agrees S first := by
  have a := split_starts S first; have b := split_tips S first; rw [← image_made S first closed] at b
  have e : (tips S first).card = (starts S first).card ↔ ((made S first).image fun z => (first z).getD z).card = (made S first).card := by omega
  rw [e, card_image_iff]; constructor
  · intro inj z hz w hw x h k
    have mz : z ∈ made S first := mem_filter.2 ⟨hz, by rw [h]; exact Option.some_ne_none x⟩
    have mw : w ∈ made S first := mem_filter.2 ⟨hw, by rw [k]; exact Option.some_ne_none x⟩
    exact inj mz mw (by simp only [h, k, Option.getD_some])
  · intro ag z hz w hw h
    obtain ⟨hz, nz⟩ := mem_filter.1 hz; obtain ⟨hw, nw⟩ := mem_filter.1 hw
    obtain ⟨x, hx⟩ := Option.ne_none_iff_exists'.1 nz; obtain ⟨y, hy⟩ := Option.ne_none_iff_exists'.1 nw
    simp only [hx, hy, Option.getD_some] at h; subst h; exact ag z hz w hw x hx hy
theorem goes_on {M : Type*} [Add M] (om : M → M → Bool) (adds : ∀ u v w, om (u + v) w = xor (om u w) (om v w)) (self : ∀ u, om u u = false) (y x : M) : om (y + x) x = om y x := by rw [adds, self]; cases om y x <;> rfl
theorem not_forced {M : Type*} [Add M] (om : M → M → Bool) (adds : ∀ u v w, om (u + v) w = xor (om u w) (om v w)) (adds2 : ∀ u v w, om u (v + w) = xor (om u v) (om u w)) (symm : ∀ u v, om u v = om v u) (self : ∀ u, om u u = false)
    (x p q : M) (hp : om x p = true) (hq : om x q = true) (h : om p q = true) : om (x + p) (x + q) = true := by rw [adds, adds2, adds2, self, hq, symm p x, hp, h]; rfl
end Agree
#print axioms Agree.never_fewer
#print axioms Agree.agree_iff
#print axioms Agree.goes_on
#print axioms Agree.not_forced
