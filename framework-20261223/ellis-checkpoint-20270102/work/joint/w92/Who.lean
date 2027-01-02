import Mathlib
/-! # Who reads? Lean 4.15.0, Mathlib v4.15.0. Agent-written, Jan 2, 2027. Ellis session, run 92.
S: the start things. A past is what was made from some of them, K. -/
open Finset
set_option linter.unusedSectionVars false
namespace Who
inductive Thing (S : Type*) | start (s : S) | made (u v : Thing S)
section any
variable {S V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2) (m : S → V)
def mean : Thing S → V | .start s => m s | .made u v => mean u + B (mean v) (mean u) • mean v
/-- the start things behind a thing -/
def behind : Thing S → Set S | .start s => {s} | .made u v => behind u ∪ behind v
/-- made from K alone -/
def From (K : Set S) (t : Thing S) : Prop := behind t ⊆ K
/-- **1. Nobody reads how a thing was made.** Whatever w is, and from whatever start things it comes: it answers what v makes of u as it answers u and v together. So it answers [u, v] and [v, u] alike. -/
theorem nobody (two : ∀ v w, B v w = B w v) (w u v : Thing S) (o : B (mean B m u) (mean B m v) = 1) : B (mean B m w) (mean B m (.made u v)) = B (mean B m w) (mean B m u) + B (mean B m w) (mean B m v) ∧ B (mean B m w) (mean B m (.made u v)) = B (mean B m w) (mean B m (.made v u)) := by
  have a : B (mean B m w) (mean B m (.made u v)) = B (mean B m w) (mean B m u) + B (mean B m w) (mean B m v) := by simp only [mean]; rw [two (mean B m v), o, one_smul, map_add]
  have b : B (mean B m w) (mean B m (.made v u)) = B (mean B m w) (mean B m v) + B (mean B m w) (mean B m u) := by simp only [mean]; rw [o, one_smul, map_add]
  exact ⟨a, by rw [a, b, add_comm]⟩
/-- what answers the start things of K alike, answers all that is made from K alike -/
theorem alike_on (K : Set S) (a b : V) (h : ∀ s ∈ K, B (m s) a = B (m s) b) (w : Thing S) (f : From K w) : B (mean B m w) a = B (mean B m w) b := by
  induction w with
  | start s => exact h s (f rfl)
  | made u v hu hv =>
    have fu : From K u := fun s hs => f (.inl hs); have fv : From K v := fun s hs => f (.inr hs)
    simp only [mean, map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, hu fu, hv fv]
/-- **2. Who tells a double knows more.** Let t look like d to a past: all start things of K answer both alike. If w tells them apart, then behind w there is a start thing that is not in K. -/
theorem knows_more (K : Set S) (t d : Thing S) (looks : ∀ s ∈ K, B (m s) (mean B m t) = B (m s) (mean B m d)) (w : Thing S) (tells : B (mean B m w) (mean B m t) ≠ B (mean B m w) (mean B m d)) : ∃ s ∈ behind w, s ∉ K := by
  by_contra no; push_neg at no
  exact tells (alike_on B m K _ _ looks w no)
/-- **3. And at the bottom it is a start thing that tells.** If anything that is ever made tells the two apart, then some start thing does, and the past does not know it. -/
theorem first_reader (K : Set S) (t d : Thing S) (looks : ∀ s ∈ K, B (m s) (mean B m t) = B (m s) (mean B m d)) (w : Thing S) (tells : B (mean B m w) (mean B m t) ≠ B (mean B m w) (mean B m d)) : ∃ s ∈ behind w, s ∉ K ∧ B (m s) (mean B m t) ≠ B (m s) (mean B m d) := by
  by_contra no; push_neg at no
  exact tells (alike_on B m (behind w) _ _ (fun s hs => by by_cases k : s ∈ K; exacts [looks s k, no s hs k]) w (fun _ h => h))
/-- **4. A double is more than it seems.** What it has beyond its double is silent to all that the past can ever make. -/
theorem beyond (K : Set S) (t d : Thing S) (looks : ∀ s ∈ K, B (m s) (mean B m t) = B (m s) (mean B m d)) (r : V) (tells : B r (mean B m t) ≠ B r (mean B m d)) : (∀ w, From K w → B (mean B m w) (mean B m t + mean B m d) = 0) ∧ mean B m t ≠ mean B m d := by
  refine ⟨fun w f => ?_, fun e => tells (by rw [e])⟩
  rw [map_add, alike_on B m K _ _ looks w f]; exact CharTwo.add_self_eq_zero _
/-- **5. Two who meet.** What neither past can tell alone, the two together can not tell either, unless one of them could. So to tell a double one of them must already know more. -/
theorem together (K L : Set S) (a b : V) (hK : ∀ s ∈ K, B (m s) a = B (m s) b) (hL : ∀ s ∈ L, B (m s) a = B (m s) b) (w : Thing S) (f : From (K ∪ L) w) : B (mean B m w) a = B (mean B m w) b :=
  alike_on B m (K ∪ L) a b (fun s hs => hs.elim (hK s) (hL s)) w f
