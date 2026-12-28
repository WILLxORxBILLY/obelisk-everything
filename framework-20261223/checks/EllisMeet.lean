import Mathlib
/-! # How two cells meet. Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 28, 2026.
V = the profiles, B = the comparison, q = the charge (step 23). Any number of charge planes. Nothing here lists cases of profiles. -/
namespace Meet
variable {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2) (q : V → ZMod 2)
/-- comparison and charge, as in the register -/
structure Rules : Prop where
  sym : ∀ u v, B u v = B v u
  self : ∀ u, B u u = 0
  polar : ∀ u v, q (u + v) = q u + q v + B u v
/-- A cell, by the four conditions of `ELLIS-three.md`, asked only inside its own frame W: four places p, an edge e i j for each pair. -/
structure Cell where
  W : Submodule (ZMod 2) V
  p : Fin 4 → V
  e : Fin 4 → Fin 4 → V
  pW : ∀ i, p i ∈ W
  eW : ∀ i j, i ≠ j → e i j ∈ W
  two : ∀ i j, e i j = e j i
  qp : ∀ i, q (p i) = 1
  qe : ∀ i j, i ≠ j → q (e i j) = 1
  pp : ∀ i j, B (p i) (p j) = 0
  ends : ∀ i j, i ≠ j → ∀ k, B (e i j) (p k) = if k = i ∨ k = j then 1 else 0
  meet : ∀ i j k, i ≠ j → i ≠ k → j ≠ k → B (e i j) (e i k) = 0
  full : ∀ x ∈ W, (∀ i, B x (p i) = 0) → q x = 1 → ∃ i, x = p i
