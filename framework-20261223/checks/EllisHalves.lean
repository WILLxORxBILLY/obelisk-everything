import Mathlib
/-! # Only two charge planes give two halves. Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 26, 2026; explanations rewritten Dec 27.
V = meanings (GF(2)), B = comparison, q = charge (step 23). n charge planes (F8), nothing disclosed: dim V = 2n. -/
namespace Halves
variable {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] [FiniteDimensional (ZMod 2) V]
theorem bit (a : ZMod 2) (h : a ≠ 0) : a = 1 := by revert a; decide
theorem bit' (a : ZMod 2) (h : a ≠ 1) : a = 0 := by revert a; decide

omit [FiniteDimensional (ZMod 2) V] in
/-- something is other to both x and y at once -/
theorem common_other (B : LinearMap.BilinForm (ZMod 2) V) (hn : B.Nondegenerate) (x y : V) (hx : x ≠ 0) (hy : y ≠ 0) :
    ∃ z, B x z = 1 ∧ B y z = 1 := by
  obtain ⟨a, ha⟩ : ∃ a, B x a = 1 := by
    by_contra h; push_neg at h; exact hx (hn x fun n => bit' _ (h n))
  obtain ⟨b, hb⟩ : ∃ b, B y b = 1 := by
    by_contra h; push_neg at h; exact hy (hn y fun n => bit' _ (h n))
  by_cases h1 : B y a = 1
  · exact ⟨a, ha, h1⟩
  by_cases h2 : B x b = 1
  · exact ⟨b, h2, hb⟩
  exact ⟨a + b, by rw [map_add, ha, bit' _ h2, add_zero], by rw [map_add, hb, bit' _ h1, zero_add]⟩

/-- **1. Past four dimensions (three charge planes or more) any two charged profiles are joined by one charged profile that is other to both.** -/
theorem one_charged_between (B : LinearMap.BilinForm (ZMod 2) V) (hn : B.Nondegenerate) (ha : B.IsAlt)
    (q : V → ZMod 2) (hq : ∀ x y, q (x + y) = q x + q y + B x y) (hd : 4 < Module.finrank (ZMod 2) V)
    (x y : V) (hx : q x = 1) (hy : q y = 1) : ∃ z, q z = 1 ∧ B x z = 1 ∧ B y z = 1 := by
  have q0 : q 0 = 0 := by have := hq 0 0; simpa using this
  have nx : x ≠ 0 := by rintro rfl; rw [q0] at hx; exact absurd hx (by decide)
  have ny : y ≠ 0 := by rintro rfl; rw [q0] at hy; exact absurd hy (by decide)
  by_contra hno
  push_neg at hno
  obtain ⟨z, hz1, hz2⟩ := common_other B hn x y nx ny
  let f : V →ₗ[ZMod 2] (ZMod 2 × ZMod 2) := (B x).prod (B y)
  let W := LinearMap.ker f
  have mem : ∀ w, w ∈ W ↔ B x w = 0 ∧ B y w = 0 := by
    intro w; simp [W, f, LinearMap.mem_ker, Prod.ext_iff]
  have silentq : ∀ w ∈ W, q (z + w) = 0 := by
    intro w hw
    obtain ⟨h1, h2⟩ := (mem w).1 hw
    exact bit' _ fun h => hno (z + w) h (by rw [map_add, hz1, h1, add_zero]) (by rw [map_add, hz2, h2, add_zero])
  have qz : q z = 0 := by have := silentq 0 W.zero_mem; rwa [add_zero] at this
  have lin : ∀ w ∈ W, q w = B z w := by
    intro w hw
    have := silentq w hw
    rw [hq, qz, zero_add] at this
    have key : ∀ a b : ZMod 2, a + b = 0 → a = b := by decide
    exact key _ _ this
  have iso : W ≤ B.orthogonal W := by
    intro w hw v hv
    show B v w = 0
    have h := hq v w
    rw [lin _ (W.add_mem hv hw), lin _ hv, lin _ hw, map_add] at h
    have key : ∀ a b : ZMod 2, a = a + b → b = 0 := by decide
    exact key _ _ h
  have h1 := LinearMap.finrank_range_add_finrank_ker f
  have h2 : Module.finrank (ZMod 2) (LinearMap.range f) ≤ 2 := by
    refine (Submodule.finrank_le _).trans ?_
    simp [Module.finrank_prod]
  have h3 := Submodule.finrank_mono iso
  rw [LinearMap.BilinForm.finrank_orthogonal hn ha.isRefl W] at h3
  have h4 : Module.finrank (ZMod 2) W = Module.finrank (ZMod 2) (LinearMap.ker f) := rfl
  omega

/-- **2. No halves.** With three planes or more, a part of the charged profiles to which no charged profile outside it is other is all of them. -/
theorem no_halves (B : LinearMap.BilinForm (ZMod 2) V) (hn : B.Nondegenerate) (ha : B.IsAlt)
    (q : V → ZMod 2) (hq : ∀ x y, q (x + y) = q x + q y + B x y) (hd : 4 < Module.finrank (ZMod 2) V)
    (S : Set V) (hS : ∀ x ∈ S, q x = 1) (ne : S.Nonempty) (cl : ∀ x ∈ S, ∀ y, q y = 1 → B x y = 1 → y ∈ S) :
    ∀ y, q y = 1 → y ∈ S := by
  intro y hy
  obtain ⟨x, hx⟩ := ne
  obtain ⟨z, h1, h2, h3⟩ := one_charged_between B hn ha q hq hd x y (hS x hx) hy
  have sym : B z y = 1 := by
    have := ha.neg_eq z y
    have k : ∀ a b : ZMod 2, -a = b → b = 1 → a = 1 := by decide
    exact k _ _ this h3
  exact cl z (cl x hx z h1 h2) y hy sym

/-- every profile that is not neither has a charged profile other to it (any size) -/
theorem some_charged_is_other (B : LinearMap.BilinForm (ZMod 2) V) (hn : B.Nondegenerate) (ha : B.IsAlt)
    (q : V → ZMod 2) (hq : ∀ x y, q (x + y) = q x + q y + B x y) (hd : 4 < Module.finrank (ZMod 2) V)
    (u : V) (hu : u ≠ 0) : ∃ a, q a = 1 ∧ B u a = 1 := by
  by_cases h : q u = 1
  · obtain ⟨z, h1, h2, _⟩ := one_charged_between B hn ha q hq hd u u h h
    exact ⟨z, h1, h2⟩
  · obtain ⟨z, hz, _⟩ := common_other B hn u u hu hu
    by_cases h' : q z = 1
    · exact ⟨z, h', hz⟩
    · refine ⟨z + u, ?_, ?_⟩
      · have sym : B z u = 1 := by
          have := ha.neg_eq z u
          have k : ∀ a b : ZMod 2, -a = b → b = 1 → a = 1 := by decide
          exact k _ _ this hz
        rw [hq, bit' _ h, bit' _ h', sym]; decide
      · rw [map_add, hz, ha u, add_zero]

/-- **3.** With three planes or more, a set of questions, closed under fusion, that keeps a law under all charged turns is none or all. So no
plane, and no group of planes, is a level by itself. -/
theorem no_level_between (B : LinearMap.BilinForm (ZMod 2) V) (hn : B.Nondegenerate) (ha : B.IsAlt)
    (q : V → ZMod 2) (hq : ∀ x y, q (x + y) = q x + q y + B x y) (hd : 4 < Module.finrank (ZMod 2) V)
    (U : Submodule (ZMod 2) V) (law : ∀ u ∈ U, ∀ a, q a = 1 → u + B u a • a ∈ U) : U = ⊥ ∨ U = ⊤ := by
  by_cases h0 : U = ⊥
  · exact Or.inl h0
  right
  have step : ∀ u ∈ U, ∀ a, q a = 1 → B u a = 1 → a ∈ U := by
    intro u hu a h1 h2
    have := law u hu a h1
    rw [h2, one_smul] at this
    simpa using U.sub_mem this hu
  obtain ⟨u, hu, nu⟩ := U.ne_bot_iff.1 h0
  obtain ⟨a, a1, a2⟩ := some_charged_is_other B hn ha q hq hd u nu
  have all : ∀ y, q y = 1 → y ∈ U := by
    have := no_halves B hn ha q hq hd {v | v ∈ U ∧ q v = 1} (fun x h => h.2) ⟨a, step u hu a a1 a2, a1⟩
      (fun x h y hy hB => ⟨step x h.1 y hy hB, hy⟩)
    exact fun y hy => (this y hy).1
  have hperp : B.orthogonal U = ⊥ := by
    rw [Submodule.eq_bot_iff]
    intro w hw
    by_contra nw
    obtain ⟨a, a1, a2⟩ := some_charged_is_other B hn ha q hq hd w nw
    have h1 : B a w = 0 := hw a (all a a1)
    have := ha.neg_eq a w
    rw [h1, neg_zero, a2] at this
    exact absurd this (by decide)
  have e := LinearMap.BilinForm.finrank_orthogonal hn ha.isRefl U
  rw [hperp, finrank_bot] at e
  exact Submodule.eq_top_of_finrank_eq (le_antisymm (Submodule.finrank_le U) (by omega))

/-! ## 4. One and two charge planes, by going through every case -/
abbrev W1 := Bool × Bool
def B1 (x y : W1) : Bool := xor (x.1 && y.2) (x.2 && y.1)
def q1 (x : W1) : Bool := x.1 || x.2
abbrev W2 := W1 × W1
def B2 (x y : W2) : Bool := xor (B1 x.1 y.1) (B1 x.2 y.2)
def q2 (x : W2) : Bool := xor (q1 x.1) (q1 x.2)
/-- one plane: its three charges are all other to each other, so there is one part -/
theorem one_plane_one_part : ∀ x y : W1, q1 x = true → q1 y = true → x ≠ y → B1 x y = true := by decide
/-- **two planes: six charged profiles in two halves of three.** Inside a half all are other; across the halves all are silent. -/
theorem two_planes_two_halves :
    (Finset.univ.filter fun x : W2 => q2 x = true).card = 6 ∧
    (Finset.univ.filter fun x : W2 => q2 x = true ∧ q1 x.1 = true).card = 3 ∧
    (∀ x y : W2, q2 x = true → q2 y = true → q1 x.1 = true → q1 y.1 = false → B2 x y = false) ∧
    (∀ x y : W2, q2 x = true → q2 y = true → q1 x.1 = q1 y.1 → x ≠ y → B2 x y = true) :=
  ⟨by decide, by decide, by decide, by decide⟩
/-- fuse two charged profiles: across the halves the result is uncharged; inside a half it is charged, or neither -/
theorem across_uncharged_inside_charged : ∀ x y : W2, q2 x = true → q2 y = true →
    let z : W2 := ((xor x.1.1 y.1.1, xor x.1.2 y.1.2), (xor x.2.1 y.2.1, xor x.2.2 y.2.2))
    (q1 x.1 ≠ q1 y.1 → q2 z = false ∧ z ≠ ((false, false), (false, false))) ∧
    (q1 x.1 = q1 y.1 → x ≠ y → q2 z = true) := by decide
/-- **every uncharged profile that is not neither is one charge of each plane, fused, in one way** (step 66) -/
theorem nine_uncharged_are_pairs : (Finset.univ.filter fun x : W2 => q2 x = false ∧ x ≠ ((false, false), (false, false))).card = 9 ∧
    ∀ z : W2, q2 z = false → z ≠ ((false, false), (false, false)) → q1 z.1 = true ∧ q1 z.2 = true := ⟨by decide, by decide⟩
end Halves
#print axioms Halves.no_level_between
#print axioms Halves.no_halves
#print axioms Halves.two_planes_two_halves
