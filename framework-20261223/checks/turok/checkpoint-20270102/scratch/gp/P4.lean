import P3
open scoped ComplexConjugate
open Module
namespace GhostParity
universe u v
section Main
variable {A : Type v} [Ring A] [Algebra ℂ A] [StarRing A] [StarModule ℂ A] [FiniteDimensional ℂ A]
variable {τ : A →ₗ[ℂ] ℂ}

theorem exists_good (hτ : PosTrace τ) : ∀ (n : ℕ) {V : Type u} [AddCommGroup V] [Module ℂ V]
    [FiniteDimensional ℂ V] (π : A →ₗ[ℂ] End ℂ V) (_ : π 1 = 1) (_ : ∀ a b, π (a * b) = π a * π b)
    (G : Form V) (_ : Herm G) (_ : Nondeg G) (_ : ∀ a x y, G (π (star a) x) y = G x (π a y))
    (_ : finrank ℂ V = n), Good π G := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
  intro V _ _ _ π h1 hm G hG hN hadj hn
  by_cases hV : ∃ x : V, x ≠ 0
  swap
  · have h0 : ∀ x : V, x = 0 := fun x => by by_contra h; exact hV ⟨x, h⟩
    have : Subsingleton V := ⟨fun x y => by rw [h0 x, h0 y]⟩
    exact ⟨1, fun a => π a, by simp, fun x y => rfl, fun x hx => absurd (h0 x) hx, fun a => by simp,
      hadj, fun a b => rfl, fun a b => rfl⟩
  obtain ⟨W, hW⟩ := exists_minimal π hV
  obtain ⟨h, hH, hP, hσ⟩ := exists_pos_form hτ π h1 hm hW
  let σ : A → End ℂ W := fun a => (π a).restrict (hW.inv a)
  have σv : ∀ a (w : W), ((σ a w : W) : V) = π a w := fun a w => rfl
  have hσ' : ∀ a x y, h (σ (star a) x) y = h x (σ a y) := hσ
  let i : W →ₗ[ℂ] V := W.subtype
  have πi : ∀ a w, π a (i w) = i (σ a w) := fun a w => rfl
  have iinj : ∀ {x y : W}, i x = i y → x = y := fun h => Subtype.ext h
  have hadj' : ∀ a x y, G (π a x) y = G x (π (star a) y) := by
    intro a x y; have := hadj (star a) x y; rwa [star_star] at this
  -- general facts used in both cases
  have WposDim : 0 < finrank ℂ W := by
    rw [Module.finrank_pos_iff_exists_ne_zero]
    obtain ⟨w, hw, hw0⟩ := (Submodule.ne_bot_iff W).1 hW.ne
    exact ⟨⟨w, hw⟩, fun e => hw0 (congrArg Subtype.val e)⟩
  -- the null part of W
  let U : Submodule ℂ V :=
    { carrier := {x | x ∈ W ∧ ∀ y ∈ W, G y x = 0}
      add_mem' := by
        rintro a b ⟨ha, ha'⟩ ⟨hb, hb'⟩
        exact ⟨W.add_mem ha hb, fun y hy => by rw [map_add, ha' y hy, hb' y hy, add_zero]⟩
      zero_mem' := ⟨W.zero_mem, fun y _ => map_zero _⟩
      smul_mem' := by
        rintro c x ⟨hx, hx'⟩
        exact ⟨W.smul_mem c hx, fun y hy => by rw [map_smul, hx' y hy, smul_zero]⟩ }
  have hUW : U ≤ W := fun x hx => hx.1
  have hUinv : ∀ a, ∀ x ∈ U, π a x ∈ U := by
    rintro a x ⟨hx, hx'⟩
    exact ⟨hW.inv a x hx, fun y hy => by rw [← hadj]; exact hx' _ (hW.inv _ _ hy)⟩
  by_cases hU : U = ⊥
  · -- nonzero length on W
    let GW : Form W := pull G i
    obtain ⟨T, hT⟩ := exists_rep hP.nondeg (GW : W →ₗ⋆[ℂ] W →ₗ[ℂ] ℂ)
    have hT' : ∀ x y : W, h (T x) y = G (i x) (i y) := hT
    have hinj : ∀ {x y : W}, (∀ z, h x z = h y z) → x = y := by
      intro x y hxy; refine sub_eq_zero.1 (hP.nondeg _ fun z => ?_)
      rw [map_sub, LinearMap.sub_apply, hxy, sub_self]
    have : Nontrivial W := Module.finrank_pos_iff.1 WposDim
    obtain ⟨μ, hμ⟩ := Module.End.exists_eigenvalue T
    have Tcomm : ∀ a x, T (σ a x) = σ a (T x) := by
      intro a x; apply hinj; intro z
      have e1 : h (σ a (T x)) z = h (T x) (σ (star a) z) := by
        have := hσ' (star a) (T x) z; rwa [star_star] at this
      rw [hT', e1, hT', ← πi, ← πi, hadj']
    have hE : (Module.End.eigenspace T μ).map i = W := by
      apply hW.min
      · rintro _ ⟨x, _, rfl⟩; exact x.2
      · rintro a _ ⟨x, hx, rfl⟩
        refine ⟨σ a x, ?_, rfl⟩
        have hx' : T x = μ • x := Module.End.mem_eigenspace_iff.1 hx
        exact Module.End.mem_eigenspace_iff.2 (by rw [Tcomm, hx', (σ a).map_smul])
      · rw [Submodule.ne_bot_iff]
        obtain ⟨x, hx, hx0⟩ := hμ.exists_hasEigenvector
        exact ⟨i x, ⟨x, hx, rfl⟩, fun e => hx0 (iinj (by rw [e, map_zero]))⟩
    have Tμ : ∀ x : W, T x = μ • x := by
      intro x
      have : (x : V) ∈ (Module.End.eigenspace T μ).map i := by rw [hE]; exact x.2
      obtain ⟨y, hy, hyx⟩ := this
      have : y = x := iinj hyx
      exact this ▸ Module.End.mem_eigenspace_iff.1 hy
    have Gi0 : ∀ x y : W, G (i x) (i y) = conj μ * h x y := by
      intro x y; rw [← hT', Tμ, map_smulₛₗ]; rfl
    obtain ⟨w, hw⟩ := exists_ne (0 : W)
    have hμr : conj μ = ((conj μ).re : ℂ) := by
      apply Complex.ext (by simp)
      have a1 := hG.im_self (i w)
      rw [Gi0, Complex.mul_im, hH.im_self w, mul_zero, zero_add] at a1
      rcases mul_eq_zero.1 a1 with h' | h'
      · simpa using h'
      · exact absurd h' (hP w hw).ne'
    set r : ℝ := (conj μ).re with hr
    have Gi : ∀ x y : W, G (i x) (i y) = r * h x y := fun x y => by rw [Gi0, hμr]
    have hr0 : r ≠ 0 := by
      intro h0
      apply hw
      have : i w ∈ U := ⟨w.2, fun y hy => by
        change G (i ⟨y, hy⟩) (i w) = 0
        rw [Gi, h0, Complex.ofReal_zero, zero_mul]⟩
      rw [hU] at this
      exact iinj (by simpa using this)
    have hrC : (r : ℂ) ≠ 0 := by exact_mod_cast hr0
    -- orthogonal projection onto W
    obtain ⟨P, hPr⟩ := exists_rep (V := V) hP.nondeg
      (LinearMap.mk₂'ₛₗ (starRingEnd ℂ) (RingHom.id ℂ) (fun (v : V) (w : W) => G v (i w))
        (by intro a b c; simp) (by intro a b c; simp) (by intro a b c; simp) (by intro a b c; simp))
    have hPr' : ∀ v w, h (P v) w = G v (i w) := hPr
    let i' : V →ₗ[ℂ] W := ((r : ℂ)⁻¹) • P
    have hi' : ∀ v w, (r : ℂ) * h (i' v) w = G v (i w) := by
      intro v w
      change (r : ℂ) * h ((r : ℂ)⁻¹ • P v) w = _
      rw [map_smulₛₗ, LinearMap.smul_apply, hPr', map_inv₀, Complex.conj_ofReal, smul_eq_mul, mul_inv_cancel_left₀ hrC]
    have ii : ∀ w, i' (i w) = w := by
      intro w; apply hinj; intro z
      exact mul_left_cancel₀ hrC (by rw [hi', Gi])
    let M : Submodule ℂ V := LinearMap.ker i'
    let ι : M →ₗ[ℂ] V := M.subtype
    have iι : ∀ m, i' (ι m) = 0 := fun m => m.2
    let ρ : V →ₗ[ℂ] M := LinearMap.codRestrict M (LinearMap.id - i ∘ₗ i') (by
      intro v; change i' (v - i (i' v)) = 0; rw [map_sub, ii, sub_self])
    have ρv : ∀ v, ι (ρ v) = v - i (i' v) := fun v => rfl
    have ιinj : ∀ {x y : M}, ι x = ι y → x = y := fun h => Subtype.ext h
    have Gιi : ∀ (w : W) (m : M), G (ι m) (i w) = 0 := by
      intro w m; rw [← hi', iι, map_zero, LinearMap.zero_apply, mul_zero]
    have Giι : ∀ (w : W) (m : M), G (i w) (ι m) = 0 := by
      intro w m; rw [← hG, Gιi, map_zero]
    have one : ∀ v, i (i' v) + ι (ρ v) = v := fun v => by rw [ρv]; abel
    have ρi : ∀ w, ρ (i w) = 0 := fun w => ιinj (by rw [ρv, ii, sub_self, map_zero])
    have ρι : ∀ m, ρ (ι m) = m := fun m => ιinj (by rw [ρv, iι, map_zero, sub_zero])
    have πι : ∀ a m, i' (π a (ι m)) = 0 := by
      intro a m; apply hP.nondeg; intro w
      exact (mul_eq_zero.1 (by rw [hi', hadj', πi, Gιi] : (r : ℂ) * h (i' (π a (ι m))) w = 0)).resolve_left hrC
    have back : ∀ a m, ι (ρ (π a (ι m))) = π a (ι m) := by
      intro a m; rw [ρv, πι, map_zero, sub_zero]
    have hdim : finrank ℂ M < n := by
      have := LinearMap.finrank_range_add_finrank_ker i'
      have hr' : LinearMap.range i' = ⊤ := LinearMap.range_eq_top.2 fun w => ⟨i w, ii w⟩
      rw [hr', finrank_top, hn] at this
      change finrank ℂ (LinearMap.ker i') < n
      omega
    refine glue_nondeg π G σ h hP hσ' i i' ι ρ ii iι ρi ρι one πi πι r hr0 Gi Giι Gιi
      (ih _ hdim _ ?_ ?_ _ ?_ ?_ ?_ rfl)
    · apply LinearMap.ext; intro m; change ρ (π 1 (ι m)) = m; rw [h1]; exact ρι m
    · intro a b; apply LinearMap.ext; intro m; apply ιinj
      change ι (ρ (π (a * b) (ι m))) = ι (ρ (π a (ι (ρ (π b (ι m))))))
      rw [back b, hm]; rfl
    · intro x y; exact hG _ _
    · intro x hx
      have : ι x = 0 := by
        apply hN; intro v
        rw [← one v, map_add, Gιi, zero_add]; exact hx (ρ v)
      exact ιinj (by rw [this, map_zero])
    · intro a x y
      change G (ι (ρ (π (star a) (ι x)))) (ι y) = G (ι x) (ι (ρ (π a (ι y))))
      rw [back, back, hadj]
  · -- zero length on W
    have hUW' : U = W := hW.min U hUW hUinv hU
    have Gii : ∀ x y : W, G (i x) (i y) = 0 := by
      intro x y
      have : (y : V) ∈ U := by rw [hUW']; exact y.2
      exact this.2 _ x.2
    -- a first partner
    obtain ⟨p, hp⟩ := LinearMap.exists_leftInverse_of_injective i (LinearMap.ker_eq_bot.2 fun x y => iinj)
    have hp' : ∀ w, p (i w) = w := fun w => congrArg (fun f => f w) hp
    obtain ⟨j0, hj0⟩ := exists_rep (V := W) hN
      (LinearMap.mk₂'ₛₗ (starRingEnd ℂ) (RingHom.id ℂ) (fun (w : W) (v : V) => h w (p v))
        (by intro a b c; simp) (by intro a b c; simp) (by intro a b c; simp) (by intro a b c; simp))
    have hj0i : ∀ w w', G (j0 w) (i w') = h w w' := by
      intro w w'; have : G (j0 w) (i w') = h w (p (i w')) := hj0 w (i w'); rw [this, hp']
    have hij0 : ∀ w w', G (i w) (j0 w') = h w w' := by
      intro w w'; rw [← hG, hj0i, hH]
    -- made null
    obtain ⟨c, hc⟩ := exists_rep (V := W) hP.nondeg (pull G j0)
    have hc' : ∀ x y, h (c x) y = G (j0 x) (j0 y) := hc
    have hc'' : ∀ x y, h x (c y) = G (j0 x) (j0 y) := by
      intro x y; rw [← hH, hc', hG]
    let j : W →ₗ[ℂ] V := j0 - (2⁻¹ : ℂ) • (i ∘ₗ c)
    have jv : ∀ w, j w = j0 w - (2⁻¹ : ℂ) • i (c w) := fun w => rfl
    have two : conj (2⁻¹ : ℂ) = 2⁻¹ := by
      rw [show (2⁻¹ : ℂ) = ((2⁻¹ : ℝ) : ℂ) by norm_num, Complex.conj_ofReal]
    have Gji : ∀ x y, G (j x) (i y) = h x y := by
      intro x y
      rw [jv, map_sub, LinearMap.sub_apply, hj0i, map_smulₛₗ, LinearMap.smul_apply, Gii]; simp
    have Gij : ∀ x y, G (i x) (j y) = h x y := by
      intro x y; rw [← hG, Gji, hH]
    have Gjj : ∀ x y, G (j x) (j y) = 0 := by
      intro x y
      rw [jv y, map_sub, map_smul, Gji, hc'', jv x, map_sub, LinearMap.sub_apply, map_smulₛₗ,
        LinearMap.smul_apply, hij0, hc', two, smul_eq_mul]
      ring
    have hinj : ∀ {x y : W}, (∀ z, h x z = h y z) → x = y := by
      intro x y hxy; refine sub_eq_zero.1 (hP.nondeg _ fun z => ?_)
      rw [map_sub, LinearMap.sub_apply, hxy, sub_self]
    obtain ⟨i', hi⟩ := exists_rep (V := V) hP.nondeg
      (LinearMap.mk₂'ₛₗ (starRingEnd ℂ) (RingHom.id ℂ) (fun (v : V) (w : W) => G v (j w))
        (by intro a b c; simp) (by intro a b c; simp) (by intro a b c; simp) (by intro a b c; simp))
    have hi' : ∀ v w, h (i' v) w = G v (j w) := hi
    obtain ⟨j', hj⟩ := exists_rep (V := V) hP.nondeg
      (LinearMap.mk₂'ₛₗ (starRingEnd ℂ) (RingHom.id ℂ) (fun (v : V) (w : W) => G v (i w))
        (by intro a b c; simp) (by intro a b c; simp) (by intro a b c; simp) (by intro a b c; simp))
    have hj' : ∀ v w, h (j' v) w = G v (i w) := hj
    have z0 : ∀ z : W, h 0 z = 0 := fun z => by simp
    have ii : ∀ w, i' (i w) = w := fun w => hinj fun z => by rw [hi', Gij]
    have ij : ∀ w, i' (j w) = 0 := fun w => hinj fun z => by rw [hi', Gjj, z0]
    have ji : ∀ w, j' (i w) = 0 := fun w => hinj fun z => by rw [hj', Gii, z0]
    have jj : ∀ w, j' (j w) = w := fun w => hinj fun z => by rw [hj', Gji]
    let M : Submodule ℂ V := LinearMap.ker i' ⊓ LinearMap.ker j'
    let ι : M →ₗ[ℂ] V := M.subtype
    have iι : ∀ m, i' (ι m) = 0 := fun m => m.2.1
    have jι : ∀ m, j' (ι m) = 0 := fun m => m.2.2
    let ρ : V →ₗ[ℂ] M := LinearMap.codRestrict M (LinearMap.id - i ∘ₗ i' - j ∘ₗ j') (by
      intro v
      constructor
      · change i' (v - i (i' v) - j (j' v)) = 0; rw [map_sub, map_sub, ii, ij, sub_self, sub_zero]
      · change j' (v - i (i' v) - j (j' v)) = 0; rw [map_sub, map_sub, ji, jj, sub_zero, sub_self])
    have ρv : ∀ v, ι (ρ v) = v - i (i' v) - j (j' v) := fun v => rfl
    have ιinj : ∀ {x y : M}, ι x = ι y → x = y := fun h => Subtype.ext h
    have Gιi : ∀ (w : W) (m : M), G (ι m) (i w) = 0 := fun w m => by rw [← hj', jι, z0]
    have Gιj : ∀ (w : W) (m : M), G (ι m) (j w) = 0 := fun w m => by rw [← hi', iι, z0]
    have Giι : ∀ (w : W) (m : M), G (i w) (ι m) = 0 := fun w m => by rw [← hG, Gιi, map_zero]
    have Gjι : ∀ (w : W) (m : M), G (j w) (ι m) = 0 := fun w m => by rw [← hG, Gιj, map_zero]
    have one : ∀ v, i (i' v) + j (j' v) + ι (ρ v) = v := fun v => by rw [ρv]; abel
    have ρi : ∀ w, ρ (i w) = 0 := fun w => ιinj (by rw [ρv, ii, ji, map_zero, map_zero, sub_self, sub_zero])
    have ρj : ∀ w, ρ (j w) = 0 := fun w => ιinj (by rw [ρv, ij, jj, map_zero, map_zero, sub_zero, sub_self])
    have ρι : ∀ m, ρ (ι m) = m := fun m => ιinj (by rw [ρv, iι, jι, map_zero, map_zero, sub_zero, sub_zero])
    have πι : ∀ a m, j' (π a (ι m)) = 0 := fun a m => hinj fun w => by rw [hj', hadj', πi, Gιi, z0]
    have πj : ∀ a w, j' (π a (j w)) = σ a w := by
      intro a w; apply hinj; intro z
      have e1 : h (σ a w) z = h w (σ (star a) z) := by
        have := hσ' (star a) w z; rwa [star_star] at this
      rw [hj', hadj', πi, Gji, e1]
    have hdim : finrank ℂ M < n := by
      rw [← hn]
      apply Submodule.finrank_lt
      intro ht
      obtain ⟨w, hw, hw0⟩ := (Submodule.ne_bot_iff W).1 hW.ne
      have : w ∈ M := by rw [ht]; trivial
      have e : i' (i ⟨w, hw⟩) = 0 := this.1
      rw [ii] at e
      exact hw0 (congrArg Subtype.val e)
    have key : ∀ a m, π a (ι m) = i (i' (π a (ι m))) + ι (ρ (π a (ι m))) := by
      intro a m; conv_lhs => rw [← one (π a (ι m)), πι, map_zero, add_zero]
    refine glue_null π G σ h hP hσ' i j i' j' ι ρ ii ij iι ji jj jι ρi ρj ρι one πi πι πj Gii Gjj Gij Gji
      Giι Gιi Gjι Gιj (ih _ hdim _ ?_ ?_ _ ?_ ?_ ?_ rfl)
    · apply LinearMap.ext; intro m; change ρ (π 1 (ι m)) = m; rw [h1]; exact ρι m
    · intro a b; apply LinearMap.ext; intro m
      change ρ (π (a * b) (ι m)) = ρ (π a (ι (ρ (π b (ι m)))))
      rw [hm]; change ρ (π a (π b (ι m))) = _
      conv_lhs => rw [key b, map_add, πi, map_add, ρi, zero_add]
    · intro x y; exact hG _ _
    · intro x hx
      have : ι x = 0 := by
        apply hN; intro v
        rw [← one v, map_add, map_add, Gιi, Gιj, zero_add, zero_add]; exact hx (ρ v)
      exact ιinj (by rw [this, map_zero])
    · intro a x y
      change G (ι (ρ (π (star a) (ι x)))) (ι y) = G (ι x) (ι (ρ (π a (ι y))))
      have e1 : G (π (star a) (ι x)) (ι y) = G (ι (ρ (π (star a) (ι x)))) (ι y) := by
        conv_lhs => rw [key (star a) x, map_add, LinearMap.add_apply, Giι, zero_add]
      have e2 : G (ι x) (π a (ι y)) = G (ι x) (ι (ρ (π a (ι y)))) := by
        conv_lhs => rw [key a y, map_add, Gιi, zero_add]
      rw [← e1, ← e2, hadj]
end Main
end GhostParity
