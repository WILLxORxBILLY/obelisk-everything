import Mathlib
/-! A place: complete, and no record that can be read inside it. Any start; only "same or other".
`Cells k`: all questions about a place of `k` cells. Every comparison on finitely many things is of this form, up to what is silent
to all (a standard fact on alternating forms, used on paper). In a complete place each question but the empty one is carried by a thing. -/
open Finset
namespace Place

abbrev Cells (k : ℕ) := Fin k → ZMod 2 × ZMod 2
/-- Other (1) or silent (0). -/
def w {k : ℕ} (u v : Cells k) : ZMod 2 := ∑ i, ((u i).1 * (v i).2 + (u i).2 * (v i).1)

/-- A thing with three sides: `z` is other to three things that are silent to each other and told apart.
A record that can be read and stays needs one (Ellis, run 94). -/
def Record (k : ℕ) : Prop := ∃ a b : Cells k, a ≠ b ∧ w a b = 0 ∧ ∃ c, c ≠ a ∧ c ≠ b ∧ w a c = 0 ∧ w b c = 0 ∧
  ∃ z, w z a = 1 ∧ w z b = 1 ∧ w z c = 1

/-- Three cells: a record can be kept. -/
theorem record_of_three {k : ℕ} (hk : 3 ≤ k) : Record k := by
  let i : Fin 3 → Fin k := fun a => ⟨a, by omega⟩
  have hi : Function.Injective i := by intro a b h; simpa [i, Fin.ext_iff] using h
  let x : Fin 3 → Cells k := fun a => Pi.single (i a) (1, 0)
  let z : Cells k := fun _ => (0, 1)
  have xx : ∀ a b, w (x a) (x b) = 0 := by
    intro a b; unfold w; apply sum_eq_zero; intro j _
    simp only [x, Pi.single_apply]; split_ifs <;> simp
  have zx : ∀ a, w z (x a) = 1 := by
    intro a; unfold w; rw [sum_eq_single (i a)]
    · simp [x, z]
    · intro j _ hj; simp [x, z, Pi.single_apply, hj]
    · simp
  have ne : ∀ a b, a ≠ b → x a ≠ x b := by
    intro a b hab h; have := congrFun h (i a)
    simp only [x, Pi.single_eq_same] at this
    rw [Pi.single_eq_of_ne (fun e => hab (hi e))] at this; simp at this
  exact ⟨x 0, x 1, ne 0 1 (by decide), xx 0 1, x 2, ne 2 0 (by decide), ne 2 1 (by decide), xx 0 2, xx 1 2, z, zx 0, zx 1, zx 2⟩

theorem no_record_zero : ¬ Record 0 := by unfold Record w; decide
theorem no_record_one : ¬ Record 1 := by unfold Record w; decide
set_option maxRecDepth 100000 in
set_option synthInstance.maxHeartbeats 2000000 in
set_option synthInstance.maxSize 4096 in
set_option maxHeartbeats 2000000 in
/-- Two cells: never. If `z` is other to `a` and to `b`, it is silent to the third, which is `a + b`. -/
theorem no_record_two : ¬ Record 2 := by
  have key : ∀ a b : Cells 2, a ≠ b → w a b = 0 → ∀ c, c ≠ a → c ≠ b → w a c = 0 → w b c = 0 →
      ∀ z, w z a = 1 → w z b = 1 → w z c ≠ 1 := by unfold w; decide +kernel
  rintro ⟨a, b, hab, h0, c, ca, cb, hac, hbc, z, za, zb, zc⟩
  exact key a b hab h0 c ca cb hac hbc z za zb zc

/-- **A complete place keeps a record by itself just when it has three cells or more.** -/
theorem record_iff {k : ℕ} : Record k ↔ 3 ≤ k := by
  constructor
  · intro h; by_contra hc
    have : k = 0 ∨ k = 1 ∨ k = 2 := by omega
    rcases this with rfl | rfl | rfl
    · exact no_record_zero h
    · exact no_record_one h
    · exact no_record_two h
  · exact record_of_three

/-- **The most that can be there with no record that can be read: two cells.** -/
theorem most : IsGreatest {k | ¬ Record k} 2 :=
  ⟨no_record_two, fun k hk => by rw [Set.mem_setOf_eq, record_iff] at hk; omega⟩

set_option maxRecDepth 100000 in
set_option synthInstance.maxHeartbeats 2000000 in
set_option synthInstance.maxSize 4096 in
set_option maxHeartbeats 2000000 in
/-- On two cells at most five things are each two other to each other, so at most four ways from a thing. -/
theorem five_at_most (e : Fin 6 → Cells 2) (h : ∀ i j, i ≠ j → w (e i) (e j) = 1) : False := by
  have key : ∀ a b : Cells 2, w a b = 1 → ∀ c, w a c = 1 → w b c = 1 → ∀ d, w a d = 1 → w b d = 1 → w c d = 1 →
      ∀ f, w a f = 1 → w b f = 1 → w c f = 1 → w d f = 1 →
      ∀ g, w a g = 1 → w b g = 1 → w c g = 1 → w d g = 1 → w f g ≠ 1 := by unfold w; decide +kernel
  exact key (e 0) (e 1) (h 0 1 (by decide)) (e 2) (h 0 2 (by decide)) (h 1 2 (by decide))
    (e 3) (h 0 3 (by decide)) (h 1 3 (by decide)) (h 2 3 (by decide))
    (e 4) (h 0 4 (by decide)) (h 1 4 (by decide)) (h 2 4 (by decide)) (h 3 4 (by decide))
    (e 5) (h 0 5 (by decide)) (h 1 5 (by decide)) (h 2 5 (by decide)) (h 3 5 (by decide)) (h 4 5 (by decide))