end any
section links
variable {X : Type*} [DecidableEq X]
def other (x y : Finset X) : Prop := (x ∩ y).card = 1
/-- how a link with the ends a and b answers a link k l -/
theorem ends (a b k l : X) (kl : k ≠ l) : other ({a, b} : Finset X) {k, l} ↔ ¬((k = a ∨ k = b) ↔ (l = a ∨ l = b)) := by
  unfold other
  by_cases h1 : k = a ∨ k = b <;> by_cases h2 : l = a ∨ l = b
  · have : ({a, b} : Finset X) ∩ {k, l} = {k, l} := inter_eq_right.2 (by intro z; simp only [mem_insert, mem_singleton]; rintro (h | h) <;> subst h <;> assumption)
    rw [this, card_pair kl]; simp [h1, h2]
  · have : ({a, b} : Finset X) ∩ {k, l} = {k} := by
      ext z; simp only [mem_inter, mem_insert, mem_singleton]; constructor
      · rintro ⟨h, h' | h'⟩; exacts [h', absurd (h' ▸ h) h2]
      · intro h; exact ⟨h ▸ h1, .inl h⟩
    rw [this]; simp [h1, h2]
  · have : ({a, b} : Finset X) ∩ {k, l} = {l} := by
      ext z; simp only [mem_inter, mem_insert, mem_singleton]; constructor
      · rintro ⟨h, h' | h'⟩; exacts [absurd (h' ▸ h) h1, h']
      · intro h; exact ⟨h ▸ h2, .inr h⟩
    rw [this]; simp [h1, h2]
  · have : ({a, b} : Finset X) ∩ {k, l} = ∅ := by
      ext z; simp only [mem_inter, mem_insert, mem_singleton, not_mem_empty, iff_false]; rintro ⟨h, h' | h'⟩; exacts [h1 (h' ▸ h), h2 (h' ▸ h)]
    rw [this]; simp [h1, h2]
/-- **6. In a world of links a newcomer shows itself.** Take a past that knows four points or more. A link from one of them to a point outside answers unlike every link that the past has. So nothing of that world is ever taken for something else. (That a link between two known points is that link and nothing more is `First.is_its_meaning`, run 91.) -/
theorem shows_itself (P : Finset X) (four : 4 ≤ P.card) (a z : X) (ha : a ∈ P) (hz : z ∉ P) (i j : X) (hi : i ∈ P) (hj : j ∈ P) (ij : i ≠ j) : ∃ k ∈ P, ∃ l ∈ P, k ≠ l ∧ ¬(other ({a, z} : Finset X) {k, l} ↔ other ({i, j} : Finset X) {k, l}) := by
  have az : a ≠ z := fun e => hz (e ▸ ha)
  have out : ∀ k ∈ P, k ≠ z := fun k hk e => hz (e ▸ hk)
  by_cases h : a = i ∨ a = j
  · -- the link from a to its partner among i, j
    obtain ⟨b, hb, ab, e⟩ : ∃ b ∈ P, a ≠ b ∧ ({i, j} : Finset X) = {a, b} := by
      rcases h with h | h
      · exact ⟨j, hj, h ▸ ij, by rw [h]⟩
      · exact ⟨i, hi, fun e => ij (e ▸ h), by rw [h, pair_comm]⟩
    obtain ⟨l, hl, la, lb⟩ : ∃ l ∈ P, l ≠ a ∧ l ≠ b := by
      have : ((P.erase a).erase b).Nonempty := card_pos.1 (by rw [card_erase_of_mem (mem_erase.2 ⟨ab.symm, hb⟩), card_erase_of_mem ha]; omega)
      obtain ⟨l, hl⟩ := this; simp only [mem_erase] at hl; exact ⟨l, hl.2.2, hl.2.1, hl.1⟩
    refine ⟨b, hb, l, hl, lb.symm, ?_⟩
    rw [e, ends _ _ _ _ lb.symm, ends _ _ _ _ lb.symm]; simp [ab.symm, out b hb, la, out l hl, lb]
  · push_neg at h
    obtain ⟨l, hl, la, li, lj⟩ : ∃ l ∈ P, l ≠ a ∧ l ≠ i ∧ l ≠ j := by
      have : (((P.erase a).erase i).erase j).Nonempty := card_pos.1 (by rw [card_erase_of_mem (mem_erase.2 ⟨ij.symm, mem_erase.2 ⟨h.2.symm, hj⟩⟩), card_erase_of_mem (mem_erase.2 ⟨h.1.symm, hi⟩), card_erase_of_mem ha]; omega)
      obtain ⟨l, hl⟩ := this; simp only [mem_erase] at hl; exact ⟨l, hl.2.2.2, hl.2.2.1, hl.2.1, hl.1⟩
    refine ⟨a, ha, l, hl, la.symm, ?_⟩
    rw [ends _ _ _ _ la.symm, ends _ _ _ _ la.symm]; simp [h.1, h.2, la, out l hl, li, lj]
end links
end Who
#print axioms Who.nobody
#print axioms Who.knows_more
#print axioms Who.first_reader
#print axioms Who.beyond
#print axioms Who.together
#print axioms Who.shows_itself
