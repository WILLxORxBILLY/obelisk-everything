import P1
open scoped ComplexConjugate
open Module
namespace GhostParity
universe u v

/-! ### Representations and the positive form on a smallest invariant piece -/
section Rep
variable {A : Type v} [Ring A] [Algebra ℂ A] [StarRing A] [StarModule ℂ A]

/-- The abstract data taken from "no process has negative probability". -/
structure PosTrace (τ : A →ₗ[ℂ] ℂ) : Prop where
  star_eq : ∀ a, τ (star a) = conj (τ a)
  pos : ∀ a, 0 ≤ (τ (star a * a)).re
  idem : ∀ e, e * e = e → τ e = 0 → e = 0

/-- `s(a,b) = τ(a† b)`. -/
noncomputable def sform (τ : A →ₗ[ℂ] ℂ) : Form A :=
  LinearMap.mk₂'ₛₗ (starRingEnd ℂ) (RingHom.id ℂ) (fun a b => τ (star a * b))
    (by intro a a' b; simp [add_mul]) (by intro c a b; simp [star_smul])
    (by intro a b b'; simp [mul_add]) (by intro c a b; simp)

@[simp] theorem sform_apply (τ : A →ₗ[ℂ] ℂ) (a b : A) : sform τ a b = τ (star a * b) := rfl

variable {τ : A →ₗ[ℂ] ℂ}
theorem PosTrace.herm (h : PosTrace τ) : Herm (sform τ) := by
  intro a b; simp only [sform_apply]; rw [← h.star_eq]; simp
theorem PosTrace.semi (h : PosTrace τ) : Semi (sform τ) := fun a => h.pos a

variable {V : Type u} [AddCommGroup V] [Module ℂ V]

/-- `W` is nonzero, invariant, and has no smaller nonzero invariant part. -/
structure Minimal (π : A →ₗ[ℂ] End ℂ V) (W : Submodule ℂ V) : Prop where
  ne : W ≠ ⊥
  inv : ∀ a, ∀ w ∈ W, π a w ∈ W
  min : ∀ U ≤ W, (∀ a, ∀ w ∈ U, π a w ∈ U) → U ≠ ⊥ → U = W

omit [StarRing A] [StarModule ℂ A] in
theorem exists_minimal [FiniteDimensional ℂ V] (π : A →ₗ[ℂ] End ℂ V) (hV : ∃ x : V, x ≠ 0) :
    ∃ W, Minimal π W := by
  classical
  let P : ℕ → Prop := fun n => ∃ W : Submodule ℂ V, W ≠ ⊥ ∧ (∀ a, ∀ w ∈ W, π a w ∈ W) ∧ finrank ℂ W = n
  have hP : ∃ n, P n := ⟨_, ⊤, by
    obtain ⟨x, hx⟩ := hV
    intro h; exact hx (by have : x ∈ (⊤ : Submodule ℂ V) := trivial; rw [h] at this; simpa using this),
    fun _ _ _ => trivial, rfl⟩
  obtain ⟨W, h1, h2, h3⟩ := Nat.find_spec hP
  refine ⟨W, h1, h2, fun U hU hinv hne => ?_⟩
  refine Submodule.eq_of_le_of_finrank_le hU ?_
  rw [h3]; exact Nat.find_min' hP ⟨U, hne, hinv, rfl⟩

/-- **Positive form lemma.** On a smallest invariant piece the processes keep some ordinary
(positive) length. -/
theorem exists_pos_form [FiniteDimensional ℂ A] (hτ : PosTrace τ) (π : A →ₗ[ℂ] End ℂ V)
    (h1 : π 1 = 1) (hm : ∀ a b, π (a * b) = π a * π b) {W : Submodule ℂ V} (hW : Minimal π W) :
    ∃ h : Form W, Herm h ∧ Pos h ∧
      ∀ a (x y : W), h ⟨π (star a) x, hW.inv _ _ x.2⟩ y = h x ⟨π a y, hW.inv _ _ y.2⟩ := by
  classical
  obtain ⟨w0, hw0, hne⟩ := (Submodule.ne_bot_iff W).1 hW.ne
  set s := sform τ with hs
  have sH : Herm s := hτ.herm
  have sP : Semi s := hτ.semi
  have right0 : ∀ {x : A}, (s x x).re = 0 → ∀ y, s y x = 0 := by
    intro x hx y; rw [← sH x y, null_silent sH sP hx y, map_zero]
  -- null processes form a left ideal
  have left : ∀ {x : A}, (s x x).re = 0 → ∀ c, (s (c * x) (c * x)).re = 0 := by
    intro x hx c
    have : s (c * x) (c * x) = s x (star c * c * x) := by simp [hs, mul_assoc]
    rw [this, null_silent sH sP hx]; rfl
  -- and they kill w0
  have kill : ∀ x : A, (s x x).re = 0 → π x w0 = 0 := by
    intro x hx
    by_contra hxw
    let φx : A →ₗ[ℂ] V := (LinearMap.applyₗ (R := ℂ) w0) ∘ₗ π ∘ₗ (LinearMap.mulRight ℂ x)
    have hφ : ∀ c, φx c = π (c * x) w0 := fun c => rfl
    have hr : LinearMap.range φx = W := by
      apply hW.min
      · rintro _ ⟨c, rfl⟩; rw [hφ]; exact hW.inv _ _ hw0
      · rintro a _ ⟨c, rfl⟩
        exact ⟨a * c, by rw [hφ, hφ, mul_assoc, hm a (c*x)]; rfl⟩
      · rw [Submodule.ne_bot_iff]
        exact ⟨π x w0, ⟨1, by rw [hφ, one_mul]⟩, hxw⟩
    obtain ⟨c, hc⟩ : w0 ∈ LinearMap.range φx := hr ▸ hw0
    rw [hφ] at hc
    set z := c * x
    have hz : (s z z).re = 0 := left hx c
    have hnil : IsNilpotent z := by
      by_contra hn
      obtain ⟨d, hd, hd0⟩ := exists_idempotent z hn
      apply hd0; apply hτ.idem _ hd
      have := right0 (left hz d) 1
      simpa [hs] using this
    obtain ⟨n, hn⟩ := hnil
    have hpow : ∀ m : ℕ, π (z ^ m) w0 = w0 := by
      intro m; induction m with
      | zero => rw [pow_zero, h1]; rfl
      | succ m ih => rw [pow_succ, hm]; change π (z^m) (π z w0) = w0; rw [hc, ih]
    apply hne; rw [← hpow n, hn, map_zero, LinearMap.zero_apply]
  -- the orbit map
  let φ : A →ₗ[ℂ] V := (LinearMap.applyₗ (R := ℂ) w0) ∘ₗ π
  have hφ : ∀ a, φ a = π a w0 := fun a => rfl
  have hrange : LinearMap.range φ = W := by
    apply hW.min
    · rintro _ ⟨c, rfl⟩; exact hW.inv _ _ hw0
    · rintro a _ ⟨c, rfl⟩; exact ⟨a * c, by rw [hφ, hφ, hm]; rfl⟩
    · rw [Submodule.ne_bot_iff]; exact ⟨w0, ⟨1, by rw [hφ, h1]; rfl⟩, hne⟩
  set I := LinearMap.ker φ
  let Q : Submodule ℂ A :=
    { carrier := {a | ∀ c ∈ I, s c a = 0}
      add_mem' := by intro a b ha hb c hc; rw [map_add, ha c hc, hb c hc, add_zero]
      zero_mem' := by intro c _; exact map_zero _
      smul_mem' := by intro k a ha c hc; rw [map_smul, ha c hc, smul_zero] }
  have hQ : ∀ a, a ∈ Q ↔ ∀ c ∈ I, s c a = 0 := fun a => Iff.rfl
  obtain ⟨S, hS⟩ := (IsNoetherian.noetherian I : I.FG)
  let ψ : Q →ₗ[ℂ] W := LinearMap.codRestrict W (φ ∘ₗ Q.subtype) (by
    intro a; rw [← hrange]; exact ⟨a.1, rfl⟩)
  have hψ : ∀ a, ((ψ a : W) : V) = π a.1 w0 := fun a => rfl
  have hsurj : LinearMap.range ψ = ⊤ := by
    rw [LinearMap.range_eq_top]
    intro w
    obtain ⟨a, ha⟩ : (w : V) ∈ LinearMap.range φ := hrange ▸ w.2
    obtain ⟨b, hb, hb'⟩ := exists_correction sH sP S a
    rw [hS] at hb hb'
    refine ⟨⟨a - b, hb'⟩, Subtype.ext ?_⟩
    have hb0 : φ b = 0 := hb
    change φ (a - b) = w
    rw [map_sub, hb0, sub_zero, ha]
  obtain ⟨g, hg⟩ := LinearMap.exists_rightInverse_of_surjective ψ hsurj
  have hgw : ∀ w : W, π (g w).1 w0 = w := by
    intro w
    have := congrArg (fun f => ((f w : W) : V)) hg
    exact this
  have hQleft : ∀ a q, q ∈ Q → a * q ∈ Q := by
    intro a q hq c hc
    have hc' : star a * c ∈ I := by
      change π (star a * c) w0 = 0
      have : π c w0 = 0 := hc
      rw [hm]; change π (star a) (π c w0) = 0; rw [this, map_zero]
    have := (hQ q).1 hq _ hc'
    simpa [hs, mul_assoc] using this
  -- an element of Q that kills w0 is null
  have nullQ : ∀ d, d ∈ Q → π d w0 = 0 → (s d d).re = 0 := by
    intro d hd hd0; rw [(hQ d).1 hd d hd0]; rfl
  let h : Form W := LinearMap.mk₂'ₛₗ (starRingEnd ℂ) (RingHom.id ℂ) (fun x y => s (g x).1 (g y).1)
    (by intro a b c; simp) (by intro a b c; simp) (by intro a b c; simp) (by intro a b c; simp)
  have hh : ∀ x y, h x y = s (g x).1 (g y).1 := fun _ _ => rfl
  refine ⟨h, fun x y => sH _ _, ?_, ?_⟩
  · intro x hx
    refine lt_of_le_of_ne (sP _) (fun e => hx ?_)
    have := kill _ e.symm
    rw [hgw] at this
    exact Subtype.ext this
  · intro a x y
    have diff : ∀ (b : A) (w : W), (s ((g ⟨π b w, hW.inv _ _ w.2⟩).1 - b * (g w).1)
        ((g ⟨π b w, hW.inv _ _ w.2⟩).1 - b * (g w).1)).re = 0 := by
      intro b w
      apply nullQ _ (Q.sub_mem (g _).2 (hQleft b _ (g w).2))
      rw [map_sub, LinearMap.sub_apply, hgw, hm]
      change π b w - π b (π (g w).1 w0) = 0
      rw [hgw, sub_self]
    have e1 := null_silent sH sP (diff (star a) x) (g y).1
    have e2 := right0 (diff a y) (g x).1
    rw [map_sub, LinearMap.sub_apply, sub_eq_zero] at e1
    rw [map_sub, sub_eq_zero] at e2
    rw [hh, hh, e1, e2]
    simp [hs, mul_assoc]
end Rep
end GhostParity
