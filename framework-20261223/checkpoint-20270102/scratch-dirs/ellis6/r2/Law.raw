import Mathlib
/-! # Places and loops under firing. Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 27, 2026.
E = the lines, each a charge plane. P = the places. C = the loops. A profile has two bits on each line: j and x.
A place is the profile with x on each of its lines. A loop is the profile with j on each of its lines.
at' v e = 1 when line e is at place v. c e = 1 when line e is in the loop. Charge (step 23): the number of lines with a charge, by twos. -/
open Finset
namespace Law
variable {E P C : Type*} [Fintype E] [Fintype P] [Fintype C]
/-- comparison and charge, written with the two bits -/
def B (j x j' x' : E → ZMod 2) : ZMod 2 := ∑ e, (j e * x' e + x e * j' e)
def q (j x : E → ZMod 2) : ZMod 2 := ∑ e, (j e + x e + j e * x e)
/-- the sum of the places in a set A (A v = 1 when v is in it) -/
def sumPlaces (at' : P → E → ZMod 2) (A : P → ZMod 2) : E → ZMod 2 := fun e =&gt; ∑ v, A v * at' v e
/-- **1. The charge of any sum of places and one loop is the number of places, by twos.** Each place has an odd number of lines;
the loop has an even number, and meets every place an even number of times. -/
theorem charge_counts_places (at' : P → E → ZMod 2) (c : E → ZMod 2) (A : P → ZMod 2)
    (odd : ∀ v, ∑ e, at' v e = 1) (even : ∑ e, c e = 0) (closed : ∀ v, ∑ e, at' v e * c e = 0) :
    q c (sumPlaces at' A) = ∑ v, A v := by
  have h1 : ∑ e, sumPlaces at' A e = ∑ v, A v := by
    simp only [sumPlaces]; rw [sum_comm]
    exact sum_congr rfl fun v _ =&gt; by rw [← mul_sum, odd, mul_one]
  have h2 : ∑ e, c e * sumPlaces at' A e = 0 := by
    simp only [sumPlaces, mul_sum]; rw [sum_comm]
    refine sum_eq_zero fun v _ =&gt; ?_
    have : ∑ e, c e * (A v * at' v e) = A v * ∑ e, at' v e * c e := by rw [mul_sum]; exact sum_congr rfl fun e _ =&gt; by ring
    rw [this, closed, mul_zero]
  simp only [q, sum_add_distrib, even, h1, h2, zero_add, add_zero]
/-- a loop alone is uncharged, so firing never makes it (`Fire.made_is_charged`) -/
theorem loop_alone (c : E → ZMod 2) (even : ∑ e, c e = 0) : q c (fun _ =&gt; 0) = 0 := by simp [q, even]
/-! ## A law: to each place v add a loop l v -/
/-- **2. All the profiles place + loop are silent to each other,** as the bare places are -/
theorem all_silent (at' l : P → E → ZMod 2) (closed : ∀ v w, ∑ e, at' v e * l w e = 0) (v w : P) :
    B (l v) (at' v) (l w) (at' w) = 0 := by
  have a := closed w v; have b := closed v w
  simp only [B, sum_add_distrib]
  rw [b, add_zero, ← a]; exact sum_congr rfl fun e _ =&gt; by ring
/-- **3. The law keeps the total by itself, whenever every loop has an even number of corners.** corner v f = 1 when loop f has a corner at v. -/
theorem kept_by_itself (corner : P → C → ZMod 2) (f : C → E → ZMod 2) (h : ∀ k, ∑ v, corner v k = 0) :
    ∀ e, ∑ v, ∑ k, corner v k * f k e = 0 := by
  intro e; rw [sum_comm]
  exact sum_eq_zero fun k _ =&gt; by rw [← sum_mul, h, zero_mul]
/-- **4. Keep place + loop, and whatever fires changes the place exactly when it changes the loop.** -/
theorem together (j x a l : E → ZMod 2) (h : B j x l a = 0) : B j x (fun _ =&gt; 0) a = B j x l (fun _ =&gt; 0) := by
  have e : B j x l a = B j x (fun _ =&gt; 0) a + B j x l (fun _ =&gt; 0) := by
    simp only [B, mul_zero, add_zero, zero_add, sum_add_distrib]
  rw [e] at h
  have k : ∀ a b : ZMod 2, a + b = 0 → a = b := by decide
  exact k _ _ h
/-- **5. The comparison cannot see the law.** On a connected net the only sum of places that vanishes is all of them (or none).
Then the places with their loops have the same vanishing sums as the bare places. They also have the same comparisons (2).
So by step 75 shared turns carry one list to the other. -/
theorem same_vanishing_sums (at' l : P → E → ZMod 2) (conn : ∀ A : P → ZMod 2, (∀ e, ∑ v, A v * at' v e = 0) → ∀ v w, A v = A w)
    (total : ∀ e, ∑ v, l v e = 0) (A : P → ZMod 2) :
    ((∀ e, ∑ v, A v * at' v e = 0) ∧ (∀ e, ∑ v, A v * l v e = 0)) ↔ ∀ e, ∑ v, A v * at' v e = 0 := by
  refine &lt;fun h =&gt; h.1, fun h =&gt; &lt;h, fun e =&gt; ?_&gt;&gt;
  rcases isEmpty_or_nonempty P with hp | &lt;&lt;v0&gt;&gt;
  · simp
  · have : ∀ v, A v = A v0 := fun v =&gt; conn A h v v0
    simp only [this, ← mul_sum, total, mul_zero]
/-- **6. The same shape in Einstein's equation** (standard): K a b = the curvature of the plane of directions a and b, g = diag(-1,1,1,1).
The time-time part of Ricci - ½ R g is the sum over the three planes of space. -/
theorem density_is_three_planes (K : Fin 4 → Fin 4 → ℝ) (sym : ∀ a b, K a b = K b a) (none : ∀ a, K a a = 0)
    (g : Fin 4 → ℝ) (hg : g = ![-1, 1, 1, 1]) (Ric : Fin 4 → ℝ) (hR : ∀ b, Ric b = g b * ∑ a, K a b) :
    Ric 0 - (1 / 2) * (∑ b, g b * Ric b) * g 0 = K 1 2 + K 2 3 + K 1 3 := by
  subst hg
  simp only [hR, Fin.sum_univ_four, none, sym 1 0, sym 2 0, sym 3 0, sym 2 1, sym 3 1, sym 3 2]
  simp; ring
end Law
#print axioms Law.charge_counts_places
#print axioms Law.kept_by_itself
#print axioms Law.together
#print axioms Law.same_vanishing_sums
#print axioms Law.density_is_three_planes
