import Mathlib
/-! # What nature says about the start net. Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 29, 2026.
A row: points in a line, and each start item is the pair of two neighbouring points. Two pairs are other when they share exactly one point; so neighbours in the row are other, and nothing else is. This is the row of steps 108 and 116. P = the points, any number of them, also endless. -/
namespace Net
variable {P : Type*} [DecidableEq P]
/-- other: an odd number of points in common -/
def Other (u v : Finset P) : Prop := Odd (u ∩ v).card
/-- what firing makes from a set of start items; the meaning adds by twos -/
inductive Made (start : Set (Finset P)) : Finset P → Prop
  | start (u) : u ∈ start → Made start u
  | fire (u v) : Made start u → Made start v → Other u v → Made start (symmDiff u v)
/-- **1. From pairs firing makes only pairs.** -/
theorem only_pairs (start : Set (Finset P)) (h : ∀ u ∈ start, u.card = 2) : ∀ t, Made start t → t.card = 2 := by
  intro t ht; induction ht with
  | start u hu => exact h u hu
  | fire u v _ _ o iu iv =>
    have c1 : (u ∩ v).card = 1 := by
      have le : (u ∩ v).card ≤ 2 := iu ▸ Finset.card_le_card Finset.inter_subset_left
      unfold Other at o; interval_cases k : (u ∩ v).card <;> simp_all (config := { decide := true })
    have a : (u \ v).card = 1 := by have := Finset.card_sdiff_add_card_inter u v; omega
    have b : (v \ u).card = 1 := by have := Finset.card_sdiff_add_card_inter v u; rw [Finset.inter_comm] at this; omega
    have d : Disjoint (u \ v) (v \ u) := disjoint_sdiff_sdiff
    show (symmDiff u v).card = 2
    rw [symmDiff_def, Finset.sup_eq_union, Finset.card_union_of_disjoint d, a, b]
/-- **2. A row never joins three sides.** In a row of any length, also an endless one, no made item d is other to three made items that are silent to each other and that some item tells apart. So the item that the test on three sides needs is never made. -/
theorem a_row_never_joins_three (start : Set (Finset P)) (h : ∀ u ∈ start, u.card = 2) (d j1 j2 j3 : Finset P) (hd : Made start d) (h1 : Made start j1) (h2 : Made start j2) (h3 : Made start j3)
    (o1 : Other d j1) (o2 : Other d j2) (o3 : Other d j3) (s12 : ¬ Other j1 j2) (s13 : ¬ Other j1 j3) (s23 : ¬ Other j2 j3) (n12 : j1 ≠ j2) (n13 : j1 ≠ j3) (n23 : j2 ≠ j3) : False := by
  have pd := only_pairs start h d hd
  have p1 := only_pairs start h j1 h1; have p2 := only_pairs start h j2 h2; have p3 := only_pairs start h j3 h3
  have apart : ∀ a b : Finset P, a.card = 2 → b.card = 2 → a ≠ b → ¬ Other a b → Disjoint a b := by
    intro a b ha hb ne s
    have le : (a ∩ b).card ≤ 2 := ha ▸ Finset.card_le_card Finset.inter_subset_left
    have ev : Even (a ∩ b).card := Nat.not_odd_iff_even.mp s
    have c : (a ∩ b).card = 0 ∨ (a ∩ b).card = 2 := by
      rcases ev with ⟨r, hr⟩; omega
    rcases c with c | c
    · exact Finset.disjoint_iff_inter_eq_empty.mpr (Finset.card_eq_zero.mp c)
    · exfalso; apply ne
      have e1 : a ∩ b = a := Finset.eq_of_subset_of_card_le Finset.inter_subset_left (by omega)
      have e2 : a ∩ b = b := Finset.eq_of_subset_of_card_le Finset.inter_subset_right (by omega)
      rw [← e1, e2]
  have a12 := apart j1 j2 p1 p2 n12 s12; have a13 := apart j1 j3 p1 p3 n13 s13; have a23 := apart j2 j3 p2 p3 n23 s23
  have one : ∀ j, Other d j → 1 ≤ (d ∩ j).card := fun j o => Odd.pos o
  have u12 : Disjoint (d ∩ j1) (d ∩ j2) := a12.mono Finset.inter_subset_right Finset.inter_subset_right
  have u3 : Disjoint ((d ∩ j1) ∪ (d ∩ j2)) (d ∩ j3) := by
    rw [Finset.disjoint_union_left]
    exact ⟨a13.mono Finset.inter_subset_right Finset.inter_subset_right, a23.mono Finset.inter_subset_right Finset.inter_subset_right⟩
  have tot : ((d ∩ j1) ∪ (d ∩ j2) ∪ (d ∩ j3)).card ≤ d.card := Finset.card_le_card (by
    intro x hx; simp only [Finset.mem_union, Finset.mem_inter] at hx; tauto)
  rw [Finset.card_union_of_disjoint u3, Finset.card_union_of_disjoint u12] at tot
  have := one j1 o1; have := one j2 o2; have := one j3 o3; omega
