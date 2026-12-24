import Mathlib
/-! Step 22, every finite dimension: the turns generate the whole symplectic group.
Framework session, Dec 24. Mathlib v4.15.0. -/
lemma zmod2_cases (c : ZMod 2) : c = 0 ∨ c = 1 := by fin_cases c <;> simp
lemma zmod2_add_self (c : ZMod 2) : c + c = 0 := by fin_cases c <;> rfl

section sp
variable {M : Type*} [AddCommGroup M] [Module (ZMod 2) M] [FiniteDimensional (ZMod 2) M]
  (B : M →ₗ[ZMod 2] M →ₗ[ZMod 2] ZMod 2)

lemma self_add (v : M) : v + v = 0 := by
  have : (1 + 1 : ZMod 2) • v = 0 := by rw [show (1 + 1 : ZMod 2) = 0 from rfl, zero_smul]
  rwa [add_smul, one_smul] at this

/-- the turn by a, as a linear map -/
def Tl (a : M) : M →ₗ[ZMod 2] M where
  toFun x := x + (B x a) • a
  map_add' x y := by simp only [map_add, LinearMap.add_apply, add_smul]; abel
  map_smul' c x := by simp only [map_smul, LinearMap.smul_apply, smul_eq_mul, RingHom.id_apply,
    smul_add, mul_smul]

lemma Tl_apply (a x : M) : Tl B a x = x + (B x a) • a := rfl

/-- a word of turns: word [a₁, …, aₖ] = T a₁ ∘ … ∘ T aₖ -/
def word (L : List M) : M →ₗ[ZMod 2] M := L.foldr (fun a f => (Tl B a).comp f) LinearMap.id

lemma word_nil (x : M) : word B [] x = x := rfl
lemma word_cons (a : M) (L : List M) (x : M) : word B (a :: L) x = Tl B a (word B L x) := rfl

lemma word_append (L1 L2 : List M) (x : M) : word B (L1 ++ L2) x = word B L1 (word B L2 x) := by
  induction L1 with
  | nil => rfl
  | cons a L ih => rw [List.cons_append, word_cons, word_cons, ih]

variable (hsymm : ∀ u v, B u v = B v u) (halt : ∀ u, B u u = 0)
include hsymm halt

lemma Tl_invol (a x : M) : Tl B a (Tl B a x) = x := by
  simp only [Tl_apply, map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul,
    halt, mul_zero, add_zero, zero_smul]
  rw [add_assoc, self_add, add_zero]

lemma word_rev (L : List M) (x : M) : word B L.reverse (word B L x) = x := by
  induction L generalizing x with
  | nil => rfl
  | cons a L ih =>
    rw [List.reverse_cons, word_append, word_cons, word_cons, word_nil, Tl_invol B hsymm halt, ih]

lemma Tl_preserves (a u v : M) : B (Tl B a u) (Tl B a v) = B u v := by
  simp only [Tl_apply, map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul,
    halt, mul_zero, add_zero]
  rw [hsymm a v]
  have : B u a * B v a + B v a * B u a = 0 := by rw [mul_comm (B v a)]; exact zmod2_add_self _
  linear_combination this

lemma word_preserves (L : List M) (u v : M) : B (word B L u) (word B L v) = B u v := by
  induction L with
  | nil => rfl
  | cons a L ih => rw [word_cons, word_cons, Tl_preserves B hsymm halt, ih]

omit hsymm halt in
lemma word_fix (L : List M) (v : M) (h : ∀ a ∈ L, B v a = 0) : word B L v = v := by
  induction L with
  | nil => rfl
  | cons a L ih =>
    rw [word_cons, ih (fun b hb => h b (List.mem_cons_of_mem a hb)), Tl_apply,
      h a (List.mem_cons_self a L), zero_smul, add_zero]