/-- And five there are. -/
theorem five_there : ∃ e : Fin 5 → Cells 2, ∀ i j, i ≠ j → w (e i) (e j) = 1 :=
  ⟨![![(1, 0), (0, 0)], ![(0, 1), (0, 0)], ![(1, 1), (1, 0)], ![(1, 1), (0, 1)], ![(1, 1), (1, 1)]], by unfold w; decide⟩

/-- **Every place grows to two cells, if there is anything more.** Let `x1`, `y1` be one cell of any world, and `x` something silent
to both that some `t` can tell. Then `x` and a sum `y` are a second cell, silent to the first. So a complete part without a thing
with three sides, as large as it can be, has two cells wherever one begins. -/
theorem grow {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (b : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2)
    (sy : ∀ u v, b u v = b v u) (se : ∀ u, b u u = 0) (x1 y1 x t : V) (h1 : b x1 y1 = 1)
    (hx : b x x1 = 0) (hy : b x y1 = 0) (ht : b x t = 1) :
    ∃ y, b x y = 1 ∧ b x1 y = 0 ∧ b y1 y = 0 := by
  have two : ∀ z : ZMod 2, z + z = 0 := by decide
  refine ⟨t + b t y1 • x1 + b t x1 • y1, ?_, ?_, ?_⟩
  · simp only [map_add, map_smul, smul_eq_mul, hx, hy, ht]; ring
  · simp only [map_add, map_smul, smul_eq_mul, se, h1, sy x1 t]; rw [mul_zero, mul_one, add_zero, two]
  · simp only [map_add, map_smul, smul_eq_mul, se, sy y1 x1, h1, sy y1 t]; rw [mul_zero, mul_one, add_zero, two]

/-- Two that share: silent to each other, told apart, and one thing other to both. A thing and its record (Ellis, run 94). -/
def TwoShare (k : ℕ) : Prop := ∃ a b : Cells k, a ≠ b ∧ w a b = 0 ∧ ∃ z, w z a = 1 ∧ w z b = 1

theorem two_share_iff {k : ℕ} : TwoShare k ↔ 2 ≤ k := by
  constructor
  · intro h; by_contra hc
    have : k = 0 ∨ k = 1 := by omega
    rcases this with rfl | rfl
    · revert h; unfold TwoShare w; decide
    · revert h; unfold TwoShare w; decide
  · intro hk
    let i0 : Fin k := ⟨0, by omega⟩
    let i1 : Fin k := ⟨1, by omega⟩
    have h01 : i0 ≠ i1 := by simp [i0, i1, Fin.ext_iff]
    refine ⟨Pi.single i0 (1, 0), Pi.single i1 (1, 0), ?_, ?_, fun _ => (0, 1), ?_, ?_⟩
    · intro h; have := congrFun h i0; rw [Pi.single_eq_same, Pi.single_eq_of_ne h01] at this; simp at this
    · unfold w; apply sum_eq_zero; intro j _; simp only [Pi.single_apply]; split_ifs <;> simp
    · unfold w; rw [sum_eq_single i0]
      · simp
      · intro j _ hj; simp [Pi.single_apply, hj]
      · simp
    · unfold w; rw [sum_eq_single i1]
      · simp
      · intro j _ hj; simp [Pi.single_apply, hj]
      · simp

/-- **The thing and its record are in, the reader is out: just two cells.** (Ellis's reading of D7, "one external judgment:
recover(record, query)".) Two can share there, and three can not. From below and from above, with no "as large as can be". -/
theorem reader_outside {k : ℕ} : (TwoShare k ∧ ¬ Record k) ↔ k = 2 := by
  rw [two_share_iff, record_iff]; omega

/-- The turn of F18: `a` acts on `x`. -/
def T {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (b : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2) (a x : V) : V := x + b a x • a

/-- **One copy can be written inside two cells** (the Pusey session's moves, Jan 2). `h` is the thing, `p` with `p'` the other cell.
First `p'` acts, then `h + p'`. The record `p` becomes `p + h`, and `h` stays as it is. In a complete place a thing carries `h + p'`. -/
theorem one_copy {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (b : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2)
    (sy : ∀ u v, b u v = b v u) (se : ∀ u, b u u = 0) (h p p' : V) (h1 : b p p' = 1) (h2 : b h p = 0) (h3 : b h p' = 0) :
    T b (h + p') (T b p' p) = p + h ∧ T b (h + p') (T b p' h) = h := by
  have e1 : b p' p = 1 := by rw [sy, h1]
  have e3 : b p' h = 0 := by rw [sy, h3]
  have v2 : ∀ v : V, v + v = 0 := by
    intro v; have : (2 : ZMod 2) • v = v + v := two_smul _ v
    rw [← this, show (2 : ZMod 2) = 0 by decide, zero_smul]
  constructor
  · have : b (h + p') (p + p') = 1 := by simp only [map_add, LinearMap.add_apply, h2, h3, e1, se]; decide
    unfold T; rw [e1, one_smul, this, one_smul]
    calc p + p' + (h + p') = p + h + (p' + p') := by abel
      _ = p + h := by rw [v2, add_zero]
  · have : b (h + p') h = 0 := by simp only [map_add, LinearMap.add_apply, se, e3]; decide
    unfold T; rw [e3, zero_smul, add_zero, this, zero_smul, add_zero]

end Place
#print axioms Place.record_iff
#print axioms Place.most
#print axioms Place.five_at_most
#print axioms Place.five_there
#print axioms Place.grow
#print axioms Place.two_share_iff
#print axioms Place.reader_outside
#print axioms Place.one_copy
