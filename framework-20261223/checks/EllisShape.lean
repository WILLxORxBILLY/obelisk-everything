import Mathlib
/-! # Can the number of dimensions be read off? Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 29, 2026.
The start is the net of k dimensions: its items are the points of whole numbers in k directions, and neighbours are linked. After n rounds the number of links between two of its items is not less than D / 2^n - 1 and not more than D / 2^n + 2, where D is their distance at the start (run 17: `Scale.not_nearer`, `Scale.not_farther`). Here s = 2^n. No depth is singled out. -/
namespace Shape
/-- the points whose numbers are all between -R and R -/
def box (k : ℕ) (R : ℕ) : Finset (Fin k → ℤ) := Fintype.piFinset fun _ => Finset.Icc (-(R : ℤ)) R
theorem box_card (k R : ℕ) : (box k R).card = (2 * R + 1) ^ k := by
  unfold box; rw [Fintype.card_piFinset]; simp only [Int.card_Icc, Finset.prod_const, Finset.card_univ, Fintype.card_fin]
  congr 1; omega
/-- what somebody finds who counts the present things within L links of one thing. T = the present things; at = a start item that a thing comes from. Each start item is itself a thing, and at most M things belong to one start item. -/
structure Counting (k s M : ℕ) (T : Type*) where
  links : T → ℕ
  at' : T → Fin k → ℤ
  item : (Fin k → ℤ) → T
  item_at : ∀ p, at' (item p) = p
  few : ∀ (F : Finset T) (p : Fin k → ℤ), (∀ t ∈ F, at' t = p) → F.card ≤ M
  /-- `not_nearer`: within L links means within (L + 1) s at the start, in each direction -/
  near : ∀ t L, links t ≤ L → at' t ∈ box k ((L + 1) * s)
  /-- `not_farther`: a start item that was within (L - 1) s - 1 steps is within L links now; k R steps reach every point of the box R -/
  far : ∀ p R L, p ∈ box k R → k * R + 1 ≤ (L - 1) * s → links (item p) ≤ L
/-- **0. The conditions are not empty.** The net of k dimensions itself, before any round, meets them: links = steps. -/
def plain (k : ℕ) : Counting k 1 1 (Fin k → ℤ) where
  links p := ∑ i, (p i).natAbs
  at' p := p
  item p := p
  item_at _ := rfl
  few F p h := Finset.card_le_one.mpr fun a ha b hb => (h a ha).trans (h b hb).symm
  near t L h := by
    change ∑ i, (t i).natAbs ≤ L at h
    unfold box; rw [Fintype.mem_piFinset]; intro i
    have h1 : (t i).natAbs ≤ ∑ j, (t j).natAbs := Finset.single_le_sum (f := fun j => (t j).natAbs) (fun _ _ => Nat.zero_le _) (Finset.mem_univ i)
    rw [Finset.mem_Icc]; push_cast; omega
  far p R L h hR := by
    change ∑ i, (p i).natAbs ≤ L
    unfold box at h; rw [Fintype.mem_piFinset] at h
    have h1 : ∑ i, (p i).natAbs ≤ ∑ _i : Fin k, R := Finset.sum_le_sum fun i _ => by have := Finset.mem_Icc.mp (h i); omega
    simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, smul_eq_mul] at h1; omega
