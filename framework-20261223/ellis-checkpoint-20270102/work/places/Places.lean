import Mathlib
/-! # Which new places does growing space need, and can the register make them? Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 31, 2026. -/
namespace Places
variable {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2)
/-- what the register makes from a start: the items of the start, and x turned by y (F18: x + y if they are other) -/
inductive Made (start : Finset V) : V → Prop
  | given {x} (h : x ∈ start) : Made start x
  | turned {x y} (hx : Made start x) (hy : Made start y) : Made start (x + B x y • y)
/-- **1. All that is ever made is a sum of items of the start.** -/
theorem made_in_span {start : Finset V} {x : V} (h : Made B start x) : x ∈ Submodule.span (ZMod 2) (start : Set V) := by
  induction h with
  | given h => exact Submodule.subset_span h
  | turned _ _ ix iy => exact Submodule.add_mem _ ix (Submodule.smul_mem _ _ iy)
/-- **2. Layer by layer.** Give each item q i a height, and let it have a partner r i that is other to it and silent to all others that are not higher. Then no sum of the q i is nothing: each is new beside all others. -/
theorem by_layers {ι α : Type*} [LinearOrder α] (q r : ι → V) (h : ι → α) (one : ∀ i, B (q i) (r i) = 1) (zero : ∀ i j, j ≠ i → h j ≤ h i → B (q j) (r i) = 0) : LinearIndependent (ZMod 2) q := by
  rw [linearIndependent_iff']
  intro s c hc i hi
  by_contra ne
  obtain ⟨m, hm, top⟩ := (s.filter fun j => c j ≠ 0).exists_max_image h ⟨i, by simp [hi, ne]⟩
  rw [Finset.mem_filter] at hm
  have e : B (∑ j ∈ s, c j • q j) (r m) = c m := by
    rw [map_sum, LinearMap.sum_apply, Finset.sum_eq_single m]
    · simp [one]
    · intro j hj jm
      by_cases z : c j = 0
      · simp [z]
      · simp [zero m j jm (top j (by simp [hj, z]))]
    · intro no; exact absurd hm.1 no
  rw [hc] at e; simp at e; exact hm.2 e.symm
/-- **3. So they are no more than the start.** -/
theorem no_more {ι α : Type*} [Fintype ι] [LinearOrder α] (start : Finset V) (q r : ι → V) (h : ι → α) (made : ∀ i, Made B start (q i)) (one : ∀ i, B (q i) (r i) = 1) (zero : ∀ i j, j ≠ i → h j ≤ h i → B (q j) (r i) = 0) :
    Fintype.card ι ≤ start.card := by
  have li := by_layers B q r h one zero
  have := linearIndependent_le_span' q li (start : Set V) (by rintro _ ⟨i, rfl⟩; exact made_in_span B (made i))
  simpa using this
/-- **4. A plain net, in any number of directions.** Places p x, x in an ordered group (whole numbers in each direction, say), and y is next to x just when y - x is one of finitely many steps U. Let v be the last step. Take any finite set A of places, with their neighbours along v. If the places of A are made from a start of n items, then A has at most n places. -/
theorem any_net {G : Type*} [LinearOrderedAddCommGroup G] (U A : Finset G) (v : G) (hv : v ∈ U) (last : ∀ u ∈ U, u ≤ v) (p : G → V) (next : ∀ x y, B (p x) (p y) = if y - x ∈ U then 1 else 0) (start : Finset V) (made : ∀ x ∈ A, Made B start (p x)) :
    A.card ≤ start.card := by
  have := no_more B start (fun x : A => p x.1) (fun x : A => p (x.1 + v)) (fun x : A => x.1) (fun x => made x.1 x.2) (fun x => by rw [next]; simp [hv]) (fun x y ne le => by
    rw [next, if_neg]; intro m
    have a := last _ m
    have b : y.1 < x.1 := lt_of_le_of_ne le fun e => ne (Subtype.ext e)
    have c : v < x.1 + v - y.1 := by rw [lt_sub_iff_add_lt, add_comm]; exact add_lt_add_right b v
    exact absurd a (not_le.2 c))
  simpa using this
/-- **5. A row** of N + 1 places needs a start of at least N items. -/
theorem row (N : ℕ) (p : ℕ → V) (next : ∀ i j, i ≤ N → j ≤ N → B (p i) (p j) = if j = i + 1 ∨ i = j + 1 then 1 else 0) (start : Finset V) (made : ∀ i ≤ N, Made B start (p i)) : N ≤ start.card := by
  have := no_more B start (fun i : Fin N => p i) (fun i : Fin N => p (i + 1)) (fun i : Fin N => (i : ℕ)) (fun i => made i i.2.le) (fun i => by rw [next _ _ i.2.le i.2]; simp) (fun i j ne le => by
    rw [next _ _ j.2.le i.2, if_neg]; have a : (j : ℕ) ≠ i := fun e => ne (Fin.ext e); have b : (j : ℕ) ≤ i := le
    push_neg; constructor <;> omega)
  simpa using this
/-- **6. What is kept keeps it near.** More places and more links never make a way longer. -/
theorem never_farther {P Q : Type*} (G : SimpleGraph P) (H : SimpleGraph Q) (f : G →g H) (a b : P) (way : G.Reachable a b) : H.dist (f a) (f b) ≤ G.dist a b := by
  obtain ⟨w, hw⟩ := way.exists_walk_length_eq_dist
  rw [← hw, ← SimpleGraph.Walk.length_map f w]; exact SimpleGraph.dist_le _
/-- **7. Unfolding.** Let the start be items x 0, x 1, ... that are all other to each other. Turn each by the next: e i = x i + x (i + 1). Then the e i are a plain row. -/
theorem unfold_row (alt : ∀ x, B x x = 0) (x : ℕ → V) (all : ∀ i j, i ≠ j → B (x i) (x j) = 1) (i j : ℕ) : B (x i + x (i + 1)) (x j + x (j + 1)) = if j = i + 1 ∨ i = j + 1 then 1 else 0 := by
  have two : (1 : ZMod 2) + 1 = 0 := by decide
  have val : ∀ a b, B (x a) (x b) = if a = b then 0 else 1 := fun a b => by by_cases h : a = b; · subst h; simp [alt]
                                                                            · simp [h, all a b h]
  simp only [map_add, LinearMap.add_apply, val]
  by_cases h1 : i = j
  · subst h1; simp [two]
  · by_cases h2 : j = i + 1
    · subst h2; simp [two, show i ≠ i + 1 + 1 by omega]
    · by_cases h3 : i = j + 1
      · subst h3; simp [two, show j + 1 + 1 ≠ j by omega]
      · have a1 : i ≠ j + 1 := h3
        have a2 : i + 1 ≠ j := fun h => h2 h.symm
        have a3 : i + 1 ≠ j + 1 := by omega
        rw [if_neg h1, if_neg a2, if_neg a1, if_neg a3, if_neg (by push_neg; exact ⟨h2, h3⟩)]; decide
/-- and it is one act each: x i turned by x (i + 1) -/
theorem one_act (x : ℕ → V) (all : ∀ i j, i ≠ j → B (x i) (x j) = 1) (i : ℕ) : x i + B (x i) (x (i + 1)) • x (i + 1) = x i + x (i + 1) := by rw [all i (i + 1) (by omega), one_smul]
/-- **8. But the start stays a hub.** x i is next to e i and e (i - 1), and to all of the start. So any two places of the row are three links apart at most, as long as the start counts as places. -/
theorem hub (alt : ∀ x, B x x = 0) (x : ℕ → V) (all : ∀ i j, i ≠ j → B (x i) (x j) = 1) (i : ℕ) : B (x i) (x i + x (i + 1)) = 1 := by simp [alt, all i (i + 1) (by omega)]
/-! ## After a review: closed nets -/
/-- **9. A closed ring** of n places needs a start of at least n - 2 items. So to close it saves two at most. -/
theorem ring (n : ℕ) (p : ℕ → V) (next : ∀ i j, i < n → j < n → B (p i) (p j) = if (j = i + 1 ∨ i = j + 1) ∨ (i = 0 ∧ j + 1 = n) ∨ (j = 0 ∧ i + 1 = n) then 1 else 0) (start : Finset V) (made : ∀ i < n, Made B start (p i)) : n - 2 ≤ start.card := by
  have := no_more B start (fun i : Fin (n - 2) => p (i + 1)) (fun i : Fin (n - 2) => p (i + 2)) (fun i : Fin (n - 2) => (i : ℕ)) (fun i => made _ (by have := i.2; omega)) (fun i => by
    rw [next _ _ (by have := i.2; omega) (by have := i.2; omega), if_pos]; left; left; rfl) (fun i j ne le => by
    have a : (j : ℕ) ≠ i := fun e => ne (Fin.ext e); have b : (j : ℕ) ≤ i := le; have c := i.2; have d := j.2
    rw [next _ _ (by omega) (by omega), if_neg]; omega)
  simpa using this
end Places
#print axioms Places.made_in_span
#print axioms Places.by_layers
#print axioms Places.no_more
#print axioms Places.any_net
#print axioms Places.row
#print axioms Places.never_farther
#print axioms Places.unfold_row
#print axioms Places.hub
#print axioms Places.ring
