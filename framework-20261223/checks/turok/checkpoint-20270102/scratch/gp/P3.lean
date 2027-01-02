import P2
open scoped ComplexConjugate
open Module
namespace GhostParity
universe u v

section Main
variable {A : Type v} [Ring A] [Algebra ℂ A] [StarRing A] [StarModule ℂ A]

/-- What is to be built on `V`: a ghost parity `κ` and, for every process `a`, a part `β a` that
commutes with `κ` and has all the traces that `π a` has. -/
def Good {V : Type u} [AddCommGroup V] [Module ℂ V] (π : A →ₗ[ℂ] End ℂ V) (G : Form V) : Prop :=
  ∃ (κ : End ℂ V) (β : A → End ℂ V),
    κ * κ = 1 ∧ (∀ x y, G (κ x) y = G x (κ y)) ∧ (∀ x, x ≠ 0 → 0 < (G (κ x) x).re) ∧
    (∀ a, κ * β a = β a * κ) ∧ (∀ a x y, G (β (star a) x) y = G x (β a y)) ∧
    (∀ a b, LinearMap.trace ℂ V (β a * π b) = LinearMap.trace ℂ V (π a * π b)) ∧
    (∀ a b, LinearMap.trace ℂ V (β a * β b) = LinearMap.trace ℂ V (π a * π b))

section Glue
variable {V W M : Type u} [AddCommGroup V] [Module ℂ V] [AddCommGroup W] [Module ℂ W]
  [AddCommGroup M] [Module ℂ M]

/-- Compression of a linear family to a piece. -/
def compress (π : A →ₗ[ℂ] End ℂ V) (ι : M →ₗ[ℂ] V) (ρ : V →ₗ[ℂ] M) : A →ₗ[ℂ] End ℂ M where
  toFun a := ρ ∘ₗ π a ∘ₗ ι
  map_add' a b := by ext; simp
  map_smul' c a := by ext; simp

/-- The length of `V` seen on a piece. -/
def pull (G : Form V) (ι : M →ₗ[ℂ] V) : Form M :=
  LinearMap.mk₂'ₛₗ (starRingEnd ℂ) (RingHom.id ℂ) (fun x y => G (ι x) (ι y))
    (by intro a b c; simp) (by intro a b c; simp) (by intro a b c; simp) (by intro a b c; simp)

@[simp] theorem pull_apply (G : Form V) (ι : M →ₗ[ℂ] V) (x y : M) : pull G ι x y = G (ι x) (ι y) := rfl

omit [StarRing A] [StarModule ℂ A] in
@[simp] theorem compress_apply (π : A →ₗ[ℂ] End ℂ V) (ι : M →ₗ[ℂ] V) (ρ : V →ₗ[ℂ] M) (a : A) (m : M) :
    compress π ι ρ a m = ρ (π a (ι m)) := rfl

theorem tr_cyc [FiniteDimensional ℂ V] [FiniteDimensional ℂ W] (f : V →ₗ[ℂ] W) (g : W →ₗ[ℂ] V) :
    LinearMap.trace ℂ V (g ∘ₗ f) = LinearMap.trace ℂ W (f ∘ₗ g) := LinearMap.trace_comp_comm' f g