omit hsymm halt in
lemma word_mem (W : Submodule (ZMod 2) M) (L : List M) (hL : ∀ a ∈ L, a ∈ W) (w : M) (hw : w ∈ W) :
    word B L w ∈ W := by
  induction L with
  | nil => exact hw
  | cons a L ih =>
    rw [word_cons, Tl_apply]
    exact W.add_mem (ih (fun b hb => hL b (List.mem_cons_of_mem a hb)))
      (W.smul_mem _ (hL a (List.mem_cons_self a L)))

/-- transitivity inside a nondegenerate subspace W, with actors in W -/
lemma trans_in (W : Submodule (ZMod 2) M) (hnd : ∀ w ∈ W, w ≠ 0 → ∃ z ∈ W, B w z ≠ 0)
    (x y : M) (hxW : x ∈ W) (hyW : y ∈ W) (hx : x ≠ 0) (hy : y ≠ 0) :
    ∃ a ∈ W, ∃ b ∈ W, Tl B b (Tl B a x) = y := by
  obtain ⟨z1, hz1, e1⟩ := hnd x hxW hx
  obtain ⟨z3, hz3, e3⟩ := hnd y hyW hy
  have e1' : B x z1 = 1 := (zmod2_cases _).resolve_left e1
  have e3' : B y z3 = 1 := (zmod2_cases _).resolve_left e3
  have hz : ∃ z ∈ W, B x z = 1 ∧ B y z = 1 := by
    rcases zmod2_cases (B y z1) with hy1 | hy1
    · rcases zmod2_cases (B x z3) with hx3 | hx3
      · refine ⟨z1 + z3, W.add_mem hz1 hz3, ?_, ?_⟩ <;> simp [map_add, e1', e3', hy1, hx3]
      · exact ⟨z3, hz3, hx3, e3'⟩
    · exact ⟨z1, hz1, e1', hy1⟩
  obtain ⟨z, hzW, hxz, hyz⟩ := hz
  refine ⟨x + z, W.add_mem hxW hzW, z + y, W.add_mem hzW hyW, ?_⟩
  have s1 : Tl B (x + z) x = z := by
    rw [Tl_apply]; simp only [map_add, halt, hxz, zero_add, one_smul]
    rw [← add_assoc, self_add, zero_add]
  rw [s1, Tl_apply]
  simp only [map_add, halt, zero_add, hsymm z y, hyz, one_smul]
  rw [← add_assoc, self_add, zero_add]

