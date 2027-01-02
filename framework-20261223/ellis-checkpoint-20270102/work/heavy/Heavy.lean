import Mathlib
/-! # How much does a made thing weigh? Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 30, 2026.
Things are sums of start items, over 1 + 1 = 0. B x y = 1 says that x and y are other. The turn of y by x: y + x if they are other, y if not. w = what a thing weighs. It reads the meaning only (decision 4), and no turn changes it (matter keeps its amount, `Price.matter_unseen`). -/
namespace Heavy
variable {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2)
theorem bit (z : ZMod 2) : z = 0 ∨ z = 1 := by revert z; decide
/-- a weight that no turn changes -/
def Kept (w : V → ℝ) : Prop := ∀ x y, B x y = 1 → w (y + x) = w y
/-- **1. Two things that are other weigh the same.** x turned by y, and y turned by x, are the same thing. -/
theorem pair_alike (sym : ∀ u v, B u v = B v u) (w : V → ℝ) (kept : Kept B w) (x y : V) (o : B x y = 1) : w x = w y := by
  rw [← kept x y o, add_comm, kept y x (by rw [sym]; exact o)]
/-- **2. So all things weigh the same, but for those that are silent to everything.** For any two there is a third that is other to both. -/
theorem all_alike (sym : ∀ u v, B u v = B v u) (w : V → ℝ) (kept : Kept B w) (x y a b : V) (xa : B x a = 1) (yb : B y b = 1) : w x = w y := by
  have key : ∃ z, B x z = 1 ∧ B y z = 1 := by
    rcases bit (B y a) with h | h
    · rcases bit (B x b) with k | k
      · exact ⟨a + b, by rw [map_add, xa, k, add_zero], by rw [map_add, h, yb, zero_add]⟩
      · exact ⟨b, k, yb⟩
    · exact ⟨a, xa, h⟩
  obtain ⟨z, p, q⟩ := key
  rw [pair_alike B sym w kept x z p, pair_alike B sym w kept y z q]
/-- **3. In a register of things that stand, only what stands is needed.** T = the things there now. If any two of T are joined by a way of others, all of T weigh the same. -/
theorem standing_alike (sym : ∀ u v, B u v = B v u) (w : V → ℝ) (kept : Kept B w) (x y : V) (way : Relation.ReflTransGen (fun u v => B u v = 1) x y) : w x = w y := by
  induction way with
  | refl => rfl
  | tail _ o ih => rw [ih, pair_alike B sym w kept _ _ o]
/-- **4. What is silent to everything is free.** Give it any weight c, and all else the weight 1: no turn changes that. -/
theorem silent_free (sym : ∀ u v, B u v = B v u) (self : ∀ v, B v v = 0) (c : ℝ) : ∃ w : V → ℝ, Kept B w ∧ (∀ s, (∀ v, B s v = 0) → w s = c) ∧ ∀ x a, B x a = 1 → w x = 1 := by
  classical
  refine ⟨fun v => if ∀ u, B v u = 0 then c else 1, ?_, ?_, ?_⟩
  · intro x y o
    have h1 : ¬ ∀ u, B y u = 0 := by intro h; rw [sym, h x] at o; exact zero_ne_one o
    have h2 : ¬ ∀ u, B (y + x) u = 0 := by
      intro h; have := h x; rw [map_add, LinearMap.add_apply, self x, add_zero, sym, o] at this; exact one_ne_zero this
    simp only [if_neg h1, if_neg h2]
  · intro s h; simp only [if_pos h]
  · intro x a o; have : ¬ ∀ u, B x u = 0 := by intro h; rw [h a] at o; exact zero_ne_one o
    simp only [if_neg this]
/-- **5. A body weighs the count of its lines.** -/
theorem body {ι : Type*} (body : Finset ι) (thing : ι → V) (w : V → ℝ) (c : ℝ) (alike : ∀ i ∈ body, w (thing i) = c) : ∑ i ∈ body, w (thing i) = body.card * c := by
  rw [Finset.sum_congr rfl alike, Finset.sum_const, nsmul_eq_mul]
