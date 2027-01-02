import Mathlib
/-! # Firing makes the halves, and unrolled nets. Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 28, 2026.
V = the profiles, B = the comparison, J e = the charge of line e, Q u = the place u. The net need not be finite. -/
namespace Slide
variable {E P V : Type*} [AddCommGroup V] [Module (ZMod 2) V]
theorem two (v : V) : v + v = 0 := by rw [← two_smul (ZMod 2) v, show (2 : ZMod 2) = 0 from rfl, zero_smul]
inductive Made (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2) (S : Set V) : V → Prop
  | start {w} : w ∈ S → Made B S w
  | fire {u v} : Made B S u → Made B S v → B u v = 1 → Made B S (u + v)
/-- **1. From a made sum g of lines that touches the place q, firing makes g with any two lines of q added.** Start: the lines' charges and the places. -/
theorem slide (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2) (sym : ∀ u v, B u v = B v u) (S : Set V) (g q a b : V) (hq : q ∈ S) (ha : a ∈ S) (hb : b ∈ S)
    (m : Made B S g) (gq : B g q = 1) (ga : B a g = 0) (gb : B b g = 0) (aq : B a q = 1) (bq : B b q = 1) (ab : B b a = 0) (qq : B q q = 0) :
    Made B S (g + a + b) := by
  have z : (0 : ZMod 2) + 1 = 1 := zero_add 1
  have o : (1 : ZMod 2) + 0 + 1 + 1 = 1 := by decide
  have m1 : Made B S (g + q) := Made.fire m (Made.start hq) gq
  have m2 : Made B S (a + (g + q)) := Made.fire (Made.start ha) m1 (by rw [map_add, ga, aq, z])
  have m3 : Made B S (b + (a + (g + q))) := Made.fire (Made.start hb) m2 (by rw [map_add, map_add, ab, gb, bq, z, z])
  have m4 : Made B S (q + (b + (a + (g + q)))) := Made.fire (Made.start hq) m3 (by
    rw [map_add, map_add, map_add, sym q b, sym q a, sym q g, bq, aq, gq, qq]; decide)
  have e : q + (b + (a + (g + q))) = g + a + b := by
    calc q + (b + (a + (g + q))) = (q + q) + (g + a + b) := by abel
      _ = _ := by rw [two, zero_add]
  rw [e] at m4; exact m4
/-! ## Unrolled nets -/
/-- **2. In an unrolled net every loop has an even number of lines:** it uses each line of the small net as often one way (1) as the other (-1) -/
theorem unrolled_even (l : List ℤ) (h : ∀ s ∈ l, s = 1 ∨ s = -1) (z : l.sum = 0) : Even l.length := by
  have k : ∀ l : List ℤ, (∀ s ∈ l, s = 1 ∨ s = -1) → (l.sum - l.length) % 2 = 0 := by
    intro l; induction l with
    | nil => intro _; rfl
    | cons a t ih =>
      intro h; have := ih fun s hs => h s (List.mem_cons_of_mem _ hs)
      rcases h a (List.mem_cons_self _ _) with r | r <;> simp only [List.sum_cons, List.length_cons, r] <;> push_cast <;> omega
  have := k l h; rw [z] at this; rw [Nat.even_iff]; omega
/-- **3. With three lines at each place, the number of independent loops is half the number of places, plus one** -/
theorem directions (p e b : ℕ) (three : 2 * e = 3 * p) (h : b + p = e + 1) : 2 * b = p + 2 := by omega
/-- **4. Two places are not enough:** if each line joins two different places and there are only two, both have every line. Then they are one and the same profile. -/
theorem two_are_one {E : Type*} (a b : E → Fin 2) (h : ∀ e, a e ≠ b e) (e : E) (u : Fin 2) : u = a e ∨ u = b e := by have := h e; omega
/-- **5. So the least number of places is four, and a net with three lines at each place has three independent loops exactly when it has four** -/
theorem least_has_three (p e b : ℕ) (three : 2 * e = 3 * p) (h : b + p = e + 1) (p0 : p ≠ 0) (p2 : p ≠ 2) : 4 ≤ p ∧ 3 ≤ b ∧ (b = 3 ↔ p = 4) := by omega
end Slide
#print axioms Slide.slide
#print axioms Slide.unrolled_even
#print axioms Slide.directions
#print axioms Slide.two_are_one
#print axioms Slide.least_has_three
