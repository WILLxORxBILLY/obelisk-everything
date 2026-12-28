import Mathlib
/-! More chain steps proved for every size (framework session, Dec 24). Mathlib v4.15.0. -/
open Function

lemma zmod2_cases (c : ZMod 2) : c = 0 ∨ c = 1 := by fin_cases c <;> simp

section turns
variable {M : Type*} [AddCommGroup M] [Module (ZMod 2) M]
  (B : M →ₗ[ZMod 2] M →ₗ[ZMod 2] ZMod 2)

def T (a x : M) : M := x + (B x a) • a

lemma self_add (v : M) : v + v = 0 := by
  have : (1 + 1 : ZMod 2) • v = 0 := by rw [show (1 + 1 : ZMod 2) = 0 from rfl, zero_smul]
  rwa [add_smul, one_smul] at this

/-- Step 23, every charge: a turn by a conserves the charge q exactly when q(a) = 1 or a is
silent to everything. -/
theorem charge_conserved (q : M → ZMod 2) (hq : ∀ x y, q (x + y) = q x + q y + B x y) (a : M) :
    (∀ x, q (T B a x) = q x) ↔ (q a = 1 ∨ ∀ x, B x a = 0) := by
  constructor
  · intro h
    by_cases hs : ∀ x, B x a = 0
    · exact Or.inr hs
    · left
      push_neg at hs
      obtain ⟨x, hx⟩ := hs
      have hx1 : B x a = 1 := (zmod2_cases _).resolve_left hx
      have := h x
      simp only [T, hx1, one_smul, hq] at this
      have h2 : q a + 1 = 0 := by linear_combination this
      rcases zmod2_cases (q a) with h0 | h0
      · rw [h0] at h2; exact absurd h2 (by decide)
      · exact h0
  · rintro (h | h) x
    · rcases zmod2_cases (B x a) with h0 | h0
      · simp [T, h0]
      · simp only [T, h0, one_smul, hq, h]
        have : (1 + 1 : ZMod 2) = 0 := rfl
        linear_combination this
    · simp [T, h x]

/-- Steps 22 and 45, every nondegenerate symmetric alternating form over GF(2), any dimension:
two turns carry any nonzero profile to any other. -/
theorem turns_transitive (hsymm : ∀ u v, B u v = B v u) (halt : ∀ u, B u u = 0)
    (hnd : ∀ v, v ≠ 0 → ∃ z, B v z ≠ 0) (x y : M) (hx : x ≠ 0) (hy : y ≠ 0) :
    ∃ a b : M, T B b (T B a x) = y := by
  obtain ⟨z1, h1⟩ := hnd x hx
  obtain ⟨z3, h3⟩ := hnd y hy
  have e1 : B x z1 = 1 := (zmod2_cases _).resolve_left h1
  have e3 : B y z3 = 1 := (zmod2_cases _).resolve_left h3
  -- find z with B x z = 1 and B y z = 1
  have hz : ∃ z, B x z = 1 ∧ B y z = 1 := by
    rcases zmod2_cases (B y z1) with hy1 | hy1
    · rcases zmod2_cases (B x z3) with hx3 | hx3
      · refine ⟨z1 + z3, ?_, ?_⟩ <;> simp [map_add, e1, e3, hy1, hx3]
      · exact ⟨z3, hx3, e3⟩
    · exact ⟨z1, e1, hy1⟩
  obtain ⟨z, hxz, hyz⟩ := hz
  refine ⟨x + z, z + y, ?_⟩
  have step1 : T B (x + z) x = z := by
    simp only [T, map_add, halt, hxz, zero_add, one_smul]
    rw [← add_assoc, self_add, zero_add]
  rw [step1]
  simp only [T, map_add, halt, zero_add, hsymm z y, hyz, one_smul]
  rw [← add_assoc, self_add, zero_add]
