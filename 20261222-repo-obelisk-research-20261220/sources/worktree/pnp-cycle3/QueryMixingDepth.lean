import Mathlib
import ObeliskV6.Analysis.Information.SignCircuitCut

/-!
# Query-Mixing Nonlinear Depth Superpolynomial Lower Bounds on `S_{m+1}` and `K_k`,
# Cocycle-Subspace Linear-Size Sharpness, and `log₂ m` Depth Tightness

Built directly on `ObeliskV6.Analysis.Information.SignCircuitCut` (`Prog`, `Decider`, `otherOp`,
`changeOp`), with zero `sorry`, zero `native_decide`, and standard axioms only.
-/

set_option autoImplicit false

namespace ObeliskPvsNP.Cycle3

open Finset BigOperators ObeliskV6.Analysis.Information.SignCircuitCut

/-! ## 1. Subset-Incidence Involution `Z^2 = I` and `ZMod 2` Subspace Rank -/

/-- Boolean subset-incidence predicate `u ⊆ x` on `Fin m → Bool`. -/
def subsetIncidence (m : ℕ) (u x : Fin m → Bool) : Bool :=
  decide (∀ i : Fin m, u i = true → x i = true)

/-- The `2^m × 2^m` subset-incidence matrix `Z_{u,x} = [u ⊆ x]` over `ZMod 2`. -/
def subsetMat (m : ℕ) : Matrix (Fin m → Bool) (Fin m → Bool) (ZMod 2) :=
  fun u x => if ∀ i : Fin m, u i = true → x i = true then 1 else 0

/-- The complemented subset-incidence matrix `J ⊕ Z` over `ZMod 2`. -/
def jXorSubsetMat (m : ℕ) : Matrix (Fin m → Bool) (Fin m → Bool) (ZMod 2) :=
  fun u x => 1 + subsetMat m u x

/-- `Z^2 = I` over `ZMod 2`: the subset-incidence matrix is its own inverse. -/
theorem subsetMat_sq_eq_one (m : ℕ) : subsetMat m * subsetMat m = 1 := by
  ext u x
  simp only [Matrix.mul_apply, subsetMat, Matrix.one_apply]
  have hmul :
      (∑ y : Fin m → Bool,
        (if ∀ i, u i = true → y i = true then (1 : ZMod 2) else 0) *
        (if ∀ i, y i = true → x i = true then (1 : ZMod 2) else 0)) =
      ∑ y : Fin m → Bool,
        if (∀ i, u i = true → y i = true) ∧ (∀ i, y i = true → x i = true) then (1 : ZMod 2) else 0 := by
    refine Finset.sum_congr rfl fun y _ => ?_
    split_ifs <;> simp_all
  rw [hmul]
  by_cases hux : u = x
  · subst hux
    simp only [↓reduceIte]
    have huniq :
        (∑ y : Fin m → Bool,
          if (∀ i, u i = true → y i = true) ∧ (∀ i, y i = true → u i = true) then (1 : ZMod 2) else 0) =
        ∑ y : Fin m → Bool, if y = u then (1 : ZMod 2) else 0 := by
      refine Finset.sum_congr rfl fun y _ => ?_
      have hiff : ((∀ i, u i = true → y i = true) ∧ (∀ i, y i = true → u i = true)) ↔ y = u := by
        constructor
        · rintro ⟨h1, h2⟩
          funext i
          cases hui : u i <;> cases hyi : y i
          · rfl
          · exfalso; have := h2 i hyi; rw [hui] at this; exact Bool.noConfusion this
          · exfalso; have := h1 i hui; rw [hyi] at this; exact Bool.noConfusion this
          · rfl
        · rintro rfl; exact ⟨fun _ h => h, fun _ h => h⟩
      simp [hiff]
    rw [huniq]
    simp
  · simp only [hux, ↓reduceIte]
    by_cases hsub : ∀ i, u i = true → x i = true
    · have hex : ∃ i₀ : Fin m, u i₀ = false ∧ x i₀ = true := by
        by_contra hall
        push Not at hall
        apply hux
        funext i
        cases hui : u i
        · cases hxi : x i
          · rfl
          · exfalso; exact hall i hui hxi
        · exact (hsub i hui).symm
      rcases hex with ⟨i₀, hui₀, hxi₀⟩
      let S : Finset (Fin m → Bool) :=
        Finset.univ.filter fun y =>
          (∀ i, u i = true → y i = true) ∧ (∀ i, y i = true → x i = true)
      have hS :
          (∑ y : Fin m → Bool,
            if (∀ i, u i = true → y i = true) ∧ (∀ i, y i = true → x i = true) then (1 : ZMod 2) else 0) =
          (S.card : ZMod 2) := by
        rw [← Finset.sum_filter, Finset.sum_const, nsmul_eq_mul, mul_one]
      rw [hS]
      let S0 := S.filter fun y => y i₀ = false
      let S1 := S.filter fun y => y i₀ = true
      have hcard_eq : S0.card = S1.card := by
        refine Finset.card_bij (fun y _ => Function.update y i₀ true) ?_ ?_ ?_
        · intro y hy
          simp only [S0, S1, S, Finset.mem_filter, Finset.mem_univ, true_and] at hy ⊢
          refine ⟨⟨?_, ?_⟩, by simp⟩
          · intro i hui
            by_cases hi : i = i₀
            · subst hi; rw [hui₀] at hui; exact Bool.noConfusion hui
            · rw [Function.update_of_ne hi]; exact hy.1.1 i hui
          · intro i hyi
            by_cases hi : i = i₀
            · subst hi; exact hxi₀
            · rw [Function.update_of_ne hi] at hyi; exact hy.1.2 i hyi
        · intro y₁ hy₁ y₂ hy₂ heq
          simp only [S0, Finset.mem_filter] at hy₁ hy₂
          funext i
          by_cases hi : i = i₀
          · subst hi; rw [hy₁.2, hy₂.2]
          · have := congrFun heq i
            rwa [Function.update_of_ne hi, Function.update_of_ne hi] at this
        · intro y hy
          simp only [S0, S1, S, Finset.mem_filter, Finset.mem_univ, true_and] at hy ⊢
          refine ⟨Function.update y i₀ false, ⟨⟨?_, ?_⟩, by simp⟩, ?_⟩
          · intro i hui
            by_cases hi : i = i₀
            · subst hi; rw [hui₀] at hui; exact Bool.noConfusion hui
            · rw [Function.update_of_ne hi]; exact hy.1.1 i hui
          · intro i hyi
            by_cases hi : i = i₀
            · subst hi; simp at hyi
            · rw [Function.update_of_ne hi] at hyi; exact hy.1.2 i hyi
          · funext i
            by_cases hi : i = i₀
            · subst hi; simp [hy.2]
            · simp [Function.update_of_ne hi]
      have hpart : S.card = S0.card + S1.card := by
        have hdisj : Disjoint S0 S1 := by
          rw [Finset.disjoint_left]
          intro y hy0 hy1
          simp only [S0, S1, Finset.mem_filter] at hy0 hy1
          rw [hy0.2] at hy1
          exact Bool.noConfusion hy1.2
        have hunion : S0 ∪ S1 = S := by
          ext y
          simp only [S0, S1, Finset.mem_union, Finset.mem_filter]
          cases hyi : y i₀ <;> simp
        rw [← hunion, Finset.card_union_of_disjoint hdisj]
      rw [hpart, hcard_eq, ← two_mul]
      push_cast
      have h2 : (2 : ZMod 2) = 0 := by decide
      simp [h2]
    · refine Finset.sum_eq_zero fun y _ => ?_
      have hnot : ¬ ((∀ i, u i = true → y i = true) ∧ (∀ i, y i = true → x i = true)) := by
        rintro ⟨h1, h2⟩
        exact hsub (fun i hi => h2 i (h1 i hi))
      simp [hnot]

/-- The rows of `subsetMat m` span the entire space `(Fin m → Bool) → ZMod 2`. -/
theorem subsetMat_rows_span_top (m : ℕ) :
    Submodule.span (ZMod 2) (Set.range (subsetMat m)) = ⊤ := by
  rw [eq_top_iff]
  intro f _
  have hrep : f = ∑ u : Fin m → Bool, (∑ y : Fin m → Bool, f y * subsetMat m y u) • subsetMat m u := by
    funext x
    simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul]
    calc
      f x = ∑ y : Fin m → Bool, f y * (1 : Matrix (Fin m → Bool) (Fin m → Bool) (ZMod 2)) y x := by
            simp [Matrix.one_apply]
      _ = ∑ y : Fin m → Bool, f y * (subsetMat m * subsetMat m) y x := by
            rw [subsetMat_sq_eq_one m]
      _ = ∑ y : Fin m → Bool, ∑ u : Fin m → Bool, f y * (subsetMat m y u * subsetMat m u x) := by
            refine Finset.sum_congr rfl fun y _ => ?_
            rw [Matrix.mul_apply, Finset.mul_sum]
      _ = ∑ u : Fin m → Bool, ∑ y : Fin m → Bool, (f y * subsetMat m y u) * subsetMat m u x := by
            rw [Finset.sum_comm]
            refine Finset.sum_congr rfl fun u _ => Finset.sum_congr rfl fun y _ => by ring
      _ = ∑ u : Fin m → Bool, (∑ y : Fin m → Bool, f y * subsetMat m y u) * subsetMat m u x := by
            refine Finset.sum_congr rfl fun u _ => by rw [Finset.sum_mul]
  rw [hrep]
  refine Submodule.sum_mem _ fun u _ => Submodule.smul_mem _ _ ?_
  exact Submodule.subset_span ⟨u, rfl⟩

/-- Any `ZMod 2`-subspace containing all rows of `subsetMat m` has dimension at least `2 ^ m`. -/
theorem finrank_ge_of_subsetMat_rows (m : ℕ)
    (W : Submodule (ZMod 2) ((Fin m → Bool) → ZMod 2))
    (hW : ∀ u : Fin m → Bool, subsetMat m u ∈ W) :
    2 ^ m ≤ Module.finrank (ZMod 2) W := by
  have htop : W = ⊤ := by
    rw [eq_top_iff, ← subsetMat_rows_span_top m, Submodule.span_le]
    rintro _ ⟨u, rfl⟩
    exact hW u
  rw [htop, finrank_top, Module.finrank_pi_fintype]
  simp

/-- Any `ZMod 2`-subspace containing all rows of `jXorSubsetMat m` has dimension at least `2 ^ m - 1`. -/
theorem finrank_ge_of_jXorSubsetMat_rows (m : ℕ)
    (W : Submodule (ZMod 2) ((Fin m → Bool) → ZMod 2))
    (hW : ∀ u : Fin m → Bool, jXorSubsetMat m u ∈ W) :
    2 ^ m - 1 ≤ Module.finrank (ZMod 2) W := by
  let L : Submodule (ZMod 2) ((Fin m → Bool) → ZMod 2) :=
    Submodule.span (ZMod 2) {fun _ => (1 : ZMod 2)}
  have hsup : ∀ u : Fin m → Bool, subsetMat m u ∈ W ⊔ L := by
    intro u
    have heq : subsetMat m u = jXorSubsetMat m u + (fun _ => (1 : ZMod 2)) := by
      funext x
      simp only [jXorSubsetMat, Pi.add_apply]
      have h2 : (1 : ZMod 2) + 1 = 0 := by decide
      calc
        subsetMat m u x = 0 + subsetMat m u x := by ring
        _ = (1 + 1) + subsetMat m u x := by rw [h2]
        _ = 1 + subsetMat m u x + 1 := by ring
    rw [heq]
    exact Submodule.add_mem_sup (hW u) (Submodule.subset_span (Set.mem_singleton _))
  have hge := finrank_ge_of_subsetMat_rows m (W ⊔ L) hsup
  have hL : Module.finrank (ZMod 2) L ≤ 1 := by
    simpa [L] using finrank_span_le_card ({fun _ => (1 : ZMod 2)} : Set ((Fin m → Bool) → ZMod 2))
  have hadd := Submodule.finrank_sup_add_finrank_inf_eq W L
  omega

/-! ## 2. Sign-Template `eval_S`, `eval_L`, `cardE`, `eval_K` and Zero-AND `queryEmbed` -/