/-- the row of the whole numbers: start items {i, i+1} -/
def row : Set (Finset ℤ) := {u | ∃ i : ℤ, u = {i, i + 1}}
theorem row_is_pairs : ∀ u ∈ row, u.card = 2 := by rintro _ ⟨i, rfl⟩; exact Finset.card_pair (by omega)
/-- its net: two start items are other exactly when they are neighbours -/
theorem row_net (i k : ℤ) (ne : i ≠ k) : Other ({i, i + 1} : Finset ℤ) {k, k + 1} ↔ (k = i + 1 ∨ i = k + 1) := by
  unfold Other
  constructor
  · intro o
    by_contra hn; push_neg at hn
    have : ({i, i + 1} : Finset ℤ) ∩ {k, k + 1} = ∅ := by
      ext x; simp only [Finset.mem_inter, Finset.mem_insert, Finset.mem_singleton, Finset.not_mem_empty, iff_false]; omega
    rw [this] at o; simp at o
  · rintro (rfl | rfl)
    · have : ({i, i + 1} : Finset ℤ) ∩ {i + 1, i + 1 + 1} = {i + 1} := by
        ext x; simp only [Finset.mem_inter, Finset.mem_insert, Finset.mem_singleton]; omega
      rw [this]; simp
    · have : ({k + 1, k + 1 + 1} : Finset ℤ) ∩ {k, k + 1} = {k + 1} := by
        ext x; simp only [Finset.mem_inter, Finset.mem_insert, Finset.mem_singleton]; omega
      rw [this]; simp
/-! ## Copies. Now the start items have names ι, and p says which pair of points each one is. Two names may have the same pair: these are copies. They share both points, so they are silent to each other, and they are other to the same items. -/
inductive D (ι : Type*) | start (i : ι) | fire (u v : D ι)
/-- the points of a thing, by twos -/
def pts {ι : Type*} (p : ι → Finset P) : D ι → Finset P | .start i => p i | .fire u v => symmDiff (pts p u) (pts p v)
/-- it can be made: every firing in it is of two that are other -/
def Fired {ι : Type*} (p : ι → Finset P) : D ι → Prop | .start _ => True | .fire u v => Fired p u ∧ Fired p v ∧ Other (pts p u) (pts p v)
/-- **3. This is the comparison of the net (F8):** an item answers a made thing by the sum of its answers on the two makers. -/
theorem adds_up (a b c : Finset P) : Other a (symmDiff b c) ↔ Xor' (Other a b) (Other a c) := by
  have e : a ∩ symmDiff b c = symmDiff (a ∩ b) (a ∩ c) := by
    ext x; simp only [Finset.mem_inter, Finset.mem_symmDiff]; tauto
  have k : (symmDiff (a ∩ b) (a ∩ c)).card + 2 * ((a ∩ b) ∩ (a ∩ c)).card = (a ∩ b).card + (a ∩ c).card := by
    have d : Disjoint ((a ∩ b) \ (a ∩ c)) ((a ∩ c) \ (a ∩ b)) := disjoint_sdiff_sdiff
    have h1 := Finset.card_sdiff_add_card_inter (a ∩ b) (a ∩ c)
    have h2 := Finset.card_sdiff_add_card_inter (a ∩ c) (a ∩ b)
    rw [Finset.inter_comm (a ∩ c) (a ∩ b)] at h2
    rw [symmDiff_def, Finset.sup_eq_union, Finset.card_union_of_disjoint d]; omega
  unfold Other; rw [e]; simp only [Nat.odd_iff, Xor']; omega
/-- **4. Copies do not help.** Take a row of any length in which any items are copied, any number of times. No made thing d is other to three made things that are silent to each other and that made things x1, x2, x3 tell apart. -/
theorem copies_do_not_help {ι : Type*} (p : ι → Finset P) (h : ∀ i, (p i).card = 2) (d j1 j2 j3 x1 x2 : D ι) (hd : Fired p d) (h1 : Fired p j1) (h2 : Fired p j2) (h3 : Fired p j3)
    (o1 : Other (pts p d) (pts p j1)) (o2 : Other (pts p d) (pts p j2)) (o3 : Other (pts p d) (pts p j3))
    (s12 : ¬ Other (pts p j1) (pts p j2)) (s13 : ¬ Other (pts p j1) (pts p j3)) (s23 : ¬ Other (pts p j2) (pts p j3))
    (t11 : Other (pts p x1) (pts p j1)) (t12 : ¬ Other (pts p x1) (pts p j2)) (t13 : ¬ Other (pts p x1) (pts p j3)) (t22 : Other (pts p x2) (pts p j2)) (t23 : ¬ Other (pts p x2) (pts p j3)) : False := by
  have made : ∀ t : D ι, Fired p t → Made (Set.range p) (pts p t) := by
    intro t; induction t with
    | start i => intro _; exact Made.start _ ⟨i, rfl⟩
    | fire u v iu iv => rintro ⟨a, b, o⟩; exact Made.fire _ _ (iu a) (iv b) o
  refine a_row_never_joins_three (Set.range p) (by rintro _ ⟨i, rfl⟩; exact h i) _ _ _ _ (made d hd) (made j1 h1) (made j2 h2) (made j3 h3) o1 o2 o3 s12 s13 s23 ?_ ?_ ?_
  · intro e; rw [e] at t11; exact t12 t11
  · intro e; rw [e] at t11; exact t13 t11
  · intro e; rw [e] at t22; exact t23 t22
end Net
#print axioms Net.only_pairs
#print axioms Net.a_row_never_joins_three
#print axioms Net.row_net
#print axioms Net.adds_up
#print axioms Net.copies_do_not_help
