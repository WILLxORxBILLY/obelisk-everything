import Mathlib
/-! # The first silence, and the first branch. Lean 4.15.0, Mathlib v4.15.0. Agent-written, Jan 2, 2027. Ellis session, run 91. -/
open Finset
set_option linter.unusedSectionVars false
namespace First
inductive Thing (S : Type*) | start (s : S) | made (u v : Thing S)
section silence
variable {S V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2) (m : S → V)
def mean : Thing S → V | .start s => m s | .made u v => mean u + B (mean v) (mean u) • mean v
theorem bit (x : ZMod 2) : x = 0 ∨ x = 1 := by revert x; decide
/-- **1. The first silence costs nothing.** The two orders of one act mean the same, and nothing is other to itself. So they are silent to each other. -/
theorem twins (self : ∀ v, B v v = 0) (two : ∀ v w, B v w = B w v) (u v : Thing S) (o : B (mean B m u) (mean B m v) = 1) : mean B m (.made u v) = mean B m (.made v u) ∧ B (mean B m (.made u v)) (mean B m (.made v u)) = 0 := by
  have e : mean B m (.made u v) = mean B m (.made v u) := by simp only [mean]; rw [two (mean B m v), o, one_smul, one_smul, add_comm]
  exact ⟨e, by rw [e, self]⟩
/-- **2. And what two others of a thing make together is silent to it.** Two others cancel. -/
theorem cancel (two : ∀ v w, B v w = B w v) (u v z : Thing S) (o : B (mean B m u) (mean B m v) = 1) (uz : B (mean B m u) (mean B m z) = 1) (vz : B (mean B m v) (mean B m z) = 1) : B (mean B m (.made u v)) (mean B m z) = 0 := by
  simp only [mean]; rw [two (mean B m v), o, one_smul, map_add, LinearMap.add_apply, uz, vz]; rfl
/-- **3. From one pair nothing more is ever told.** What is made means x, or y, or the two together. So two made things that are silent to each other mean the same. -/
theorem stands_still (self : ∀ v, B v v = 0) (two : ∀ v w, B v w = B w v) (x y : V) (o : B x y = 1) (hm : ∀ s, m s = x ∨ m s = y) : (∀ t, mean B m t = x ∨ mean B m t = y ∨ mean B m t = x + y) ∧ ∀ s t, B (mean B m s) (mean B m t) = 0 → mean B m s = mean B m t := by
  have d : ∀ v : V, v + v = 0 := fun v => by rw [← two_smul (ZMod 2) v, show (2 : ZMod 2) = 0 from rfl, zero_smul]
  have all : ∀ t, mean B m t = x ∨ mean B m t = y ∨ mean B m t = x + y := fun t => by
    induction t with
    | start s => rcases hm s with h | h <;> simp [mean, h]
    | made u v hu hv =>
      have xy : x + (x + y) = y := by rw [← add_assoc, d, zero_add]
      have yx : y + (x + y) = x := by rw [add_comm x y, ← add_assoc, d, zero_add]
      have sx : x + y + x = y := by rw [add_comm, xy]
      have sy : x + y + y = x := by rw [add_assoc, d, add_zero]
      have oy : B y x = 1 := by rw [two, o]
      simp only [mean]
      rcases hu with a | a | a <;> rcases hv with b | b | b <;> rw [a, b] <;> simp [self, o, oy, xy, yx, sx, sy, add_comm y x, show (1 + 1 : ZMod 2) = 0 from rfl]
  refine ⟨all, fun s t z => ?_⟩
  have oy : B y x = 1 := by rw [two, o]
  rcases all s with a | a | a <;> rcases all t with b | b | b <;> rw [a, b] at z ⊢ <;> simp [self, o, oy] at z