omit [StarModule ℂ A] in
/-- **Step 1.** The smallest piece `W` has nonzero length: split it off. -/
theorem glue_nondeg [FiniteDimensional ℂ V] [FiniteDimensional ℂ W] [FiniteDimensional ℂ M]
    (π : A →ₗ[ℂ] End ℂ V) (G : Form V) (σ : A → End ℂ W) (h : Form W) (hp : Pos h)
    (hσ : ∀ a x y, h (σ (star a) x) y = h x (σ a y))
    (i : W →ₗ[ℂ] V) (i' : V →ₗ[ℂ] W) (ι : M →ₗ[ℂ] V) (ρ : V →ₗ[ℂ] M)
    (ii : ∀ w, i' (i w) = w) (iι : ∀ m, i' (ι m) = 0) (ρi : ∀ w, ρ (i w) = 0) (ρι : ∀ m, ρ (ι m) = m)
    (one : ∀ v, i (i' v) + ι (ρ v) = v)
    (πi : ∀ a w, π a (i w) = i (σ a w)) (πι : ∀ a m, i' (π a (ι m)) = 0)
    (r : ℝ) (hr : r ≠ 0) (Gi : ∀ x y, G (i x) (i y) = r * h x y)
    (Giι : ∀ w m, G (i w) (ι m) = 0) (Gιi : ∀ w m, G (ι m) (i w) = 0)
    (IH : Good (compress π ι ρ) (pull G ι)) : Good π G := by
  obtain ⟨κ, β, k2, ksa, kpos, kcomm, badj, t1, t2⟩ := IH
  have ksa' : ∀ x y, G (ι (κ x)) (ι y) = G (ι x) (ι (κ y)) := ksa
  have kpos' : ∀ x, x ≠ 0 → 0 < (G (ι (κ x)) (ι x)).re := kpos
  have badj' : ∀ a x y, G (ι (β (star a) x)) (ι y) = G (ι x) (ι (β a y)) := badj
  have k2' : ∀ m, κ (κ m) = m := fun m => congrArg (fun f => f m) k2
  have kc' : ∀ a m, κ (β a m) = β a (κ m) := fun a m => congrArg (fun f => f m) (kcomm a)
  let e : ℝ := if 0 < r then 1 else -1
  have he : e * e = 1 := by simp only [e]; split_ifs <;> norm_num
  have her : 0 < e * r := by
    simp only [e]; split_ifs with h0
    · simpa using h0
    · have : r < 0 := lt_of_le_of_ne (not_lt.1 h0) hr
      linarith
  have heC : (e : ℂ) * e = 1 := by exact_mod_cast he
  let K : End ℂ V := (e : ℂ) • (i ∘ₗ i') + ι ∘ₗ κ ∘ₗ ρ
  let Bb : A → End ℂ V := fun a => i ∘ₗ σ a ∘ₗ i' + ι ∘ₗ β a ∘ₗ ρ
  have dec : ∀ v, ∃ w m, v = i w + ι m := fun v => ⟨_, _, (one v).symm⟩
  have Kv : ∀ w m, K (i w + ι m) = i ((e : ℂ) • w) + ι (κ m) := by
    intro w m; simp [K, ii, iι, ρi, ρι]
  have Bv : ∀ a w m, Bb a (i w + ι m) = i (σ a w) + ι (β a m) := by
    intro a w m; simp [Bb, ii, iι, ρi, ρι]
  have Gv : ∀ w m w' m', G (i w + ι m) (i w' + ι m') = r * h w w' + G (ι m) (ι m') := by
    intro w m w' m'; simp [Gi, Giι, Gιi]
  refine ⟨K, Bb, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · ext v; obtain ⟨w, m, rfl⟩ := dec v
    change K (K _) = _
    rw [Kv, Kv, smul_smul, heC, one_smul, k2']; rfl
  · intro x y; obtain ⟨w, m, rfl⟩ := dec x; obtain ⟨w', m', rfl⟩ := dec y
    rw [Kv, Kv, Gv, Gv, ksa', map_smulₛₗ, LinearMap.smul_apply, map_smul, Complex.conj_ofReal]
  · intro x hx; obtain ⟨w, m, rfl⟩ := dec x
    rw [Kv, Gv]
    have e1 : ((r : ℂ) * h ((e : ℂ) • w) w).re = (e * r) * (h w w).re := by
      rw [map_smulₛₗ, LinearMap.smul_apply, Complex.conj_ofReal, smul_eq_mul, ← mul_assoc, ← Complex.ofReal_mul,
        Complex.re_ofReal_mul]; ring
    rw [Complex.add_re, e1]
    by_cases hw : w = 0
    · subst hw
      have hm : m ≠ 0 := by rintro rfl; simp at hx
      simpa using kpos' m hm
    · have a1 := mul_pos her (hp w hw)
      by_cases hm : m = 0
      · subst hm; simpa using a1
      · exact add_pos a1 (kpos' m hm)
  · intro a; ext v; obtain ⟨w, m, rfl⟩ := dec v
    change K (Bb a _) = Bb a (K _)
    rw [Bv, Kv, Kv, Bv, kc', (σ a).map_smul]
  · intro a x y; obtain ⟨w, m, rfl⟩ := dec x; obtain ⟨w', m', rfl⟩ := dec y
    rw [Bv, Bv, Gv, Gv, hσ, badj']
  all_goals intro a b
  · have L : Bb a * π b = i ∘ₗ (σ a ∘ₗ i' ∘ₗ π b) + ι ∘ₗ (β a ∘ₗ ρ ∘ₗ π b) := by ext v; simp [Bb]
    have R : π a * π b = i ∘ₗ (i' ∘ₗ π a ∘ₗ π b) + ι ∘ₗ (ρ ∘ₗ π a ∘ₗ π b) := by
      ext v; exact (one (π a (π b v))).symm
    rw [L, R, map_add, map_add, tr_cyc, tr_cyc _ ι, tr_cyc _ i, tr_cyc _ ι]
    congr 1
    · congr 1; ext w; simp [πi, ii]
    · have := t1 a b
      calc _ = LinearMap.trace ℂ M (β a * compress π ι ρ b) := by congr 1
        _ = _ := this
        _ = _ := by
          congr 1; ext m
          change ρ (π a (ι (ρ (π b (ι m))))) = ρ (π a (π b (ι m)))
          conv_rhs => rw [← one (π b (ι m)), πι, map_zero, zero_add]
  · have L : Bb a * Bb b = i ∘ₗ (σ a ∘ₗ σ b ∘ₗ i') + ι ∘ₗ (β a ∘ₗ β b ∘ₗ ρ) := by
      ext v; simp [Bb, ii, iι, ρi, ρι]
    have R : π a * π b = i ∘ₗ (i' ∘ₗ π a ∘ₗ π b) + ι ∘ₗ (ρ ∘ₗ π a ∘ₗ π b) := by
      ext v; exact (one (π a (π b v))).symm
    rw [L, R, map_add, map_add, tr_cyc, tr_cyc _ ι, tr_cyc _ i, tr_cyc _ ι]
    congr 1
    · congr 1; ext w; simp [πi, ii]
    · have := t2 a b
      calc _ = LinearMap.trace ℂ M (β a * β b) := by congr 1; ext m; simp [ρι]
        _ = _ := this
        _ = _ := by
          congr 1; ext m
          change ρ (π a (ι (ρ (π b (ι m))))) = ρ (π a (π b (ι m)))
          conv_rhs => rw [← one (π b (ι m)), πι, map_zero, zero_add]

omit [StarModule ℂ A] in
/-- **Step 2.** The smallest piece `W` is null: split it off together with a null partner `j W`. -/
theorem glue_null [FiniteDimensional ℂ V] [FiniteDimensional ℂ W] [FiniteDimensional ℂ M]
    (π : A →ₗ[ℂ] End ℂ V) (G : Form V) (σ : A → End ℂ W) (h : Form W) (hp : Pos h)
    (hσ : ∀ a x y, h (σ (star a) x) y = h x (σ a y))
    (i j : W →ₗ[ℂ] V) (i' j' : V →ₗ[ℂ] W) (ι : M →ₗ[ℂ] V) (ρ : V →ₗ[ℂ] M)
    (ii : ∀ w, i' (i w) = w) (ij : ∀ w, i' (j w) = 0) (iι : ∀ m, i' (ι m) = 0)
    (ji : ∀ w, j' (i w) = 0) (jj : ∀ w, j' (j w) = w) (jι : ∀ m, j' (ι m) = 0)
    (ρi : ∀ w, ρ (i w) = 0) (ρj : ∀ w, ρ (j w) = 0) (ρι : ∀ m, ρ (ι m) = m)
    (one : ∀ v, i (i' v) + j (j' v) + ι (ρ v) = v)
    (πi : ∀ a w, π a (i w) = i (σ a w)) (πι : ∀ a m, j' (π a (ι m)) = 0)
    (πj : ∀ a w, j' (π a (j w)) = σ a w)
    (Gii : ∀ x y, G (i x) (i y) = 0) (Gjj : ∀ x y, G (j x) (j y) = 0)
    (Gij : ∀ x y, G (i x) (j y) = h x y) (Gji : ∀ x y, G (j x) (i y) = h x y)
    (Giι : ∀ w m, G (i w) (ι m) = 0) (Gιi : ∀ w m, G (ι m) (i w) = 0)
    (Gjι : ∀ w m, G (j w) (ι m) = 0) (Gιj : ∀ w m, G (ι m) (j w) = 0)
    (IH : Good (compress π ι ρ) (pull G ι)) : Good π G := by
  obtain ⟨κ, β, k2, ksa, kpos, kcomm, badj, t1, t2⟩ := IH
  have ksa' : ∀ x y, G (ι (κ x)) (ι y) = G (ι x) (ι (κ y)) := ksa
  have kpos' : ∀ x, x ≠ 0 → 0 < (G (ι (κ x)) (ι x)).re := kpos
  have badj' : ∀ a x y, G (ι (β (star a) x)) (ι y) = G (ι x) (ι (β a y)) := badj
  have k2' : ∀ m, κ (κ m) = m := fun m => congrArg (fun f => f m) k2
  have kc' : ∀ a m, κ (β a m) = β a (κ m) := fun a m => congrArg (fun f => f m) (kcomm a)
  let K : End ℂ V := j ∘ₗ i' + i ∘ₗ j' + ι ∘ₗ κ ∘ₗ ρ
  let Bb : A → End ℂ V := fun a => i ∘ₗ σ a ∘ₗ i' + j ∘ₗ σ a ∘ₗ j' + ι ∘ₗ β a ∘ₗ ρ
  have dec : ∀ v, ∃ w u m, v = i w + j u + ι m := fun v => ⟨_, _, _, (one v).symm⟩
  have Kv : ∀ w u m, K (i w + j u + ι m) = i u + j w + ι (κ m) := by
    intro w u m; simp [K, ii, ij, iι, ji, jj, jι, ρi, ρj, ρι, add_comm]
  have Bv : ∀ a w u m, Bb a (i w + j u + ι m) = i (σ a w) + j (σ a u) + ι (β a m) := by
    intro a w u m; simp [Bb, ii, ij, iι, ji, jj, jι, ρi, ρj, ρι]
  have Gv : ∀ w u m w' u' m', G (i w + j u + ι m) (i w' + j u' + ι m') = h w u' + h u w' + G (ι m) (ι m') := by
    intro w u m w' u' m'
    simp [Gii, Gjj, Gij, Gji, Giι, Gιi, Gjι, Gιj]
  refine ⟨K, Bb, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · ext v; obtain ⟨w, u, m, rfl⟩ := dec v
    change K (K _) = _
    rw [Kv, Kv, k2']; rfl
  · intro x y; obtain ⟨w, u, m, rfl⟩ := dec x; obtain ⟨w', u', m', rfl⟩ := dec y
    rw [Kv, Kv, Gv, Gv, ksa']; ring
  · intro x hx; obtain ⟨w, u, m, rfl⟩ := dec x
    rw [Kv, Gv, Complex.add_re, Complex.add_re]
    have nn : ∀ z : W, 0 ≤ (h z z).re := fun z => by
      by_cases hz : z = 0
      · subst hz; simp
      · exact (hp z hz).le
    have nm : 0 ≤ (G (ι (κ m)) (ι m)).re := by
      by_cases hz : m = 0
      · subst hz; simp
      · exact (kpos' m hz).le
    by_cases hw : w = 0
    · by_cases hu : u = 0
      · subst hw; subst hu
        have hm : m ≠ 0 := by rintro rfl; simp at hx
        have := kpos' m hm; have := nn 0; linarith
      · have := hp u hu; have := nn w; linarith
    · have := hp w hw; have := nn u; linarith
  · intro a; ext v; obtain ⟨w, u, m, rfl⟩ := dec v
    change K (Bb a _) = Bb a (K _)
    rw [Bv, Kv, Kv, Bv, kc']
  · intro a x y; obtain ⟨w, u, m, rfl⟩ := dec x; obtain ⟨w', u', m', rfl⟩ := dec y
    rw [Bv, Bv, Gv, Gv, hσ, hσ, badj']
  all_goals intro a b
  all_goals
    have R : π a * π b = i ∘ₗ (i' ∘ₗ π a ∘ₗ π b) + j ∘ₗ (j' ∘ₗ π a ∘ₗ π b) + ι ∘ₗ (ρ ∘ₗ π a ∘ₗ π b) := by
      ext v; exact (one (π a (π b v))).symm
    have c1 : LinearMap.trace ℂ W ((i' ∘ₗ π a ∘ₗ π b) ∘ₗ i) = LinearMap.trace ℂ W (σ a * σ b) := by
      congr 1; ext w; simp [πi, ii]
    have c2 : LinearMap.trace ℂ W ((j' ∘ₗ π a ∘ₗ π b) ∘ₗ j) = LinearMap.trace ℂ W (σ a * σ b) := by
      congr 1; ext w
      change j' (π a (π b (j w))) = σ a (σ b w)
      rw [← one (π b (j w)), map_add, map_add, map_add, map_add, πi, ji, πι, πj, πj]; simp
    have c3 : LinearMap.trace ℂ M ((ρ ∘ₗ π a ∘ₗ π b) ∘ₗ ι)
        = LinearMap.trace ℂ M (compress π ι ρ a * compress π ι ρ b) := by
      congr 1; ext m
      change ρ (π a (π b (ι m))) = ρ (π a (ι (ρ (π b (ι m)))))
      conv_lhs => rw [← one (π b (ι m)), πι, map_zero, add_zero, map_add, πi, map_add, ρi, zero_add]
    rw [R, map_add, map_add, tr_cyc _ i, tr_cyc _ j, tr_cyc _ ι, c1, c2, c3]
  · have L : Bb a * π b = i ∘ₗ (σ a ∘ₗ i' ∘ₗ π b) + j ∘ₗ (σ a ∘ₗ j' ∘ₗ π b) + ι ∘ₗ (β a ∘ₗ ρ ∘ₗ π b) := by
      ext v; simp [Bb]
    rw [L, map_add, map_add, tr_cyc _ i, tr_cyc _ j, tr_cyc _ ι, ← t1 a b]
    refine congrArg₂ (· + ·) (congrArg₂ (· + ·) (congrArg _ ?_) (congrArg _ ?_)) rfl
    · ext w; simp [πi, ii]
    · ext w; simp [πj]
  · have L : Bb a * Bb b = i ∘ₗ (σ a ∘ₗ σ b ∘ₗ i') + j ∘ₗ (σ a ∘ₗ σ b ∘ₗ j') + ι ∘ₗ (β a ∘ₗ β b ∘ₗ ρ) := by
      ext v; simp [Bb, ii, ij, iι, ji, jj, jι, ρi, ρj, ρι]
    rw [L, map_add, map_add, tr_cyc _ i, tr_cyc _ j, tr_cyc _ ι, ← t2 a b]
    refine congrArg₂ (· + ·) (congrArg₂ (· + ·) (congrArg _ ?_) (congrArg _ ?_)) (congrArg _ ?_)
    · ext w; simp [ii]
    · ext w; simp [jj]
    · ext m; simp [ρι]
end Glue
end Main
end GhostParity