abbrev Triple (m : ℕ) := { T : Finset (Fin m) // T.card = 3 }

theorem card_triple (m : ℕ) : Fintype.card (Triple m) = Nat.choose m 3 := by
  let e : Triple m ≃ ↥((Finset.univ : Finset (Fin m)).powersetCard 3) :=
    { toFun := fun T => ⟨T.1, Finset.mem_powersetCard.mpr ⟨Finset.subset_univ _, T.2⟩⟩
      invFun := fun T => ⟨T.1, (Finset.mem_powersetCard.mp T.2).2⟩
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl }
  rw [Fintype.card_congr e, Fintype.card_coe, Finset.card_powersetCard,
    Finset.card_univ, Fintype.card_fin]

abbrev Pat3 := Fin 3 → Bool

abbrev Instance (m : ℕ) := Triple m → Pat3 → Bool

noncomputable def wirePairEquiv (m : ℕ) :
    (Triple m × Pat3) ≃ Fin (8 * Fintype.card (Triple m)) :=
  Fintype.equivFinOfCardEq (by
    rw [Fintype.card_prod, Fintype.card_fun, Fintype.card_bool, Fintype.card_fin]
    ring)

noncomputable def instanceWireEquiv (m : ℕ) :
    Instance m ≃ (Fin (8 * Fintype.card (Triple m)) → Bool) :=
  (Equiv.curry (Triple m) Pat3 Bool).symm.trans
    (Equiv.arrowCongr (wirePairEquiv m) (Equiv.refl Bool))

def projTriple {m : ℕ} (T : Triple m) (x : Fin m → Bool) : Pat3 :=
  fun k => x (T.1.orderIsoOfFin T.2 k).1

def extPat {m : ℕ} (T : Triple m) (p : Pat3) (v : Fin m) : Bool :=
  if hv : v ∈ T.1 then p ((T.1.orderIsoOfFin T.2).symm ⟨v, hv⟩) else false

def flipPat (p : Pat3) (k : Fin 3) : Pat3 :=
  fun i => if i = k then !p i else p i

@[simp]
theorem extPat_projTriple_of_mem {m : ℕ} (T : Triple m) (x : Fin m → Bool)
    {v : Fin m} (hv : v ∈ T.1) :
    extPat T (projTriple T x) v = x v := by
  simp [extPat, projTriple, hv]

def eval_S {m : ℕ} (A : Instance m) : Bool :=
  decide (∃ x : Fin m → Bool, ∀ T : Triple m, A T (projTriple T x) = false)

def eval_L {m : ℕ} (A : Instance m) : Bool :=
  decide (∀ T : Triple m, ∃ p : Pat3, A T p = false)

def inEBool {m : ℕ} (A : Instance m) (v : Fin m) : Bool :=
  decide (∃ (T : Triple m) (hv : v ∈ T.1) (p : Pat3),
    A T p ≠ A T (flipPat p ((T.1.orderIsoOfFin T.2).symm ⟨v, hv⟩)))

def cardE {m : ℕ} (A : Instance m) : ℕ :=
  (Finset.univ.filter (fun v : Fin m => inEBool A v = true)).card

def eval_K {m : ℕ} (k : ℕ) (A : Instance m) : Bool :=
  decide (k < cardE A) && eval_L A && !eval_S A

def uniqueInst {m : ℕ} (x : Fin m → Bool) : Instance m :=
  fun T p => decide (p ≠ projTriple T x)

def nextMod {m : ℕ} (hm : 3 ≤ m) (i : Fin m) : Fin m :=
  ⟨(i.val + 1) % m, Nat.mod_lt _ (by omega)⟩

theorem nextMod_ne {m : ℕ} (hm : 3 ≤ m) (i : Fin m) : nextMod hm i ≠ i := by
  intro h
  have hv : (i.val + 1) % m = i.val := congrArg Fin.val h
  by_cases hlt : i.val + 1 < m
  · rw [Nat.mod_eq_of_lt hlt] at hv; omega
  · have heq : i.val + 1 = m := by omega
    rw [heq, Nat.mod_self] at hv; omega

def pinTriple {m : ℕ} (hm : 3 ≤ m) (i : Fin m) : Triple (m + 1) :=
  ⟨{i.castSucc, (nextMod hm i).castSucc, Fin.last m}, by
    have h1 : i.castSucc ≠ (nextMod hm i).castSucc := fun h =>
      nextMod_ne hm i (Fin.castSucc_injective m h).symm
    have h2 : i.castSucc ≠ Fin.last m := Fin.castSucc_ne_last i
    have h3 : (nextMod hm i).castSucc ≠ Fin.last m := Fin.castSucc_ne_last _
    rw [Finset.card_insert_of_notMem, Finset.card_insert_of_notMem, Finset.card_singleton]
    · simp [h3]
    · simp [h1, h2]⟩

theorem pinTriple_injective {m : ℕ} (hm : 3 ≤ m) : Function.Injective (pinTriple hm) := by
  intro i j hij
  have hset : ({i.castSucc, (nextMod hm i).castSucc, Fin.last m} : Finset (Fin (m + 1))) =
      {j.castSucc, (nextMod hm j).castSucc, Fin.last m} := congrArg Subtype.val hij
  have hi_mem : i.castSucc ∈ ({j.castSucc, (nextMod hm j).castSucc, Fin.last m} : Finset (Fin (m + 1))) := by
    rw [← hset]; simp
  have hni_mem : (nextMod hm i).castSucc ∈ ({j.castSucc, (nextMod hm j).castSucc, Fin.last m} : Finset (Fin (m + 1))) := by
    rw [← hset]; simp
  simp only [Finset.mem_insert, Finset.mem_singleton, Fin.castSucc_ne_last, or_false] at hi_mem hni_mem
  rcases hi_mem with h1 | h1
  · exact Fin.castSucc_injective m h1
  · have hi_eq : i = nextMod hm j := Fin.castSucc_injective m h1
    rcases hni_mem with h2 | h2
    · have hni_eq : nextMod hm i = j := Fin.castSucc_injective m h2
      have hv1 : i.val = (j.val + 1) % m := congrArg Fin.val hi_eq
      have hv2 : (i.val + 1) % m = j.val := congrArg Fin.val hni_eq
      exfalso
      by_cases hj1 : j.val + 1 < m
      · rw [Nat.mod_eq_of_lt hj1] at hv1
        by_cases hj2 : j.val + 2 < m
        · have : i.val + 1 = j.val + 2 := by omega
          rw [this, Nat.mod_eq_of_lt hj2] at hv2; omega
        · have : i.val + 1 = m := by omega
          rw [this, Nat.mod_self] at hv2; omega
      · have hj_eq : j.val + 1 = m := by omega
        rw [hj_eq, Nat.mod_self] at hv1
        have : i.val + 1 = 1 := by omega
        rw [this, Nat.mod_eq_of_lt (by omega)] at hv2; omega
    · have hni_eq : nextMod hm i = nextMod hm j := Fin.castSucc_injective m h2
      rw [← hi_eq] at hni_eq
      exact absurd hni_eq (nextMod_ne hm i)

def restrictTriple {m : ℕ} (T : Triple (m + 1)) (hlast : Fin.last m ∉ T.1) : Triple m :=
  ⟨Finset.univ.filter (fun i : Fin m => i.castSucc ∈ T.1), by
    have himg : (Finset.univ.filter (fun i : Fin m => i.castSucc ∈ T.1)).image Fin.castSucc = T.1 := by
      ext v
      simp only [Finset.mem_image, Finset.mem_filter, Finset.mem_univ, true_and]
      constructor
      · rintro ⟨a, ha, rfl⟩; exact ha
      · intro hv
        have hne : v ≠ Fin.last m := fun heq => hlast (heq ▸ hv)
        refine ⟨v.castPred hne, ?_, Fin.castSucc_castPred v hne⟩
        rwa [Fin.castSucc_castPred v hne]
    rw [← Finset.card_image_of_injective _ (Fin.castSucc_injective m), himg, T.2]⟩

theorem projTriple_restrictTriple {m : ℕ} (T : Triple (m + 1)) (hlast : Fin.last m ∉ T.1)
    (x : Fin (m + 1) → Bool) :
    projTriple (restrictTriple T hlast) (fun i => x i.castSucc) = projTriple T x := by
  let T' := restrictTriple T hlast
  let e : ↥T'.1 ≃o ↥T.1 :=
    { toFun := fun a => ⟨a.1.castSucc, (Finset.mem_filter.mp a.2).2⟩
      invFun := fun b =>
        have hne : b.1 ≠ Fin.last m := fun heq => hlast (heq ▸ b.2)
        ⟨b.1.castPred hne, Finset.mem_filter.mpr ⟨Finset.mem_univ _, by
          rw [Fin.castSucc_castPred b.1 hne]; exact b.2⟩⟩
      left_inv := fun a => by ext; simp
      right_inv := fun b => by ext; simp
      map_rel_iff' := fun {a b} => by
        change a.1.castSucc ≤ b.1.castSucc ↔ a.1 ≤ b.1
        exact Fin.castSucc_le_castSucc_iff }
  have hiso : (T'.1.orderIsoOfFin T'.2).trans e = T.1.orderIsoOfFin T.2 :=
    Subsingleton.elim _ _
  funext k
  have hk := congrArg (fun f => (f k).1) hiso
  change x (T'.1.orderIsoOfFin T'.2 k).1.castSucc = x (T.1.orderIsoOfFin T.2 k).1
  exact congrArg x hk

noncomputable def queryEmbedWireMap {m : ℕ} (hm : 3 ≤ m) :
    Fin (8 * Fintype.card (Triple (m + 1))) →
      Fin (8 * Fintype.card (Triple m)) ⊕ Option (Fin m) := fun idx =>
  let Tp := (wirePairEquiv (m + 1)).symm idx
  let T := Tp.1
  let p := Tp.2
  if hlast : Fin.last m ∉ T.1 then
    Sum.inl (wirePairEquiv m (restrictTriple T hlast, p))
  else if hpin : ∃ i : Fin m, T = pinTriple hm i then
    let i := Classical.choose hpin
    if extPat T p i.castSucc = false then Sum.inr (some i) else Sum.inr none
  else
    Sum.inr none

def applyWiring {n nA nU : ℕ} (wMap : Fin n → Fin nA ⊕ Option (Fin nU))
    (A : Fin nA → Bool) (u : Fin nU → Bool) : Fin n → Bool := fun idx =>
  match wMap idx with
  | .inl j => A j
  | .inr (some i) => u i
  | .inr none => false

noncomputable def queryEmbed {m : ℕ} (hm : 3 ≤ m) (A : Instance m) (u : Fin m → Bool) :
    Instance (m + 1) :=
  (instanceWireEquiv (m + 1)).symm
    (applyWiring (queryEmbedWireMap hm) (instanceWireEquiv m A) u)

theorem queryEmbed_apply {m : ℕ} (hm : 3 ≤ m) (A : Instance m) (u : Fin m → Bool)
    (T : Triple (m + 1)) (p : Pat3) :
    queryEmbed hm A u T p =
      if hlast : Fin.last m ∉ T.1 then
        A (restrictTriple T hlast) p
      else if hpin : ∃ i : Fin m, T = pinTriple hm i then
        let i := Classical.choose hpin
        if extPat T p i.castSucc = false then u i else false
      else
        false := by
  have h0 : queryEmbed hm A u T p =
      applyWiring (queryEmbedWireMap hm) (instanceWireEquiv m A) u (wirePairEquiv (m + 1) (T, p)) := rfl
  rw [h0]
  unfold applyWiring queryEmbedWireMap
  simp only [Equiv.symm_apply_apply]
  by_cases hlast : Fin.last m ∉ T.1
  · rw [dite_eq_left_of_eq_true (eq_true hlast), dite_eq_left_of_eq_true (eq_true hlast)]
    simp [instanceWireEquiv]
  · rw [dite_eq_right_of_eq_false (eq_false hlast), dite_eq_right_of_eq_false (eq_false hlast)]
    by_cases hpin : ∃ i : Fin m, T = pinTriple hm i
    · rw [dite_eq_left_of_eq_true (eq_true hpin), dite_eq_left_of_eq_true (eq_true hpin)]
      by_cases he : extPat T p (Classical.choose hpin).castSucc = false <;> simp [he]
    · rw [dite_eq_right_of_eq_false (eq_false hpin), dite_eq_right_of_eq_false (eq_false hpin)]

def liftTriple {m : ℕ} (T : Triple m) : Triple (m + 1) :=
  ⟨T.1.image Fin.castSucc, by
    rw [Finset.card_image_of_injective _ (Fin.castSucc_injective m), T.2]⟩

theorem last_not_mem_liftTriple {m : ℕ} (T : Triple m) : Fin.last m ∉ (liftTriple T).1 := by
  simp only [liftTriple, Finset.mem_image, not_exists, not_and]
  intro a _ h
  exact Fin.castSucc_ne_last a h

theorem restrictTriple_liftTriple {m : ℕ} (T : Triple m) :
    restrictTriple (liftTriple T) (last_not_mem_liftTriple T) = T := by
  ext v
  simp [restrictTriple, liftTriple, (Fin.castSucc_injective m).eq_iff]

theorem eval_S_queryEmbed_uniqueInst {m : ℕ} (hm : 3 ≤ m) (x u : Fin m → Bool) :
    eval_S (queryEmbed hm (uniqueInst x) u) = subsetIncidence m u x := by
  unfold eval_S subsetIncidence
  refine decide_eq_decide.mpr ?_
  constructor
  · rintro ⟨y, hy⟩
    have hyx : ∀ i : Fin m, y i.castSucc = x i := by
      intro i
      have h2 : 2 ≤ ((Finset.univ : Finset (Fin m)).erase i).card := by
        rw [Finset.card_erase_of_mem (Finset.mem_univ i)]; simp; omega
      obtain ⟨s, hs_sub, hs_card⟩ := Finset.exists_subset_card_eq h2
      have hi_not : i ∉ s := fun h => (Finset.mem_erase.mp (hs_sub h)).1 rfl
      let T : Triple m := ⟨insert i s, by rw [Finset.card_insert_of_notMem hi_not, hs_card]⟩
      have hT := hy (liftTriple T)
      rw [queryEmbed_apply] at hT
      have hnl := last_not_mem_liftTriple T
      rw [dite_eq_left_of_eq_true (eq_true hnl), restrictTriple_liftTriple] at hT
      have hproj : projTriple T (fun a => y a.castSucc) = projTriple (liftTriple T) y := by
        have := projTriple_restrictTriple (liftTriple T) (last_not_mem_liftTriple T) y
        rwa [restrictTriple_liftTriple] at this
      rw [← hproj, uniqueInst] at hT
      have hpeq : projTriple T (fun a => y a.castSucc) = projTriple T x := by
        simpa [decide_eq_false_iff_not] using hT
      have hiT : i ∈ T.1 := Finset.mem_insert_self i s
      have := congrArg (fun p => extPat T p i) hpeq
      simpa [extPat_projTriple_of_mem T _ hiT] using this
    intro i hui
    have hT := hy (pinTriple hm i)
    have hlast_in : Fin.last m ∈ (pinTriple hm i).1 := by simp [pinTriple]
    have hpin : ∃ j : Fin m, pinTriple hm i = pinTriple hm j := ⟨i, rfl⟩
    have hch : Classical.choose hpin = i := pinTriple_injective hm (Classical.choose_spec hpin).symm
    rw [queryEmbed_apply] at hT
    simp only [not_not.mpr hlast_in, hpin, hch, ↓reduceDIte] at hT
    have hi_in : i.castSucc ∈ (pinTriple hm i).1 := by simp [pinTriple]
    rw [extPat_projTriple_of_mem _ _ hi_in, hyx i] at hT
    cases hxi : x i
    · rw [hxi] at hT; simp [hui] at hT
    · rfl
  · intro hsub
    refine ⟨Fin.snoc x false, fun T => ?_⟩
    rw [queryEmbed_apply]
    by_cases hlast : Fin.last m ∉ T.1
    · rw [dite_eq_left_of_eq_true (eq_true hlast)]
      have hproj : projTriple (restrictTriple T hlast) x = projTriple T (Fin.snoc x false) := by
        have := projTriple_restrictTriple T hlast (Fin.snoc x false)
        simpa [Fin.snoc_castSucc] using this
      rw [← hproj, uniqueInst]
      simp
    · rw [dite_eq_right_of_eq_false (eq_false hlast)]
      by_cases hpin : ∃ i : Fin m, T = pinTriple hm i
      · rw [dite_eq_left_of_eq_true (eq_true hpin)]
        let i := Classical.choose hpin
        have hTi : T = pinTriple hm i := Classical.choose_spec hpin
        have hi_in : i.castSucc ∈ T.1 := by rw [hTi]; simp [pinTriple]
        have hval : extPat T (projTriple T (Fin.snoc x false)) i.castSucc = x i := by
          rw [extPat_projTriple_of_mem T _ hi_in, Fin.snoc_castSucc]
        change (if extPat T (projTriple T (Fin.snoc x false)) i.castSucc = false then u i else false) = false
        rw [hval]
        cases hxi : x i
        · cases hui : u i
          · simp
          · exfalso; have := hsub i hui; rw [hxi] at this; exact Bool.noConfusion this
        · simp
      · rw [dite_eq_right_of_eq_false (eq_false hpin)]


theorem eval_L_queryEmbed_uniqueInst {m : ℕ} (hm : 3 ≤ m) (x u : Fin m → Bool) :
    eval_L (queryEmbed hm (uniqueInst x) u) = true := by
  unfold eval_L
  rw [decide_eq_true_eq]
  intro T
  by_cases hlast : Fin.last m ∉ T.1
  · refine ⟨projTriple (restrictTriple T hlast) x, ?_⟩
    rw [queryEmbed_apply]
    simp [hlast, uniqueInst]
  · by_cases hpin : ∃ i : Fin m, T = pinTriple hm i
    · refine ⟨projTriple T (fun _ => true), ?_⟩
      rw [queryEmbed_apply, dite_eq_right_of_eq_false (eq_false hlast), dite_eq_left_of_eq_true (eq_true hpin)]
      let i := Classical.choose hpin
      have hTi : T = pinTriple hm i := Classical.choose_spec hpin
      have hi_in : i.castSucc ∈ T.1 := by rw [hTi]; simp [pinTriple]
      change (if extPat T (projTriple T (fun _ => true)) i.castSucc = false then u i else false) = false
      rw [extPat_projTriple_of_mem T _ hi_in]
      simp
    · refine ⟨fun _ => false, ?_⟩
      rw [queryEmbed_apply, dite_eq_right_of_eq_false (eq_false hlast), dite_eq_right_of_eq_false (eq_false hpin)]

theorem cardE_queryEmbed_uniqueInst {m : ℕ} (hm : 3 ≤ m) (x u : Fin m → Bool) :
    m ≤ cardE (queryEmbed hm (uniqueInst x) u) := by
  have hsub :
      (Finset.univ.image (Fin.castSucc : Fin m → Fin (m + 1))) ⊆
        Finset.univ.filter (fun v : Fin (m + 1) => inEBool (queryEmbed hm (uniqueInst x) u) v = true) := by
    intro v hv
    rw [Finset.mem_image] at hv
    rcases hv with ⟨i, _, rfl⟩
    rw [Finset.mem_filter]
    refine ⟨Finset.mem_univ _, ?_⟩
    unfold inEBool
    rw [decide_eq_true_eq]
    have h2 : 2 ≤ ((Finset.univ : Finset (Fin m)).erase i).card := by
      rw [Finset.card_erase_of_mem (Finset.mem_univ i)]; simp; omega
    obtain ⟨s, hs_sub, hs_card⟩ := Finset.exists_subset_card_eq h2
    have hi_not : i ∉ s := fun h => (Finset.mem_erase.mp (hs_sub h)).1 rfl
    let T0 : Triple m := ⟨insert i s, by rw [Finset.card_insert_of_notMem hi_not, hs_card]⟩
    let T : Triple (m + 1) := liftTriple T0
    have hiT : i.castSucc ∈ T.1 := Finset.mem_image_of_mem _ (Finset.mem_insert_self i s)
    let p : Pat3 := projTriple T0 x
    let k : Fin 3 := (T.1.orderIsoOfFin T.2).symm ⟨i.castSucc, hiT⟩
    refine ⟨T, hiT, p, ?_⟩
    have hnl := last_not_mem_liftTriple T0
    rw [queryEmbed_apply, queryEmbed_apply,
      dite_eq_left_of_eq_true (eq_true hnl), dite_eq_left_of_eq_true (eq_true hnl), restrictTriple_liftTriple]
    have hne : flipPat p k ≠ p := by
      intro heq
      have := congrFun heq k
      simp [flipPat] at this
    simp only [uniqueInst, p, ne_eq, decide_not, decide_true, Bool.not_true, Bool.false_eq]
    rw [decide_eq_false hne]
    decide
  have hcard := Finset.card_le_card hsub
  rw [Finset.card_image_of_injective _ (Fin.castSucc_injective m), Finset.card_univ, Fintype.card_fin] at hcard
  exact hcard

theorem eval_K_queryEmbed_uniqueInst {m k : ℕ} (hm : 3 ≤ m) (hk : k < m) (x u : Fin m → Bool) :
    eval_K k (queryEmbed hm (uniqueInst x) u) = !subsetIncidence m u x := by
  unfold eval_K
  have hce : k < cardE (queryEmbed hm (uniqueInst x) u) :=
    lt_of_lt_of_le hk (cardE_queryEmbed_uniqueInst hm x u)
  rw [decide_eq_true hce, eval_L_queryEmbed_uniqueInst hm x u,
    eval_S_queryEmbed_uniqueInst hm x u]
  simp

/-! ## 3. Monomial Span & Query-Mixing AND-Depth on `SignCircuitCut.Prog` / `Decider` -/

def boolToZ2 (b : Bool) : ZMod 2 := if b then 1 else 0

@[simp]
theorem boolToZ2_otherOp (a b : Bool) :
    boolToZ2 (otherOp a b) = boolToZ2 a + boolToZ2 b := by
  cases a <;> cases b <;> decide

@[simp]
theorem boolToZ2_changeOp (a b : Bool) :
    boolToZ2 (changeOp a b) = boolToZ2 a * boolToZ2 b := by
  cases a <;> cases b <;> decide

def monomialSpan {α : Type*} {N : ℕ} (B : Fin N → (α → ZMod 2)) (d : ℕ) :
    Submodule (ZMod 2) (α → ZMod 2) :=
  Submodule.span (ZMod 2)
    ((fun S : Finset (Fin N) => fun x : α => ∏ i ∈ S, B i x) ''
      { S : Finset (Fin N) | S.card ≤ d })

theorem const_one_mem_monomialSpan {α : Type*} {N : ℕ} (B : Fin N → (α → ZMod 2)) (d : ℕ) :
    (fun _ : α => (1 : ZMod 2)) ∈ monomialSpan B d := by
  apply Submodule.subset_span
  refine ⟨∅, by simp, ?_⟩
  funext x
  simp

theorem const_mem_monomialSpan {α : Type*} {N : ℕ} (B : Fin N → (α → ZMod 2)) (d : ℕ) (c : ZMod 2) :
    (fun _ : α => c) ∈ monomialSpan B d := by
  have h : (fun _ : α => c) = c • (fun _ : α => (1 : ZMod 2)) := by funext x; simp
  rw [h]
  exact Submodule.smul_mem _ c (const_one_mem_monomialSpan B d)

theorem basis_mem_monomialSpan {α : Type*} {N : ℕ} (B : Fin N → (α → ZMod 2)) {d : ℕ} (hd : 1 ≤ d)
    (i : Fin N) : B i ∈ monomialSpan B d := by
  apply Submodule.subset_span
  refine ⟨{i}, by simpa using hd, ?_⟩
  funext x
  simp

theorem monomialSpan_mono {α : Type*} {N : ℕ} (B : Fin N → (α → ZMod 2)) {d₁ d₂ : ℕ} (h : d₁ ≤ d₂) :
    monomialSpan B d₁ ≤ monomialSpan B d₂ := by
  refine Submodule.span_mono ?_
  rintro f ⟨S, hS, rfl⟩
  exact ⟨S, le_trans hS h, rfl⟩

theorem zmod2_mul_self (a : ZMod 2) : a * a = a := by
  fin_cases a <;> rfl

theorem prod_mul_prod_zmod2 {α : Type*} {N : ℕ} (B : Fin N → (α → ZMod 2))
    (S₁ S₂ : Finset (Fin N)) (x : α) :
    (∏ i ∈ S₁, B i x) * (∏ i ∈ S₂, B i x) = ∏ i ∈ S₁ ∪ S₂, B i x := by
  have h1 : ∏ i ∈ S₁, B i x = (∏ i ∈ S₁ \ S₂, B i x) * (∏ i ∈ S₁ ∩ S₂, B i x) := by
    rw [← Finset.prod_union (Finset.disjoint_sdiff_inter S₁ S₂), Finset.sdiff_union_inter]
  have h2 : ∏ i ∈ S₂, B i x = (∏ i ∈ S₁ ∩ S₂, B i x) * (∏ i ∈ S₂ \ S₁, B i x) := by
    rw [Finset.inter_comm, ← Finset.prod_union (Finset.disjoint_sdiff_inter S₂ S₁).symm, Finset.union_comm, Finset.sdiff_union_inter]
  have hsq : (∏ i ∈ S₁ ∩ S₂, B i x) * (∏ i ∈ S₁ ∩ S₂, B i x) = ∏ i ∈ S₁ ∩ S₂, B i x :=
    zmod2_mul_self _
  have hu : S₁ ∪ S₂ = (S₁ \ S₂) ∪ ((S₁ ∩ S₂) ∪ (S₂ \ S₁)) := by
    ext i; simp only [Finset.mem_union, Finset.mem_sdiff, Finset.mem_inter]; tauto
  have hd1 : Disjoint (S₁ \ S₂) ((S₁ ∩ S₂) ∪ (S₂ \ S₁)) := by
    rw [Finset.disjoint_left]; intro i hi; simp only [Finset.mem_sdiff, Finset.mem_union, Finset.mem_inter] at hi ⊢; tauto
  have hd2 : Disjoint (S₁ ∩ S₂) (S₂ \ S₁) := by
    rw [Finset.disjoint_left]; intro i hi; simp only [Finset.mem_inter, Finset.mem_sdiff] at hi ⊢; tauto
  calc
    (∏ i ∈ S₁, B i x) * (∏ i ∈ S₂, B i x)
        = (∏ i ∈ S₁ \ S₂, B i x) * ((∏ i ∈ S₁ ∩ S₂, B i x) * (∏ i ∈ S₁ ∩ S₂, B i x)) *
          (∏ i ∈ S₂ \ S₁, B i x) := by rw [h1, h2]; ring
    _ = (∏ i ∈ S₁ \ S₂, B i x) * ((∏ i ∈ S₁ ∩ S₂, B i x) * (∏ i ∈ S₂ \ S₁, B i x)) := by
          rw [hsq]; ring
    _ = ∏ i ∈ S₁ ∪ S₂, B i x := by
          rw [hu, Finset.prod_union hd1, Finset.prod_union hd2]

theorem mul_mem_monomialSpan {α : Type*} {N : ℕ} (B : Fin N → (α → ZMod 2)) {d₁ d₂ : ℕ}
    {f g : α → ZMod 2} (hf : f ∈ monomialSpan B d₁) (hg : g ∈ monomialSpan B d₂) :
    (fun x => f x * g x) ∈ monomialSpan B (d₁ + d₂) := by
  induction hf using Submodule.span_induction with
  | mem f₀ hf₀ =>
    rcases hf₀ with ⟨S₁, hS₁, rfl⟩
    induction hg using Submodule.span_induction with
    | mem g₀ hg₀ =>
      rcases hg₀ with ⟨S₂, hS₂, rfl⟩
      apply Submodule.subset_span
      refine ⟨S₁ ∪ S₂, le_trans (Finset.card_union_le S₁ S₂) (Nat.add_le_add hS₁ hS₂), ?_⟩
      funext x
      exact (prod_mul_prod_zmod2 B S₁ S₂ x).symm
    | zero =>
      have : (fun x => (∏ i ∈ S₁, B i x) * (0 : α → ZMod 2) x) = 0 := by funext x; simp
      rw [this]; exact Submodule.zero_mem _
    | add g₁ g₂ _ _ ih₁ ih₂ =>
      have : (fun x => (∏ i ∈ S₁, B i x) * (g₁ + g₂) x) =
          (fun x => (∏ i ∈ S₁, B i x) * g₁ x) + (fun x => (∏ i ∈ S₁, B i x) * g₂ x) := by
        funext x; simp [mul_add]
      rw [this]; exact Submodule.add_mem _ ih₁ ih₂
    | smul c g₁ _ ih =>
      have : (fun x => (∏ i ∈ S₁, B i x) * (c • g₁) x) = c • (fun x => (∏ i ∈ S₁, B i x) * g₁ x) := by
        funext x; simp [mul_left_comm]
      rw [this]; exact Submodule.smul_mem _ c ih
  | zero =>
    have : (fun x => (0 : α → ZMod 2) x * g x) = 0 := by funext x; simp
    rw [this]; exact Submodule.zero_mem _
  | add f₁ f₂ _ _ ih₁ ih₂ =>
    have : (fun x => (f₁ + f₂) x * g x) = (fun x => f₁ x * g x) + (fun x => f₂ x * g x) := by
      funext x; simp [add_mul]
    rw [this]; exact Submodule.add_mem _ ih₁ ih₂
  | smul c f₁ _ ih =>
    have : (fun x => (c • f₁) x * g x) = c • (fun x => f₁ x * g x) := by
      funext x; simp [mul_assoc]
    rw [this]; exact Submodule.smul_mem _ c ih

theorem finrank_monomialSpan_le {α : Type*} [Fintype α] {N : ℕ}
    (B : Fin N → (α → ZMod 2)) (d : ℕ) :
    Module.finrank (ZMod 2) (monomialSpan B d) ≤
      ∑ j ∈ Finset.range (d + 1), Nat.choose N j := by
  let F : Finset (Finset (Fin N)) := Finset.univ.filter (fun S : Finset (Fin N) => S.card ≤ d)
  let G : Finset (α → ZMod 2) := F.image (fun S => fun x => ∏ i ∈ S, B i x)
  have hspan : monomialSpan B d = Submodule.span (ZMod 2) (G : Set (α → ZMod 2)) := by
    unfold monomialSpan
    congr 1
    ext f
    simp [G, F]
  rw [hspan]
  have hle1 : Module.finrank (ZMod 2) (Submodule.span (ZMod 2) (G : Set (α → ZMod 2))) ≤ G.card := by
    have h : Module.finrank (ZMod 2) (Submodule.span (ZMod 2) (G : Set (α → ZMod 2))) ≤
        (G : Set (α → ZMod 2)).toFinset.card :=
      finrank_span_le_card (G : Set (α → ZMod 2))
    simpa using h
  have hle2 : G.card ≤ F.card := Finset.card_image_le
  have hFcard : F.card = ∑ j ∈ Finset.range (d + 1), Nat.choose N j := by
    have hbi : F = (Finset.range (d + 1)).biUnion (fun j => (Finset.univ : Finset (Fin N)).powersetCard j) := by
      ext S
      simp only [F, Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_biUnion,
        Finset.mem_range, Finset.mem_powersetCard, Finset.subset_univ]
      constructor
      · intro h; exact ⟨S.card, Nat.lt_succ_of_le h, rfl⟩
      · rintro ⟨j, hj, rfl⟩; omega
    rw [hbi, Finset.card_biUnion]
    · refine Finset.sum_congr rfl fun j _ => ?_
      rw [Finset.card_powersetCard, Finset.card_univ, Fintype.card_fin]
    · intro j₁ _ j₂ _ hne
      dsimp only [Function.onFun]
      rw [Finset.disjoint_left]
      intro S h1 h2
      rw [Finset.mem_powersetCard] at h1 h2
      exact hne (h1.2.symm.trans h2.2)
  exact le_trans (le_trans hle1 hle2) (le_of_eq hFcard)

structure WireMeta where
  depA : Bool
  depU : Bool
  depth : ℕ
  deriving DecidableEq

def stepMeta {m : ℕ} (wm : Fin m → WireMeta) : Gate m → WireMeta
  | .const _ => ⟨false, false, 0⟩
  | .other a b =>
      ⟨(wm a).depA || (wm b).depA,
       (wm a).depU || (wm b).depU,
       max (wm a).depth (wm b).depth⟩
  | .change a b =>
      if !(wm a).depU && !(wm b).depU then
        ⟨(wm a).depA || (wm b).depA, false, 0⟩
      else if !(wm a).depA then
        ⟨(wm b).depA, true, (wm b).depth⟩
      else if !(wm b).depA then
        ⟨(wm a).depA, true, (wm a).depth⟩
      else
        ⟨true, true, max (wm a).depth (wm b).depth + 1⟩

def snocMeta {m : ℕ} (wm : Fin m → WireMeta) (val : WireMeta) (i : Fin (m + 1)) : WireMeta :=
  if h : i.val < m then wm ⟨i.val, h⟩ else val

@[simp]
theorem snocMeta_castSucc {m : ℕ} (wm : Fin m → WireMeta) (val : WireMeta) (i : Fin m) :
    snocMeta wm val i.castSucc = wm i := by
  simp [snocMeta, i.isLt]

@[simp]
theorem snocMeta_last {m : ℕ} (wm : Fin m → WireMeta) (val : WireMeta) :
    snocMeta wm val (Fin.last m) = val := by
  simp [snocMeta]

def runMeta : {m M : ℕ} → Prog m M → (Fin m → WireMeta) → (Fin M → WireMeta)
  | _, _, .nil _, wm => wm
  | _, _, .cons g rest, wm => runMeta rest (snocMeta wm (stepMeta wm g))

@[simp]
theorem runMeta_trans : {a b c : ℕ} → (P : Prog a b) → (Q : Prog b c) → (wm : Fin a → WireMeta) →
    runMeta (P.trans Q) wm = runMeta Q (runMeta P wm)
  | _, _, _, .nil _, _, _ => rfl
  | _, _, _, .cons g rest, Q, wm => runMeta_trans rest Q (snocMeta wm (stepMeta wm g))

theorem runMeta_prefix : {m M : ℕ} → (P : Prog m M) → (wm : Fin m → WireMeta) → (i : Fin m) →
    runMeta P wm ⟨i.val, Nat.lt_of_lt_of_le i.isLt P.le⟩ = wm i
  | _, _, .nil _, _, _ => rfl
  | _, _, .cons g rest, wm, i => by
      simp only [runMeta]
      have ih := runMeta_prefix rest (snocMeta wm (stepMeta wm g)) i.castSucc
      simpa using ih

def countFormulaChanges : {m M : ℕ} → Prog m M → (Fin m → WireMeta) → ℕ
  | _, _, .nil _, _ => 0
  | _, _, .cons g rest, wm =>
      let inc := match g with
        | .change a b => if !(wm a).depU && !(wm b).depU then 1 else 0
        | _ => 0
      inc + countFormulaChanges rest (snocMeta wm (stepMeta wm g))

@[simp]
theorem countFormulaChanges_trans : {a b c : ℕ} → (P : Prog a b) → (Q : Prog b c) →
    (wm : Fin a → WireMeta) →
    countFormulaChanges (P.trans Q) wm =
      countFormulaChanges P wm + countFormulaChanges Q (runMeta P wm)
  | _, _, _, .nil _, _, _ => by simp [Prog.trans, countFormulaChanges, runMeta]
  | _, _, _, .cons g rest, Q, wm => by
      simp only [Prog.trans, countFormulaChanges, runMeta, countFormulaChanges_trans rest Q]
      omega

def initWiringMeta {n nA nU : ℕ} (wMap : Fin n → Fin nA ⊕ Option (Fin nU)) (i : Fin n) : WireMeta :=
  match wMap i with
  | .inl _ => ⟨true, false, 0⟩
  | .inr (some _) => ⟨false, true, 0⟩
  | .inr none => ⟨false, false, 0⟩

def deciderFormulaChangeCount {n nA nU : ℕ} (wMap : Fin n → Fin nA ⊕ Option (Fin nU))
    (D : Decider n) : ℕ :=
  countFormulaChanges D.prog (initWiringMeta wMap)

def deciderMixDepth {n nA nU : ℕ} (wMap : Fin n → Fin nA ⊕ Option (Fin nU))
    (D : Decider n) : ℕ :=
  match D.out with
  | .inl _ => 0
  | .inr idx => (runMeta D.prog (initWiringMeta wMap) idx).depth

def snocBasis {α : Type*} {N : ℕ} (B : Fin N → (α → ZMod 2)) (f : α → ZMod 2) :
    Fin (N + 1) → (α → ZMod 2) :=
  Fin.snoc B f

theorem monomialSpan_le_snocBasis {α : Type*} {N : ℕ} (B : Fin N → (α → ZMod 2))
    (f : α → ZMod 2) (d : ℕ) :
    monomialSpan B d ≤ monomialSpan (snocBasis B f) d := by
  refine Submodule.span_mono ?_
  rintro g ⟨S, hS, rfl⟩
  refine ⟨S.image Fin.castSucc, ?_, ?_⟩
  · show (S.image Fin.castSucc).card ≤ d
    rw [Finset.card_image_of_injective _ (Fin.castSucc_injective N)]
    exact hS
  · funext x
    dsimp only
    rw [Finset.prod_image (fun _ _ _ _ h => Fin.castSucc_injective N h)]
    refine Finset.prod_congr rfl fun i _ => ?_
    simp [snocBasis]

theorem monomialSpan_cast {α : Type*} {N₁ N₂ : ℕ} (h : N₁ = N₂)
    (B : Fin N₁ → (α → ZMod 2)) (d : ℕ) :
    monomialSpan (fun i : Fin N₂ => B (Fin.cast h.symm i)) d = monomialSpan B d := by
  subst h
  rfl

theorem prog_queryMixing_basis_and_span {α β : Type*} :
    ∀ {m M : ℕ} (P : Prog m M) {N : ℕ}
      (wm : Fin m → WireMeta)
      (W : α → β → Fin m → Bool)
      (B : Fin N → (α → ZMod 2))
      (_ : ∀ i : Fin m, (wm i).depU = false → ∀ a b₁ b₂, W a b₁ i = W a b₂ i)
      (_ : ∀ i : Fin m, (wm i).depA = false → ∀ b a₁ a₂, W a₁ b i = W a₂ b i)
      (_ : ∀ (b : β) (i : Fin m),
        (fun a => boolToZ2 (W a b i)) ∈
          monomialSpan B (if (wm i).depA then 2 ^ (wm i).depth else 0)),
    ∃ B' : Fin (N + countFormulaChanges P wm) → (α → ZMod 2),
      ∀ (b : β) (k : Fin M),
        (fun a => boolToZ2 (evalProg P (W a b) k)) ∈
          monomialSpan B' (if (runMeta P wm k).depA then 2 ^ (runMeta P wm k).depth else 0)
  | m, _, .nil _, N, wm, W, B, _, _, hSpan => by
      have hcnt : N = N + countFormulaChanges (.nil m) wm := by simp [countFormulaChanges]
      refine ⟨fun i => B (Fin.cast hcnt.symm i), fun b k => ?_⟩
      rw [monomialSpan_cast hcnt]
      exact hSpan b k
  | m, M, .cons g rest, N, wm, W, B, hU, hA, hSpan => by
      let wm1 := snocMeta wm (stepMeta wm g)
      let W1 : α → β → Fin (m + 1) → Bool := fun a b => snocWire (W a b) (evalGate (W a b) g)
      have hU_new : (stepMeta wm g).depU = false → ∀ a b₁ b₂,
          evalGate (W a b₁) g = evalGate (W a b₂) g := by
        cases g with
        | const c => intro _ _ _ _; rfl
        | other x y =>
            intro hdep a b₁ b₂
            simp only [stepMeta, Bool.or_eq_false_iff] at hdep
            simp only [evalGate, hU x hdep.1 a b₁ b₂, hU y hdep.2 a b₁ b₂]
        | change x y =>
            intro hdep a b₁ b₂
            simp only [stepMeta] at hdep
            by_cases hxy : (!(wm x).depU && !(wm y).depU) = true
            · simp only [Bool.and_eq_true, Bool.not_eq_true'] at hxy
              simp only [evalGate, hU x hxy.1 a b₁ b₂, hU y hxy.2 a b₁ b₂]
            · simp only [hxy] at hdep
              by_cases hx : (!(wm x).depA) = true
              · simp [hx] at hdep
              · simp only [hx] at hdep
                by_cases hy : (!(wm y).depA) = true <;> simp [hy] at hdep
      have hA_new : (stepMeta wm g).depA = false → ∀ b a₁ a₂,
          evalGate (W a₁ b) g = evalGate (W a₂ b) g := by
        cases g with
        | const c => intro _ _ _ _; rfl
        | other x y =>
            intro hdep b a₁ a₂
            simp only [stepMeta, Bool.or_eq_false_iff] at hdep
            simp only [evalGate, hA x hdep.1 b a₁ a₂, hA y hdep.2 b a₁ a₂]
        | change x y =>
            intro hdep b a₁ a₂
            simp only [stepMeta] at hdep
            by_cases hxy : (!(wm x).depU && !(wm y).depU) = true
            · simp only [hxy, ↓reduceIte, Bool.or_eq_false_iff] at hdep
              simp only [evalGate, hA x hdep.1 b a₁ a₂, hA y hdep.2 b a₁ a₂]
            · simp only [hxy] at hdep
              by_cases hx : (!(wm x).depA) = true
              · simp only [hx] at hdep
                simp only [Bool.not_eq_true'] at hx
                simp only [evalGate, hA x hx b a₁ a₂, hA y hdep b a₁ a₂]
              · simp only [hx] at hdep
                by_cases hy : (!(wm y).depA) = true
                · simp only [hy] at hdep
                  simp only [Bool.not_eq_true'] at hy
                  simp only [evalGate, hA x hdep b a₁ a₂, hA y hy b a₁ a₂]
                · simp [hy] at hdep
      have hU1 : ∀ i : Fin (m + 1), (wm1 i).depU = false → ∀ a b₁ b₂, W1 a b₁ i = W1 a b₂ i := by
        intro i
        refine Fin.lastCases ?_ ?_ i
        · intro hi a b₁ b₂
          simp only [wm1, snocMeta_last] at hi
          simp only [W1, snocWire_last]
          exact hU_new hi a b₁ b₂
        · intro j hi a b₁ b₂
          simp only [wm1, snocMeta_castSucc] at hi
          simp only [W1, snocWire_castSucc]
          exact hU j hi a b₁ b₂
      have hA1 : ∀ i : Fin (m + 1), (wm1 i).depA = false → ∀ b a₁ a₂, W1 a₁ b i = W1 a₂ b i := by
        intro i
        refine Fin.lastCases ?_ ?_ i
        · intro hi b a₁ a₂
          simp only [wm1, snocMeta_last] at hi
          simp only [W1, snocWire_last]
          exact hA_new hi b a₁ a₂
        · intro j hi b a₁ a₂
          simp only [wm1, snocMeta_castSucc] at hi
          simp only [W1, snocWire_castSucc]
          exact hA j hi b a₁ a₂
      cases g with
      | const c =>
          have hSpan1 : ∀ (b : β) (i : Fin (m + 1)),
              (fun a => boolToZ2 (W1 a b i)) ∈
                monomialSpan B (if (wm1 i).depA then 2 ^ (wm1 i).depth else 0) := by
            intro b i
            refine Fin.lastCases ?_ ?_ i
            · simp only [wm1, snocMeta_last, stepMeta, W1, snocWire_last, evalGate, Bool.false_eq_true, ↓reduceIte]
              exact const_mem_monomialSpan B 0 (boolToZ2 c)
            · intro j
              simpa [wm1, W1] using hSpan b j
          obtain ⟨B', hB'⟩ := prog_queryMixing_basis_and_span rest wm1 W1 B hU1 hA1 hSpan1
          have hcnt : N + countFormulaChanges rest wm1 =
              N + countFormulaChanges (.cons (.const c) rest) wm := by
            simp [countFormulaChanges, wm1]
          refine ⟨fun i => B' (Fin.cast hcnt.symm i), fun b k => ?_⟩
          rw [monomialSpan_cast hcnt]
          exact hB' b k
      | other x y =>
          have hSpan1 : ∀ (b : β) (i : Fin (m + 1)),
              (fun a => boolToZ2 (W1 a b i)) ∈
                monomialSpan B (if (wm1 i).depA then 2 ^ (wm1 i).depth else 0) := by
            intro b i
            refine Fin.lastCases ?_ ?_ i
            · simp only [wm1, snocMeta_last, stepMeta, W1, snocWire_last, evalGate, boolToZ2_otherOp]
              have hx := hSpan b x
              have hy := hSpan b y
              have hdx : (if (wm x).depA then 2 ^ (wm x).depth else 0) ≤
                  (if ((wm x).depA || (wm y).depA) then 2 ^ max (wm x).depth (wm y).depth else 0) := by
                cases hxA : (wm x).depA
                · simp
                · simp [Nat.pow_le_pow_right (by omega : 1 ≤ 2) (le_max_left _ _)]
              have hdy : (if (wm y).depA then 2 ^ (wm y).depth else 0) ≤
                  (if ((wm x).depA || (wm y).depA) then 2 ^ max (wm x).depth (wm y).depth else 0) := by
                cases hyA : (wm y).depA
                · simp
                · simp [Nat.pow_le_pow_right (by omega : 1 ≤ 2) (le_max_right _ _)]
              exact Submodule.add_mem _ (monomialSpan_mono B hdx hx) (monomialSpan_mono B hdy hy)
            · intro j
              simpa [wm1, W1] using hSpan b j
          obtain ⟨B', hB'⟩ := prog_queryMixing_basis_and_span rest wm1 W1 B hU1 hA1 hSpan1
          have hcnt : N + countFormulaChanges rest wm1 =
              N + countFormulaChanges (.cons (.other x y) rest) wm := by
            simp [countFormulaChanges, wm1]
          refine ⟨fun i => B' (Fin.cast hcnt.symm i), fun b k => ?_⟩
          rw [monomialSpan_cast hcnt]
          exact hB' b k
      | change x y =>
          by_cases hxy : (!(wm x).depU && !(wm y).depU) = true
          · by_cases hne : Nonempty β
            · let b₀ : β := Classical.arbitrary β
              let fnew : α → ZMod 2 := fun a => boolToZ2 (evalGate (W a b₀) (.change x y))
              let B1 : Fin (N + 1) → (α → ZMod 2) := snocBasis B fnew
              have hSpan1 : ∀ (b : β) (i : Fin (m + 1)),
                  (fun a => boolToZ2 (W1 a b i)) ∈
                    monomialSpan B1 (if (wm1 i).depA then 2 ^ (wm1 i).depth else 0) := by
                intro b i
                refine Fin.lastCases ?_ ?_ i
                · simp only [wm1, snocMeta_last, stepMeta, hxy, ↓reduceIte, W1, snocWire_last]
                  have heq : (fun a => boolToZ2 (evalGate (W a b) (.change x y))) = fnew := by
                    funext a
                    have hdu : (stepMeta wm (.change x y)).depU = false := by
                      simp [stepMeta, hxy]
                    exact congrArg boolToZ2 (hU_new hdu a b b₀)
                  rw [heq]
                  by_cases hdepA : ((wm x).depA || (wm y).depA) = true
                  · simp only [hdepA, ↓reduceIte, pow_zero]
                    have hf : B1 (Fin.last N) = fnew := by simp [B1, snocBasis]
                    rw [← hf]
                    exact basis_mem_monomialSpan B1 le_rfl (Fin.last N)
                  · simp only [hdepA]
                    by_cases ha : Nonempty α
                    · let a₀ : α := Classical.arbitrary α
                      have hconst : fnew = fun _ => fnew a₀ := by
                        funext a
                        have hda : (stepMeta wm (.change x y)).depA = false := by
                          simp [stepMeta, hxy, hdepA]
                        exact congrArg boolToZ2 (hA_new hda b₀ a a₀)
                      rw [hconst]
                      exact const_mem_monomialSpan B1 0 (fnew a₀)
                    · have : fnew = 0 := by funext a; exact False.elim (ha ⟨a⟩)
                      rw [this]; exact Submodule.zero_mem _
                · intro j
                  simpa [wm1, W1] using monomialSpan_le_snocBasis B fnew _ (hSpan b j)
              obtain ⟨B', hB'⟩ := prog_queryMixing_basis_and_span rest wm1 W1 B1 hU1 hA1 hSpan1
              have hcnt : N + 1 + countFormulaChanges rest wm1 =
                  N + countFormulaChanges (.cons (.change x y) rest) wm := by
                simp [countFormulaChanges, hxy, wm1]; omega
              refine ⟨fun i => B' (Fin.cast hcnt.symm i), fun b k => ?_⟩
              rw [monomialSpan_cast hcnt]
              exact hB' b k
            · refine ⟨fun _ => 0, fun b => False.elim (hne ⟨b⟩)⟩
          · have hSpan1 : ∀ (b : β) (i : Fin (m + 1)),
                (fun a => boolToZ2 (W1 a b i)) ∈
                  monomialSpan B (if (wm1 i).depA then 2 ^ (wm1 i).depth else 0) := by
              intro b i
              refine Fin.lastCases ?_ ?_ i
              · simp only [wm1, snocMeta_last, stepMeta, hxy, W1, snocWire_last, evalGate, boolToZ2_changeOp]
                by_cases hx : (!(wm x).depA) = true
                · simp only [hx, ↓reduceIte]
                  simp only [Bool.not_eq_true'] at hx
                  by_cases ha : Nonempty α
                  · let a₀ : α := Classical.arbitrary α
                    have hconst : (fun a => boolToZ2 (W a b x) * boolToZ2 (W a b y)) =
                        boolToZ2 (W a₀ b x) • (fun a => boolToZ2 (W a b y)) := by
                      funext a
                      simp [hA x hx b a a₀]
                    rw [hconst]
                    exact Submodule.smul_mem _ _ (hSpan b y)
                  · have : (fun a => boolToZ2 (W a b x) * boolToZ2 (W a b y)) = 0 := by
                      funext a; exact False.elim (ha ⟨a⟩)
                    rw [this]; exact Submodule.zero_mem _
                · simp only [hx]
                  by_cases hy : (!(wm y).depA) = true
                  · simp only [hy, ↓reduceIte]
                    simp only [Bool.not_eq_true'] at hy
                    by_cases ha : Nonempty α
                    · let a₀ : α := Classical.arbitrary α
                      have hconst : (fun a => boolToZ2 (W a b x) * boolToZ2 (W a b y)) =
                          boolToZ2 (W a₀ b y) • (fun a => boolToZ2 (W a b x)) := by
                        funext a
                        simp [hA y hy b a a₀, mul_comm]
                      rw [hconst]
                      exact Submodule.smul_mem _ _ (hSpan b x)
                    · have : (fun a => boolToZ2 (W a b x) * boolToZ2 (W a b y)) = 0 := by
                        funext a; exact False.elim (ha ⟨a⟩)
                      rw [this]; exact Submodule.zero_mem _
                  · simp only [hy]
                    have hxA : (wm x).depA = true := by cases h : (wm x).depA <;> simp [h] at hx ⊢
                    have hyA : (wm y).depA = true := by cases h : (wm y).depA <;> simp [h] at hy ⊢
                    have hxs := hSpan b x
                    have hys := hSpan b y
                    simp only [hxA, hyA, ↓reduceIte] at hxs hys
                    have hmul := mul_mem_monomialSpan B hxs hys
                    have hdle : 2 ^ (wm x).depth + 2 ^ (wm y).depth ≤
                        2 ^ (max (wm x).depth (wm y).depth + 1) := by
                      have h1 : 2 ^ (wm x).depth ≤ 2 ^ max (wm x).depth (wm y).depth :=
                        Nat.pow_le_pow_right (by omega) (le_max_left _ _)
                      have h2 : 2 ^ (wm y).depth ≤ 2 ^ max (wm x).depth (wm y).depth :=
                        Nat.pow_le_pow_right (by omega) (le_max_right _ _)
                      rw [Nat.pow_succ]
                      omega
                    exact monomialSpan_mono B hdle hmul
              · intro j
                simpa [wm1, W1] using hSpan b j
            obtain ⟨B', hB'⟩ := prog_queryMixing_basis_and_span rest wm1 W1 B hU1 hA1 hSpan1
            have hcnt : N + countFormulaChanges rest wm1 =
                N + countFormulaChanges (.cons (.change x y) rest) wm := by
              simp [countFormulaChanges, hxy, wm1]
            refine ⟨fun i => B' (Fin.cast hcnt.symm i), fun b k => ?_⟩
            rw [monomialSpan_cast hcnt]
            exact hB' b k

theorem decider_queryMixing_basis_and_span {n nA nU : ℕ}
    (wMap : Fin n → Fin nA ⊕ Option (Fin nU)) (D : Decider n) :
    ∃ B : Fin (nA + deciderFormulaChangeCount wMap D) → ((Fin nA → Bool) → ZMod 2),
      ∀ u : Fin nU → Bool,
        (fun A => boolToZ2 (D.eval (applyWiring wMap A u))) ∈
          monomialSpan B (2 ^ deciderMixDepth wMap D) := by
  let B0 : Fin nA → ((Fin nA → Bool) → ZMod 2) := fun j A => boolToZ2 (A j)
  let W0 : (Fin nA → Bool) → (Fin nU → Bool) → Fin n → Bool := applyWiring wMap
  have hU0 : ∀ i : Fin n, (initWiringMeta wMap i).depU = false → ∀ A u₁ u₂, W0 A u₁ i = W0 A u₂ i := by
    intro i hi A u₁ u₂
    simp only [W0, applyWiring, initWiringMeta] at hi ⊢
    cases hw : wMap i with
    | inl j => rfl
    | inr opt =>
        cases opt with
        | none => rfl
        | some q => simp [hw] at hi
  have hA0 : ∀ i : Fin n, (initWiringMeta wMap i).depA = false → ∀ u A₁ A₂, W0 A₁ u i = W0 A₂ u i := by
    intro i hi u A₁ A₂
    simp only [W0, applyWiring, initWiringMeta] at hi ⊢
    cases hw : wMap i with
    | inl j => simp [hw] at hi
    | inr opt =>
        cases opt with
        | none => rfl
        | some q => rfl
  have hSpan0 : ∀ (u : Fin nU → Bool) (i : Fin n),
      (fun A => boolToZ2 (W0 A u i)) ∈
        monomialSpan B0 (if (initWiringMeta wMap i).depA then 2 ^ (initWiringMeta wMap i).depth else 0) := by
    intro u i
    rcases hw : wMap i with j | opt
    · simp only [W0, applyWiring, initWiringMeta, hw, ↓reduceIte, pow_zero]
      exact basis_mem_monomialSpan B0 le_rfl j
    · cases opt with
      | none =>
          simp only [W0, applyWiring, initWiringMeta, hw, Bool.false_eq_true, ↓reduceIte]
          exact const_mem_monomialSpan B0 0 (boolToZ2 false)
      | some q =>
          simp only [W0, applyWiring, initWiringMeta, hw, Bool.false_eq_true, ↓reduceIte]
          exact const_mem_monomialSpan B0 0 (boolToZ2 (u q))
/-
    | inl j =>
        simp only [↓reduceIte, pow_zero]
        exact basis_mem_monomialSpan B0 le_rfl j
    | inr opt =>
        cases opt with
        | none =>
            simp only [Bool.false_eq_true, ↓reduceIte]
            exact const_mem_monomialSpan B0 0 (boolToZ2 false)
        | some q =>
            simp only [Bool.false_eq_true, ↓reduceIte]
            exact const_mem_monomialSpan B0 0 (boolToZ2 (u q))
-/
  obtain ⟨B', hB'⟩ := prog_queryMixing_basis_and_span D.prog (initWiringMeta wMap) W0 B0 hU0 hA0 hSpan0
  refine ⟨B', fun u => ?_⟩
  cases hout : D.out with
  | inl c =>
      simp only [Decider.eval, deciderMixDepth, hout, pow_zero]
      exact const_mem_monomialSpan B' 1 (boolToZ2 c)
  | inr idx =>
      simp only [Decider.eval, deciderMixDepth, hout]
      have hidx := hB' u idx
      have hle : (if (runMeta D.prog (initWiringMeta wMap) idx).depA then
          2 ^ (runMeta D.prog (initWiringMeta wMap) idx).depth else 0) ≤
          2 ^ (runMeta D.prog (initWiringMeta wMap) idx).depth := by
        split_ifs
        · exact le_rfl
        · exact Nat.zero_le _
      exact monomialSpan_mono B' hle hidx

/-! ## 4. Finite & Asymptotic Superpolynomial Lower Bounds on `S_{m+1}` and `K_k` -/

theorem pullback_mem_monomialSpan {α γ : Type*} {N : ℕ}
    (B : Fin N → (α → ZMod 2)) (φ : γ → α) (d : ℕ)
    {f : α → ZMod 2} (hf : f ∈ monomialSpan B d) :
    (fun x => f (φ x)) ∈ monomialSpan (fun i x => B i (φ x)) d := by
  induction hf using Submodule.span_induction with
  | mem f₀ hf₀ =>
    rcases hf₀ with ⟨S, hS, rfl⟩
    exact Submodule.subset_span ⟨S, hS, rfl⟩
  | zero => exact Submodule.zero_mem _
  | add f₁ f₂ _ _ ih₁ ih₂ => exact Submodule.add_mem _ ih₁ ih₂
  | smul c f₁ _ ih => exact Submodule.smul_mem _ c ih

theorem eval_S_queryMixing_binom_lower_bound {m : ℕ} (hm : 3 ≤ m)
    (D : Decider (8 * Fintype.card (Triple (m + 1))))
    (hD : ∀ A : Instance (m + 1), D.eval (instanceWireEquiv (m + 1) A) = eval_S A) :
    2 ^ m ≤
      ∑ j ∈ Finset.range (2 ^ deciderMixDepth (queryEmbedWireMap hm) D + 1),
        Nat.choose (8 * Nat.choose m 3 + deciderFormulaChangeCount (queryEmbedWireMap hm) D) j := by
  obtain ⟨B, hB⟩ := decider_queryMixing_basis_and_span (queryEmbedWireMap hm) D
  let φ : (Fin m → Bool) → (Fin (8 * Fintype.card (Triple m)) → Bool) :=
    fun x => instanceWireEquiv m (uniqueInst x)
  let B' := fun i x => B i (φ x)
  let d := 2 ^ deciderMixDepth (queryEmbedWireMap hm) D
  have hrows : ∀ u : Fin m → Bool, subsetMat m u ∈ monomialSpan B' d := by
    intro u
    have hu := pullback_mem_monomialSpan B φ d (hB u)
    have heq : (fun x => boolToZ2 (D.eval (applyWiring (queryEmbedWireMap hm) (φ x) u))) = subsetMat m u := by
      funext x
      have h1 : applyWiring (queryEmbedWireMap hm) (φ x) u =
          instanceWireEquiv (m + 1) (queryEmbed hm (uniqueInst x) u) := by
        simp [queryEmbed, φ]
      rw [h1, hD, eval_S_queryEmbed_uniqueInst hm x u]
      simp [subsetIncidence, subsetMat, boolToZ2]
    rwa [heq] at hu
  have hge := finrank_ge_of_subsetMat_rows m (monomialSpan B' d) hrows
  have hle := finrank_monomialSpan_le B' d
  have hcard : 8 * Fintype.card (Triple m) + deciderFormulaChangeCount (queryEmbedWireMap hm) D =
      8 * Nat.choose m 3 + deciderFormulaChangeCount (queryEmbedWireMap hm) D :=
    congrArg (fun x => 8 * x + deciderFormulaChangeCount (queryEmbedWireMap hm) D) (card_triple m)
  rw [← hcard]
  exact le_trans hge hle

theorem eval_K_queryMixing_binom_lower_bound {m k : ℕ} (hm : 3 ≤ m) (hk : k < m)
    (D : Decider (8 * Fintype.card (Triple (m + 1))))
    (hD : ∀ A : Instance (m + 1), D.eval (instanceWireEquiv (m + 1) A) = eval_K k A) :
    2 ^ m - 1 ≤
      ∑ j ∈ Finset.range (2 ^ deciderMixDepth (queryEmbedWireMap hm) D + 1),
        Nat.choose (8 * Nat.choose m 3 + deciderFormulaChangeCount (queryEmbedWireMap hm) D) j := by
  obtain ⟨B, hB⟩ := decider_queryMixing_basis_and_span (queryEmbedWireMap hm) D
  let φ : (Fin m → Bool) → (Fin (8 * Fintype.card (Triple m)) → Bool) :=
    fun x => instanceWireEquiv m (uniqueInst x)
  let B' := fun i x => B i (φ x)
  let d := 2 ^ deciderMixDepth (queryEmbedWireMap hm) D
  have hrows : ∀ u : Fin m → Bool, jXorSubsetMat m u ∈ monomialSpan B' d := by
    intro u
    have hu := pullback_mem_monomialSpan B φ d (hB u)
    have heq : (fun x => boolToZ2 (D.eval (applyWiring (queryEmbedWireMap hm) (φ x) u))) = jXorSubsetMat m u := by
      funext x
      have h1 : applyWiring (queryEmbedWireMap hm) (φ x) u =
          instanceWireEquiv (m + 1) (queryEmbed hm (uniqueInst x) u) := by
        simp [queryEmbed, φ]
      rw [h1, hD, eval_K_queryEmbed_uniqueInst hm hk x u]
      by_cases hsub : ∀ i, u i = true → x i = true
      · have h1 : subsetIncidence m u x = true := decide_eq_true hsub
        have h2 : subsetMat m u x = 1 := ite_eq_left_iff.mpr fun h => absurd hsub h
        simp only [h1, Bool.not_true, boolToZ2, Bool.false_eq_true, ↓reduceIte, jXorSubsetMat, h2]
        decide
      · have h1 : subsetIncidence m u x = false := decide_eq_false hsub
        simp only [h1, Bool.not_false, boolToZ2, ↓reduceIte, jXorSubsetMat, subsetMat, hsub, add_zero]
    rwa [heq] at hu
  have hge := finrank_ge_of_jXorSubsetMat_rows m (monomialSpan B' d) hrows
  have hle := finrank_monomialSpan_le B' d
  have hcard : 8 * Fintype.card (Triple m) + deciderFormulaChangeCount (queryEmbedWireMap hm) D =
      8 * Nat.choose m 3 + deciderFormulaChangeCount (queryEmbedWireMap hm) D :=
    congrArg (fun x => 8 * x + deciderFormulaChangeCount (queryEmbedWireMap hm) D) (card_triple m)
  rw [← hcard]
  exact le_trans hge hle

theorem sum_choose_le_pow (N d : ℕ) :
    ∑ j ∈ Finset.range (d + 1), Nat.choose N j ≤ (N + 1) ^ d := by
  have hterm : ∀ j ∈ Finset.range (d + 1), Nat.choose N j ≤ N ^ j * Nat.choose d j := by
    intro j hj
    have hjd : j ≤ d := Nat.lt_succ_iff.mp (Finset.mem_range.mp hj)
    have hpos : 1 ≤ Nat.choose d j := Nat.choose_pos hjd
    have hpow : Nat.choose N j ≤ N ^ j := by
      have h1 : Nat.choose N j ≤ Nat.descFactorial N j := by
        rw [Nat.choose_eq_descFactorial_div_factorial]
        exact Nat.div_le_self _ _
      exact le_trans h1 (Nat.descFactorial_le_pow N j)
    calc
      Nat.choose N j ≤ N ^ j := hpow
      _ = N ^ j * 1 := (Nat.mul_one _).symm
      _ ≤ N ^ j * Nat.choose d j := Nat.mul_le_mul_left _ hpos
  calc
    ∑ j ∈ Finset.range (d + 1), Nat.choose N j
        ≤ ∑ j ∈ Finset.range (d + 1), N ^ j * Nat.choose d j := Finset.sum_le_sum hterm
    _ = ∑ j ∈ Finset.range (d + 1), N ^ j * 1 ^ (d - j) * Nat.choose d j := by simp
    _ = (N + 1) ^ d := (add_pow N 1 d).symm

theorem eval_S_queryMixing_pow_lower_bound {m : ℕ} (hm : 3 ≤ m)
    (D : Decider (8 * Fintype.card (Triple (m + 1))))
    (hD : ∀ A : Instance (m + 1), D.eval (instanceWireEquiv (m + 1) A) = eval_S A) :
    2 ^ m ≤
      (8 * Nat.choose m 3 + deciderFormulaChangeCount (queryEmbedWireMap hm) D + 1) ^
        (2 ^ deciderMixDepth (queryEmbedWireMap hm) D) :=
  le_trans (eval_S_queryMixing_binom_lower_bound hm D hD) (sum_choose_le_pow _ _)

theorem eval_K_queryMixing_pow_lower_bound {m k : ℕ} (hm : 3 ≤ m) (hk : k < m)
    (D : Decider (8 * Fintype.card (Triple (m + 1))))
    (hD : ∀ A : Instance (m + 1), D.eval (instanceWireEquiv (m + 1) A) = eval_K k A) :
    2 ^ m - 1 ≤
      (8 * Nat.choose m 3 + deciderFormulaChangeCount (queryEmbedWireMap hm) D + 1) ^
        (2 ^ deciderMixDepth (queryEmbedWireMap hm) D) :=
  le_trans (eval_K_queryMixing_binom_lower_bound hm hk D hD) (sum_choose_le_pow _ _)

theorem exists_poly_lt_two_pow_sub_one (A E : ℕ) :
    ∃ m₀ : ℕ, 3 ≤ m₀ ∧ ∀ m : ℕ, m₀ ≤ m → A * m ^ E < 2 ^ m - 1 := by
  have hlim : Filter.Tendsto (fun m : ℕ => ((A : ℝ) * (m : ℝ) ^ E + 2) / (2 : ℝ) ^ m)
      Filter.atTop (nhds 0) := by
    have h1 : Filter.Tendsto (fun m : ℕ => (m : ℝ) ^ E / (2 : ℝ) ^ m) Filter.atTop (nhds 0) :=
      tendsto_pow_const_div_const_pow_of_one_lt E (by norm_num : (1 : ℝ) < 2)
    have h2 : Filter.Tendsto (fun m : ℕ => (A : ℝ) * ((m : ℝ) ^ E / (2 : ℝ) ^ m)) Filter.atTop (nhds 0) := by
      simpa using h1.const_mul (A : ℝ)
    have h3 : Filter.Tendsto (fun m : ℕ => (2 : ℝ) / (2 : ℝ) ^ m) Filter.atTop (nhds 0) := by
      have h0 : Filter.Tendsto (fun m : ℕ => (m : ℝ) ^ 0 / (2 : ℝ) ^ m) Filter.atTop (nhds 0) :=
        tendsto_pow_const_div_const_pow_of_one_lt 0 (by norm_num : (1 : ℝ) < 2)
      simpa [div_eq_mul_inv] using h0.const_mul (2 : ℝ)
    have h4 := h2.add h3
    simp only [add_zero] at h4
    refine h4.congr fun m => ?_
    ring
  rw [Metric.tendsto_atTop] at hlim
  obtain ⟨N, hN⟩ := hlim 1 (by norm_num)
  refine ⟨max N 3, le_max_right _ _, fun m hm => ?_⟩
  have hlt := hN m (le_trans (le_max_left _ _) hm)
  rw [Real.dist_eq, sub_zero, abs_of_nonneg (by positivity)] at hlt
  have hpos : (0 : ℝ) < (2 : ℝ) ^ m := by positivity
  have hreal : (A : ℝ) * (m : ℝ) ^ E + 2 < (2 : ℝ) ^ m := (div_lt_one hpos).mp hlt
  have hnat : A * m ^ E + 2 < 2 ^ m := by
    exact_mod_cast hreal
  omega

theorem eval_S_no_poly_constant_queryMixing_depth (C deg δ : ℕ) :
    ∃ m₀ : ℕ, 3 ≤ m₀ ∧ ∀ (m : ℕ) (hm : 3 ≤ m), m₀ ≤ m →
      ∀ (D : Decider (8 * Fintype.card (Triple (m + 1)))),
        (∀ A : Instance (m + 1), D.eval (instanceWireEquiv (m + 1) A) = eval_S A) →
        deciderMixDepth (queryEmbedWireMap hm) D ≤ δ →
        C * (8 * Nat.choose m 3 + 1) ^ deg < deciderFormulaChangeCount (queryEmbedWireMap hm) D := by
  let K : ℕ := 9 + C * 9 ^ deg + 1
  let E : ℕ := 3 * (deg + 1) * 2 ^ δ
  obtain ⟨m₀, hm₀3, hm₀⟩ := exists_poly_lt_two_pow_sub_one (K ^ (2 ^ δ)) E
  refine ⟨m₀, hm₀3, fun m hm hmge D hD hδ => ?_⟩
  by_contra hle
  push Not at hle
  have hpow := eval_S_queryMixing_pow_lower_bound hm D hD
  have hbase_le : 8 * Nat.choose m 3 + 1 ≤ 9 * m ^ 3 := by
    have hch : Nat.choose m 3 ≤ m ^ 3 :=
      le_trans (by rw [Nat.choose_eq_descFactorial_div_factorial]; exact Nat.div_le_self _ _)
        (Nat.descFactorial_le_pow m 3)
    have hm1 : 1 ≤ m ^ 3 := Nat.one_le_pow 3 m (by omega)
    omega
  have hsum_le :
      8 * Nat.choose m 3 + deciderFormulaChangeCount (queryEmbedWireMap hm) D + 1 ≤
        K * m ^ (3 * (deg + 1)) := by
    have h1 : 8 * Nat.choose m 3 + 1 ≤ 9 * m ^ (3 * (deg + 1)) := by
      have : m ^ 3 ≤ m ^ (3 * (deg + 1)) := Nat.pow_le_pow_right (by omega) (by omega)
      nlinarith
    have h2 : deciderFormulaChangeCount (queryEmbedWireMap hm) D ≤ C * (9 * m ^ 3) ^ deg :=
      le_trans hle (Nat.mul_le_mul_left C (Nat.pow_le_pow_left hbase_le deg))
    have h3 : (9 * m ^ 3) ^ deg ≤ 9 ^ deg * m ^ (3 * (deg + 1)) := by
      rw [mul_pow, ← pow_mul]
      exact Nat.mul_le_mul_left _ (Nat.pow_le_pow_right (by omega) (by omega))
    have h23 : deciderFormulaChangeCount (queryEmbedWireMap hm) D ≤ C * 9 ^ deg * m ^ (3 * (deg + 1)) := by
      calc
        deciderFormulaChangeCount (queryEmbedWireMap hm) D ≤ C * (9 * m ^ 3) ^ deg := h2
        _ ≤ C * (9 ^ deg * m ^ (3 * (deg + 1))) := Nat.mul_le_mul_left C h3
        _ = C * 9 ^ deg * m ^ (3 * (deg + 1)) := by ring
    dsimp only [K]
    nlinarith
  have hstep1 :
      (8 * Nat.choose m 3 + deciderFormulaChangeCount (queryEmbedWireMap hm) D + 1) ^
        (2 ^ deciderMixDepth (queryEmbedWireMap hm) D) ≤
      (K * m ^ (3 * (deg + 1))) ^ (2 ^ δ) := by
    have hpos : 1 ≤ K * m ^ (3 * (deg + 1)) :=
      Nat.mul_pos (by dsimp only [K]; omega) (Nat.pos_of_ne_zero (by positivity))
    calc
      (8 * Nat.choose m 3 + deciderFormulaChangeCount (queryEmbedWireMap hm) D + 1) ^
          (2 ^ deciderMixDepth (queryEmbedWireMap hm) D)
          ≤ (K * m ^ (3 * (deg + 1))) ^ (2 ^ deciderMixDepth (queryEmbedWireMap hm) D) :=
            Nat.pow_le_pow_left hsum_le _
      _ ≤ (K * m ^ (3 * (deg + 1))) ^ (2 ^ δ) :=
            Nat.pow_le_pow_right hpos (Nat.pow_le_pow_right (by omega) hδ)
  have hstep2 : (K * m ^ (3 * (deg + 1))) ^ (2 ^ δ) = K ^ (2 ^ δ) * m ^ E := by
    rw [mul_pow, ← pow_mul]
  have hlt := hm₀ m hmge
  omega

theorem eval_K_no_poly_constant_queryMixing_depth (C deg δ : ℕ) :
    ∃ m₀ : ℕ, 3 ≤ m₀ ∧ ∀ (m k : ℕ) (hm : 3 ≤ m), m₀ ≤ m → k < m →
      ∀ (D : Decider (8 * Fintype.card (Triple (m + 1)))),
        (∀ A : Instance (m + 1), D.eval (instanceWireEquiv (m + 1) A) = eval_K k A) →
        deciderMixDepth (queryEmbedWireMap hm) D ≤ δ →
        C * (8 * Nat.choose m 3 + 1) ^ deg < deciderFormulaChangeCount (queryEmbedWireMap hm) D := by
  let K : ℕ := 9 + C * 9 ^ deg + 1
  let E : ℕ := 3 * (deg + 1) * 2 ^ δ
  obtain ⟨m₀, hm₀3, hm₀⟩ := exists_poly_lt_two_pow_sub_one (K ^ (2 ^ δ)) E
  refine ⟨m₀, hm₀3, fun m k hm hmge hk D hD hδ => ?_⟩
  by_contra hle
  push Not at hle
  have hpow := eval_K_queryMixing_pow_lower_bound hm hk D hD
  have hbase_le : 8 * Nat.choose m 3 + 1 ≤ 9 * m ^ 3 := by
    have hch : Nat.choose m 3 ≤ m ^ 3 :=
      le_trans (by rw [Nat.choose_eq_descFactorial_div_factorial]; exact Nat.div_le_self _ _)
        (Nat.descFactorial_le_pow m 3)
    have hm1 : 1 ≤ m ^ 3 := Nat.one_le_pow 3 m (by omega)
    omega
  have hsum_le :
      8 * Nat.choose m 3 + deciderFormulaChangeCount (queryEmbedWireMap hm) D + 1 ≤
        K * m ^ (3 * (deg + 1)) := by
    have h1 : 8 * Nat.choose m 3 + 1 ≤ 9 * m ^ (3 * (deg + 1)) := by
      have : m ^ 3 ≤ m ^ (3 * (deg + 1)) := Nat.pow_le_pow_right (by omega) (by omega)
      nlinarith
    have h2 : deciderFormulaChangeCount (queryEmbedWireMap hm) D ≤ C * (9 * m ^ 3) ^ deg :=
      le_trans hle (Nat.mul_le_mul_left C (Nat.pow_le_pow_left hbase_le deg))
    have h3 : (9 * m ^ 3) ^ deg ≤ 9 ^ deg * m ^ (3 * (deg + 1)) := by
      rw [mul_pow, ← pow_mul]
      exact Nat.mul_le_mul_left _ (Nat.pow_le_pow_right (by omega) (by omega))
    have h23 : deciderFormulaChangeCount (queryEmbedWireMap hm) D ≤ C * 9 ^ deg * m ^ (3 * (deg + 1)) := by
      calc
        deciderFormulaChangeCount (queryEmbedWireMap hm) D ≤ C * (9 * m ^ 3) ^ deg := h2
        _ ≤ C * (9 ^ deg * m ^ (3 * (deg + 1))) := Nat.mul_le_mul_left C h3
        _ = C * 9 ^ deg * m ^ (3 * (deg + 1)) := by ring
    dsimp only [K]
    nlinarith
  have hstep1 :
      (8 * Nat.choose m 3 + deciderFormulaChangeCount (queryEmbedWireMap hm) D + 1) ^
        (2 ^ deciderMixDepth (queryEmbedWireMap hm) D) ≤
      (K * m ^ (3 * (deg + 1))) ^ (2 ^ δ) := by
    have hpos : 1 ≤ K * m ^ (3 * (deg + 1)) :=
      Nat.mul_pos (by dsimp only [K]; omega) (Nat.pos_of_ne_zero (by positivity))
    calc
      (8 * Nat.choose m 3 + deciderFormulaChangeCount (queryEmbedWireMap hm) D + 1) ^
          (2 ^ deciderMixDepth (queryEmbedWireMap hm) D)
          ≤ (K * m ^ (3 * (deg + 1))) ^ (2 ^ deciderMixDepth (queryEmbedWireMap hm) D) :=
            Nat.pow_le_pow_left hsum_le _
      _ ≤ (K * m ^ (3 * (deg + 1))) ^ (2 ^ δ) :=
            Nat.pow_le_pow_right hpos (Nat.pow_le_pow_right (by omega) hδ)
  have hstep2 : (K * m ^ (3 * (deg + 1))) ^ (2 ^ δ) = K ^ (2 ^ δ) * m ^ E := by
    rw [mul_pow, ← pow_mul]
  have hlt := hm₀ m hmge
  omega

/-! ## 5. Sharpness (Dead-Route C1) & Tightness Witness at Depth `log₂ n` -/

/-- Embed any program `Prog a b` into `m` live wires via an index map `f : Fin a → Fin m`,
preserving `changeCount` and semantics. -/
theorem embedProg : ∀ {a b m : ℕ} (P : Prog a b) (f : Fin a → Fin m),
    ∃ (M : ℕ) (Q : Prog m M) (φ : Fin b → Fin M),
      Q.changeCount = P.changeCount ∧
      ∀ (w : Fin m → Bool) (k : Fin b),
        evalProg Q w (φ k) = evalProg P (w ∘ f) k
  | _, _, m, .nil _, f => ⟨m, .nil m, f, rfl, fun _ _ => rfl⟩
  | _, _, m, .cons g rest, f => by
      obtain ⟨M, Qrest, φ, hcc, hφ⟩ := embedProg rest (liftFinMap f)
      refine ⟨M, .cons (g.map f) Qrest, φ, ?_, fun w k => ?_⟩
      · cases g <;> simp [Gate.map, Prog.changeCount, hcc]
      · simp only [evalProg]
        rw [hφ]
        have hcomp : snocWire w (evalGate w (g.map f)) ∘ liftFinMap f =
            snocWire (w ∘ f) (evalGate (w ∘ f) g) := by
          funext i
          refine Fin.lastCases ?_ ?_ i
          · simp [liftFinMap, evalGate_map]
          · intro j
            simp [liftFinMap, j.isLt]
        rw [hcomp]

theorem xorListProg : ∀ (len : ℕ) {m : ℕ} (acc : Fin m) (xs : List (Fin m)), xs.length = len →
    ∃ (M : ℕ) (P : Prog m M) (out : Fin M),
      P.changeCount = 0 ∧
      ∀ w : Fin m → Bool,
        evalProg P w out = xs.foldl (fun a i => otherOp a (w i)) (w acc)
  | 0, m, acc, [], _ => ⟨m, .nil m, acc, rfl, fun _ => rfl⟩
  | 0, _, _, _ :: _, h => by simp at h
  | _ + 1, _, _, [], h => by simp at h
  | len + 1, m, acc, x :: xs, h => by
      have hlen : (xs.map Fin.castSucc).length = len := by simp at h ⊢; exact h
      obtain ⟨M, rest, out, hcc, hout⟩ := xorListProg len (Fin.last m) (xs.map Fin.castSucc) hlen
      refine ⟨M, .cons (.other acc x) rest, out, by simpa [Prog.changeCount] using hcc, fun w => ?_⟩
      simp only [evalProg, hout, List.foldl_map, List.foldl_cons, snocWire_last, snocWire_castSucc, evalGate]

theorem affineCheckProg (t : ℕ) (H : Fin t → Bool) :
    ∃ (M : ℕ) (P : Prog t M) (out : Fin M),
      P.changeCount = 0 ∧
      ∀ w : Fin t → Bool,
        evalProg P w out =
          decide ((∑ i : Fin t, if H i then boolToZ2 (w i) else 0) = 0) := by
  let xs : List (Fin (t + 1)) :=
    (List.finRange t).filterMap fun i => if H i then some i.castSucc else none
  obtain ⟨M, rest, out, hcc, hout⟩ := xorListProg xs.length (Fin.last t) xs rfl
  refine ⟨M, .cons (.const true) rest, out, by simpa [Prog.changeCount] using hcc, fun w => ?_⟩
  simp only [evalProg, hout, evalGate]
  have hfold : ∀ (l : List (Fin t)) (acc : Bool),
      ((l.filterMap fun i => if H i then some i.castSucc else none).foldl
        (fun a idx => otherOp a (snocWire w true idx)) acc) =
      decide (boolToZ2 acc + (l.map fun i => if H i then boolToZ2 (w i) else 0).sum = 1) := by
    intro l
    induction l with
    | nil =>
        intro acc
        simp only [List.filterMap_nil, List.foldl_nil, List.map_nil, List.sum_nil, add_zero]
        cases acc <;> decide
    | cons i l ih =>
        intro acc
        by_cases hi : H i
        · simp only [List.filterMap_cons, hi, ↓reduceIte, List.foldl_cons, snocWire_castSucc,
            List.map_cons, List.sum_cons]
          rw [ih (otherOp acc (w i))]
          simp only [boolToZ2_otherOp, add_assoc]
        · simp only [List.filterMap_cons, hi, Bool.false_eq_true, ↓reduceIte, List.map_cons,
            List.sum_cons, zero_add]
          exact ih acc
  rw [snocWire_last, hfold (List.finRange t) true]
  have hsum : ((List.finRange t).map fun i => if H i then boolToZ2 (w i) else 0).sum =
      ∑ i : Fin t, if H i then boolToZ2 (w i) else 0 := by
    have hnodup : ∀ (l : List (Fin t)), l.Nodup →
        (l.map fun i => if H i then boolToZ2 (w i) else 0).sum =
          ∑ i ∈ l.toFinset, if H i then boolToZ2 (w i) else 0 := by
      intro l
      induction l with
      | nil => intro _; simp
      | cons a l ih =>
          intro hnd
          rw [List.nodup_cons] at hnd
          rw [List.map_cons, List.sum_cons, List.toFinset_cons,
            Finset.sum_insert (by simpa using hnd.1), ih hnd.2]
    rw [hnodup (List.finRange t) (List.nodup_finRange t)]
    congr 1
    ext i
    simp
  rw [hsum]
  have h1 : boolToZ2 true = 1 := rfl
  rw [h1]
  generalize (∑ i : Fin t, if H i then boolToZ2 (w i) else 0) = s
  fin_cases s <;> decide

/-- **Sharpness / Dead-Route C1 Theorem:** Any codimension-`d` linear subspace indicator on `t`
bits is computable by a `SignCircuitCut.Decider t` with `changeCount ≤ d`. -/
theorem linear_subspace_indicator_decider (t d : ℕ) (H : Fin d → Fin t → Bool) :
    ∃ D : Decider t, D.changeCount ≤ d ∧
      ∀ w : Fin t → Bool,
        D.eval w = decide (∀ j : Fin d, (∑ i : Fin t, if H j i then boolToZ2 (w i) else 0) = 0) := by
  induction d with
  | zero =>
      refine ⟨⟨t, .nil t, .inl true⟩, by simp [Decider.changeCount, Prog.changeCount], fun w => ?_⟩
      simp [Decider.eval]
  | succ d ih =>
      obtain ⟨D0, hcc0, hD0⟩ := ih (fun j => H j.castSucc)
      obtain ⟨M1, P1, out1, hcc1, hout1⟩ := affineCheckProg t (H (Fin.last d))
      let emb : Fin t → Fin D0.totalWires := fun i => ⟨i.val, Nat.lt_of_lt_of_le i.isLt D0.prog.le⟩
      obtain ⟨M2, Q1, φ1, hccQ1, hφ1⟩ := embedProg P1 emb
      have hQ1_cc : Q1.changeCount = 0 := hccQ1.trans hcc1
      have hQ1_eval : ∀ w : Fin t → Bool,
          evalProg (D0.prog.trans Q1) w (φ1 out1) =
            decide ((∑ i : Fin t, if H (Fin.last d) i then boolToZ2 (w i) else 0) = 0) := by
        intro w
        rw [evalProg_trans, hφ1]
        have hcomp : evalProg D0.prog w ∘ emb = w := by
          funext i
          exact evalProg_prefix D0.prog w i
        rw [hcomp, hout1]
      cases hout0 : D0.out with
      | inl c =>
          cases c
          · refine ⟨⟨t, .nil t, .inl false⟩, by simp [Decider.changeCount, Prog.changeCount], fun w => ?_⟩
            have h0 := hD0 w
            simp only [Decider.eval, hout0] at h0
            have hnot : ¬ (∀ j : Fin (d + 1), (∑ i : Fin t, if H j i then boolToZ2 (w i) else 0) = 0) := by
              intro hall
              have : decide (∀ j : Fin d, (∑ i : Fin t, if H j.castSucc i then boolToZ2 (w i) else 0) = 0) = true :=
                decide_eq_true fun j => hall j.castSucc
              rw [this] at h0
              exact Bool.noConfusion h0
            simp [Decider.eval, hnot]
          · refine ⟨⟨M2, D0.prog.trans Q1, .inr (φ1 out1)⟩, ?_, fun w => ?_⟩
            · simp only [Decider.changeCount, Prog.changeCount_trans, hQ1_cc, add_zero]
              exact Nat.le_succ_of_le hcc0
            · simp only [Decider.eval, hQ1_eval]
              have h0 := hD0 w
              simp only [Decider.eval, hout0] at h0
              have hprev : ∀ j : Fin d, (∑ i : Fin t, if H j.castSucc i then boolToZ2 (w i) else 0) = 0 :=
                of_decide_eq_true h0.symm
              refine decide_eq_decide.mpr ⟨fun hlast j => Fin.lastCases hlast hprev j, fun hall => hall (Fin.last d)⟩
      | inr idx0 =>
          let idx0' : Fin M2 := ⟨idx0.val, Nat.lt_of_lt_of_le idx0.isLt Q1.le⟩
          let Pfinal : Prog t (M2 + 1) := (D0.prog.trans Q1).trans (.cons (.change idx0' (φ1 out1)) (.nil (M2 + 1)))
          refine ⟨⟨M2 + 1, Pfinal, .inr (Fin.last M2)⟩, ?_, fun w => ?_⟩
          · simp only [Decider.changeCount, Pfinal, Prog.changeCount_trans, Prog.changeCount, hQ1_cc]
            dsimp only [Decider.changeCount] at hcc0
            omega
          · simp only [Decider.eval, Pfinal, evalProg_trans, evalProg, snocWire_last, evalGate]
            have hleft : evalProg Q1 (evalProg D0.prog w) idx0' = D0.eval w := by
              rw [evalProg_prefix Q1 (evalProg D0.prog w) idx0]
              simp [Decider.eval, hout0]
            have hright : evalProg Q1 (evalProg D0.prog w) (φ1 out1) =
                decide ((∑ i : Fin t, if H (Fin.last d) i then boolToZ2 (w i) else 0) = 0) := by
              rw [← evalProg_trans]; exact hQ1_eval w
            rw [hleft, hD0 w, hright]
            simp only [changeOp]
            by_cases h1 : ∀ j : Fin d, (∑ i : Fin t, if H j.castSucc i then boolToZ2 (w i) else 0) = 0 <;>
            by_cases h2 : (∑ i : Fin t, if H (Fin.last d) i then boolToZ2 (w i) else 0) = 0
            · rw [decide_eq_true h1, decide_eq_true h2, Bool.and_self]
              exact (decide_eq_true fun j => Fin.lastCases h2 h1 j).symm
            · rw [decide_eq_true h1, decide_eq_false h2, Bool.and_false]
              exact (decide_eq_false fun hall => h2 (hall (Fin.last d))).symm
            · rw [decide_eq_false h1, decide_eq_true h2, Bool.false_and]
              exact (decide_eq_false fun hall => h1 fun j => hall j.castSucc).symm
            · rw [decide_eq_false h1, decide_eq_false h2, Bool.false_and]
              exact (decide_eq_false fun hall => h2 (hall (Fin.last d))).symm

/-- Balanced binary AND-tree over `2^k` wire indices of depth `≤ d` and `depU = true`:
uses `2^k - 1` `.change` gates, `0` formula-only `.change` gates, and output depth `≤ d + k`. -/
theorem andTreeProg : ∀ (k : ℕ) {m : ℕ} (wires : Fin (2 ^ k) → Fin m) (wm : Fin m → WireMeta)
    (d : ℕ), (∀ i, (wm (wires i)).depU = true ∧ (wm (wires i)).depth ≤ d) →
    ∃ (M : ℕ) (P : Prog m M) (out : Fin M),
      P.changeCount = 2 ^ k - 1 ∧
      countFormulaChanges P wm = 0 ∧
      (runMeta P wm out).depU = true ∧
      (runMeta P wm out).depth ≤ d + k ∧
      ∀ w : Fin m → Bool, evalProg P w out = decide (∀ i : Fin (2 ^ k), w (wires i) = true)
  | 0, m, wires, wm, d, hmeta =>
      ⟨m, .nil m, wires ⟨0, by decide⟩, rfl, rfl, (hmeta _).1, by exact le_trans (hmeta _).2 (by omega), fun w => by
        simp only [evalProg]
        cases hw : w (wires ⟨0, by decide⟩)
        · exact (decide_eq_false fun h => by have := h ⟨0, by decide⟩; rw [hw] at this; exact Bool.noConfusion this).symm
        · exact (decide_eq_true fun i => by have hi : i = ⟨0, by decide⟩ := Fin.ext (by omega); rwa [hi]).symm⟩
  | k + 1, m, wires, wm, d, hmeta => by
      let wiresL : Fin (2 ^ k) → Fin m := fun i => wires ⟨i.val, by have := i.isLt; rw [Nat.pow_succ]; omega⟩
      let wiresR : Fin (2 ^ k) → Fin m := fun i => wires ⟨2 ^ k + i.val, by have := i.isLt; rw [Nat.pow_succ]; omega⟩
      have hmetaL : ∀ i, (wm (wiresL i)).depU = true ∧ (wm (wiresL i)).depth ≤ d := fun i => hmeta _
      obtain ⟨M1, PL, outL, hccL, hfcL, hdepL, hdL, hevalL⟩ := andTreeProg k wiresL wm d hmetaL
      let wm1 := runMeta PL wm
      let wiresR1 : Fin (2 ^ k) → Fin M1 := fun i => ⟨(wiresR i).val, Nat.lt_of_lt_of_le (wiresR i).isLt PL.le⟩
      have hmetaR1 : ∀ i, (wm1 (wiresR1 i)).depU = true ∧ (wm1 (wiresR1 i)).depth ≤ d := by
        intro i
        have hp : wm1 (wiresR1 i) = wm (wiresR i) := runMeta_prefix PL wm (wiresR i)
        rw [hp]
        exact hmeta _
      obtain ⟨M2, PR, outR, hccR, hfcR, hdepR, hdR, hevalR⟩ := andTreeProg k wiresR1 wm1 d hmetaR1
      let outL2 : Fin M2 := ⟨outL.val, Nat.lt_of_lt_of_le outL.isLt PR.le⟩
      let Pcomb : Prog m (M2 + 1) := (PL.trans PR).trans (.cons (.change outL2 outR) (.nil (M2 + 1)))
      refine ⟨M2 + 1, Pcomb, Fin.last M2, ?_, ?_, ?_, ?_, ?_⟩
      · simp only [Pcomb, Prog.changeCount_trans, Prog.changeCount, hccL, hccR]
        have hpos : 1 ≤ 2 ^ k := Nat.one_le_pow k 2 (by omega)
        rw [Nat.pow_succ]
        omega
      · simp only [Pcomb, countFormulaChanges_trans, countFormulaChanges, hfcL, zero_add]
        rw [show countFormulaChanges PR (runMeta PL wm) = 0 from hfcR, zero_add]
        have hL2 : runMeta PR (runMeta PL wm) outL2 = runMeta PL wm outL :=
          runMeta_prefix PR (runMeta PL wm) outL
        rw [runMeta_trans, hL2, hdepL]
        simp
      · simp only [Pcomb, runMeta_trans, runMeta, snocMeta_last, stepMeta]
        have hL2' : runMeta PR (runMeta PL wm) outL2 = runMeta PL wm outL :=
          runMeta_prefix PR (runMeta PL wm) outL
        rw [hL2', hdepL]
        by_cases ha : (!(runMeta PL wm outL).depA) = true
        · simp [ha]
        · by_cases hb : (!(runMeta PR (runMeta PL wm) outR).depA) = true <;> simp [ha, hb]
      · simp only [Pcomb, runMeta_trans, runMeta, snocMeta_last, stepMeta]
        have hL2' : runMeta PR (runMeta PL wm) outL2 = runMeta PL wm outL :=
          runMeta_prefix PR (runMeta PL wm) outL
        rw [hL2', hdepL]
        simp only [Bool.not_true, Bool.false_and, Bool.false_eq_true, ↓reduceIte]
        have hdL' : (runMeta PL wm outL).depth ≤ d + k := hdL
        have hdR' : (runMeta PR (runMeta PL wm) outR).depth ≤ d + k := hdR
        split_ifs <;> dsimp only <;> omega
      · intro w
        simp only [Pcomb, evalProg_trans, evalProg, snocWire_last, evalGate]
        have heL : evalProg PR (evalProg PL w) outL2 = evalProg PL w outL :=
          evalProg_prefix PR (evalProg PL w) outL
        rw [heL, hevalL w, hevalR (evalProg PL w)]
        have heR' : ∀ i : Fin (2 ^ k), evalProg PL w (wiresR1 i) = w (wiresR i) :=
          fun i => evalProg_prefix PL w (wiresR i)
        simp only [heR', changeOp]
        by_cases hL : ∀ i : Fin (2 ^ k), w (wiresL i) = true <;>
        by_cases hR : ∀ i : Fin (2 ^ k), w (wiresR i) = true
        · rw [decide_eq_true hL, decide_eq_true hR, Bool.and_self]
          refine (decide_eq_true fun i => ?_).symm
          by_cases hi : i.val < 2 ^ k
          · exact hL ⟨i.val, hi⟩
          · have hlt : i.val < 2 ^ k + 2 ^ k := by
              have h := i.isLt
              have hpow : 2 ^ (k + 1) = 2 ^ k + 2 ^ k := by rw [Nat.pow_succ]; omega
              omega
            have hsub : i.val - 2 ^ k < 2 ^ k := by omega
            have hbound : 2 ^ k + (i.val - 2 ^ k) < 2 ^ (k + 1) := by
              have hpow : 2 ^ (k + 1) = 2 ^ k + 2 ^ k := by rw [Nat.pow_succ]; omega
              omega
            have hidx : (⟨2 ^ k + (i.val - 2 ^ k), hbound⟩ : Fin (2 ^ (k + 1))) = i :=
              Fin.ext (by dsimp only; omega)
            simpa [wiresR, hidx] using hR ⟨i.val - 2 ^ k, hsub⟩
        · rw [decide_eq_true hL, decide_eq_false hR, Bool.and_false]
          exact (decide_eq_false fun hall => hR fun i => hall _).symm
        · rw [decide_eq_false hL, decide_eq_true hR, Bool.false_and]
          exact (decide_eq_false fun hall => hL fun i => hall _).symm
        · rw [decide_eq_false hL, decide_eq_false hR, Bool.false_and]
          exact (decide_eq_false fun hall => hL fun i => hall _).symm

/-- Standard split wiring of `2 * n` wires into `n` formula wires and `n` query wires. -/
def splitWireMap (n : ℕ) : Fin (2 * n) → Fin n ⊕ Option (Fin n) := fun i =>
  if h : i.val < n then Sum.inl ⟨i.val, h⟩
  else Sum.inr (some ⟨i.val - n, by omega⟩)

theorem eqBitsProg (n : ℕ) : ∀ (j : ℕ) (hj : j ≤ n),
    ∃ (M : ℕ) (P : Prog (2 * n) M) (eqWires : Fin j → Fin M),
      P.changeCount = 0 ∧
      countFormulaChanges P (initWiringMeta (splitWireMap n)) = 0 ∧
      (∀ i : Fin j,
        (runMeta P (initWiringMeta (splitWireMap n)) (eqWires i)).depU = true ∧
        (runMeta P (initWiringMeta (splitWireMap n)) (eqWires i)).depth = 0) ∧
      ∀ (a u : Fin n → Bool) (i : Fin j),
        evalProg P (applyWiring (splitWireMap n) a u) (eqWires i) =
          decide (a ⟨i.val, lt_of_lt_of_le i.isLt hj⟩ = u ⟨i.val, lt_of_lt_of_le i.isLt hj⟩)
  | 0, _ => ⟨2 * n, .nil _, Fin.elim0, rfl, rfl, fun i => Fin.elim0 i, fun _ _ i => Fin.elim0 i⟩
  | j + 1, hj => by
      obtain ⟨M0, P0, eqW0, hcc0, hfc0, hmeta0, heval0⟩ := eqBitsProg n j (Nat.le_of_succ_le hj)
      let idxA : Fin M0 := ⟨j, Nat.lt_of_lt_of_le (by omega : j < 2 * n) P0.le⟩
      let idxU : Fin M0 := ⟨n + j, Nat.lt_of_lt_of_le (by omega : n + j < 2 * n) P0.le⟩
      let Pstep : Prog M0 (M0 + 3) :=
        .cons (.const true)
          (.cons (.other idxA.castSucc idxU.castSucc)
            (.cons (.other (Fin.last M0).castSucc (Fin.last (M0 + 1))) (.nil (M0 + 3))))
      let P1 : Prog (2 * n) (M0 + 3) := P0.trans Pstep
      let eqW1 : Fin (j + 1) → Fin (M0 + 3) := fun i =>
        if h : i.val < j then ⟨(eqW0 ⟨i.val, h⟩).val, by have := (eqW0 ⟨i.val, h⟩).isLt; omega⟩
        else Fin.last (M0 + 2)
      refine ⟨M0 + 3, P1, eqW1, ?_, ?_, ?_, ?_⟩
      · simp [P1, Pstep, Prog.changeCount_trans, Prog.changeCount, hcc0]
      · simp [P1, Pstep, countFormulaChanges_trans, countFormulaChanges, hfc0]
      · intro i
        by_cases hi : i.val < j
        · simp only [eqW1, hi, ↓reduceDIte, P1, runMeta_trans]
          have hpre : runMeta Pstep (runMeta P0 (initWiringMeta (splitWireMap n)))
              ⟨(eqW0 ⟨i.val, hi⟩).val, by have := (eqW0 ⟨i.val, hi⟩).isLt; omega⟩ =
              runMeta P0 (initWiringMeta (splitWireMap n)) (eqW0 ⟨i.val, hi⟩) :=
            runMeta_prefix Pstep _ (eqW0 ⟨i.val, hi⟩)
          rw [hpre]
          exact hmeta0 ⟨i.val, hi⟩
        · simp only [eqW1, hi, ↓reduceDIte, P1, Pstep, runMeta_trans, runMeta, snocMeta_last,
            snocMeta_castSucc, stepMeta]
          have hA : runMeta P0 (initWiringMeta (splitWireMap n)) idxA =
              initWiringMeta (splitWireMap n) ⟨j, by omega⟩ :=
            runMeta_prefix P0 _ ⟨j, by omega⟩
          have hU : runMeta P0 (initWiringMeta (splitWireMap n)) idxU =
              initWiringMeta (splitWireMap n) ⟨n + j, by omega⟩ :=
            runMeta_prefix P0 _ ⟨n + j, by omega⟩
          rw [hA, hU]
          have h1 : (splitWireMap n ⟨j, by omega⟩) = Sum.inl ⟨j, by omega⟩ := by
            simp [splitWireMap, show j < n by omega]
          have h2 : (splitWireMap n ⟨n + j, by omega⟩) = Sum.inr (some ⟨j, by omega⟩) := by
            simp [splitWireMap, show ¬ (n + j < n) by omega]
          simp [initWiringMeta, h1, h2]
      · intro a u i
        by_cases hi : i.val < j
        · simp only [eqW1, hi, ↓reduceDIte, P1, evalProg_trans]
          have hpre : evalProg Pstep (evalProg P0 (applyWiring (splitWireMap n) a u))
              ⟨(eqW0 ⟨i.val, hi⟩).val, by have := (eqW0 ⟨i.val, hi⟩).isLt; omega⟩ =
              evalProg P0 (applyWiring (splitWireMap n) a u) (eqW0 ⟨i.val, hi⟩) :=
            evalProg_prefix Pstep _ (eqW0 ⟨i.val, hi⟩)
          rw [hpre]
          exact heval0 a u ⟨i.val, hi⟩
        · have hij : i.val = j := by have := i.isLt; omega
          simp only [eqW1, hi, ↓reduceDIte, P1, Pstep, evalProg_trans, evalProg, snocWire_last,
            snocWire_castSucc, evalGate]
          have hA : evalProg P0 (applyWiring (splitWireMap n) a u) idxA =
              applyWiring (splitWireMap n) a u ⟨j, by omega⟩ :=
            evalProg_prefix P0 _ ⟨j, by omega⟩
          have hU : evalProg P0 (applyWiring (splitWireMap n) a u) idxU =
              applyWiring (splitWireMap n) a u ⟨n + j, by omega⟩ :=
            evalProg_prefix P0 _ ⟨n + j, by omega⟩
          rw [hA, hU]
          have h1 : (splitWireMap n ⟨j, by omega⟩) = Sum.inl ⟨j, by omega⟩ := by
            simp [splitWireMap, show j < n by omega]
          have h2 : (splitWireMap n ⟨n + j, by omega⟩) = Sum.inr (some ⟨j, by omega⟩) := by
            simp [splitWireMap, show ¬ (n + j < n) by omega]
          simp only [applyWiring, h1, h2]
          have hfin : (⟨i.val, lt_of_lt_of_le i.isLt hj⟩ : Fin n) = ⟨j, by omega⟩ := Fin.ext hij
          rw [hfin]
          cases a ⟨j, by omega⟩ <;> cases u ⟨j, by omega⟩ <;> decide

/-- **Tightness Witness at Depth `log₂ n`:** For every `k : ℕ` (`n = 2^k`), the full-rank
`2^n × 2^n` identity matrix `(a, u) ↦ decide (a = u)` is computable by a `SignCircuitCut.Decider (2 * 2^k)`
with `deciderFormulaChangeCount = 0`, `changeCount = 2^k - 1`, and `deciderMixDepth ≤ k`. -/
theorem tightness_identity_decider_depth_log (k : ℕ) :
    ∃ D : Decider (2 * 2 ^ k),
      deciderFormulaChangeCount (splitWireMap (2 ^ k)) D = 0 ∧
      D.changeCount = 2 ^ k - 1 ∧
      deciderMixDepth (splitWireMap (2 ^ k)) D ≤ k ∧
      ∀ a u : Fin (2 ^ k) → Bool,
        D.eval (applyWiring (splitWireMap (2 ^ k)) a u) = decide (a = u) := by
  let n := 2 ^ k
  obtain ⟨M0, P0, eqW, hcc0, hfc0, hmeta0, heval0⟩ := eqBitsProg n n le_rfl
  let wm0 := runMeta P0 (initWiringMeta (splitWireMap n))
  have hmeta0' : ∀ i : Fin n, (wm0 (eqW i)).depU = true ∧ (wm0 (eqW i)).depth ≤ 0 := fun i =>
    ⟨(hmeta0 i).1, by rw [(hmeta0 i).2]⟩
  obtain ⟨M1, Ptree, outT, hccT, hfcT, _, hdT, hevalT⟩ := andTreeProg k eqW wm0 0 hmeta0'
  refine ⟨⟨M1, P0.trans Ptree, .inr outT⟩, ?_, ?_, ?_, ?_⟩
  · simp only [deciderFormulaChangeCount, countFormulaChanges_trans]
    rw [hfc0, show countFormulaChanges Ptree (runMeta P0 (initWiringMeta (splitWireMap (2 ^ k)))) = 0 from hfcT]
  · simp [Decider.changeCount, Prog.changeCount_trans, hcc0, hccT]
  · simp only [deciderMixDepth, runMeta_trans]
    exact le_trans hdT (by omega)
  · intro a u
    simp only [Decider.eval, evalProg_trans, hevalT]
    have heq : ∀ i : Fin (2 ^ k), evalProg P0 (applyWiring (splitWireMap (2 ^ k)) a u) (eqW i) = decide (a i = u i) :=
      fun i => heval0 a u i
    simp only [heq]
    refine decide_eq_decide.mpr ⟨fun h => funext fun i => of_decide_eq_true (h i), fun h i => decide_eq_true (congrFun h i)⟩

end ObeliskPvsNP.Cycle3

/-! ## Axiom Audit -/
#print axioms ObeliskPvsNP.Cycle3.subsetMat_sq_eq_one
#print axioms ObeliskPvsNP.Cycle3.subsetMat_rows_span_top
#print axioms ObeliskPvsNP.Cycle3.finrank_ge_of_subsetMat_rows
#print axioms ObeliskPvsNP.Cycle3.finrank_ge_of_jXorSubsetMat_rows
#print axioms ObeliskPvsNP.Cycle3.eval_S_queryEmbed_uniqueInst
#print axioms ObeliskPvsNP.Cycle3.eval_L_queryEmbed_uniqueInst
#print axioms ObeliskPvsNP.Cycle3.cardE_queryEmbed_uniqueInst
#print axioms ObeliskPvsNP.Cycle3.eval_K_queryEmbed_uniqueInst
#print axioms ObeliskPvsNP.Cycle3.finrank_monomialSpan_le
#print axioms ObeliskPvsNP.Cycle3.decider_queryMixing_basis_and_span
#print axioms ObeliskPvsNP.Cycle3.eval_S_queryMixing_binom_lower_bound
#print axioms ObeliskPvsNP.Cycle3.eval_K_queryMixing_binom_lower_bound
#print axioms ObeliskPvsNP.Cycle3.sum_choose_le_pow
#print axioms ObeliskPvsNP.Cycle3.eval_S_queryMixing_pow_lower_bound
#print axioms ObeliskPvsNP.Cycle3.eval_K_queryMixing_pow_lower_bound
#print axioms ObeliskPvsNP.Cycle3.eval_S_no_poly_constant_queryMixing_depth
#print axioms ObeliskPvsNP.Cycle3.eval_K_no_poly_constant_queryMixing_depth
#print axioms ObeliskPvsNP.Cycle3.linear_subspace_indicator_decider
#print axioms ObeliskPvsNP.Cycle3.tightness_identity_decider_depth_log