/-- inside W: turns by actors in W silent to p carry any v with B v p = 1 to any r with B r p = 1 -/
lemma enabled_in (W : Submodule (ZMod 2) M) (hnd : ∀ w ∈ W, w ≠ 0 → ∃ z ∈ W, B w z ≠ 0)
    (p v r : M) (hvW : v ∈ W) (hrW : r ∈ W) (hv : B v p = 1) (hr : B r p = 1) :
    ∃ c ∈ W, ∃ d ∈ W, B p c = 0 ∧ B p d = 0 ∧ Tl B d (Tl B c v) = r := by
  have h11 : (1 + 1 : ZMod 2) = 0 := rfl
  have nz : ∀ u, B u p = 1 → u ≠ 0 := by
    intro u hu h0; rw [h0, map_zero, LinearMap.zero_apply] at hu; exact absurd hu (by decide)
  rcases zmod2_cases (B v r) with h0 | h1
  · obtain ⟨z1, hz1, e1⟩ := hnd v hvW (nz v hv)
    obtain ⟨z3, hz3, e3⟩ := hnd r hrW (nz r hr)
    have e1' : B v z1 = 1 := (zmod2_cases _).resolve_left e1
    have e3' : B r z3 = 1 := (zmod2_cases _).resolve_left e3
    have hz : ∃ z ∈ W, B v z = 1 ∧ B r z = 1 := by
      rcases zmod2_cases (B r z1) with hy1 | hy1
      · rcases zmod2_cases (B v z3) with hx3 | hx3
        · refine ⟨z1 + z3, W.add_mem hz1 hz3, ?_, ?_⟩ <;> simp [map_add, e1', e3', hy1, hx3]
        · exact ⟨z3, hz3, hx3, e3'⟩
      · exact ⟨z1, hz1, e1', hy1⟩
    obtain ⟨z, hzW, hvz, hrz⟩ := hz
    have hc : ∃ c ∈ W, B v c = 1 ∧ B c r = 1 ∧ B c p = 1 := by
      rcases zmod2_cases (B z p) with hzp | hzp
      · refine ⟨z + v, W.add_mem hzW hvW, ?_, ?_, ?_⟩
        · simp [map_add, halt, hvz]
        · rw [map_add, LinearMap.add_apply, hsymm z r, hrz, h0, add_zero]
        · simp [map_add, hzp, hv]
      · exact ⟨z, hzW, hvz, by rw [hsymm]; exact hrz, hzp⟩
    obtain ⟨c, hcW, hvc, hcr, hcp⟩ := hc
    refine ⟨v + c, W.add_mem hvW hcW, c + r, W.add_mem hcW hrW, ?_, ?_, ?_⟩
    · rw [hsymm]; simp [map_add, hv, hcp, h11]
    · rw [hsymm]; simp [map_add, hcp, hr, h11]
    · have s1 : Tl B (v + c) v = c := by
        rw [Tl_apply]; simp only [map_add, halt, hvc, zero_add, one_smul]
        rw [← add_assoc, self_add, zero_add]
      rw [s1, Tl_apply]
      simp only [map_add, halt, hcr, zero_add, one_smul]; rw [← add_assoc, self_add, zero_add]
  · refine ⟨v + r, W.add_mem hvW hrW, 0, W.zero_mem, ?_, ?_, ?_⟩
    · rw [hsymm]; simp [map_add, hv, hr, h11]
    · simp
    · have : Tl B (0 : M) = LinearMap.id := by ext x; simp [Tl_apply]
      rw [this, LinearMap.id_apply, Tl_apply]
      simp only [map_add, halt, h1, zero_add, one_smul]
      rw [← add_assoc, self_add, zero_add]