/-- **1. The count is caught between two powers with the same k.** Any finite set F of things within L links has at most M (2 (L + 1) s + 1)^k members, and the things within L links hold a set of (2 R + 1)^k. -/
theorem caught {k s M : ℕ} {T : Type*} [DecidableEq T] (c : Counting k s M T) (L : ℕ) :
    (∀ F : Finset T, (∀ t ∈ F, c.links t ≤ L) → F.card ≤ M * (2 * ((L + 1) * s) + 1) ^ k) ∧
    (∀ R, k * R + 1 ≤ (L - 1) * s → ∃ F : Finset T, (∀ t ∈ F, c.links t ≤ L) ∧ F.card = (2 * R + 1) ^ k) := by
  constructor
  · intro F hF
    have h := Finset.card_le_mul_card_image_of_maps_to (s := F) (t := box k ((L + 1) * s)) (f := c.at') (fun t ht => c.near t L (hF t ht)) M
      (fun p _ => c.few _ p (fun t ht => (Finset.mem_filter.mp ht).2))
    rwa [box_card] at h
  · intro R hR
    refine ⟨(box k R).image c.item, ?_, ?_⟩
    · intro t ht; obtain ⟨p, hp, rfl⟩ := Finset.mem_image.mp ht; exact c.far p R L hp hR
    · rw [Finset.card_image_of_injective _ (fun p q e => by have := congrArg c.at' e; rwa [c.item_at, c.item_at] at this), box_card]
/-- **2. So the count tells the dimension.** Let two worlds, of k and of k' dimensions, at any depths, give the same counts: for each L, a finite set of things within L links in the one is matched by one of the same size in the other. Then k = k'. -/
theorem the_count_tells_the_dimension {k k' s s' M M' : ℕ} {T T' : Type*} [DecidableEq T] [DecidableEq T'] (hs : 1 ≤ s) (hs' : 1 ≤ s') (c : Counting k s M T) (c' : Counting k' s' M' T')
    (one : ∀ L, ∀ F : Finset T, (∀ t ∈ F, c.links t ≤ L) → ∃ F' : Finset T', (∀ t ∈ F', c'.links t ≤ L) ∧ F'.card = F.card)
    (two : ∀ L, ∀ F' : Finset T', (∀ t ∈ F', c'.links t ≤ L) → ∃ F : Finset T, (∀ t ∈ F, c.links t ≤ L) ∧ F.card = F'.card) : k = k' := by
  -- the growth argument, once for each side
  have grow : ∀ (a b u v m : ℕ), 1 ≤ u → 1 ≤ v → (∀ R : ℕ, 1 ≤ R → (2 * R + 1) ^ b ≤ m * (2 * ((b * R + 2 + 1) * v) + 1) ^ a) → b ≤ a := by
    intro a b u v m _ hv h
    by_contra lt; push_neg at lt
    obtain ⟨e, rfl⟩ : ∃ e, b = a + 1 + e := ⟨b - (a + 1), by omega⟩
    set C := 2 * ((a + 1 + e + 3) * v) + 1 with hC
    have key : ∀ R : ℕ, 1 ≤ R → R ≤ m * C ^ a := by
      intro R hR
      have h1 := h R hR
      have h2 : 2 * (((a + 1 + e) * R + 2 + 1) * v) + 1 ≤ C * R := by rw [hC]; nlinarith [Nat.mul_le_mul_right v hR, Nat.zero_le (v * R)]
      have h3 : R ^ (a + 1 + e) ≤ (2 * R + 1) ^ (a + 1 + e) := Nat.pow_le_pow_left (by omega) _
      have h4 : m * (2 * (((a + 1 + e) * R + 2 + 1) * v) + 1) ^ a ≤ m * (C * R) ^ a := Nat.mul_le_mul_left _ (Nat.pow_le_pow_left h2 _)
      have h5 : R ^ a * R ≤ R ^ a * (m * C ^ a) := by
        calc R ^ a * R = R ^ (a + 1) := (pow_succ R a).symm
          _ ≤ R ^ (a + 1 + e) := Nat.pow_le_pow_right hR (by omega)
          _ ≤ m * (C * R) ^ a := h3.trans (h1.trans h4)
          _ = R ^ a * (m * C ^ a) := by rw [mul_pow]; ring
      exact Nat.le_of_mul_le_mul_left h5 (Nat.pos_of_ne_zero (pow_ne_zero _ (by omega)))
    have := key (m * C ^ a + 1) (by omega); omega
  have room : ∀ (b R v : ℕ), 1 ≤ v → b * R + 1 ≤ (b * R + 2 - 1) * v := by
    intro b R v hv; have : b * R + 2 - 1 = b * R + 1 := by omega
    rw [this]; exact Nat.le_mul_of_pos_right _ hv
  apply le_antisymm
  · refine grow k' k s s' M' hs hs' fun R _ => ?_
    obtain ⟨F, hF, e⟩ := (caught c (k * R + 2)).2 R (room k R s hs)
    obtain ⟨F', hF', e'⟩ := one _ F hF
    rw [← e, ← e']; exact (caught c' (k * R + 2)).1 F' hF'
  · refine grow k k' s' s M hs' hs fun R _ => ?_
    obtain ⟨F', hF', e'⟩ := (caught c' (k' * R + 2)).2 R (room k' R s' hs')
    obtain ⟨F, hF, e⟩ := two _ F' hF'
    rw [← e', ← e]; exact (caught c (k' * R + 2)).1 F hF
/-- **3. Fine details fade.** D, E = the distances of two items in two start nets. If they differ by less than s = 2^n, then after n rounds the numbers of links l and m differ by 4 at most, however far apart the two items are. -/
theorem details_fade (s D E l m : ℕ) (hs : 1 ≤ s) (l1 : D ≤ (l + 1) * s) (l2 : l * s ≤ D + 2 * s) (m1 : E ≤ (m + 1) * s) (m2 : m * s ≤ E + 2 * s) (close : D < E + s ∧ E < D + s) : l ≤ m + 4 ∧ m ≤ l + 4 := by
  obtain ⟨c1, c2⟩ := close
  constructor
  · by_contra h; push_neg at h
    have : (m + 5) * s ≤ l * s := Nat.mul_le_mul_right s h
    nlinarith
  · by_contra h; push_neg at h
    have : (l + 5) * s ≤ m * s := Nat.mul_le_mul_right s h
    nlinarith
end Shape
#print axioms Shape.box_card
#print axioms Shape.plain
#print axioms Shape.caught
#print axioms Shape.the_count_tells_the_dimension
#print axioms Shape.details_fade