variable {B q}
theorem dbl (v : V) : v + v = 0 := by rw [← two_smul (ZMod 2) v, show (2 : ZMod 2) = 0 from rfl, zero_smul]
theorem bit (z : ZMod 2) : z = 0 ∨ z = 1 := by revert z; decide
theorem eq_of (x y : ZMod 2) : x + y = 0 → x = y := by revert x y; decide
/-- **1. In every cell, the loop round a triangle is the place opposite,** and opposite edges are other. All four triangles at once. -/
theorem loop (r : Rules B q) (c : Cell B q) (i j k l : Fin 4) (ij : i ≠ j) (ik : i ≠ k) (il : i ≠ l) (jk : j ≠ k) (jl : j ≠ l) (kl : k ≠ l) :
    c.e i j + c.e i k + c.e j k = c.p l ∧ B (c.e i j) (c.e k l) = 1 := by
  have all : ∀ m : Fin 4, m = i ∨ m = j ∨ m = k ∨ m = l := by
    intro m; revert i j k l m; decide
  -- a triangle is a place
  have tri : ∀ a b d : Fin 4, a ≠ b → a ≠ d → b ≠ d → ∃ m, c.e a b + c.e a d + c.e b d = c.p m := by
    intro a b d ab ad bd
    refine c.full _ (c.W.add_mem (c.W.add_mem (c.eW _ _ ab) (c.eW _ _ ad)) (c.eW _ _ bd)) ?_ ?_
    · intro m; simp only [map_add, LinearMap.add_apply, c.ends _ _ ab, c.ends _ _ ad, c.ends _ _ bd]
      revert a b d m; decide
    · have h1 := c.meet a b d ab ad bd
      have h2 : B (c.e a b) (c.e b d) = 0 := by rw [c.two a b]; exact c.meet b a d ab.symm bd ad
      have h3 : B (c.e a d) (c.e b d) = 0 := by rw [c.two a d, c.two b d]; exact c.meet d a b ad.symm bd.symm ab
      rw [r.polar, r.polar, map_add, LinearMap.add_apply, c.qe _ _ ab, c.qe _ _ ad, c.qe _ _ bd, h1, h2, h3]; decide
  have z : ∀ a b d : Fin 4, a ≠ b → a ≠ d → b ≠ d → B (c.e a b) (c.e a d) = 0 ∧ B (c.e a b) (c.e b d) = 0 ∧ B (c.e a b) (c.e d a) = 0 ∧ B (c.e a b) (c.e d b) = 0 := by
    intro a b d ab ad bd
    have h1 := c.meet a b d ab ad bd
    have h2 : B (c.e a b) (c.e b d) = 0 := by rw [c.two a b]; exact c.meet b a d ab.symm bd ad
    exact ⟨h1, h2, by rw [c.two d a]; exact h1, by rw [c.two d b]; exact h2⟩
  obtain ⟨m, hm⟩ := tri i j k ij ik jk
  obtain ⟨n, hn⟩ := tri j k l jk jl kl
  obtain ⟨o, ho⟩ := tri i k l ik il kl
  have s1 : B (c.e i j) (c.e k l) + B (c.e i k) (c.e j l) = 0 := by
    have := c.pp m n; rw [← hm, ← hn] at this
    simp only [map_add, LinearMap.add_apply, r.self, (z i j k ij ik jk).2.1, (z i j l ij il jl).2.1, (z i k j ik ij jk.symm).2.2.2, (z i k l ik il kl).2.1, (z j k l jk jl kl).1, (z j k l jk jl kl).2.1, add_zero, zero_add] at this; rw [add_comm]; exact this
  have s2 : B (c.e i j) (c.e k l) + B (c.e j k) (c.e i l) = 0 := by
    have := c.pp m o; rw [← hm, ← ho] at this
    simp only [map_add, LinearMap.add_apply, r.self, (z i j k ij ik jk).1, (z i j l ij il jl).1, (z i k l ik il kl).1, (z i k l ik il kl).2.1, (z j k i jk ij.symm ik.symm).2.2.2, (z j k l jk jl kl).2.1, add_zero, zero_add] at this; rw [add_comm]; exact this
  -- which place: look at it from the three edges at l
  have a1 : B (c.e k l) (c.p m) = B (c.e i j) (c.e k l) := by
    rw [← hm, map_add, map_add, r.sym _ (c.e i j), (z k l i kl ik.symm il.symm).2.2.1, (z k l j kl jk.symm jl.symm).2.2.1, add_zero, add_zero]
  have a2 : B (c.e j l) (c.p m) = B (c.e i k) (c.e j l) := by
    rw [← hm, map_add, map_add, r.sym _ (c.e i k), (z j l i jl ij.symm il.symm).2.2.1, (z j l k jl jk kl.symm).1, zero_add, add_zero]
  have a3 : B (c.e i l) (c.p m) = B (c.e j k) (c.e i l) := by
    rw [← hm, map_add, map_add, r.sym _ (c.e j k), (z i l j il ij jl.symm).1, (z i l k il ik kl.symm).1, zero_add, zero_add]
  have e1 := eq_of _ _ s1; have e2 := eq_of _ _ s2
  rcases bit (B (c.e i j) (c.e k l)) with b | b
  · exfalso
    rw [b] at a1 e1 e2; rw [← e1] at a2; rw [← e2] at a3
    rw [c.ends _ _ kl] at a1; rw [c.ends _ _ jl] at a2; rw [c.ends _ _ il] at a3
    rcases all m with h | h | h | h <;> subst h <;> simp at a1 a2 a3
  · rw [b] at a1 e1 e2; rw [← e1] at a2; rw [← e2] at a3
    rw [c.ends _ _ kl] at a1; rw [c.ends _ _ jl] at a2; rw [c.ends _ _ il] at a3
    refine ⟨?_, b⟩
    rcases all m with h | h | h | h
    · subst h; simp [ik, il] at a1
    · subst h; simp [jk, jl] at a1
    · subst h; simp [jk.symm, kl] at a2
    · subst h; exact hm
/-- the four places add to nothing: each edge is in two triangles -/
theorem sum_zero (r : Rules B q) (c : Cell B q) : c.p 0 = c.p 1 + c.p 2 + c.p 3 := by
  have h0 := (loop r c 1 2 3 0 (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)).1
  have h1 := (loop r c 0 2 3 1 (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)).1
  have h2 := (loop r c 0 1 3 2 (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)).1
  have h3 := (loop r c 0 1 2 3 (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)).1
  rw [← h0, ← h1, ← h2, ← h3]
  have : c.e 0 2 + c.e 0 3 + c.e 2 3 + (c.e 0 1 + c.e 0 3 + c.e 1 3) + (c.e 0 1 + c.e 0 2 + c.e 1 2)
      = c.e 1 2 + c.e 1 3 + c.e 2 3 + (c.e 0 1 + c.e 0 1) + (c.e 0 2 + c.e 0 2) + (c.e 0 3 + c.e 0 3) := by abel
  rw [this, dbl, dbl, dbl, add_zero, add_zero, add_zero]
/-- **2. Two cells that share the three edges of a triangle share the place opposite it.** Each cell in its own frame. -/
theorem same_far_place (r : Rules B q) (c d : Cell B q) (h12 : c.e 1 2 = d.e 1 2) (h13 : c.e 1 3 = d.e 1 3) (h23 : c.e 2 3 = d.e 2 3) : c.p 0 = d.p 0 := by
  rw [← (loop r c 1 2 3 0 (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)).1, ← (loop r d 1 2 3 0 (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)).1, h12, h13, h23]
