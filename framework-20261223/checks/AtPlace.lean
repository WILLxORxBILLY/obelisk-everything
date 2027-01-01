import Mathlib.Data.Finset.Card
import Mathlib.Tactic
/-! # A ring round a link stands at one point. Lean 4.15.0, Mathlib. Agent-written, Jan 1, 2027. (CHAIN step 350)
A start with room, as in Ellis's run 85: each thing means its two ends. Two things are other if they have just one end in common.
1. `ring_at_point`  a link has the ends {a, b} and {b, c}. Let C and D be other to both, and to each other. Then both start at b. So all things of a ring round the link do.
2. `one_point`      two things that are other have one point in common and no second. So an act stands at one point, and rings at two points have no act in common. -/
namespace AtPlace
variable {X : Type*} [DecidableEq X]
/-- two things, each given by its two ends, are other if they have just one end in common -/
def Oth (s t : Finset X) : Prop := (s ∩ t).card = 1
theorem holds_or_closes (a b c x y : X) (ab : a ≠ b) (bc : b ≠ c) (ac : a ≠ c) (xy : x ≠ y) (h : Oth {x, y} {a, b}) (k : Oth {x, y} {b, c}) : b ∈ ({x, y} : Finset X) ∨ ({x, y} : Finset X) = {a, c} := by
  unfold Oth at h k
  by_cases xb : x = b
  · left; simp [xb]
  by_cases yb : y = b
  · left; simp [yb]
  right
  have h1 : x = a ∨ y = a := by
    by_contra n; push_neg at n
    have : ({x, y} : Finset X) ∩ {a, b} = ∅ := by ext z; simp only [Finset.mem_inter, Finset.mem_insert, Finset.mem_singleton, Finset.not_mem_empty, iff_false]; rintro ⟨rfl | rfl, rfl | rfl⟩ <;> simp_all
    rw [this] at h; simp at h
  have h2 : x = c ∨ y = c := by
    by_contra n; push_neg at n
    have : ({x, y} : Finset X) ∩ {b, c} = ∅ := by ext z; simp only [Finset.mem_inter, Finset.mem_insert, Finset.mem_singleton, Finset.not_mem_empty, iff_false]; rintro ⟨rfl | rfl, rfl | rfl⟩ <;> simp_all
    rw [this] at k; simp at k
  rcases h1 with rfl | rfl <;> rcases h2 with h2 | h2
  · exact absurd h2 ac
  · rw [h2]
  · rw [h2, Finset.pair_comm]
  · exact absurd h2 ac
/-- **A ring round a link stands at one point:** the point that the two ends of the link share -/
theorem ring_at_point (a b c : X) (ab : a ≠ b) (bc : b ≠ c) (ac : a ≠ c) (C D : Finset X) (hC : C.card = 2) (hD : D.card = 2) (ca : Oth C {a, b}) (cb : Oth C {b, c}) (da : Oth D {a, b}) (db : Oth D {b, c}) (cd : Oth C D) : b ∈ C ∧ b ∈ D := by
  obtain ⟨x, y, xy, rfl⟩ := Finset.card_eq_two.1 hC; obtain ⟨z, w, zw, rfl⟩ := Finset.card_eq_two.1 hD
  have key : ∀ p q : X, p ≠ q → b ∈ ({p, q} : Finset X) → Oth {p, q} {a, b} → Oth {p, q} {b, c} → ¬ Oth ({a, c} : Finset X) {p, q} := by
    intro p q pq hb h k o; unfold Oth at h k o
    have pa : a ∉ ({p, q} : Finset X) := by
      intro m; have : ({p, q} : Finset X) ∩ {a, b} = {a, b} := Finset.inter_eq_right.2 (by intro t ht; simp only [Finset.mem_insert, Finset.mem_singleton] at ht; rcases ht with rfl | rfl <;> assumption)
      rw [this, Finset.card_pair ab] at h; omega
    have pc : c ∉ ({p, q} : Finset X) := by
      intro m; have : ({p, q} : Finset X) ∩ {b, c} = {b, c} := Finset.inter_eq_right.2 (by intro t ht; simp only [Finset.mem_insert, Finset.mem_singleton] at ht; rcases ht with rfl | rfl <;> assumption)
      rw [this, Finset.card_pair bc] at k; omega
    have : ({a, c} : Finset X) ∩ {p, q} = ∅ := by ext t; simp only [Finset.mem_inter, Finset.mem_insert, Finset.mem_singleton, Finset.not_mem_empty, iff_false]; rintro ⟨rfl | rfl, h'⟩; exacts [pa (by simpa using h'), pc (by simpa using h')]
    rw [this] at o; simp at o
  have hC' := holds_or_closes a b c x y ab bc ac xy ca cb; have hD' := holds_or_closes a b c z w ab bc ac zw da db
  rcases hC' with h | h <;> rcases hD' with k | k
  · exact ⟨h, k⟩
  · rw [k] at cd; exact absurd (by unfold Oth at cd ⊢; rwa [Finset.inter_comm]) (key x y xy h ca cb)
  · rw [h] at cd; exact absurd cd (key z w zw k da db)
  · rw [h, k] at cd; unfold Oth at cd; rw [Finset.inter_self, Finset.card_pair ac] at cd; omega
/-- **An act stands at one point.** If C and D are other, they share one point only. So rings at two points have no act in common -/
theorem one_point (C D : Finset X) (o : Oth C D) (b b' : X) (h : b ∈ C ∧ b ∈ D) (h' : b' ∈ C ∧ b' ∈ D) : b = b' := by
  unfold Oth at o; obtain ⟨t, ht⟩ := Finset.card_eq_one.1 o
  have m : b ∈ C ∩ D := Finset.mem_inter.2 h; have m' : b' ∈ C ∩ D := Finset.mem_inter.2 h'
  rw [ht, Finset.mem_singleton] at m m'; rw [m, m']
end AtPlace
#print axioms AtPlace.ring_at_point
#print axioms AtPlace.one_point
