import Mathlib
/-! Step 4 proved in every finite dimension (framework session, Dec 24). -/
lemma zmod2_cases (c : ZMod 2) : c = 0 ∨ c = 1 := by fin_cases c <;> simp

section classify
variable {M : Type*} [AddCommGroup M] [Module (ZMod 2) M] [FiniteDimensional (ZMod 2) M]
  (B : LinearMap.BilinForm (ZMod 2) M)

/-- Step 4: under "no new witness" (t1) and "positive comparisons survive" (t2), a controller q
acts on nonzero targets as F x = x + (e · B(x,q)) q for one bit e: the identity or the turn. -/
theorem turn_classification (hsymm : ∀ u v, B u v = B v u) (halt : ∀ u, B u u = 0)
    (hnd : ∀ v, v ≠ 0 → ∃ z, B v z ≠ 0) (q : M) (hq : q ≠ 0) (F : M → M)
    (t1 : ∀ x, x ≠ 0 → ∀ a, B a q = 0 → B a x = 0 → B a (F x) = 0)
    (t2 : ∀ x y, x ≠ 0 → y ≠ 0 → B x y = 1 → B (F x) (F y) = 1) :
    ∃ e : ZMod 2, ∀ x, x ≠ 0 → F x = x + (e * B x q) • q := by
  have hB : B.Nondegenerate := by
    intro m hm; by_contra h; obtain ⟨z, hz⟩ := hnd m h; exact hz (hm z)
  have one_of_ne : ∀ c : ZMod 2, c ≠ 0 → c = 1 := fun c h => (zmod2_cases c).resolve_left h
  have sep : ∀ (v : M) (p : Submodule (ZMod 2) M), v ∉ p → ∃ a, B a v = 1 ∧ ∀ w ∈ p, B a w = 0 := by
    intro v p h
    obtain ⟨f, hf, hp⟩ := Submodule.exists_dual_map_eq_bot_of_nmem h (Module.Free.of_divisionRing _ _)
    refine ⟨(B.toDual hB).symm f, ?_, fun w hw => ?_⟩
    · rw [LinearMap.BilinForm.apply_toDual_symm_apply]; exact one_of_ne _ hf
    · rw [LinearMap.BilinForm.apply_toDual_symm_apply]
      have : f w ∈ Submodule.map f p := Submodule.mem_map_of_mem hw
      rw [hp] at this; simpa using this
  have nz_of : ∀ x, B x q = 1 → x ≠ 0 := by
    rintro x hx rfl; simp at hx
  -- (A) every output lies in span{x, q}
  have span2 : ∀ x, x ≠ 0 → ∃ α β : ZMod 2, F x = α • x + β • q := by
    intro x hx
    by_contra hc
    have hnot : F x ∉ Submodule.span (ZMod 2) {x, q} := by
      intro hm; rw [Submodule.mem_span_pair] at hm; obtain ⟨α, β, h⟩ := hm; exact hc ⟨α, β, h.symm⟩
    obtain ⟨a, ha, hw⟩ := sep _ _ hnot
    have h1 := t1 x hx a (hw q (Submodule.subset_span (by simp))) (hw x (Submodule.subset_span (by simp)))
    rw [ha] at h1; exact absurd h1 (by decide)
  have partner : ∀ x, x ≠ 0 → ∃ y, y ≠ 0 ∧ B x y = 1 := by
    intro x hx; obtain ⟨y, hy⟩ := hnd x hx
    refine ⟨y, ?_, one_of_ne _ hy⟩
    rintro rfl; simp at hy
  -- (B) outputs are nonzero
  have Fnz : ∀ x, x ≠ 0 → F x ≠ 0 := by
    intro x hx h0; obtain ⟨y, hy, hxy⟩ := partner x hx
    have := t2 x y hx hy hxy; rw [h0] at this; simp at this
  -- (C) the controller is fixed
  have Fq : F q = q := by
    obtain ⟨α, β, h⟩ := span2 q hq
    rw [← add_smul] at h
    rcases zmod2_cases (α + β) with h0 | h1
    · exact absurd (by rw [h, h0, zero_smul]) (Fnz q hq)
    · rw [h, h1, one_smul]
  -- (D) positive targets move by a multiple of q
  have pos : ∀ x, B x q = 1 → ∃ β : ZMod 2, F x = x + β • q := by
    intro x hxq
    obtain ⟨α, β, h⟩ := span2 x (nz_of x hxq)
    have := t2 x q (nz_of x hxq) hq hxq
    rw [Fq, h] at this
    simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul, hxq,
      halt, mul_zero, add_zero, mul_one] at this
    exact ⟨β, by rw [h, this, one_smul]⟩
  -- (E) silent targets are fixed
  have sil : ∀ x, x ≠ 0 → B x q = 0 → F x = x := by
    intro x hx hxq
    by_cases hxq' : x = q
    · rw [hxq', Fq]
    have nx : x ∉ Submodule.span (ZMod 2) {q} := by
      intro hm; rw [Submodule.mem_span_singleton] at hm; obtain ⟨c, hc⟩ := hm
      rcases zmod2_cases c with h0 | h1
      · rw [h0, zero_smul] at hc; exact hx hc.symm
      · rw [h1, one_smul] at hc; exact hxq' hc.symm
    have nq : q ∉ Submodule.span (ZMod 2) {x} := by
      intro hm; rw [Submodule.mem_span_singleton] at hm; obtain ⟨c, hc⟩ := hm
      rcases zmod2_cases c with h0 | h1
      · rw [h0, zero_smul] at hc; exact hq hc.symm
      · rw [h1, one_smul] at hc; exact hxq' hc
    obtain ⟨z, hzx, hzq⟩ := sep x _ nx
    obtain ⟨w, hwq, hwx⟩ := sep q _ nq
    have hzq0 : B z q = 0 := hzq q (Submodule.mem_span_singleton_self q)
    have hwx0 : B w x = 0 := hwx x (Submodule.mem_span_singleton_self x)
    have hyx : B (z + w) x = 1 := by simp [map_add, hzx, hwx0]
    have hyq : B (z + w) q = 1 := by simp [map_add, hzq0, hwq]
    have hz0 : z ≠ 0 := by rintro rfl; simp at hzx
    obtain ⟨α, β, hF⟩ := span2 x hx
    obtain ⟨αz, βz, hFz⟩ := span2 z hz0
    have Fzq : B q (F z) = 0 := by
      rw [hsymm, hFz]; simp [map_add, map_smul, hzq0, halt]
    have e1 := t2 x z hx hz0 (by rw [hsymm]; exact hzx)
    rw [hF] at e1
    simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul, Fzq,
      mul_zero, add_zero] at e1
    have hα : α = 1 := by
      rcases zmod2_cases α with h0 | h1
      · rw [h0, zero_mul] at e1; exact absurd e1 (by decide)
      · exact h1
    obtain ⟨βy, hFy⟩ := pos (z + w) hyq
    have e2 := t2 x (z + w) hx (nz_of _ hyq) (by rw [hsymm]; exact hyx)
    have hxz : B x z = 1 := by rw [hsymm]; exact hzx
    have hxw : B x w = 0 := by rw [hsymm]; exact hwx0
    have hqz : B q z = 0 := by rw [hsymm]; exact hzq0
    have hqw : B q w = 1 := by rw [hsymm]; exact hwq
    rw [hF, hα, one_smul, hFy] at e2
    simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul,
      hxz, hxw, hxq, hqz, hqw, halt] at e2
    have key : (1 : ZMod 2) + β = 1 := by linear_combination e2
    have hβ : β = 0 := by linear_combination key
    rw [hF, hα, hβ, one_smul, zero_smul, add_zero]
  -- (F) every positive target moves by the same bit
  have same1 : ∀ (x y : M) (b c : ZMod 2), B x q = 1 → B y q = 1 → B x y = 1 →
      F x = x + b • q → F y = y + c • q → b = c := by
    intro x y b c hx hy hxy hFx hFy
    have := t2 x y (nz_of x hx) (nz_of y hy) hxy
    have hqy : B q y = 1 := by rw [hsymm]; exact hy
    rw [hFx, hFy] at this
    simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul,
      hxy, hx, hqy, halt] at this
    have key : b + c = 0 := by linear_combination this
    rcases zmod2_cases b with hb | hb <;> rcases zmod2_cases c with hc | hc <;>
      rw [hb, hc] at key ⊢ <;> revert key <;> decide
  have same : ∀ (x y : M) (b c : ZMod 2), B x q = 1 → B y q = 1 →
      F x = x + b • q → F y = y + c • q → b = c := by
    intro x y b c hx hy hFx hFy
    rcases zmod2_cases (B x y) with h0 | h1
    · by_cases hxy : x = y
      · subst hxy
        rw [hFx] at hFy
        have : (b - c) • q = 0 := by rw [sub_smul]; exact sub_eq_zero.mpr (add_left_cancel hFy)
        rcases zmod2_cases (b - c) with h | h
        · exact sub_eq_zero.mp h
        · rw [h, one_smul] at this; exact absurd this hq
      · have hw : B (x + q) q = 1 := by simp [map_add, hx, halt]
        obtain ⟨d, hFw⟩ := pos (x + q) hw
        have hxw : B x (x + q) = 1 := by simp [map_add, halt, hx]
        have hwy : B (x + q) y = 1 := by
          simp only [map_add, LinearMap.add_apply, h0, hsymm q y, hy, zero_add]
        exact (same1 x _ b d hx hw hxw hFx hFw).trans (same1 _ y d c hw hy hwy hFw hFy)
    · exact same1 x y b c hx hy h1 hFx hFy
  obtain ⟨x0, hx0⟩ : ∃ x0, B x0 q = 1 := by
    obtain ⟨y, _, hy⟩ := partner q hq; exact ⟨y, by rw [hsymm]; exact hy⟩
  obtain ⟨e, he⟩ := pos x0 hx0
  refine ⟨e, fun x hx => ?_⟩
  rcases zmod2_cases (B x q) with h0 | h1
  · rw [sil x hx h0, h0, mul_zero, zero_smul, add_zero]
  · obtain ⟨b, hb⟩ := pos x h1
    rw [hb, same x x0 b e h1 hx0 hb he, h1, mul_one]
end classify
#print axioms turn_classification