/-- **3. Three places shared is four places shared.** So a chain of cells, each sharing three places with the next, has four places in all, however long it is. -/
def Next (c d : Cell B q) : Prop := ∃ l, ∀ i, i ≠ l → c.p i = d.p i
theorem same_places (r : Rules B q) (c d : Cell B q) (h : Next c d) : c.p = d.p := by
  obtain ⟨l, h⟩ := h
  have hc := sum_zero r c; have hd := sum_zero r d
  have key : c.p l = d.p l := by
    have t : ∀ a b x y z : V, a = x + y + z → b = x + y + z → a = b := fun a b x y z h1 h2 => h1.trans h2.symm
    fin_cases l
    · exact t _ _ _ _ _ hc (by rw [h 1 (by decide), h 2 (by decide), h 3 (by decide)]; exact hd)
    · have a := h 0 (by decide); have b := h 2 (by decide); have g := h 3 (by decide)
      rw [hc, hd, b, g] at a; exact add_right_cancel (add_right_cancel a)
    · have a := h 0 (by decide); have b := h 1 (by decide); have g := h 3 (by decide)
      rw [hc, hd, b, g] at a; exact add_left_cancel (add_right_cancel a)
    · have a := h 0 (by decide); have b := h 1 (by decide); have g := h 2 (by decide)
      rw [hc, hd, b, g] at a; exact add_left_cancel a
  funext i; by_cases k : i = l
  · subst k; exact key
  · exact h i k
theorem four_places_for_ever (r : Rules B q) (c d : Cell B q) (h : Relation.ReflTransGen Next c d) : c.p = d.p := by
  induction h with
  | refl => rfl
  | tail _ s ih => exact ih.trans (same_places r _ _ s)
