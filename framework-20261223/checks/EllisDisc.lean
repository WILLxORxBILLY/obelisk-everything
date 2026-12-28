import Mathlib
/-! # A step that is told, and a thing that is disclosed. Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 28, 2026.
A thing is how it was made (decision 2). ι = the names of the start items, any number of them. -/
namespace Disc
inductive D (ι : Type*) | start (i : ι) | fire (u v : D ι)
variable {ι : Type*}
/-- the meaning: which start items it is made from, by twos -/
def mean [DecidableEq ι] : D ι → ι → Bool | .start i => fun j => decide (i = j) | .fire u v => fun j => xor (mean u j) (mean v j)
def IsMade : D ι → Prop | .start _ => False | .fire _ _ => True
/-- **1. No item tells.** The answers of an item add up over firing (F3, F8). So it answers [u, v] and [v, u] alike. -/
theorem no_item_tells (r : D ι → Bool) (adds : ∀ u v, r (.fire u v) = xor (r u) (r v)) (u v : D ι) : r (.fire u v) = r (.fire v u) := by
  rw [adds, adds, Bool.xor_comm]
/-- **2. If anything tells two things with one meaning apart, a step has happened:** at least one of the two was made. f = any view at all. -/
theorem told_apart_means_made [DecidableEq ι] {A : Type*} (f : D ι → A) (u v : D ι) (one : mean u = mean v) (two : f u ≠ f v) : IsMade u ∨ IsMade v := by
  cases u with
  | fire a b => exact Or.inl trivial
  | start i => cases v with
    | fire a b => exact Or.inr trivial
    | start j =>
      have h := congrFun one j
      simp only [mean, decide_true, decide_eq_true_eq] at h
      exact absurd (by rw [h]) two
/-! ## Words with a sign. G = any group, m = its minus: it swaps freely with everything. Silent = the two swap. Other = they swap with a minus. -/
variable {G : Type*} [Group G] (m : G)
def Silent (a b : G) : Prop := Commute a b
def Other (a b : G) : Prop := a * b = m * (b * a)
/-- the word of a thing: a made thing is its first maker times its second -/
def word (s : ι → G) : D ι → G | .start i => s i | .fire u v => word s u * word s v
/-- **3. The sign tells.** Two things that are other, fired both ways round, give one meaning and two words. So with 2 the sign tells that a step has happened. -/
theorem the_sign_tells [DecidableEq ι] (hm : m ≠ 1) (s : ι → G) (u v : D ι) (o : Other m (word s u) (word s v)) :
    mean (.fire u v) = mean (.fire v u) ∧ word s (.fire u v) ≠ word s (.fire v u) := by
  refine ⟨funext fun j => Bool.xor_comm _ _, fun h => hm ?_⟩
  have h' : word s u * word s v = word s v * word s u := h
  have o' : word s u * word s v = m * (word s v * word s u) := o
  rw [h'] at o'; exact (self_eq_mul_left.mp o')
/-- **4. With the sign too, no item tells t = x y from s = y x.** W is silent to t exactly when it is silent to s. -/
theorem no_word_tells (z : ∀ g, m * g = g * m) (x y W : G) (o : x * y = y * x ∨ x * y = m * (y * x)) : Silent W (x * y) ↔ Silent W (y * x) := by
  rcases o with o | o
  · rw [o]
  · have c : Commute W m := (z W).symm
    rw [o]; constructor
    · intro h; have := c.inv_right.mul_right h; rwa [inv_mul_cancel_left] at this
    · intro h; exact c.mul_right h
/-- **5. What a new reader reads was not made from the old items.** If W is silent to every old item and other to t, then t is no product of old items, however long, with either sign. -/
theorem not_made_from_the_old (hm : m ≠ 1) (z : ∀ g, m * g = g * m) (old : Set G) (W t : G) (silent : ∀ g ∈ old, Silent W g) (reads : Other m W t) : t ∉ Subgroup.closure (insert m old) := by
  intro h
  have le : Subgroup.closure (insert m old) ≤ Subgroup.centralizer {W} := by
    rw [Subgroup.closure_le]; intro g hg
    rw [SetLike.mem_coe, Subgroup.mem_centralizer_singleton_iff]
    rcases hg with rfl | hg
    · exact z W
    · exact (silent g hg).symm
  have c : t * W = W * t := Subgroup.mem_centralizer_singleton_iff.mp (le h)
  unfold Other at reads; rw [c] at reads; exact hm (self_eq_mul_left.mp reads)
/-- **6. The rest is a new item that no old one sees.** Let t look like x y to an old item g: both silent to g, or both other. Then the rest k = t / (x y) is silent to g. If W is silent to x y and other to t, W is other to k. So (k, W) is a new pair, and it is all that the disclosure adds. -/
theorem the_rest_is_new (z : ∀ g, m * g = g * m) (p t W g : G) (like : (Silent g p ∧ Silent g t) ∨ (Other m g p ∧ Other m g t)) (w : Silent W p) (reads : Other m W t) :
    Silent g (t * p⁻¹) ∧ Other m W (t * p⁻¹) := by
  constructor
  · rcases like with ⟨a, b⟩ | ⟨a, b⟩
    · exact b.mul_right a.inv_right
    · unfold Other at a b; show g * (t * p⁻¹) = t * p⁻¹ * g
      have a' : p⁻¹ * g = m * (g * p⁻¹) := by
        apply mul_left_cancel (a := p); apply mul_right_cancel (b := p)
        rw [mul_inv_cancel_left, a, ← mul_assoc p m, ← z p]; simp only [mul_assoc, inv_mul_cancel, mul_one]
      rw [mul_assoc t, a', ← mul_assoc g, b, ← mul_assoc t m, ← z t]; simp only [mul_assoc]
  · unfold Other at *; rw [← mul_assoc, reads, mul_assoc, mul_assoc, w.inv_right.eq, mul_assoc]
end Disc
#print axioms Disc.told_apart_means_made
#print axioms Disc.the_sign_tells
#print axioms Disc.no_word_tells
#print axioms Disc.not_made_from_the_old
#print axioms Disc.the_rest_is_new