/-- The generation theorem, by induction on the dimension of a nondegenerate working subspace. -/
theorem generate (n : ℕ) : ∀ (W : Submodule (ZMod 2) M), Module.finrank (ZMod 2) W = n →
    (∀ w ∈ W, w ≠ 0 → ∃ z ∈ W, B w z ≠ 0) →
    ∀ g : M →ₗ[ZMod 2] M, (∀ u v, B (g u) (g v) = B u v) → (∀ w ∈ W, g w ∈ W) →
      (∀ v, (∀ w ∈ W, B v w = 0) → g v = v) →
      ∃ L : List M, (∀ a ∈ L, a ∈ W) ∧ ∀ x, g x = word B L x := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
  intro W hn hnd g hg hgW hgperp
  by_cases hW : W = ⊥
  · refine ⟨[], by simp, fun x => ?_⟩
    rw [word_nil]; apply hgperp; intro w hw; rw [hW, Submodule.mem_bot] at hw; rw [hw, map_zero]
  obtain ⟨p, hpW, hp0⟩ := (Submodule.ne_bot_iff W).mp hW
  obtain ⟨r, hrW, hpr0⟩ := hnd p hpW hp0
  have hpr : B p r = 1 := (zmod2_cases _).resolve_left hpr0
  have hrp : B r p = 1 := by rw [hsymm]; exact hpr
  -- step 1: send g p back to p
  have hgp0 : g p ≠ 0 := by
    intro h; have := hg p r; rw [h, map_zero, LinearMap.zero_apply, hpr] at this
    exact absurd this (by decide)
  obtain ⟨a, haW, b, hbW, hab⟩ := trans_in B hsymm halt W hnd (g p) p (hgW p hpW) hpW hgp0 hp0
  let w1 : List M := [b, a]
  have hw1 : word B w1 (g p) = p := hab
  -- step 2: send the image of r back to r, fixing p
  have hv : B (word B w1 (g r)) p = 1 := by
    rw [← hw1, word_preserves B hsymm halt, hg, hrp]
  obtain ⟨c, hcW, d, hdW, hpc, hpd, hcd⟩ := enabled_in B hsymm halt W hnd p (word B w1 (g r)) r
    (word_mem B W w1 (by simp [w1, haW, hbW]) _ (hgW r hrW)) hrW hv hrp
  let w2 : List M := [d, c]
  have hw2p : word B w2 p = p := word_fix B w2 p (by simp [w2, hpc, hpd])
  have hw2r : word B w2 (word B w1 (g r)) = r := hcd
  let L0 : List M := w2 ++ w1
  have hL0W : ∀ a ∈ L0, a ∈ W := by simp [L0, w1, w2, haW, hbW, hcW, hdW]
  let h : M →ₗ[ZMod 2] M := (word B L0).comp g
  have hh : ∀ x, h x = word B w2 (word B w1 (g x)) := fun x => word_append B w2 w1 (g x)
  have hhp : h p = p := by rw [hh, hw1, hw2p]
  have hhr : h r = r := by rw [hh, hw2r]
  -- the projection off span{p, r}
  let proj : M → M := fun v => v + (B v r) • p + (B v p) • r
  have proj_p : ∀ v, B (proj v) p = 0 := by
    intro v; simp only [proj, map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply,
      smul_eq_mul, halt, hrp, mul_zero, add_zero, mul_one]; exact zmod2_add_self _
  have proj_r : ∀ v, B (proj v) r = 0 := by
    intro v; simp only [proj, map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply,
      smul_eq_mul, halt, hpr, mul_zero, add_zero, mul_one]; exact zmod2_add_self _
  have proj_back : ∀ v, v = proj v + (B v r) • p + (B v p) • r := by
    intro v
    have e : proj v + (B v r) • p + (B v p) • r
        = v + ((B v r) • p + (B v r) • p) + ((B v p) • r + (B v p) • r) := by simp only [proj]; abel
    rw [e, self_add, self_add, add_zero, add_zero]
  -- the smaller working space W' = W ∩ p^⊥ ∩ r^⊥
  let W' : Submodule (ZMod 2) M := W ⊓ LinearMap.ker (B.flip p) ⊓ LinearMap.ker (B.flip r)
  have memW' : ∀ w, w ∈ W' ↔ w ∈ W ∧ B w p = 0 ∧ B w r = 0 := by
    intro w; simp [W', and_assoc]
  have proj_mem : ∀ w ∈ W, proj w ∈ W' := by
    intro w hw; rw [memW']
    exact ⟨W.add_mem (W.add_mem hw (W.smul_mem _ hpW)) (W.smul_mem _ hrW), proj_p w, proj_r w⟩
  have hlt : W' < W := by
    refine lt_of_le_of_ne (fun w hw => ((memW' w).mp hw).1) ?_
    intro heq
    have : p ∈ W' := heq ▸ hpW
    rw [memW', hsymm p r] at this
    rw [hrp] at this; exact absurd this.2.2 (by decide)
  have hdim : Module.finrank (ZMod 2) W' < n := hn ▸ Submodule.finrank_lt_finrank_of_lt hlt
  have hnd' : ∀ w ∈ W', w ≠ 0 → ∃ z ∈ W', B w z ≠ 0 := by
    intro w hw hw0
    obtain ⟨hwW, hwp, hwr⟩ := (memW' w).mp hw
    obtain ⟨z, hzW, hz⟩ := hnd w hwW hw0
    refine ⟨proj z, proj_mem z hzW, ?_⟩
    have hpw : B w p = 0 := hwp
    simp only [proj, map_add, map_smul, smul_eq_mul, hwp, hwr, mul_zero, add_zero]
    exact hz
  have hhB : ∀ u v, B (h u) (h v) = B u v := by
    intro u v; rw [hh, hh, word_preserves B hsymm halt, word_preserves B hsymm halt, hg]
  have hhW' : ∀ w ∈ W', h w ∈ W' := by
    intro w hw
    obtain ⟨hwW, hwp, hwr⟩ := (memW' w).mp hw
    rw [memW']
    refine ⟨?_, ?_, ?_⟩
    · rw [hh]
      exact word_mem B W w2 (by simp [w2, hcW, hdW]) _ (word_mem B W w1 (by simp [w1, haW, hbW]) _ (hgW w hwW))
    · have := hhB w p; rw [hhp] at this; rw [this, hwp]
    · have := hhB w r; rw [hhr] at this; rw [this, hwr]
  have hhperp : ∀ v, (∀ w ∈ W', B v w = 0) → h v = v := by
    intro v hv
    have hv0 : ∀ x ∈ W', B (proj v) x = 0 := by
      intro x hx
      obtain ⟨_, hxp, hxr⟩ := (memW' x).mp hx
      simp only [proj, map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul]
      rw [hsymm p x, hxp, hsymm r x, hxr, hv x hx]; simp
    have hvW : ∀ w ∈ W, B (proj v) w = 0 := by
      intro w hw
      rw [proj_back w]
      simp only [map_add, map_smul, smul_eq_mul]
      rw [hv0 _ (proj_mem w hw), hsymm (proj v) p, ← hsymm (proj v) p, proj_p v,
        hsymm (proj v) r, ← hsymm (proj v) r, proj_r v]; simp
    have hfix : h (proj v) = proj v := by
      rw [hh, hgperp _ hvW, word_fix B w1 _ (by
          intro a' ha'; simp [w1] at ha'; rcases ha' with rfl | rfl
          · exact hvW _ hbW
          · exact hvW _ haW), word_fix B w2 _ (by
          intro a' ha'; simp [w2] at ha'; rcases ha' with rfl | rfl
          · exact hvW _ hdW
          · exact hvW _ hcW)]
    conv_lhs => rw [proj_back v]
    rw [map_add, map_add, map_smul, map_smul, hfix, hhp, hhr]
    exact (proj_back v).symm
  obtain ⟨L', hL'W, hL'⟩ := ih _ hdim W' rfl hnd' h hhB hhW' hhperp
  refine ⟨L0.reverse ++ L', ?_, fun x => ?_⟩
  · intro x hx
    rw [List.mem_append, List.mem_reverse] at hx
    rcases hx with h1 | h1
    · exact hL0W x h1
    · exact ((memW' x).mp (hL'W x h1)).1
  · rw [word_append, ← hL' x]
    exact (word_rev B hsymm halt L0 (g x)).symm

/-- Step 22: every map preserving a nondegenerate symmetric alternating form on a finite-dimensional
GF(2) space is a finite product of turns. -/
theorem turns_generate_symplectic (hnd : ∀ v : M, v ≠ 0 → ∃ z, B v z ≠ 0)
    (g : M →ₗ[ZMod 2] M) (hg : ∀ u v, B (g u) (g v) = B u v) :
    ∃ L : List M, ∀ x, g x = word B L x := by
  obtain ⟨L, -, hL⟩ := generate B hsymm halt _ ⊤ rfl
    (fun w _ hw => by obtain ⟨z, hz⟩ := hnd w hw; exact ⟨z, Submodule.mem_top, hz⟩)
    g hg (fun w _ => Submodule.mem_top)
    (fun v hv => by
      have : v = 0 := by
        by_contra h0; obtain ⟨z, hz⟩ := hnd v h0; exact hz (hv z Submodule.mem_top)
      rw [this, map_zero])
  exact ⟨L, hL⟩
end sp
#print axioms turns_generate_symplectic