/-- all twenty items of two cells -/
def Item (c d : Cell B q) (x : V) : Prop := (∃ i, x = c.p i) ∨ (∃ i j, i ≠ j ∧ x = c.e i j) ∨ (∃ i, x = d.p i) ∨ ∃ i j, i ≠ j ∧ x = d.e i j
/-- **4. The two cells differ by one thing only,** d = e01 + f01, the same at all three edges. No item of the two cells sees d, or none sees d + p0. Which one it is, is the comparison of e01 with f01. The thing nobody sees is uncharged. -/
theorem one_bit (r : Rules B q) (c d : Cell B q) (hp : c.p = d.p) (h12 : c.e 1 2 = d.e 1 2) (h13 : c.e 1 3 = d.e 1 3) (h23 : c.e 2 3 = d.e 2 3) :
    ∃ w : V, (∀ x, Item c d x → B w x = 0) ∧ q w = 0 ∧
      ((B (c.e 0 1) (d.e 0 1) = 0 ∧ ∀ j, j ≠ 0 → d.e 0 j = c.e 0 j + w) ∨ (B (c.e 0 1) (d.e 0 1) = 1 ∧ ∀ j, j ≠ 0 → d.e 0 j = c.e 0 j + c.p 0 + w)) := by
  set D := c.e 0 1 + d.e 0 1 with hD
  have c3 := (loop r c 0 1 2 3 (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)).1
  have d3 := (loop r d 0 1 2 3 (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)).1
  have c2 := (loop r c 0 1 3 2 (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)).1
  have d2 := (loop r d 0 1 3 2 (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)).1
  have sw : ∀ a b x y g s : V, a + b + g = s → x + y + g = s → y = b + (a + x) := by
    intro a b x y g s h1 h2
    have h3 : a + b = x + y := add_right_cancel (h1.trans h2.symm)
    calc y = x + x + y := by rw [dbl, zero_add]
      _ = x + (x + y) := add_assoc _ _ _
      _ = x + (a + b) := by rw [h3]
      _ = b + (a + x) := by abel
  have f1 : d.e 0 1 = c.e 0 1 + D := by rw [hD, ← add_assoc, dbl, zero_add]
  have f2 : d.e 0 2 = c.e 0 2 + D := sw _ _ _ _ _ _ c3 (by rw [h12, hp]; exact d3)
  have f3 : d.e 0 3 = c.e 0 3 + D := sw _ _ _ _ _ _ c2 (by rw [h13, hp]; exact d2)
  have fj : ∀ j, j ≠ 0 → d.e 0 j = c.e 0 j + D := by
    intro j hj; fin_cases j
    · exact absurd rfl hj
    · exact f1
    · exact f2
    · exact f3
  set b := B (c.e 0 1) (d.e 0 1) with hb
  -- what D sees
  have Dp : ∀ i, B D (c.p i) = 0 := by
    intro i; rw [hD, map_add, LinearMap.add_apply, c.ends 0 1 (by decide), hp, d.ends 0 1 (by decide)]; split_ifs <;> decide
  have D12 : B D (c.e 1 2) = 0 := by
    rw [hD, map_add, LinearMap.add_apply, c.two 0 1, c.meet 1 0 2 (by decide) (by decide) (by decide), h12, d.two 0 1, d.meet 1 0 2 (by decide) (by decide) (by decide)]; rfl
  have D13 : B D (c.e 1 3) = 0 := by
    rw [hD, map_add, LinearMap.add_apply, c.two 0 1, c.meet 1 0 3 (by decide) (by decide) (by decide), h13, d.two 0 1, d.meet 1 0 3 (by decide) (by decide) (by decide)]; rfl
  have c0 := (loop r c 1 2 3 0 (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)).1
  have D23 : B D (c.e 2 3) = 0 := by
    have := Dp 0; rw [← c0, map_add, map_add, D12, D13, zero_add, zero_add] at this; exact this
  have D01 : B D (c.e 0 1) = b := by rw [hD, map_add, LinearMap.add_apply, r.self, zero_add, r.sym]
  have D02 : B D (c.e 0 2) = b := by
    have := Dp 3; rw [← c3, map_add, map_add, D01, D12, add_zero] at this; exact (eq_of _ _ this).symm
  have D03 : B D (c.e 0 3) = b := by
    have := Dp 2; rw [← c2, map_add, map_add, D01, D13, add_zero] at this; exact (eq_of _ _ this).symm
  have qD : q D = b := by rw [hD, r.polar, c.qe 0 1 (by decide), d.qe 0 1 (by decide)]; exact (show ∀ z : ZMod 2, 1 + 1 + z = z by decide) _
  have cij : ∀ i j, i ≠ j → B D (c.e i j) = if i = 0 ∨ j = 0 then b else 0 := by
    intro i j hij
    fin_cases i <;> fin_cases j <;> first | exact absurd rfl hij | skip
    all_goals simp only [Fin.isValue, Fin.mk_zero, Fin.mk_one, Fin.reduceFinMk]
    · simpa using D01
    · simpa using D02
    · simpa using D03
    · rw [c.two]; simpa using D01
    · simpa using D12
    · simpa using D13
    · rw [c.two]; simpa using D02
    · rw [c.two]; simpa using D12
    · simpa using D23
    · rw [c.two]; simpa using D03
    · rw [c.two]; simpa using D13
    · rw [c.two]; simpa using D23
  have dij : ∀ i j, i ≠ j → B D (d.e i j) = if i = 0 ∨ j = 0 then b else 0 := by
    intro i j hij
    by_cases hi : i = 0
    · subst hi; rw [fj j hij.symm, map_add, r.self, add_zero]; exact cij 0 j hij
    · by_cases hj : j = 0
      · subst hj; rw [d.two, fj i hi, map_add, r.self, add_zero, cij 0 i hij.symm]; simp
      · have : d.e i j = c.e i j := by
          fin_cases i <;> fin_cases j <;> first | exact absurd rfl hij | exact absurd rfl hi | exact absurd rfl hj | skip
          · exact h12.symm
          · exact h13.symm
          · rw [d.two, c.two]; exact h12.symm
          · exact h23.symm
          · rw [d.two, c.two]; exact h13.symm
          · rw [d.two, c.two]; exact h23.symm
        rw [this]; exact cij i j hij
  have p0e : ∀ (x : Cell B q) i j, i ≠ j → B (x.p 0) (x.e i j) = if i = 0 ∨ j = 0 then 1 else 0 := by
    intro x i j hij; rw [r.sym, x.ends i j hij]; simp only [eq_comm]
  rcases bit b with hb0 | hb1
  · refine ⟨D, ?_, by rw [qD, hb0], Or.inl ⟨hb0, fj⟩⟩
    rintro x (⟨i, rfl⟩ | ⟨i, j, hij, rfl⟩ | ⟨i, rfl⟩ | ⟨i, j, hij, rfl⟩)
    · exact Dp i
    · rw [cij i j hij, hb0]; simp
    · rw [← hp]; exact Dp i
    · rw [dij i j hij, hb0]; simp
  · refine ⟨D + c.p 0, ?_, ?_, Or.inr ⟨hb1, ?_⟩⟩
    · rintro x (⟨i, rfl⟩ | ⟨i, j, hij, rfl⟩ | ⟨i, rfl⟩ | ⟨i, j, hij, rfl⟩) <;> rw [map_add, LinearMap.add_apply]
      · rw [Dp, c.pp]; rfl
      · rw [cij i j hij, p0e c i j hij, hb1]; split_ifs <;> decide
      · rw [← hp, Dp, c.pp]; rfl
      · rw [dij i j hij, hp, p0e d i j hij, hb1]; split_ifs <;> decide
    · rw [r.polar, qD, c.qp, Dp, hb1]; decide
    · intro j hj; rw [fj j hj]
      calc c.e 0 j + D = c.e 0 j + (c.p 0 + c.p 0) + D := by rw [dbl, add_zero]
        _ = c.e 0 j + c.p 0 + (D + c.p 0) := by abel