/-- Step 45, any dimension: a firing bit that respects relabelling by turns is one global bit. -/
theorem one_global_bit (hsymm : ∀ u v, B u v = B v u) (halt : ∀ u, B u u = 0)
    (hnd : ∀ v, v ≠ 0 → ∃ z, B v z ≠ 0) (e : M → ZMod 2) (he : ∀ a q, e (T B a q) = e q)
    (x y : M) (hx : x ≠ 0) (hy : y ≠ 0) : e x = e y := by
  obtain ⟨a, b, h⟩ := turns_transitive B hsymm halt hnd x y hx hy
  rw [← h, he, he]
end turns

/-- Step 37, every finite map: a transcript that keeps all distinctions needs at least the
largest fibre ... -/
theorem transcript_lower {X Y W : Type*} [Fintype X] [DecidableEq Y] [Fintype W]
    (u : X → Y) (t : X → W) (h : Injective (fun x => (u x, t x))) (y : Y) :
    (Finset.univ.filter (fun x => u x = y)).card ≤ Fintype.card W := by
  rw [← Finset.card_univ (α := W)]
  apply Finset.card_le_card_of_injOn t (fun _ _ => Finset.mem_univ _)
  intro x hx x' hx' htt
  simp only [Finset.coe_filter, Finset.mem_univ, true_and, Set.mem_setOf_eq] at hx hx'
  exact h (Prod.ext (by simp [hx, hx']) htt)

/-- ... and the rank of x inside its fibre is such a transcript, so the largest fibre suffices. -/
theorem transcript_exists {X Y : Type*} [Fintype X] [DecidableEq X] [DecidableEq Y] (u : X → Y) :
    ∃ t : X → ℕ, Injective (fun x => (u x, t x)) ∧
      ∀ x, t x < (Finset.univ.filter (fun x' => u x' = u x)).card := by
  let e := Fintype.equivFin X
  let t : X → ℕ := fun x => (Finset.univ.filter (fun x' => u x' = u x ∧ e x' < e x)).card
  have sub : ∀ x x', u x = u x' → e x < e x' →
      (Finset.univ.filter (fun w => u w = u x ∧ e w < e x)) ⊂
      (Finset.univ.filter (fun w => u w = u x' ∧ e w < e x')) := by
    intro x x' hu he
    rw [Finset.ssubset_iff_of_subset]
    · exact ⟨x, by simp [hu, he], by simp⟩
    · intro w hw; simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hw ⊢
      exact ⟨hw.1.trans hu, hw.2.trans he⟩
  refine ⟨t, ?_, ?_⟩
  · rintro x x' hxx
    simp only [Prod.mk.injEq] at hxx
    obtain ⟨hu, ht⟩ := hxx
    rcases lt_trichotomy (e x) (e x') with h | h | h
    · exact absurd ht (Nat.ne_of_lt (Finset.card_lt_card (sub x x' hu h)))
    · exact e.injective h
    · exact absurd ht.symm (Nat.ne_of_lt (Finset.card_lt_card (sub x' x hu.symm h)))
  · intro x
    apply Finset.card_lt_card
    rw [Finset.ssubset_iff_of_subset]
    · exact ⟨x, by simp, by simp⟩
    · intro w hw; simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hw ⊢; exact hw.1

/-! Step 30, every case bank and record: meaning is derivation. -/
inductive Tm (k : ℕ) | inp : Fin k → Tm k | one : Tm k | oth : Tm k → Tm k → Tm k | chg : Tm k → Tm k → Tm k

def Tm.eval {k : ℕ} (r : Fin k → ZMod 2) : Tm k → ZMod 2
  | .inp i => r i | .one => 1 | .oth a b => a.eval r + b.eval r | .chg a b => a.eval r * b.eval r

def prodT {k : ℕ} : List (Tm k) → Tm k | [] => .one | t :: ts => .chg t (prodT ts)
def zeroT {k : ℕ} : Tm k := .oth .one .one
def sumT {k : ℕ} : List (Tm k) → Tm k | [] => zeroT | t :: ts => .oth t (sumT ts)

lemma eval_prodT {k} (r : Fin k → ZMod 2) (L : List (Tm k)) : (prodT L).eval r = (L.map (·.eval r)).prod := by
  induction L with | nil => rfl | cons t ts ih => simp [prodT, Tm.eval, ih]
lemma eval_sumT {k} (r : Fin k → ZMod 2) (L : List (Tm k)) : (sumT L).eval r = (L.map (·.eval r)).sum := by
  induction L with
  | nil => simp [sumT, zeroT, Tm.eval]; rfl
  | cons t ts ih => simp [sumT, Tm.eval, ih]

/-- the indicator term of a row s: 1 at s, 0 elsewhere -/
def indT {k : ℕ} (s : Fin k → ZMod 2) : Tm k :=
  prodT ((List.finRange k).map fun i => .oth (.oth (.inp i) (if s i = 1 then .one else zeroT)) .one)

lemma eval_indT {k} (s r : Fin k → ZMod 2) : (indT s).eval r = if r = s then 1 else 0 := by
  have hf : ∀ a b : ZMod 2, a + b + 1 = if a = b then 1 else 0 := by decide
  have hz : (zeroT : Tm k).eval r = 0 := rfl
  have factor : ∀ i, (Tm.oth (.oth (.inp i) (if s i = 1 then .one else zeroT)) .one : Tm k).eval r
      = if r i = s i then 1 else 0 := by
    intro i
    have hs : (if s i = 1 then (Tm.one : Tm k) else zeroT).eval r = s i := by
      rcases zmod2_cases (s i) with h | h <;> simp [h, Tm.eval, hz]
    simp only [Tm.eval, hs]; exact hf _ _
  rw [indT, eval_prodT, List.map_map]
  simp only [Function.comp_def, factor]
  rw [← Fin.prod_univ_def]
  split_ifs with h
  · subst h; exact Finset.prod_eq_one (fun i _ => if_pos rfl)
  · have : ∃ i, r i ≠ s i := by
      by_contra hc; push_neg at hc; exact h (funext hc)
    obtain ⟨i, hi⟩ := this
    exact Finset.prod_eq_zero (Finset.mem_univ i) (if_neg hi)

theorem every_function_is_a_term {k : ℕ} (f : (Fin k → ZMod 2) → ZMod 2) :
    ∃ t : Tm k, ∀ r, t.eval r = f r := by
  refine ⟨sumT ((Finset.univ.toList).map fun s => if f s = 1 then indT s else zeroT), fun r => ?_⟩
  rw [eval_sumT, List.map_map]
  have hz : (zeroT : Tm k).eval r = 0 := rfl
  have hg : ∀ s, (if f s = 1 then indT s else zeroT).eval r = f s * (if r = s then 1 else 0) := by
    intro s
    rcases zmod2_cases (f s) with h | h <;> simp [h, eval_indT, hz]
  simp only [Function.comp_def, hg]
  have hl : ((Finset.univ.toList).map fun x => f x * if r = x then (1 : ZMod 2) else 0).sum
      = ∑ x, f x * if r = x then (1 : ZMod 2) else 0 :=
    Finset.sum_to_list Finset.univ _
  rw [hl]
  simp [Finset.sum_ite_eq']

/-- Step 30: on any case bank, a question is a function of the record exactly when it is
derivable from the record's columns and the constant by other (+) and change (·). -/
theorem meaning_is_derivation {X : Type*} {k : ℕ} (R : Fin k → X → ZMod 2) (q : X → ZMod 2) :
    (∀ x y, (∀ i, R i x = R i y) → q x = q y) ↔
      ∃ t : Tm k, ∀ x, q x = t.eval (fun i => R i x) := by
  classical
  constructor
  · intro h
    let f : (Fin k → ZMod 2) → ZMod 2 := fun r =>
      if hr : ∃ x, (fun i => R i x) = r then q hr.choose else 0
    obtain ⟨t, ht⟩ := every_function_is_a_term f
    refine ⟨t, fun x => ?_⟩
    rw [ht]
    have hr : ∃ x', (fun i => R i x') = (fun i => R i x) := ⟨x, rfl⟩
    simp only [f, dif_pos hr]
    exact h _ _ (fun i => (congrFun hr.choose_spec i).symm)
  · rintro ⟨t, ht⟩ x y hxy
    rw [ht x, ht y]
    congr 1
    exact funext hxy


section stab
variable {M : Type*} [AddCommGroup M] [Module (ZMod 2) M]
  (B : M →ₗ[ZMod 2] M →ₗ[ZMod 2] ZMod 2)

/-- Step 46, any dimension: the turns by actors silent to x carry any enabled actor to any other.
So no rule that respects the comparison can single out which enabled actor fires. -/
theorem enabled_transitive (hsymm : ∀ u v, B u v = B v u) (halt : ∀ u, B u u = 0)
    (hnd : ∀ v, v ≠ 0 → ∃ z, B v z ≠ 0) (x a a' : M) (ha : B a x = 1) (ha' : B a' x = 1) :
    ∃ b c : M, B b x = 0 ∧ B c x = 0 ∧ T B c (T B b a) = a' := by
  have h11 : (1 + 1 : ZMod 2) = 0 := rfl
  have nz : ∀ v, B v x = 1 → v ≠ 0 := by
    intro v hv h0; rw [h0, map_zero, LinearMap.zero_apply] at hv; exact absurd hv (by decide)
  rcases zmod2_cases (B a a') with h0 | h1
  · -- silent pair: go through an enabled c other to both
    obtain ⟨z1, e1⟩ := hnd a (nz a ha)
    obtain ⟨z3, e3⟩ := hnd a' (nz a' ha')
    have e1' : B a z1 = 1 := (zmod2_cases _).resolve_left e1
    have e3' : B a' z3 = 1 := (zmod2_cases _).resolve_left e3
    have hz : ∃ z, B a z = 1 ∧ B a' z = 1 := by
      rcases zmod2_cases (B a' z1) with hy1 | hy1
      · rcases zmod2_cases (B a z3) with hx3 | hx3
        · refine ⟨z1 + z3, ?_, ?_⟩ <;> simp [map_add, e1', e3', hy1, hx3]
        · exact ⟨z3, hx3, e3'⟩
      · exact ⟨z1, e1', hy1⟩
    obtain ⟨z, hza, hza'⟩ := hz
    have hc : ∃ c, B a c = 1 ∧ B c a' = 1 ∧ B c x = 1 := by
      rcases zmod2_cases (B z x) with hzx | hzx
      · refine ⟨z + a, ?_, ?_, ?_⟩
        · simp [map_add, halt, hza]
        · rw [map_add, LinearMap.add_apply, hsymm z a', hza', h0, add_zero]
        · simp [map_add, hzx, ha]
      · exact ⟨z, hza, by rw [hsymm]; exact hza', hzx⟩
    obtain ⟨c, hac, hca', hcx⟩ := hc
    refine ⟨a + c, c + a', ?_, ?_, ?_⟩
    · simp [map_add, ha, hcx, h11]
    · simp [map_add, hcx, ha', h11]
    · have s1 : T B (a + c) a = c := by
        simp only [T, map_add, halt, hac, zero_add, one_smul]; rw [← add_assoc, self_add, zero_add]
      rw [s1]
      simp only [T, map_add, halt, hca', zero_add, one_smul]; rw [← add_assoc, self_add, zero_add]
  · -- other pair: one turn by a + a', which is silent to x
    refine ⟨a + a', 0, ?_, ?_, ?_⟩
    · simp [map_add, ha, ha', h11]
    · simp
    · simp only [T, map_zero, LinearMap.zero_apply, zero_smul, add_zero, map_add, halt, h1, zero_add,
        one_smul]
      rw [← add_assoc, self_add, zero_add]
end stab

/-! Step 38, every finite graph: Wilson loops recover the gauge class. -/
section gauge
variable {V E : Type*} [Fintype V] [Fintype E] [DecidableEq V] [DecidableEq E] (src dst : E → V)

def delta : (V → ZMod 2) →ₗ[ZMod 2] (E → ZMod 2) where
  toFun g e := g (src e) + g (dst e)
  map_add' g h := by funext e; simp; ring
  map_smul' c g := by funext e; simp; ring

def IsCycle (c : E → ZMod 2) : Prop :=
  ∀ v, ∑ e, c e * ((if src e = v then 1 else 0) + (if dst e = v then 1 else 0)) = 0

def wilson (c a : E → ZMod 2) : ZMod 2 := ∑ e, c e * a e

lemma wilson_delta (c : E → ZMod 2) (hc : IsCycle src dst c) (g : V → ZMod 2) :
    wilson c (delta src dst g) = 0 := by
  have hg : ∀ e, delta src dst g e = ∑ v, g v * ((if src e = v then 1 else 0) + (if dst e = v then 1 else 0)) := by
    intro e; simp [delta, mul_add, Finset.sum_add_distrib, mul_ite, Finset.sum_ite_eq']
  simp only [wilson, hg, Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_eq_zero; intro v _
  have := hc v
  calc ∑ e, c e * (g v * ((if src e = v then 1 else 0) + (if dst e = v then 1 else 0)))
      = g v * ∑ e, c e * ((if src e = v then 1 else 0) + (if dst e = v then 1 else 0)) := by
        rw [Finset.mul_sum]; congr 1; funext e; ring
    _ = 0 := by rw [this, mul_zero]

theorem gauge_iff_loops (a a' : E → ZMod 2) :
    (∃ g, a' = a + delta src dst g) ↔ ∀ c, IsCycle src dst c → wilson c a = wilson c a' := by
  constructor
  · rintro ⟨g, rfl⟩ c hc
    have : wilson c (a + delta src dst g) = wilson c a + wilson c (delta src dst g) := by
      simp [wilson, mul_add, Finset.sum_add_distrib]
    rw [this, wilson_delta src dst c hc, add_zero]
  · intro h
    have hw : a' - a ∈ LinearMap.range (delta src dst) := by
      rw [← Subspace.forall_mem_dualAnnihilator_apply_eq_zero_iff]
      intro φ hφ
      rw [Submodule.mem_dualAnnihilator] at hφ
      let c : E → ZMod 2 := fun e => φ (fun j => if e = j then 1 else 0)
      have hφw : ∀ w : E → ZMod 2, φ w = wilson c w := by
        intro w
        conv_lhs => rw [pi_eq_sum_univ w]
        rw [map_sum]
        simp only [map_smul, smul_eq_mul, wilson, c]
        exact Finset.sum_congr rfl (fun e _ => mul_comm _ _)
      have hcyc : IsCycle src dst c := by
        intro v
        have := hφ _ (LinearMap.mem_range_self (delta src dst) (Pi.single v 1))
        rw [hφw] at this
        simpa [wilson, delta, Pi.single_apply] using this
      rw [hφw]
      have := h c hcyc
      simp only [wilson, Pi.sub_apply, mul_sub, Finset.sum_sub_distrib] at this ⊢
      rw [this, sub_self]
    obtain ⟨g, hg⟩ := hw
    exact ⟨g, by rw [hg]; abel⟩
end gauge

#print axioms enabled_transitive
#print axioms gauge_iff_loops
#print axioms charge_conserved
#print axioms turns_transitive
#print axioms one_global_bit
#print axioms transcript_lower
#print axioms transcript_exists
#print axioms every_function_is_a_term
#print axioms meaning_is_derivation