end silence
section links
variable {X : Type*} [DecidableEq X]
/-- two links are other if they have one point in common (run 90) -/
def other (x y : Finset X) : Prop := (x ∩ y).card = 1
theorem other_pair (t : Finset X) (a b : X) (ab : a ≠ b) : other t {a, b} ↔ ¬(a ∈ t ↔ b ∈ t) := by
  unfold other
  by_cases ha : a ∈ t <;> by_cases hb : b ∈ t
  · have : t ∩ {a, b} = {a, b} := inter_eq_right.2 (by intro z; simp only [mem_insert, mem_singleton]; rintro (h | h) <;> subst h <;> assumption)
    rw [this, card_pair ab]; simp [ha, hb]
  · have : t ∩ {a, b} = {a} := by ext z; simp only [mem_inter, mem_insert, mem_singleton]; constructor
                                  · rintro ⟨h, h' | h'⟩; exacts [h', absurd (h' ▸ h) hb]
                                  · intro h; exact ⟨h ▸ ha, .inl h⟩
    rw [this]; simp [ha, hb]
  · have : t ∩ {a, b} = {b} := by ext z; simp only [mem_inter, mem_insert, mem_singleton]; constructor
                                  · rintro ⟨h, h' | h'⟩; exacts [absurd (h' ▸ h) ha, h']
                                  · intro h; exact ⟨h ▸ hb, .inr h⟩
    rw [this]; simp [ha, hb]
  · have : t ∩ {a, b} = ∅ := by ext z; simp only [mem_inter, mem_insert, mem_singleton, not_mem_empty, iff_false]; rintro ⟨h, h' | h'⟩; exacts [ha (h' ▸ h), hb (h' ▸ h)]
    rw [this]; simp [ha, hb]
/-- **4. In a world of links a thing is what it means.** Take five points. If a link answers all links between these five as the link i j does, then it is the link i j. -/
theorem is_its_meaning (p : Fin 5 → X) (inj : Function.Injective p) (i j : Fin 5) (ij : i ≠ j) (t : Finset X) (ht : t.card = 2) (alike : ∀ k l, k ≠ l → (other t {p k, p l} ↔ other ({p i, p j} : Finset X) {p k, p l})) : t = {p i, p j} := by
  have s : ∀ k, p k ∈ ({p i, p j} : Finset X) ↔ k = i ∨ k = j := fun k => by simp only [mem_insert, mem_singleton, inj.eq_iff]
  have key : ∀ k l, k ≠ l → ((p k ∈ t ↔ p l ∈ t) ↔ ((k = i ∨ k = j) ↔ (l = i ∨ l = j))) := fun k l kl => by
    have := alike k l kl; rw [other_pair _ _ _ (inj.ne kl), other_pair _ _ _ (inj.ne kl), s, s] at this; exact not_iff_not.1 this
  have hi : p i ∈ t := by
    by_contra no
    have rest : ∀ k, k ≠ i → k ≠ j → p k ∈ t := fun k ki kj => by
      have := key i k (Ne.symm ki); simp only [true_or, ki, kj, or_self, iff_false, not_true_eq_false] at this
      by_contra nk; exact this ⟨fun h => absurd h no, fun h => absurd h nk⟩
    have sub : ((univ.erase i).erase j).image p ⊆ t := by
      intro z hz; obtain ⟨k, hk, rfl⟩ := mem_image.1 hz; simp only [mem_erase, mem_univ, and_true] at hk; exact rest k hk.2 hk.1
    have c := card_le_card sub
    rw [card_image_of_injective _ inj, card_erase_of_mem (mem_erase.2 ⟨ij.symm, mem_univ _⟩), card_erase_of_mem (mem_univ _), card_univ, Fintype.card_fin, ht] at c; omega
  have hj : p j ∈ t := ((key i j ij).2 (by simp)).1 hi
  refine (eq_of_subset_of_card_le ?_ (by rw [ht, card_pair (inj.ne ij)])).symm
  intro z hz; simp only [mem_insert, mem_singleton] at hz; rcases hz with h | h <;> subst h <;> assumption
/-- **5. So a world of links can not read its own past.** Nothing in it, whatever it is, answers such a thing otherwise than its meaning. How it was made is told by nobody inside. -/
theorem no_reading (p : Fin 5 → X) (inj : Function.Injective p) (i j : Fin 5) (ij : i ≠ j) (t : Finset X) (ht : t.card = 2) (alike : ∀ k l, k ≠ l → (other t {p k, p l} ↔ other ({p i, p j} : Finset X) {p k, p l})) (w : Finset X) : other w t ↔ other w {p i, p j} := by
  rw [is_its_meaning p inj i j ij t ht alike]
end links
/-- **6. One pair can bear one reading.** x = 01, y = 02, and t, read as [x, y] by W and otherwise than its meaning: whatever W reads of x and of y (a and b), the four are links between five points. -/
theorem one_reading (a b : Bool) : ∃ w t : Finset (Fin 5), w.card = 2 ∧ t.card = 2 ∧ (({0, 1} ∩ {0, 2} : Finset (Fin 5)).card = 1) ∧ ((t ∩ {0, 1}).card = 1 ∧ (t ∩ {0, 2}).card = 1) ∧ ((w ∩ {0, 1}).card = 1 ↔ a = true) ∧ ((w ∩ {0, 2}).card = 1 ↔ b = true) ∧ ((w ∩ t).card = 1 ↔ (a == b) = true) := by
  cases a <;> cases b
  · exact ⟨{3, 4}, {0, 3}, by decide⟩
  · exact ⟨{2, 3}, {0, 4}, by decide⟩
  · exact ⟨{1, 3}, {0, 4}, by decide⟩
  · exact ⟨{0, 3}, {0, 4}, by decide⟩
/-- **7. Two readings make a branch.** One pair, both orders of its first act read, each by its own reader, in the plainest way. Then x is other to y, to [x, [s, V]] and to [[y, t], [s, V]]. These three are silent to each other, and W and V tell them apart. -/
theorem two_readings {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2) (self : ∀ v, B v v = 0) (two : ∀ v w, B v w = B w v) (m : Fin 6 → V)
    (xy : B (m 0) (m 1) = 1) (xt : B (m 0) (m 2) = 1) (yt : B (m 1) (m 2) = 1) (xs : B (m 0) (m 3) = 1) (ys : B (m 1) (m 3) = 1) (ts : B (m 2) (m 3) = 0) (tW : B (m 2) (m 4) = 1) (sW : B (m 3) (m 4) = 0) (sV : B (m 3) (m 5) = 1) (tV : B (m 2) (m 5) = 0) (xW : B (m 0) (m 4) = 0) (yW : B (m 1) (m 4) = 0) (xV : B (m 0) (m 5) = 0) (yV : B (m 1) (m 5) = 0) (WV : B (m 4) (m 5) = 0) :
    let x := Thing.start (0 : Fin 6); let y := Thing.start (1 : Fin 6); let q := Thing.made (.start (3 : Fin 6)) (.start 5); let b := Thing.made x q; let c := Thing.made (.made y (.start 2)) q; let R := fun u v => B (mean B m u) (mean B m v)
    (R x y = 1 ∧ R x b = 1 ∧ R x c = 1) ∧ (R y b = 0 ∧ R y c = 0 ∧ R b c = 0) ∧ (R (.start 4) y = 0 ∧ R (.start 4) b = 0 ∧ R (.start 4) c = 1) ∧ (R (.start 5) y = 0 ∧ R (.start 5) b = 1) := by
  have h2 : (1 + 1 : ZMod 2) = 0 := rfl
  have yx := (two (m 1) (m 0)).trans xy; have tx := (two (m 2) (m 0)).trans xt; have ty := (two (m 2) (m 1)).trans yt; have sx := (two (m 3) (m 0)).trans xs; have sy := (two (m 3) (m 1)).trans ys; have st := (two (m 3) (m 2)).trans ts; have Wt := (two (m 4) (m 2)).trans tW; have Ws := (two (m 4) (m 3)).trans sW; have Vs := (two (m 5) (m 3)).trans sV; have Vt := (two (m 5) (m 2)).trans tV; have Wx := (two (m 4) (m 0)).trans xW; have Wy := (two (m 4) (m 1)).trans yW; have Vx := (two (m 5) (m 0)).trans xV; have Vy := (two (m 5) (m 1)).trans yV; have VW := (two (m 5) (m 4)).trans WV
  simp [mean, map_add, map_smul, self, xy, xt, yt, xs, ys, ts, tW, sW, sV, tV, xW, yW, xV, yV, WV, yx, tx, ty, sx, sy, st, Wt, Ws, Vs, Vt, Wx, Wy, Vx, Vy, VW, h2]
end First
#print axioms First.twins
#print axioms First.cancel
#print axioms First.stands_still
#print axioms First.is_its_meaning
#print axioms First.no_reading
#print axioms First.one_reading
#print axioms First.two_readings