/-- **6. A place is no thing.** The cut says that a new place m costs nothing (`Empty.only_content`). If m were a thing like the others, and other to one of them, then nothing at all would weigh anything. -/
theorem place_no_thing (sym : ∀ u v, B u v = B v u) (w : V → ℝ) (kept : Kept B w) (m z : V) (cut : w m = 0) (o : B m z = 1) (x a : V) (xa : B x a = 1) : w x = 0 := by
  rw [all_alike B sym w kept x m a z xa o, cut]
/-! ## What a place can be -/
/-- **6b. Places that are silent to everything, each other too, all read the same.** So a law that reads what they read as gives all links one length. Then there is no shape. -/
theorem silent_same {L : Type*} (p q r s : V) (hp : ∀ v, B p v = 0) (hq : ∀ v, B q v = 0) (hr : ∀ v, B r v = 0) (hs : ∀ v, B s v = 0) (len : (V → ZMod 2) → (V → ZMod 2) → L) :
    len (fun v => B p v) (fun v => B r v) = len (fun v => B q v) (fun v => B s v) := by
  rw [funext hp, funext hq, funext hr, funext hs]
/-- **6c. Places may be other to each other, and silent to all things.** P = what the places make, T = what the things make. Then places may weigh nothing and things one: no turn among what stands changes that, and turns never mix the two. -/
theorem two_parts {P T : Type*} [AddCommGroup P] [AddCommGroup T] [DecidableEq T] (BP : P → P → ZMod 2) (BT : T → T → ZMod 2) (p0 : ∀ p, BP p 0 = 0) (p0' : ∀ p, BP 0 p = 0) (t0 : ∀ t, BT t 0 = 0) (t0' : ∀ t, BT 0 t = 0)
    (self : ∀ t, BT t t = 0) (twice : ∀ t : T, t + t = 0) (x y : P × T) (hx : x.1 = 0 ∨ x.2 = 0) (hy : y.1 = 0 ∨ y.2 = 0) (o : BP x.1 y.1 + BT x.2 y.2 = 1) :
    ((y + x).1 = 0 ∨ (y + x).2 = 0) ∧ (if (y + x).2 = 0 then (0 : ℝ) else 1) = if y.2 = 0 then 0 else 1 := by
  obtain ⟨p, t⟩ := x; obtain ⟨p', t'⟩ := y; simp only [Prod.fst_add, Prod.snd_add] at *
  rcases hx with h | h <;> rcases hy with k | k <;> subst h <;> subst k
  · rw [p0, zero_add] at o
    have a : t' ≠ 0 := by rintro rfl; rw [t0] at o; exact zero_ne_one o
    have b : t' + t ≠ 0 := by
      intro e; have : t' = t := by rw [← add_zero t', ← twice t, ← add_assoc, e, zero_add]
      rw [this, self] at o; exact zero_ne_one o
    exact ⟨.inl (add_zero 0), by rw [if_neg a, if_neg b]⟩
  · rw [p0', t0, add_zero] at o; exact absurd o zero_ne_one
  · rw [p0, t0', add_zero] at o; exact absurd o zero_ne_one
  · exact ⟨.inr (add_zero 0), by simp⟩
/-- **6d. Then no comparing says where a thing is.** A thing t that is silent to all places reads the same at each of them. -/
theorem no_where (Place : V → Prop) (t : V) (silent : ∀ p, Place p → B t p = 0) (p q : V) (hp : Place p) (hq : Place q) : B t p = B t q := by rw [silent p hp, silent q hq]
/-- **7. All fall alike.** M = what a body weighs, d = the change of the length of its line. The way it takes is the one on which M d is nothing. M drops out. -/
theorem falls_alike (M d : ℝ) (hM : M ≠ 0) : M * d = 0 ↔ d = 0 := by rw [mul_eq_zero, or_iff_right hM]
/-- **8. What one body does to another, the other does to it.** The store that both have together is one number E M N, with both weights in it: the pull on the one, by its weight, and on the other are the same product. -/
theorem both_ways (E M N : ℝ) : M * (E * N) = N * (E * M) := by ring
end Heavy
#print axioms Heavy.pair_alike
#print axioms Heavy.all_alike
#print axioms Heavy.standing_alike
#print axioms Heavy.silent_free
#print axioms Heavy.body
#print axioms Heavy.place_no_thing
#print axioms Heavy.silent_same
#print axioms Heavy.two_parts
#print axioms Heavy.no_where
#print axioms Heavy.falls_alike