/-- **5. The same cell, or its other side.** If what no item of the two cells sees is "neither" (F7), the second cell is the first one, or the first one turned by the place opposite the shared triangle. -/
theorem other_side (r : Rules B q) (c d : Cell B q) (hp : c.p = d.p) (h12 : c.e 1 2 = d.e 1 2) (h13 : c.e 1 3 = d.e 1 3) (h23 : c.e 2 3 = d.e 2 3) (F7 : ∀ x, (∀ y, Item c d y → B x y = 0) → x = 0) :
    (∀ j, j ≠ 0 → d.e 0 j = c.e 0 j) ∨ (∀ j, j ≠ 0 → d.e 0 j = c.e 0 j + B (c.p 0) (c.e 0 j) • c.p 0) := by
  obtain ⟨w, hw, -, h⟩ := one_bit r c d hp h12 h13 h23
  have w0 := F7 w hw
  rcases h with ⟨-, h⟩ | ⟨-, h⟩
  · left; intro j hj; rw [h j hj, w0, add_zero]
  · right; intro j hj; rw [h j hj, w0, add_zero, r.sym, c.ends 0 j hj.symm]; simp
/-- **6. The cell's own frame is just the cell.** What is in W and is seen by none of its ten items is "neither". So W has no room for a fourth plane: "no place is left out" allows no W that is larger than the cell. (Asked by the framework session.) -/
theorem frame_is_the_cell (r : Rules B q) (c : Cell B q) (x : V) (hx : x ∈ c.W) (hp : ∀ i, B x (c.p i) = 0) (he : ∀ i j, i ≠ j → B x (c.e i j) = 0) : x = 0 := by
  have sees : ∀ m i j, i ≠ j → B (c.p m) (c.e i j) = if m = i ∨ m = j then 1 else 0 := fun m i j h => by rw [r.sym, c.ends i j h]
  rcases bit (q x) with h | h
  · -- uncharged: then p 0 + x is charged and silent to all places, so it is a place
    obtain ⟨m, hm⟩ := c.full (c.p 0 + x) (c.W.add_mem (c.pW 0) hx) (fun i => by rw [map_add, LinearMap.add_apply, c.pp, hp, add_zero]) (by rw [r.polar, c.qp, h, r.sym, hp]; rfl)
    have look : ∀ i j, i ≠ j → B (c.p 0) (c.e i j) = B (c.p m) (c.e i j) := fun i j hij => by rw [← hm, map_add, LinearMap.add_apply, he i j hij, add_zero]
    have m0 : m = 0 := by
      have a := look 0 1 (by decide); have b := look 0 2 (by decide)
      rw [sees 0 0 1 (by decide), sees m 0 1 (by decide)] at a; rw [sees 0 0 2 (by decide), sees m 0 2 (by decide)] at b
      revert a b; clear hm look; revert m; decide
    subst m0; exact add_right_eq_self.mp hm
  · -- charged: then x is a place, but every place is seen by an edge
    exfalso
    obtain ⟨m, hm⟩ := c.full x hx hp h
    obtain ⟨j, hj⟩ := (show ∀ m : Fin 4, ∃ j, m ≠ j by decide) m
    have := he m j hj; rw [hm, sees m m j hj] at this; simp at this
end Meet
#print axioms Meet.loop
#print axioms Meet.same_far_place
#print axioms Meet.four_places_for_ever
#print axioms Meet.one_bit
#print axioms Meet.other_side
#print axioms Meet.frame_is_the_cell
