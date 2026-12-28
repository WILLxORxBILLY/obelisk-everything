import Comp3_CutsParityAndCopy
import Comp8_JointFluxAndSelfCalibration
import Comp13_MaximalUnifiedGeneralization

set_option autoImplicit false
set_option maxHeartbeats 800000

namespace Lane2.UniversalEvenDegSelfCalibration

open CutRecovery

/-!
# Universal Coupled `EvenDeg` + `C76` Complement-Twist Self-Calibration (`C14` / `Comp8` for all `(n, m)`)

Using the Obelisk fiber-constancy and witness-collision algorithm
(`Obelisk.recovery_iff_constant_on_fibres` / `Comp8.Recover` / `Comp13.universal_recovery_iff`),
we promote `Comp8`'s finite `(n = 4, 5)` results to an exact necessary-and-sufficient theorem
across **ALL `n ≥ 2` and `m ≥ 1`** on `Fin n` (both for fixed `m`-cut menus and for arbitrary
adaptive `m`-cut policies!):

> The coupled `EvenDeg` + `C76` complement-twist model `(t, g) ↦ maskGraph t g` on `Fin n`
> self-calibrates under an `m`-cut menu **if and only if** `n % 2 = 0 ∧ n < 2 ^ (m + 1)`.
-/

/-! ## Section 1: Vertex Degree, Complement Degree Identity, & Odd-`n` Failure -/

/-- Vertex degree in `CutRecovery.Graph V`. -/
def deg {V : Type} [Fintype V] (g : Graph V) (v : V) : ℕ :=
  (Finset.univ.filter (fun u => g.val v u = true)).card

/-- Exact degree-complement sum: `deg g v + deg (complementGraph g) v = |V| - 1`. -/
theorem deg_add_deg_complement {V : Type} [Fintype V] [DecidableEq V]
    (g : Graph V) (v : V) :
    deg g v + deg (Comp8.complementGraph g) v = Fintype.card V - 1 := by
  let S : Finset V := Finset.univ.erase v
  have h1 : Finset.univ.filter (fun u => g.val v u = true) =
      S.filter (fun u => g.val v u = true) := by
    ext u
    by_cases huv : u = v
    · subst huv
      simp [S, g.property.1 u]
    · simp [S, huv]
  have h2 : Finset.univ.filter (fun u => (Comp8.complementGraph g).val v u = true) =
      S.filter (fun u => ¬ (g.val v u = true)) := by
    ext u
    by_cases huv : u = v
    · subst huv
      simp [S, Comp8.complementGraph]
    · have hvu : v ≠ u := fun e => huv e.symm
      simp [S, Comp8.complementGraph, huv, hvu]
  unfold deg
  rw [h1, h2]
  have hpart : (S.filter (fun u => g.val v u = true)).card +
      (S.filter (fun u => ¬ (g.val v u = true))).card = S.card := by
    rw [← Finset.card_union_of_disjoint]
    · congr 1
      ext u
      by_cases hp : g.val v u = true <;> simp [hp]
    · rw [Finset.disjoint_left]
      intro u hu1 hu2
      exact (Finset.mem_filter.mp hu2).2 (Finset.mem_filter.mp hu1).2
  rw [hpart]
  simp [S]

/-- For ANY odd `n`, `complementGraph` preserves `Comp3.EvenDeg`. -/
theorem evenDeg_complement_iff_of_odd {n : ℕ} (hodd : n % 2 = 1) (g : Graph (Fin n)) :
    Comp3.EvenDeg (Comp8.complementGraph g) ↔ Comp3.EvenDeg g := by
  constructor <;> intro h v
  · have hsum := deg_add_deg_complement g v
    simp only [Fintype.card_fin] at hsum
    have hc : deg (Comp8.complementGraph g) v % 2 = 0 := h v
    unfold deg at hsum hc
    omega
  · have hsum := deg_add_deg_complement g v
    simp only [Fintype.card_fin] at hsum
    have hg : deg g v % 2 = 0 := h v
    unfold deg at hsum hg
    omega

/-- For ANY odd `n`, `EvenDeg` fails self-calibration even given the ENTIRE masked graph
    (generalizing `Comp8.odd_n5_even_deg_not_self_calibrated` from `n = 5` to all odd `n`). -/
theorem odd_n_even_deg_not_self_calibrated {n : ℕ} (hodd : n % 2 = 1) :
    ¬ Comp8.Recover
      (fun w : Bool × {g : Graph (Fin n) // Comp3.EvenDeg g} => Comp8.maskGraph w.1 w.2.val) id := by
  rw [Comp8.self_calibrated_promise_iff_complement_disjoint]
  intro hdisj
  have hk : Comp3.EvenDeg (Comp8.complementGraph (empty : Graph (Fin n))) :=
    (evenDeg_complement_iff_of_odd hodd empty).mpr Comp3.empty_even
  exact hdisj empty (Comp8.complementGraph empty) Comp3.empty_even hk
    (Comp8.complementGraph_involutive empty).symm

/-- For ANY even `n ≥ 2` and `EvenDeg g`, `deg (maskGraph t g) v % 2 = if t then 1 else 0`. -/
theorem deg_maskGraph_mod_two_of_even {n : ℕ} (hn : 2 ≤ n) (heven : n % 2 = 0)
    (t : Bool) (g : Graph (Fin n)) (hg : Comp3.EvenDeg g) (v : Fin n) :
    deg (Comp8.maskGraph t g) v % 2 = if t then 1 else 0 := by
  cases t
  · simpa [Comp8.maskGraph, deg] using hg v
  · simp only [Comp8.maskGraph, ↓reduceIte]
    have hsum := deg_add_deg_complement g v
    simp only [Fintype.card_fin] at hsum
    have hgv : deg g v % 2 = 0 := hg v
    omega

/-! ## Section 2: Obelisk Self-Calibration Predicates (Menu & Recover Equivalence) -/

/-- State space of the coupled `C76` twist + `EvenDeg` promise model on `Fin n`. -/
abbrev EvenTwistState (n : ℕ) := Bool × {g : Graph (Fin n) // Comp3.EvenDeg g}

/-- An `m`-cut menu `cuts` self-calibrates `(twist, G)` across all `EvenDeg` graphs on `Fin n`
    when equal `m`-cut tables of `maskGraph t g` force equal twists and equal graphs. -/
def MenuSelfCalibrates (n m : ℕ) (cuts : Fin m → Fin n → Bool) : Prop :=
  ∀ (t₁ t₂ : Bool) (g₁ g₂ : Graph (Fin n)),
    Comp3.EvenDeg g₁ → Comp3.EvenDeg g₂ →
    table cuts (Comp8.maskGraph t₁ g₁) = table cuts (Comp8.maskGraph t₂ g₂) →
    t₁ = t₂ ∧ g₁ = g₂

/-- Obelisk Fiber-Constancy Equivalence: `Comp8.Recover` of `(t, g)` from `table cuts (maskGraph t g)`
    holds if and only if `MenuSelfCalibrates n m cuts`. -/
theorem recover_menu_iff_self_calibrates (n m : ℕ) (cuts : Fin m → Fin n → Bool) :
    Comp8.Recover
      (fun w : EvenTwistState n => table cuts (Comp8.maskGraph w.1 w.2.val)) id ↔
      MenuSelfCalibrates n m cuts := by
  unfold Comp8.Recover
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h t₁ t₂ g₁ g₂ hg₁ hg₂ htab
    have heq := h (t₁, ⟨g₁, hg₁⟩) (t₂, ⟨g₂, hg₂⟩) htab
    exact ⟨congrArg Prod.fst heq, congrArg (fun z => z.2.val) heq⟩
  · intro h w₁ w₂ htab
    rcases w₁ with ⟨t₁, g₁, hg₁⟩
    rcases w₂ with ⟨t₂, g₂, hg₂⟩
    obtain ⟨ht, hg⟩ := h t₁ t₂ g₁ g₂ hg₁ hg₂ htab
    exact Prod.ext ht (Subtype.ext hg)

/-! ## Section 3: Necessity — Odd `n` Fails and `n ≥ 2^(m + 1)` Always Fails -/

/-- Odd `n` fails `MenuSelfCalibrates` under EVERY `m`-cut menu `cuts`. -/
theorem not_self_calibrates_of_odd {n m : ℕ} (hodd : n % 2 = 1)
    (cuts : Fin m → Fin n → Bool) :
    ¬ MenuSelfCalibrates n m cuts := by
  intro hcal
  have hk : Comp3.EvenDeg (Comp8.complementGraph (empty : Graph (Fin n))) :=
    (evenDeg_complement_iff_of_odd hodd empty).mpr Comp3.empty_even
  have hmask : Comp8.maskGraph false (Comp8.complementGraph (empty : Graph (Fin n))) =
      Comp8.maskGraph true (empty : Graph (Fin n)) := rfl
  have ht := (hcal false true (Comp8.complementGraph empty) empty hk Comp3.empty_even
    (congrArg (table cuts) hmask)).1
  exact Bool.false_ne_true ht

/-- Explicit 4-cycle `a - c - b - d - a` on two pairs `{a, b}` and `{c, d}` (`EvenDeg` witness). -/
def fourCycle {V : Type} [DecidableEq V] (a b c d : V)
    (hab : a ≠ b) (hac : a ≠ c) (had : a ≠ d)
    (hbc : b ≠ c) (hbd : b ≠ d) (hcd : c ≠ d) : Graph V :=
  ⟨fun i j =>
    decide (((i = a ∨ i = b) ∧ (j = c ∨ j = d)) ∨
            ((i = c ∨ i = d) ∧ (j = a ∨ j = b))),
   by
     constructor
     · intro i
       simp only [decide_eq_false_iff_not]
       rintro (⟨rfl | rfl, rfl | rfl⟩ | ⟨rfl | rfl, rfl | rfl⟩)
       · exact hac rfl
       · exact had rfl
       · exact hbc rfl
       · exact hbd rfl
       · exact hac.symm rfl
       · exact hbc.symm rfl
       · exact had.symm rfl
       · exact hbd.symm rfl
     · intro i j
       have _ := hab; have _ := hcd
       apply decide_eq_decide.mpr
       tauto⟩

theorem fourCycle_even {V : Type} [Fintype V] [DecidableEq V] (a b c d : V)
    (hab : a ≠ b) (hac : a ≠ c) (had : a ≠ d)
    (hbc : b ≠ c) (hbd : b ≠ d) (hcd : c ≠ d) :
    Comp3.EvenDeg (fourCycle a b c d hab hac had hbc hbd hcd) := by
  intro v
  by_cases hvab : v = a ∨ v = b
  · have hs : Finset.univ.filter
        (fun u => (fourCycle a b c d hab hac had hbc hbd hcd).val v u = true) = {c, d} := by
      ext u
      simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_insert,
        Finset.mem_singleton, fourCycle, decide_eq_true_eq]
      rcases hvab with rfl | rfl <;>
        (constructor;
         · rintro (⟨_, h⟩ | ⟨h1 | h1, _⟩)
           · exact h
           · exact False.elim (by first | exact hac h1 | exact hbc h1)
           · exact False.elim (by first | exact had h1 | exact hbd h1)
         · intro h; exact Or.inl ⟨by tauto, h⟩)
    rw [hs, Finset.card_pair hcd]
  · by_cases hvcd : v = c ∨ v = d
    · have hs : Finset.univ.filter
          (fun u => (fourCycle a b c d hab hac had hbc hbd hcd).val v u = true) = {a, b} := by
        ext u
        simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_insert,
          Finset.mem_singleton, fourCycle, decide_eq_true_eq]
        rcases hvcd with rfl | rfl <;>
          (constructor;
           · rintro (⟨h1 | h1, _⟩ | ⟨_, h⟩)
             · exact False.elim (by first | exact hac.symm h1 | exact had.symm h1)
             · exact False.elim (by first | exact hbc.symm h1 | exact hbd.symm h1)
             · exact h
           · intro h; exact Or.inr ⟨by tauto, h⟩)
      rw [hs, Finset.card_pair hab]
    · have hs : Finset.univ.filter
          (fun u => (fourCycle a b c d hab hac had hbc hbd hcd).val v u = true) = ∅ := by
        ext u
        simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.notMem_empty,
          iff_false, fourCycle, decide_eq_true_eq]
        tauto
      rw [hs, Finset.card_empty]

/-- Intra-fiber graph of `cuts`: connects distinct vertices sharing the same cut signature. -/
def fiberPairGraph {n m : ℕ} (cuts : Fin m → Fin n → Bool) : Graph (Fin n) :=
  ⟨fun i j => decide (i ≠ j ∧ signature cuts i = signature cuts j),
   by
     constructor
     · intro i; simp
     · intro i j
       apply decide_eq_decide.mpr
       constructor <;> rintro ⟨h1, h2⟩ <;> exact ⟨h1.symm, h2.symm⟩⟩

theorem fiberPairGraph_across_eq_empty {n m : ℕ} (cuts : Fin m → Fin n → Bool) (k : Fin m) :
    across (cuts k) (fiberPairGraph cuts) = across (cuts k) (empty : Graph (Fin n)) := by
  funext i j
  by_cases hij : cuts k i = cuts k j
  · simp [across, hij]
  · have hsig : signature cuts i ≠ signature cuts j := fun e => hij (congrFun e k)
    simp [across, hij, fiberPairGraph, hsig, empty]

private lemma card_fin_eq_sum_fibers {n m : ℕ} (cuts : Fin m → Fin n → Bool) :
    n = ∑ s : Fin m → Bool, (Finset.univ.filter (fun v : Fin n => signature cuts v = s)).card := by
  have hbi : ((Finset.univ : Finset (Fin m → Bool)).biUnion
      (fun s => Finset.univ.filter (fun v : Fin n => signature cuts v = s))).card =
      ∑ s : Fin m → Bool, (Finset.univ.filter (fun v : Fin n => signature cuts v = s)).card := by
    apply Finset.card_biUnion
    intro s₁ _ s₂ _ hne
    dsimp only [Function.onFun]
    rw [Finset.disjoint_left]
    intro v hv₁ hv₂
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hv₁ hv₂
    exact hne (hv₁.symm.trans hv₂)
  have hall : (Finset.univ : Finset (Fin m → Bool)).biUnion
      (fun s => Finset.univ.filter (fun v : Fin n => signature cuts v = s)) =
      (Finset.univ : Finset (Fin n)) := by
    ext v
    simp
  rw [← hbi, hall, Finset.card_univ, Fintype.card_fin]

/-- Universal Zero-Transcript Collision Lemma for `n ≥ 2 ^ (m + 1)`:
    For ANY `m`-cut menu `cuts`, there exist two distinct `EvenDeg` twist-states `(t₁, g₁) ≠ (t₂, g₂)`
    where `maskGraph t₁ g₁ = empty` and every cut `cuts k` reads all-zero across `maskGraph t₂ g₂`
    (either via a 3-vertex single-fiber `EvenDeg` triangle or via `2^m` paired fibers of size 2
    whose complement `K_{2,...,2}` generalizes the `n = 4` 4-cycle). -/
theorem exists_zero_table_collision_of_ge_two_pow {n m : ℕ}
    (hge : 2 ^ (m + 1) ≤ n) (cuts : Fin m → Fin n → Bool) :
    ∃ (t₂ : Bool) (g₂ : Graph (Fin n)),
      Comp3.EvenDeg g₂ ∧
      (false ≠ t₂ ∨ (empty : Graph (Fin n)) ≠ g₂) ∧
      ∀ k : Fin m, across (cuts k) (Comp8.maskGraph t₂ g₂) = across (cuts k) (empty : Graph (Fin n)) := by
  let F : (Fin m → Bool) → Finset (Fin n) :=
    fun s => Finset.univ.filter (fun v : Fin n => signature cuts v = s)
  by_cases h3 : ∃ s : Fin m → Bool, 3 ≤ (F s).card
  · obtain ⟨s, hs3⟩ := h3
    obtain ⟨a, ha, b, hb, hab⟩ := Finset.one_lt_card.mp (by omega : 1 < (F s).card)
    have hsub : ((F s).erase a |>.erase b).Nonempty := by
      by_contra hem
      rw [Finset.not_nonempty_iff_eq_empty] at hem
      have hbin : b ∈ (F s).erase a := Finset.mem_erase.mpr ⟨hab.symm, hb⟩
      have hc1 := Finset.card_erase_add_one hbin
      have hc2 := Finset.card_erase_add_one ha
      rw [hem, Finset.card_empty] at hc1
      omega
    obtain ⟨c, hc⟩ := hsub
    have hcb : c ≠ b := (Finset.mem_erase.mp hc).1
    have hca : c ≠ a := (Finset.mem_erase.mp (Finset.mem_erase.mp hc).2).1
    have hcs : signature cuts c = s := (Finset.mem_filter.mp (Finset.mem_erase.mp (Finset.mem_erase.mp hc).2).2).2
    have has : signature cuts a = s := (Finset.mem_filter.mp ha).2
    have hbs : signature cuts b = s := (Finset.mem_filter.mp hb).2
    refine ⟨false, Comp3.triangle a b c hab hcb.symm hca.symm,
      Comp3.triangle_even a b c hab hcb.symm hca.symm,
      Or.inr (Comp3.triangle_ne_empty a b c hab hcb.symm hca.symm).symm, ?_⟩
    intro k
    simpa [Comp8.maskGraph] using Comp3.triangle_across_eq hab hcb.symm hca.symm
      (congrFun (has.trans hbs.symm) k) (congrFun (hbs.trans hcs.symm) k)
  · push Not at h3
    have hle2 : ∀ s : Fin m → Bool, (F s).card ≤ 2 := fun s => by
      have := h3 s; omega
    have hsum_n : n = ∑ s : Fin m → Bool, (F s).card := card_fin_eq_sum_fibers cuts
    have hconst2 : ∑ _s : Fin m → Bool, 2 = 2 ^ (m + 1) := by
      simp [pow_succ, mul_comm]
    have hsum_le : ∑ s : Fin m → Bool, (F s).card ≤ ∑ _s : Fin m → Bool, 2 :=
      Finset.sum_le_sum (fun s _ => hle2 s)
    have hn_eq : n = 2 ^ (m + 1) := by omega
    have hsum_eq : ∑ s : Fin m → Bool, (F s).card = ∑ _s : Fin m → Bool, 2 := by omega
    have hall2 : ∀ s : Fin m → Bool, (F s).card = 2 := by
      intro s
      exact (Finset.sum_eq_sum_iff_of_le (fun s' _ => hle2 s')).mp hsum_eq s (Finset.mem_univ s)
    let h := fiberPairGraph cuts
    have hdeg1 : ∀ v : Fin n, deg h v = 1 := by
      intro v
      have hfilt : Finset.univ.filter (fun u => h.val v u = true) =
          (F (signature cuts v)).erase v := by
        ext u
        simp only [h, fiberPairGraph, F, Finset.mem_filter, Finset.mem_univ, true_and,
          Finset.mem_erase, decide_eq_true_eq]
        constructor
        · rintro ⟨hvu, hs⟩; exact ⟨hvu.symm, hs.symm⟩
        · rintro ⟨huv, hs⟩; exact ⟨huv.symm, hs.symm⟩
      unfold deg
      rw [hfilt]
      have hv_mem : v ∈ F (signature cuts v) := by simp [F]
      have hcard_er := Finset.card_erase_add_one hv_mem
      have hc2 := hall2 (signature cuts v)
      omega
    let g₂ := Comp8.complementGraph h
    have heven_g2 : Comp3.EvenDeg g₂ := by
      intro v
      have hadd := deg_add_deg_complement h v
      simp only [Fintype.card_fin, hdeg1 v] at hadd
      have hpow_even : n = 2 * 2 ^ m := by rw [hn_eq, pow_succ, mul_comm]
      have hpow_pos : 1 ≤ 2 ^ m := Nat.one_le_two_pow
      change deg (Comp8.complementGraph h) v % 2 = 0
      omega
    refine ⟨true, g₂, heven_g2, Or.inl Bool.false_ne_true, ?_⟩
    intro k
    simp only [Comp8.maskGraph, ↓reduceIte, g₂, Comp8.complementGraph_involutive]
    exact fiberPairGraph_across_eq_empty cuts k

/-- Every `m`-cut menu fails `MenuSelfCalibrates` whenever `n ≥ 2 ^ (m + 1)`. -/
theorem not_self_calibrates_of_ge_two_pow {n m : ℕ}
    (hge : 2 ^ (m + 1) ≤ n) (cuts : Fin m → Fin n → Bool) :
    ¬ MenuSelfCalibrates n m cuts := by
  intro hcal
  obtain ⟨t₂, g₂, hg₂, hdiff, hacross⟩ := exists_zero_table_collision_of_ge_two_pow hge cuts
  have htab : table cuts (Comp8.maskGraph false empty) = table cuts (Comp8.maskGraph t₂ g₂) := by
    funext k
    exact (hacross k).symm
  obtain ⟨ht, hg⟩ := hcal false t₂ empty g₂ Comp3.empty_even hg₂ htab
  rcases hdiff with hnt | hng
  · exact hnt ht
  · exact hng hg

/-! ## Section 4: Sufficiency — Explicit `m`-Cut Menu & Recovery for All Even `n < 2^(m + 1)` -/

/-- Canonical fiber address on `Fin n`: `0 ↦ 0` (singleton), `1 ↦ 1` (singleton),
    and `{2q, 2q + 1} ↦ q + 1` (pairs) for `q ≥ 1`. -/
def canonicalAddr {n : ℕ} (v : Fin n) : ℕ :=
  if v.val = 0 then 0 else v.val / 2 + 1

/-- Binary bit `j` of a natural number `x` via arithmetic division. -/
def bitAt (x j : ℕ) : Bool :=
  decide ((x / 2 ^ j) % 2 = 1)

/-- Explicit `m`-cut self-calibrating menu on `Fin n` for even `n < 2 ^ (m + 1)`. -/
def canonicalCuts (n m : ℕ) : Fin m → Fin n → Bool :=
  fun j v => bitAt (canonicalAddr v) j.val

private lemma nat_eq_of_lt_two_pow_bitAt :
    ∀ (m a b : ℕ), a < 2 ^ m → b < 2 ^ m →
      (∀ j : Fin m, bitAt a j.val = bitAt b j.val) → a = b
  | 0, a, b, ha, hb, _ => by
    simp only [pow_zero] at ha hb
    omega
  | m + 1, a, b, ha, hb, hbits => by
    have h0 := hbits ⟨0, Nat.zero_lt_succ m⟩
    simp only [bitAt, pow_zero, Nat.div_one, decide_eq_decide] at h0
    have hmod : a % 2 = b % 2 := by omega
    have hpow : 2 ^ (m + 1) = 2 * 2 ^ m := by rw [pow_succ, mul_comm]
    have ha2 : a / 2 < 2 ^ m := by omega
    have hb2 : b / 2 < 2 ^ m := by omega
    have hdiv : a / 2 = b / 2 := by
      apply nat_eq_of_lt_two_pow_bitAt m (a / 2) (b / 2) ha2 hb2
      intro j
      have hj := hbits ⟨j.val + 1, Nat.succ_lt_succ j.isLt⟩
      have hda : a / 2 / 2 ^ j.val = a / 2 ^ (j.val + 1) := by
        rw [Nat.div_div_eq_div_mul, pow_succ']
      have hdb : b / 2 / 2 ^ j.val = b / 2 ^ (j.val + 1) := by
        rw [Nat.div_div_eq_div_mul, pow_succ']
      simpa [bitAt, hda, hdb] using hj
    omega

private lemma canonicalAddr_lt_two_pow {n m : ℕ} (_hn : 2 ≤ n) (heven : n % 2 = 0)
    (hlt : n < 2 ^ (m + 1)) (v : Fin n) :
    canonicalAddr v < 2 ^ m := by
  have hpow : 2 ^ (m + 1) = 2 * 2 ^ m := by rw [pow_succ, mul_comm]
  have hpos : 1 ≤ 2 ^ m := Nat.one_le_two_pow
  have hv : v.val < n := v.isLt
  unfold canonicalAddr
  split_ifs <;> omega

private lemma canonicalAddr_zero_singleton {n : ℕ} (_hn : 2 ≤ n) (v : Fin n)
    (h : canonicalAddr v = canonicalAddr (⟨0, by omega⟩ : Fin n)) :
    v = ⟨0, by omega⟩ := by
  apply Fin.ext
  dsimp only [canonicalAddr] at h
  by_cases hv0 : v.val = 0
  · exact hv0
  · simp only [hv0, ↓reduceIte] at h
    omega

private lemma canonicalAddr_fiber_at_most_two {n : ℕ} {u w x : Fin n}
    (huw : u ≠ w) (h1 : canonicalAddr u = canonicalAddr w)
    (h2 : canonicalAddr x = canonicalAddr u) :
    x = u ∨ x = w := by
  have hval_ne : u.val ≠ w.val := fun e => huw (Fin.ext e)
  unfold canonicalAddr at h1 h2
  by_cases hu0 : u.val = 0
  · simp only [hu0, ↓reduceIte] at h1
    by_cases hw0 : w.val = 0
    · exact False.elim (hval_ne (hu0.trans hw0.symm))
    · simp only [hw0, ↓reduceIte] at h1
      omega
  · by_cases hw0 : w.val = 0
    · simp only [hu0, hw0, ↓reduceIte] at h1
      omega
    · by_cases hx0 : x.val = 0
      · simp only [hx0, hu0, ↓reduceIte] at h2
        omega
      · simp only [hu0, hw0, hx0, ↓reduceIte] at h1 h2
        have hor : x.val = u.val ∨ x.val = w.val := by omega
        rcases hor with hxu | hxw
        · exact Or.inl (Fin.ext hxu)
        · exact Or.inr (Fin.ext hxw)

private lemma deg_split_at {V : Type} [Fintype V] [DecidableEq V]
    (g : Graph V) (u w : V) :
    deg g u = (if g.val u w = true then 1 else 0) +
      ((Finset.univ.erase w).filter (fun x => g.val u x = true)).card := by
  unfold deg
  have huniv : (Finset.univ : Finset V) = insert w (Finset.univ.erase w) :=
    (Finset.insert_erase (Finset.mem_univ w)).symm
  conv_lhs => rw [huniv, Finset.filter_insert]
  split_ifs with hw
  · rw [Finset.card_insert_of_notMem (by simp), add_comm]
  · simp

/-- Constructive Self-Calibration Theorem:
    Whenever `2 ≤ n`, `n % 2 = 0`, and `n < 2 ^ (m + 1)`, `canonicalCuts n m` self-calibrates
    `(twist, G)` across all `EvenDeg` graphs on `Fin n`. -/
theorem canonicalCuts_self_calibrates {n m : ℕ}
    (hn : 2 ≤ n) (heven : n % 2 = 0) (hlt : n < 2 ^ (m + 1)) :
    MenuSelfCalibrates n m (canonicalCuts n m) := by
  intro t₁ t₂ g₁ g₂ hg₁ hg₂ htab
  let H₁ := Comp8.maskGraph t₁ g₁
  let H₂ := Comp8.maskGraph t₂ g₂
  have hcross_H : ∀ u w : Fin n, canonicalAddr u ≠ canonicalAddr w →
      H₁.val u w = H₂.val u w := by
    intro u w hne_addr
    obtain ⟨j, hj⟩ : ∃ j : Fin m, canonicalCuts n m j u ≠ canonicalCuts n m j w := by
      by_contra hall
      push Not at hall
      exact hne_addr (nat_eq_of_lt_two_pow_bitAt m (canonicalAddr u) (canonicalAddr w)
        (canonicalAddr_lt_two_pow hn heven hlt u)
        (canonicalAddr_lt_two_pow hn heven hlt w) hall)
    have hev := congrFun (congrFun (congrFun htab j) u) w
    simpa [table, across, H₁, H₂, hj] using hev
  let v₀ : Fin n := ⟨0, by omega⟩
  have hrow0 : ∀ u : Fin n, H₁.val v₀ u = H₂.val v₀ u := by
    intro u
    by_cases hu0 : u = v₀
    · subst hu0
      exact (H₁.property.1 v₀).trans (H₂.property.1 v₀).symm
    · apply hcross_H v₀ u
      intro heq
      exact hu0 (canonicalAddr_zero_singleton hn u heq.symm)
  have hdeg0 : deg H₁ v₀ = deg H₂ v₀ := by
    unfold deg
    congr 1
    ext u
    simp [hrow0 u]
  have ht_eq : t₁ = t₂ := by
    have hp1 := deg_maskGraph_mod_two_of_even hn heven t₁ g₁ hg₁ v₀
    have hp2 := deg_maskGraph_mod_two_of_even hn heven t₂ g₂ hg₂ v₀
    change deg H₁ v₀ % 2 = if t₁ then 1 else 0 at hp1
    change deg H₂ v₀ % 2 = if t₂ then 1 else 0 at hp2
    rw [hdeg0] at hp1
    have hif : (if t₁ then (1 : ℕ) else 0) = (if t₂ then 1 else 0) := hp1.symm.trans hp2
    cases t₁ <;> cases t₂ <;> simp at hif ⊢
  subst ht_eq
  refine ⟨rfl, ?_⟩
  have hcross_g : ∀ u w : Fin n, canonicalAddr u ≠ canonicalAddr w →
      g₁.val u w = g₂.val u w := by
    intro u w hne_addr
    have huw : u ≠ w := fun e => hne_addr (congrArg canonicalAddr e)
    have hH := hcross_H u w hne_addr
    cases t₁
    · simpa [H₁, H₂, Comp8.maskGraph] using hH
    · simp only [H₁, H₂, Comp8.maskGraph, ↓reduceIte, Comp8.complementGraph, huw] at hH
      cases hb1 : g₁.val u w <;> cases hb2 : g₂.val u w <;> simp [hb1, hb2] at hH ⊢
  apply Subtype.ext
  funext u w
  by_cases huw : u = w
  · subst huw
    exact (g₁.property.1 u).trans (g₂.property.1 u).symm
  · by_cases haddr : canonicalAddr u = canonicalAddr w
    · have herase_eq :
          ((Finset.univ.erase w).filter (fun x => g₁.val u x = true)) =
          ((Finset.univ.erase w).filter (fun x => g₂.val u x = true)) := by
        ext x
        simp only [Finset.mem_filter, Finset.mem_erase]
        by_cases hxw : x = w
        · simp [hxw]
        · by_cases hxu : x = u
          · subst hxu
            simp [g₁.property.1 x, g₂.property.1 x]
          · have hne_xa : canonicalAddr u ≠ canonicalAddr x := by
              intro heq_ux
              rcases canonicalAddr_fiber_at_most_two huw haddr heq_ux.symm with rfl | rfl
              · exact hxu rfl
              · exact hxw rfl
            simp [hxw, hcross_g u x hne_xa]
      have hd1 : deg g₁ u % 2 = 0 := hg₁ u
      have hd2 : deg g₂ u % 2 = 0 := hg₂ u
      rw [deg_split_at g₁ u w] at hd1
      rw [deg_split_at g₂ u w, ← herase_eq] at hd2
      cases hb1 : g₁.val u w <;> cases hb2 : g₂.val u w
      · rfl
      · simp only [hb1, hb2, Bool.false_eq_true, ↓reduceIte] at hd1 hd2
        omega
      · simp only [hb1, hb2, Bool.false_eq_true, ↓reduceIte] at hd1 hd2
        omega
      · rfl
    · exact hcross_g u w haddr

/-! ## Section 5: Master Universal `(n, m)` Iff Theorems (Menu, `Comp8.Recover`, & Adaptive) -/

/-- Master Universal `EvenDeg` + `C76` Self-Calibration Theorem (`C14` / `Comp8` for ALL `(n, m)`):
    For ALL `n ≥ 2` and `m ≥ 1`, an `m`-cut menu on `Fin n` self-calibrates `(twist, G)` across all
    `EvenDeg` graphs if and only if `n` is even and `n < 2 ^ (m + 1)`. -/
theorem universal_evendeg_self_calibration_iff (n m : ℕ) (hn : 2 ≤ n) (_hm : 1 ≤ m) :
    (∃ cuts : Fin m → Fin n → Bool, MenuSelfCalibrates n m cuts) ↔
      (n % 2 = 0 ∧ n < 2 ^ (m + 1)) := by
  constructor
  · rintro ⟨cuts, hcal⟩
    have heven : n % 2 = 0 := by
      by_contra hnot
      have hodd : n % 2 = 1 := by omega
      exact not_self_calibrates_of_odd hodd cuts hcal
    have hlt : n < 2 ^ (m + 1) := by
      by_contra hnot
      have hge : 2 ^ (m + 1) ≤ n := by omega
      exact not_self_calibrates_of_ge_two_pow hge cuts hcal
    exact ⟨heven, hlt⟩
  · rintro ⟨heven, hlt⟩
    exact ⟨canonicalCuts n m, canonicalCuts_self_calibrates hn heven hlt⟩

/-- Equivalent `Comp8.Recover` formulation of the Master Universal `(n, m)` Theorem. -/
theorem universal_evendeg_recover_iff (n m : ℕ) (hn : 2 ≤ n) (hm : 1 ≤ m) :
    (∃ cuts : Fin m → Fin n → Bool,
      Comp8.Recover (fun w : EvenTwistState n => table cuts (Comp8.maskGraph w.1 w.2.val)) id) ↔
      (n % 2 = 0 ∧ n < 2 ^ (m + 1)) := by
  simp_rw [recover_menu_iff_self_calibrates]
  exact universal_evendeg_self_calibration_iff n m hn hm

/-- Adaptive Self-Calibration Equivalence: even arbitrary adaptive `m`-cut policies
    `choose : Policy (V := Fin n) m` achieve exact coupled `(twist, EvenDeg)` recovery
    if and only if `n % 2 = 0 ∧ n < 2 ^ (m + 1)`! -/
theorem universal_evendeg_adaptive_self_calibration_iff (n m : ℕ) (hn : 2 ≤ n) (_hm : 1 ≤ m) :
    (∃ choose : Policy (V := Fin n) m,
      ∀ (t₁ t₂ : Bool) (g₁ g₂ : Graph (Fin n)),
        Comp3.EvenDeg g₁ → Comp3.EvenDeg g₂ →
        transcript (Comp8.maskGraph t₁ g₁) choose m (Nat.le_refl m) =
          transcript (Comp8.maskGraph t₂ g₂) choose m (Nat.le_refl m) →
        t₁ = t₂ ∧ g₁ = g₂) ↔
      (n % 2 = 0 ∧ n < 2 ^ (m + 1)) := by
  constructor
  · rintro ⟨choose, hadapt⟩
    have heven : n % 2 = 0 := by
      by_contra hnot
      have hodd : n % 2 = 1 := by omega
      have hk : Comp3.EvenDeg (Comp8.complementGraph (empty : Graph (Fin n))) :=
        (evenDeg_complement_iff_of_odd hodd empty).mpr Comp3.empty_even
      have ht := (hadapt false true (Comp8.complementGraph empty) empty hk Comp3.empty_even rfl).1
      exact Bool.false_ne_true ht
    have hlt : n < 2 ^ (m + 1) := by
      by_contra hnot
      have hge : 2 ^ (m + 1) ≤ n := by omega
      obtain ⟨t₂, g₂, hg₂, hdiff, hacross⟩ :=
        exists_zero_table_collision_of_ge_two_pow hge (zeroCuts choose)
      have htr : ∀ k (hk : k ≤ m),
          transcript (Comp8.maskGraph t₂ g₂) choose k hk = transcript empty choose k hk := by
        intro k
        induction k with
        | zero => intro _; rfl
        | succ k ih =>
          intro hk
          have hp := ih (by omega)
          simp only [transcript, hp]
          apply congrArg (fun z => (transcript empty choose k (by omega), z))
          exact hacross ⟨k, by omega⟩
      obtain ⟨ht, hg⟩ := hadapt false t₂ empty g₂ Comp3.empty_even hg₂
        (htr m (Nat.le_refl m)).symm
      rcases hdiff with hnt | hng
      · exact hnt ht
      · exact hng hg
    exact ⟨heven, hlt⟩
  · rintro ⟨heven, hlt⟩
    let cuts := canonicalCuts n m
    let choose : Policy (V := Fin n) m := fun k hk _ => cuts ⟨k, hk⟩
    have htr_to_tab : ∀ (H₁ H₂ : Graph (Fin n)) (k : ℕ) (hk : k ≤ m),
        transcript H₁ choose k hk = transcript H₂ choose k hk →
        ∀ (j : ℕ) (hj : j < k), across (cuts ⟨j, by omega⟩) H₁ = across (cuts ⟨j, by omega⟩) H₂ := by
      intro H₁ H₂ k
      induction k with
      | zero => intro _ _ _ hj; omega
      | succ k ih =>
        intro hk heq j hj
        simp only [transcript] at heq
        have hfst := congrArg Prod.fst heq
        have hsnd := congrArg Prod.snd heq
        by_cases hjk : j = k
        · subst hjk
          simpa [choose] using hsnd
        · exact ih (by omega) hfst j (by omega)
    refine ⟨choose, ?_⟩
    intro t₁ t₂ g₁ g₂ hg₁ hg₂ htr
    apply canonicalCuts_self_calibrates hn heven hlt t₁ t₂ g₁ g₂ hg₁ hg₂
    funext j
    exact htr_to_tab _ _ m (Nat.le_refl m) htr j.val j.isLt

/-- Concrete Instantiation Suite connecting directly to `Comp8` and beyond:
    - `(n = 4, m = 1)`: universal failure for EVERY 1-cut menu (strengthening `Comp8.n4_one_cut_pair_endpoint_collision`),
    - `(n = 4, m = 2)`: positive self-calibration (`Comp8.n4_two_cut_even_deg_self_calibrates`),
    - `(n = 5, m = 2)`: odd failure (`Comp8.odd_n5_even_deg_not_self_calibrated`),
    - `(n = 6, m = 2)`: positive 2-cut self-calibration on 6 vertices (`6 < 8`),
    - `(n = 8, m = 2)`: boundary failure (`8 ≥ 8`), repaired at `(n = 8, m = 3)` (`8 < 16`). -/
theorem comp8_and_higher_rung_instantiations :
    (¬ ∃ cuts : Fin 1 → Fin 4 → Bool, MenuSelfCalibrates 4 1 cuts) ∧
    (∃ cuts : Fin 2 → Fin 4 → Bool, MenuSelfCalibrates 4 2 cuts) ∧
    (¬ ∃ cuts : Fin 2 → Fin 5 → Bool, MenuSelfCalibrates 5 2 cuts) ∧
    (∃ cuts : Fin 2 → Fin 6 → Bool, MenuSelfCalibrates 6 2 cuts) ∧
    (¬ ∃ cuts : Fin 2 → Fin 8 → Bool, MenuSelfCalibrates 8 2 cuts) ∧
    (∃ cuts : Fin 3 → Fin 8 → Bool, MenuSelfCalibrates 8 3 cuts) := by
  rw [universal_evendeg_self_calibration_iff 4 1 (by decide) (by decide),
      universal_evendeg_self_calibration_iff 4 2 (by decide) (by decide),
      universal_evendeg_self_calibration_iff 5 2 (by decide) (by decide),
      universal_evendeg_self_calibration_iff 6 2 (by decide) (by decide),
      universal_evendeg_self_calibration_iff 8 2 (by decide) (by decide),
      universal_evendeg_self_calibration_iff 8 3 (by decide) (by decide)]
  decide

/-! ## Section 6: Explicit Computable `(twist, EvenDeg)` Decoder (Zero `Classical.choice`) -/

private def findSepCut {m : ℕ} (p : Fin m → Bool) : List (Fin m) → Option (Fin m)
  | [] => none
  | j :: js => if p j then some j else findSepCut p js

private lemma findSepCut_some {m : ℕ} {p : Fin m → Bool} :
    ∀ {L : List (Fin m)} {j : Fin m}, findSepCut p L = some j → p j = true
  | [], _, h => by simp [findSepCut] at h
  | j₀ :: js, j, h => by
    unfold findSepCut at h
    by_cases hp : p j₀ = true
    · simp only [hp, ↓reduceIte, Option.some.injEq] at h
      exact h ▸ hp
    · have hpf : p j₀ = false := Bool.eq_false_iff.mpr hp
      simp only [hpf, Bool.false_eq_true, ↓reduceIte] at h
      exact findSepCut_some h

private lemma findSepCut_none {m : ℕ} {p : Fin m → Bool} :
    ∀ {L : List (Fin m)}, findSepCut p L = none → ∀ j ∈ L, p j = false
  | [], _, j, hj => by simp at hj
  | j₀ :: js, h, j, hj => by
    unfold findSepCut at h
    by_cases hp : p j₀ = true
    · simp [hp] at h
    · have hpf : p j₀ = false := Bool.eq_false_iff.mpr hp
      simp only [hpf, Bool.false_eq_true, ↓reduceIte] at h
      rcases List.mem_cons.mp hj with rfl | hmem
      · exact hpf
      · exact findSepCut_none h j hmem

/-- Total symmetric cross-fiber reader for `canonicalCuts n m` from any raw table `tab`. -/
def readCanonicalCross {n m : ℕ} (tab : Fin m → Fin n → Fin n → Bool) (u w : Fin n) : Bool :=
  if u = w then false
  else match findSepCut
      (fun j => canonicalCuts n m j u != canonicalCuts n m j w) (List.finRange m) with
    | some j => tab j u w && tab j w u
    | none => false

private lemma readCanonicalCross_symm {n m : ℕ}
    (tab : Fin m → Fin n → Fin n → Bool) (u w : Fin n) :
    readCanonicalCross tab u w = readCanonicalCross tab w u := by
  by_cases huw : u = w
  · subst huw; rfl
  · have hwu : w ≠ u := fun e => huw e.symm
    have hpred : (fun j : Fin m => canonicalCuts n m j u != canonicalCuts n m j w) =
        (fun j : Fin m => canonicalCuts n m j w != canonicalCuts n m j u) := by
      funext j
      cases canonicalCuts n m j u <;> cases canonicalCuts n m j w <;> rfl
    simp only [readCanonicalCross, huw, hwu, ↓reduceIte, hpred]
    cases findSepCut (fun j => canonicalCuts n m j w != canonicalCuts n m j u) (List.finRange m)
    · rfl
    · exact Bool.and_comm _ _

private lemma readCanonicalCross_eq_of_addr_ne {n m : ℕ}
    (hn : 2 ≤ n) (heven : n % 2 = 0) (hlt : n < 2 ^ (m + 1))
    (H : Graph (Fin n)) {u w : Fin n} (hne_addr : canonicalAddr u ≠ canonicalAddr w) :
    readCanonicalCross (table (canonicalCuts n m) H) u w = H.val u w := by
  have huw : u ≠ w := fun e => hne_addr (congrArg canonicalAddr e)
  obtain ⟨j₀, hj₀⟩ : ∃ j : Fin m, canonicalCuts n m j u ≠ canonicalCuts n m j w := by
    by_contra hall
    push Not at hall
    exact hne_addr (nat_eq_of_lt_two_pow_bitAt m (canonicalAddr u) (canonicalAddr w)
      (canonicalAddr_lt_two_pow hn heven hlt u)
      (canonicalAddr_lt_two_pow hn heven hlt w) hall)
  have hj₀_true : (canonicalCuts n m j₀ u != canonicalCuts n m j₀ w) = true := by
    cases h1 : canonicalCuts n m j₀ u <;> cases h2 : canonicalCuts n m j₀ w <;> simp_all
  simp only [readCanonicalCross, huw, ↓reduceIte]
  cases hfind : findSepCut
      (fun j => canonicalCuts n m j u != canonicalCuts n m j w) (List.finRange m) with
  | none =>
    have hfalse := findSepCut_none hfind j₀ (List.mem_finRange j₀)
    exact False.elim (by rw [hj₀_true] at hfalse; cases hfalse)
  | some j =>
    have hsep : (canonicalCuts n m j u != canonicalCuts n m j w) = true := findSepCut_some hfind
    have hnej : canonicalCuts n m j u ≠ canonicalCuts n m j w := by
      intro heq; simp [heq] at hsep
    have hnej' : canonicalCuts n m j w ≠ canonicalCuts n m j u := hnej.symm
    simp [table, across, hnej, hnej', H.property.2 w u]

/-- Explicit computable twist decoder from vertex `0`'s observed degree parity. -/
def decodeCanonicalTwist {n m : ℕ} (hn : 2 ≤ n)
    (tab : Fin m → Fin n → Fin n → Bool) : Bool :=
  decide ((Finset.univ.filter
    (fun u : Fin n => readCanonicalCross tab ⟨0, by omega⟩ u = true)).card % 2 = 1)

/-- Untwisted cross-address edge reader. -/
def untwistCanonicalCross {n m : ℕ} (t_hat : Bool)
    (tab : Fin m → Fin n → Fin n → Bool) (u w : Fin n) : Bool :=
  if u = w then false
  else if t_hat then !(readCanonicalCross tab u w)
  else readCanonicalCross tab u w

private lemma untwistCanonicalCross_symm {n m : ℕ} (t_hat : Bool)
    (tab : Fin m → Fin n → Fin n → Bool) (u w : Fin n) :
    untwistCanonicalCross t_hat tab u w = untwistCanonicalCross t_hat tab w u := by
  by_cases huw : u = w
  · subst huw; rfl
  · have hwu : w ≠ u := fun e => huw e.symm
    simp [untwistCanonicalCross, huw, hwu, readCanonicalCross_symm tab u w]

/-- Explicit computable graph decoder for `canonicalCuts n m` (always irreflexive & symmetric!). -/
def decodeCanonicalGraph {n m : ℕ} (hn : 2 ≤ n)
    (tab : Fin m → Fin n → Fin n → Bool) : Graph (Fin n) :=
  let t_hat := decodeCanonicalTwist hn tab
  ⟨fun u w =>
    if u = w then false
    else if canonicalAddr u = canonicalAddr w then
      let p := min u w
      let q := max u w
      decide (((Finset.univ.erase q).filter
        (fun x : Fin n => untwistCanonicalCross t_hat tab p x = true)).card % 2 = 1)
    else untwistCanonicalCross t_hat tab u w,
   by
     constructor
     · intro u; simp
     · intro u w
       by_cases huw : u = w
       · subst huw; simp
       · have hwu : w ≠ u := fun e => huw e.symm
         by_cases haddr : canonicalAddr u = canonicalAddr w
         · have haddr' : canonicalAddr w = canonicalAddr u := haddr.symm
           dsimp only
           rw [ite_eq_right huw, ite_eq_right hwu, ite_eq_left haddr, ite_eq_left haddr',
             min_comm u w, max_comm u w]
         · have haddr' : canonicalAddr w ≠ canonicalAddr u := fun e => haddr e.symm
           dsimp only
           rw [ite_eq_right huw, ite_eq_right hwu, ite_eq_right haddr, ite_eq_right haddr']
           exact untwistCanonicalCross_symm _ tab u w⟩

/-- Full computable decoder `(twist, Graph (Fin n))` from `m`-cut table `tab`. -/
def decodeCanonicalState {n m : ℕ} (hn : 2 ≤ n)
    (tab : Fin m → Fin n → Fin n → Bool) : Bool × Graph (Fin n) :=
  (decodeCanonicalTwist hn tab, decodeCanonicalGraph hn tab)

/-- Constructive Left-Inverse Self-Calibration Theorem (zero `Classical.choice`!):
    For all even `n` with `2 ≤ n < 2 ^ (m + 1)`, `decodeCanonicalState` reconstructs `(t, g)`
    from `table (canonicalCuts n m) (maskGraph t g)` for every `t : Bool` and `EvenDeg` graph `g`. -/
theorem decodeCanonicalState_left_inverse {n m : ℕ}
    (hn : 2 ≤ n) (heven : n % 2 = 0) (hlt : n < 2 ^ (m + 1))
    (t : Bool) (g : Graph (Fin n)) (hg : Comp3.EvenDeg g) :
    decodeCanonicalState hn (table (canonicalCuts n m) (Comp8.maskGraph t g)) = (t, g) := by
  let H := Comp8.maskGraph t g
  let tab := table (canonicalCuts n m) H
  let v₀ : Fin n := ⟨0, by omega⟩
  have hfilt0 : Finset.univ.filter (fun u : Fin n => readCanonicalCross tab v₀ u = true) =
      Finset.univ.filter (fun u : Fin n => H.val v₀ u = true) := by
    ext u
    simp only [Finset.mem_filter, Finset.mem_univ, true_and]
    by_cases hu0 : u = v₀
    · subst hu0
      simp [readCanonicalCross, H.property.1 v₀]
    · have hne0 : canonicalAddr v₀ ≠ canonicalAddr u := fun e =>
        hu0 (canonicalAddr_zero_singleton hn u e.symm)
      rw [readCanonicalCross_eq_of_addr_ne hn heven hlt H hne0]
  have ht_dec : decodeCanonicalTwist hn tab = t := by
    unfold decodeCanonicalTwist
    change decide ((Finset.univ.filter (fun u : Fin n => readCanonicalCross tab v₀ u = true)).card % 2 = 1) = t
    rw [hfilt0]
    have hmod := deg_maskGraph_mod_two_of_even hn heven t g hg v₀
    change (Finset.univ.filter (fun u : Fin n => H.val v₀ u = true)).card % 2 =
      if t then 1 else 0 at hmod
    rw [hmod]
    cases t <;> rfl
  have huntwist : ∀ {u w : Fin n}, canonicalAddr u ≠ canonicalAddr w →
      untwistCanonicalCross t tab u w = g.val u w := by
    intro u w hne_addr
    have huw : u ≠ w := fun e => hne_addr (congrArg canonicalAddr e)
    have hrc : readCanonicalCross tab u w = H.val u w :=
      readCanonicalCross_eq_of_addr_ne hn heven hlt H hne_addr
    unfold untwistCanonicalCross
    simp only [huw, ↓reduceIte, hrc]
    cases t
    · rfl
    · simp [H, Comp8.maskGraph, Comp8.complementGraph, huw]
  have hpair_parity : ∀ (a b : Fin n), a ≠ b → canonicalAddr a = canonicalAddr b →
      decide (((Finset.univ.erase b).filter
        (fun x : Fin n => untwistCanonicalCross t tab a x = true)).card % 2 = 1) = g.val a b := by
    intro a b hab haddr_ab
    have hfilt_eq :
        (Finset.univ.erase b).filter (fun x : Fin n => untwistCanonicalCross t tab a x = true) =
        (Finset.univ.erase b).filter (fun x : Fin n => g.val a x = true) := by
      ext x
      simp only [Finset.mem_filter, Finset.mem_erase]
      by_cases hxb : x = b
      · simp [hxb]
      · by_cases hxa : x = a
        · rw [hxa]
          simp [untwistCanonicalCross, g.property.1 a]
        · have hne_ax : canonicalAddr a ≠ canonicalAddr x := by
            intro heq_ax
            rcases canonicalAddr_fiber_at_most_two hab haddr_ab heq_ax.symm with rfl | rfl
            · exact hxa rfl
            · exact hxb rfl
          simp [hxb, huntwist hne_ax]
    rw [hfilt_eq]
    have hdeg_a : deg g a % 2 = 0 := hg a
    rw [deg_split_at g a b] at hdeg_a
    cases hb_val : g.val a b
    · simp only [hb_val, Bool.false_eq_true, ↓reduceIte, zero_add] at hdeg_a
      exact decide_eq_false (by omega)
    · simp only [hb_val, ↓reduceIte] at hdeg_a
      exact decide_eq_true (by omega)
  apply Prod.ext ht_dec
  apply Subtype.ext
  funext u w
  change (if u = w then false
    else if canonicalAddr u = canonicalAddr w then
      let p := min u w
      let q := max u w
      decide (((Finset.univ.erase q).filter
        (fun x : Fin n => untwistCanonicalCross (decodeCanonicalTwist hn tab) tab p x = true)).card % 2 = 1)
    else untwistCanonicalCross (decodeCanonicalTwist hn tab) tab u w) = g.val u w
  rw [ht_dec]
  by_cases huw : u = w
  · subst huw
    simp [g.property.1 u]
  · simp only [huw, ↓reduceIte]
    by_cases haddr : canonicalAddr u = canonicalAddr w
    · simp only [haddr, ↓reduceIte]
      by_cases hle : u ≤ w
      · rw [min_eq_left hle, max_eq_right hle]
        exact hpair_parity u w huw haddr
      · have hle' : w ≤ u := le_of_not_ge hle
        rw [min_eq_right hle', max_eq_left hle']
        exact (hpair_parity w u (fun e => huw e.symm) haddr.symm).trans (g.property.2 w u)
    · simp only [haddr, ↓reduceIte]
      exact huntwist haddr

/-! ## Section 7: Exact Calibrated `EvenDeg` Iff (`n ≤ 2^(m+1)`), Minimum-Repair Price, & Assumption Stripping -/

/-- Calibrated (`t = false` fixed) `m`-cut recovery of `EvenDeg` graphs on `Fin n`. -/
def CalibratedEvenDegRecovers (n m : ℕ) (cuts : Fin m → Fin n → Bool) : Prop :=
  ∀ g₁ g₂ : Graph (Fin n), Comp3.EvenDeg g₁ → Comp3.EvenDeg g₂ →
    table cuts g₁ = table cuts g₂ → g₁ = g₂

/-- Paired `m`-cut menu `{0,1} ↦ 0, {2,3} ↦ 1, ...` achieving `n ≤ 2 ^ (m + 1)` when calibrated! -/
def pairedCuts (n m : ℕ) : Fin m → Fin n → Bool :=
  fun j v => bitAt (v.val / 2) j.val

theorem pairedCuts_calibrated_recovers {n m : ℕ} (hle : n ≤ 2 ^ (m + 1)) :
    CalibratedEvenDegRecovers n m (pairedCuts n m) := by
  intro g₁ g₂ hg₁ hg₂ htab
  have hpow : 2 ^ (m + 1) = 2 * 2 ^ m := by rw [pow_succ, mul_comm]
  have hcross : ∀ u w : Fin n, u.val / 2 ≠ w.val / 2 → g₁.val u w = g₂.val u w := by
    intro u w hne_div
    have hu_lt : u.val / 2 < 2 ^ m := by have := u.isLt; omega
    have hw_lt : w.val / 2 < 2 ^ m := by have := w.isLt; omega
    obtain ⟨j, hj⟩ : ∃ j : Fin m, pairedCuts n m j u ≠ pairedCuts n m j w := by
      by_contra hall
      push Not at hall
      exact hne_div (nat_eq_of_lt_two_pow_bitAt m (u.val / 2) (w.val / 2) hu_lt hw_lt hall)
    have hev := congrFun (congrFun (congrFun htab j) u) w
    simpa [table, across, hj] using hev
  apply Subtype.ext
  funext u w
  by_cases huw : u = w
  · subst huw
    exact (g₁.property.1 u).trans (g₂.property.1 u).symm
  · by_cases hdiv : u.val / 2 = w.val / 2
    · have herase_eq :
          ((Finset.univ.erase w).filter (fun x => g₁.val u x = true)) =
          ((Finset.univ.erase w).filter (fun x => g₂.val u x = true)) := by
        ext x
        simp only [Finset.mem_filter, Finset.mem_erase]
        by_cases hxw : x = w
        · simp [hxw]
        · by_cases hxu : x = u
          · subst hxu
            simp [g₁.property.1 x, g₂.property.1 x]
          · have hne_ux : u.val ≠ w.val := fun e => huw (Fin.ext e)
            have hne_xu : x.val ≠ u.val := fun e => hxu (Fin.ext e)
            have hne_xw : x.val ≠ w.val := fun e => hxw (Fin.ext e)
            have hdiv_ne : u.val / 2 ≠ x.val / 2 := by omega
            simp [hxw, hcross u x hdiv_ne]
      have hd1 : deg g₁ u % 2 = 0 := hg₁ u
      have hd2 : deg g₂ u % 2 = 0 := hg₂ u
      rw [deg_split_at g₁ u w] at hd1
      rw [deg_split_at g₂ u w, ← herase_eq] at hd2
      cases hb1 : g₁.val u w <;> cases hb2 : g₂.val u w
      · rfl
      · simp only [hb1, hb2, Bool.false_eq_true, ↓reduceIte] at hd1 hd2; omega
      · simp only [hb1, hb2, Bool.false_eq_true, ↓reduceIte] at hd1 hd2; omega
      · rfl
    · exact hcross u w hdiv

/-- Exact Calibrated `EvenDeg` Recovery Iff (composing `pairedCuts` with `Comp3.adaptive_parity_lower`):
    For ALL `n, m : ℕ`, an `m`-cut menu recovers all calibrated (`t = false`) `EvenDeg` graphs on
    `Fin n` if and only if `n ≤ 2 ^ (m + 1)`. -/
theorem calibrated_evendeg_recovery_iff (n m : ℕ) :
    (∃ cuts : Fin m → Fin n → Bool, CalibratedEvenDegRecovers n m cuts) ↔
      n ≤ 2 ^ (m + 1) := by
  constructor
  · rintro ⟨cuts, hrec⟩
    let choose : Policy (V := Fin n) m := fun k hk _ => cuts ⟨k, hk⟩
    have htr_to_tab : ∀ (H₁ H₂ : Graph (Fin n)) (k : ℕ) (hk : k ≤ m),
        transcript H₁ choose k hk = transcript H₂ choose k hk →
        ∀ (j : ℕ) (hj : j < k), across (cuts ⟨j, by omega⟩) H₁ = across (cuts ⟨j, by omega⟩) H₂ := by
      intro H₁ H₂ k
      induction k with
      | zero => intro _ _ _ hj; omega
      | succ k ih =>
        intro hk heq j hj
        simp only [transcript] at heq
        by_cases hjk : j = k
        · subst hjk
          simpa [choose] using congrArg Prod.snd heq
        · exact ih (by omega) (congrArg Prod.fst heq) j (by omega)
    have hadapt : ∀ g₁ g₂ : Graph (Fin n), Comp3.EvenDeg g₁ → Comp3.EvenDeg g₂ →
        transcript g₁ choose m (Nat.le_refl m) = transcript g₂ choose m (Nat.le_refl m) →
        g₁ = g₂ := by
      intro g₁ g₂ hg₁ hg₂ htr
      apply hrec g₁ g₂ hg₁ hg₂
      funext j
      exact htr_to_tab g₁ g₂ m (Nat.le_refl m) htr j.val j.isLt
    simpa using Comp3.adaptive_parity_lower choose hadapt
  · intro hle
    exact ⟨pairedCuts n m, pairedCuts_calibrated_recovers hle⟩

/-- Obelisk Exact Minimum-Repair Separation Theorem (Calibrated vs Uncalibrated `EvenDeg`):
    - At every power-of-two endpoint `n = 2 ^ (m + 1)` (`m ≥ 1`), calibrated `EvenDeg` recovery
      succeeds with `m` cuts, uncalibrated `(twist, EvenDeg)` fails with `m` cuts, and `m + 1` cuts
      is the exact minimum repair (`+1` calibration cut).
    - At every interior even `n` (`n % 2 = 0`, `2 ^ m < n < 2 ^ (m + 1)`, `m ≥ 2`), calibrated and
      uncalibrated recovery share the exact same minimum cut cost `m` (`+0` extra cuts). -/
theorem obelisk_self_calibration_minimum_repair_separation (m : ℕ) (hm : 1 ≤ m) :
    let n_end := 2 ^ (m + 1)
    ((∃ cuts : Fin m → Fin n_end → Bool, CalibratedEvenDegRecovers n_end m cuts) ∧
     (¬ ∃ cuts : Fin m → Fin n_end → Bool, MenuSelfCalibrates n_end m cuts) ∧
     (∃ cuts : Fin (m + 1) → Fin n_end → Bool, MenuSelfCalibrates n_end (m + 1) cuts)) ∧
    (∀ n : ℕ, 2 ≤ m → n % 2 = 0 → 2 ^ m < n → n < 2 ^ (m + 1) →
      (¬ ∃ cuts : Fin (m - 1) → Fin n → Bool, CalibratedEvenDegRecovers n (m - 1) cuts) ∧
      (∃ cuts : Fin m → Fin n → Bool, MenuSelfCalibrates n m cuts)) := by
  intro n_end
  have hn_end_ge2 : 2 ≤ n_end := by
    have : 2 ^ 2 ≤ 2 ^ (m + 1) := Nat.pow_le_pow_right (by decide) (by omega)
    omega
  have hn_end_even : n_end % 2 = 0 := by
    have : n_end = 2 * 2 ^ m := by dsimp [n_end]; rw [pow_succ, mul_comm]
    omega
  have hn_end_lt : n_end < 2 ^ ((m + 1) + 1) := by
    dsimp [n_end]
    exact Nat.pow_lt_pow_right (by decide) (Nat.lt_succ_self (m + 1))
  refine ⟨⟨(calibrated_evendeg_recovery_iff n_end m).mpr (le_refl n_end),
           fun h => by
             have := ((universal_evendeg_self_calibration_iff n_end m hn_end_ge2 hm).mp h).2
             omega,
           (universal_evendeg_self_calibration_iff n_end (m + 1) hn_end_ge2 (by omega)).mpr
             ⟨hn_end_even, hn_end_lt⟩⟩, ?_⟩
  intro n hm2 heven hgt hlt
  have hn2 : 2 ≤ n := by
    have : 1 ≤ 2 ^ m := Nat.one_le_two_pow
    omega
  have hpow_m : 2 ^ ((m - 1) + 1) = 2 ^ m := by congr 1; omega
  refine ⟨?_, (universal_evendeg_self_calibration_iff n m hn2 hm).mpr ⟨heven, hlt⟩⟩
  rw [calibrated_evendeg_recovery_iff, hpow_m]
  omega

/-- Obelisk 4-Step Assumption-Stripping Matrix (`CANON.md` §"Assumption stripping and collision loop"):
    Dropping ANY ONE of the three premises (`EvenDeg`, `n % 2 = 0`, `n < 2^(m + 1)`) admits an
    explicit admissible witness pair with identical observations and distinct `(twist, G)` targets. -/
theorem obelisk_evendeg_assumption_stripping :
    -- (1) Drop `EvenDeg` (keep `n % 2 = 0` and `n < 2^(m+1)`, even full graph access):
    (∀ n : ℕ, ∃ g₁ g₂ : Graph (Fin n),
      Comp8.maskGraph false g₁ = Comp8.maskGraph true g₂ ∧ (false, g₁) ≠ (true, g₂)) ∧
    -- (2) Drop `n % 2 = 0` (keep `EvenDeg` and `n < 2^(m+1)` for odd `n`, even full graph access):
    (∀ n : ℕ, n % 2 = 1 →
      ∃ g₁ g₂ : Graph (Fin n), Comp3.EvenDeg g₁ ∧ Comp3.EvenDeg g₂ ∧
        Comp8.maskGraph false g₁ = Comp8.maskGraph true g₂ ∧ (false, g₁) ≠ (true, g₂)) ∧
    -- (3) Drop `n < 2^(m + 1)` (keep `EvenDeg` and `n % 2 = 0` at `n = 2^(m + 1)`):
    (∀ m : ℕ, ∀ cuts : Fin m → Fin (2 ^ (m + 1)) → Bool,
      ∃ (t₂ : Bool) (g₂ : Graph (Fin (2 ^ (m + 1)))),
        Comp3.EvenDeg g₂ ∧ (false, (empty : Graph (Fin (2 ^ (m + 1))))) ≠ (t₂, g₂) ∧
        table cuts (Comp8.maskGraph false empty) = table cuts (Comp8.maskGraph t₂ g₂)) := by
  refine ⟨?_, ?_, ?_⟩
  · intro n
    exact ⟨empty, Comp8.complementGraph empty,
      (Comp8.complementGraph_involutive empty).symm, fun h => Bool.false_ne_true (congrArg Prod.fst h)⟩
  · intro n hodd
    refine ⟨Comp8.complementGraph empty, empty,
      (evenDeg_complement_iff_of_odd hodd empty).mpr Comp3.empty_even,
      Comp3.empty_even, rfl, fun h => Bool.false_ne_true (congrArg Prod.fst h)⟩
  · intro m cuts
    obtain ⟨t₂, g₂, hg₂, hdiff, hacross⟩ :=
      exists_zero_table_collision_of_ge_two_pow (le_refl (2 ^ (m + 1))) cuts
    refine ⟨t₂, g₂, hg₂, ?_, funext fun k => (hacross k).symm⟩
    intro heq
    rcases hdiff with hnt | hng
    · exact hnt (congrArg Prod.fst heq)
    · exact hng (congrArg Prod.snd heq)

/-! ## Section 8: Exact `EvenDeg` Graph-Restriction Equivalence (`{g // EvenDeg g} ≃ Graph (Fin n)`)
    via Handshaking Parity, & `Comp13.UniversalSystem` Continuation Obstruction -/

/-- Handshaking Degree-Sum Evenness Theorem on `Fin m`: `∑ v, deg g v` is always even. -/
theorem sum_deg_mod_two_eq_zero {m : ℕ} (g : Graph (Fin m)) :
    (∑ v : Fin m, deg g v) % 2 = 0 := by
  let U : Finset (Fin m × Fin m) :=
    Finset.univ.filter (fun p => p.1 < p.2 ∧ g.val p.1 p.2 = true)
  let L : Finset (Fin m × Fin m) :=
    Finset.univ.filter (fun p => p.2 < p.1 ∧ g.val p.1 p.2 = true)
  let All : Finset (Fin m × Fin m) :=
    Finset.univ.filter (fun p => g.val p.1 p.2 = true)
  have hUL_card : U.card = L.card := by
    apply Finset.card_bij (fun p _ => (p.2, p.1))
    · intro p hp
      rcases (Finset.mem_filter.mp hp).2 with ⟨hlt, hval⟩
      exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, hlt, (g.property.2 p.2 p.1).trans hval⟩
    · intro p₁ _ p₂ _ heq
      exact Prod.ext (congrArg Prod.snd heq) (congrArg Prod.fst heq)
    · intro q hq
      rcases (Finset.mem_filter.mp hq).2 with ⟨hlt, hval⟩
      refine ⟨(q.2, q.1), ?_, by ext <;> rfl⟩
      exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, hlt, (g.property.2 q.2 q.1).trans hval⟩
  have hAll_eq : U ∪ L = All := by
    ext p
    simp only [U, L, All, Finset.mem_union, Finset.mem_filter, Finset.mem_univ, true_and]
    constructor
    · rintro (⟨_, h⟩ | ⟨_, h⟩) <;> exact h
    · intro h
      have hne : p.1 ≠ p.2 := fun e => by
        rw [e, g.property.1 p.2] at h
        cases h
      rcases lt_or_gt_of_ne hne with hlt | hgt
      · exact Or.inl ⟨hlt, h⟩
      · exact Or.inr ⟨hgt, h⟩
  have hUL_disj : Disjoint U L := by
    rw [Finset.disjoint_left]
    intro p hpU hpL
    have h1 := (Finset.mem_filter.mp hpU).2.1
    have h2 := (Finset.mem_filter.mp hpL).2.1
    exact lt_asymm h1 h2
  have hAll_sum : All.card = ∑ v : Fin m, deg g v := by
    let row : Fin m → Finset (Fin m × Fin m) :=
      fun v => (Finset.univ.filter (fun u : Fin m => g.val v u = true)).map
        ⟨fun u => (v, u), fun _ _ h => congrArg Prod.snd h⟩
    have hbi : (Finset.univ : Finset (Fin m)).biUnion row = All := by
      ext ⟨v, u⟩
      simp only [row, All, Finset.mem_biUnion, Finset.mem_univ, true_and, Finset.mem_map,
        Finset.mem_filter]
      constructor
      · rintro ⟨a, b, hab, heq⟩
        change (a, b) = (v, u) at heq
        rcases Prod.mk.inj heq with ⟨rfl, rfl⟩
        exact hab
      · intro hvu
        exact ⟨v, u, hvu, rfl⟩
    have hdisj_row : ∀ v₁ ∈ (Finset.univ : Finset (Fin m)),
        ∀ v₂ ∈ (Finset.univ : Finset (Fin m)), v₁ ≠ v₂ → Disjoint (row v₁) (row v₂) := by
      intro v₁ _ v₂ _ hne
      rw [Finset.disjoint_left]
      intro p hp₁ hp₂
      rcases Finset.mem_map.mp hp₁ with ⟨_, _, e1⟩
      rcases Finset.mem_map.mp hp₂ with ⟨_, _, e2⟩
      exact hne ((congrArg Prod.fst e1).trans (congrArg Prod.fst e2).symm)
    rw [← hbi, Finset.card_biUnion hdisj_row]
    apply Finset.sum_congr rfl
    intro v _
    simp [row, deg]
  have h2 : ∑ v : Fin m, deg g v = U.card + U.card := by
    rw [← hAll_sum, ← hAll_eq, Finset.card_union_of_disjoint hUL_disj, ← hUL_card]
  omega

/-- Restrict a graph on `Fin (n + 1)` to its first `n` vertices. -/
def restrictGraph {n : ℕ} (g : Graph (Fin (n + 1))) : Graph (Fin n) :=
  ⟨fun i j => g.val i.castSucc j.castSucc,
   ⟨fun i => g.property.1 i.castSucc, fun i j => g.property.2 i.castSucc j.castSucc⟩⟩

/-- Extend any unconstrained graph `g₀ : Graph (Fin n)` uniquely to an `EvenDeg` graph on `Fin (n + 1)`. -/
def extendToEvenGraph {n : ℕ} (g₀ : Graph (Fin n)) : Graph (Fin (n + 1)) :=
  ⟨fun x y =>
    if hx : x.val < n then
      if hy : y.val < n then g₀.val ⟨x.val, hx⟩ ⟨y.val, hy⟩
      else decide (deg g₀ ⟨x.val, hx⟩ % 2 = 1)
    else
      if hy : y.val < n then decide (deg g₀ ⟨y.val, hy⟩ % 2 = 1)
      else false,
   by
     constructor
     · intro x
       by_cases hx : x.val < n
       · simp [hx, g₀.property.1 ⟨x.val, hx⟩]
       · simp [hx]
     · intro x y
       by_cases hx : x.val < n <;> by_cases hy : y.val < n
       · simp [hx, hy, g₀.property.2 ⟨x.val, hx⟩ ⟨y.val, hy⟩]
       · simp [hx, hy]
       · simp [hx, hy]
       · simp [hx, hy]⟩

private lemma deg_castSucc_split {n : ℕ} (h : Graph (Fin (n + 1))) (i : Fin n) :
    deg h i.castSucc =
      (if h.val i.castSucc (Fin.last n) = true then 1 else 0) +
      deg (restrictGraph h) i := by
  rw [deg_split_at h i.castSucc (Fin.last n)]
  congr 1
  unfold deg restrictGraph
  apply Finset.card_bij
    (fun (y : Fin (n + 1)) (hy : y ∈ (Finset.univ.erase (Fin.last n)).filter
      (fun u => h.val i.castSucc u = true)) =>
      (⟨y.val, by
        have hne : y ≠ Fin.last n := (Finset.mem_erase.mp (Finset.mem_filter.mp hy).1).1
        have hlt := y.isLt
        have hval_ne : y.val ≠ n := fun e => hne (Fin.ext e)
        omega⟩ : Fin n))
  · intro y hy
    have hval := (Finset.mem_filter.mp hy).2
    simp only [Finset.mem_filter, Finset.mem_univ, true_and]
    exact hval
  · intro y₁ _ y₂ _ heq
    exact Fin.ext (congrArg (fun z : Fin n => z.val) heq)
  · intro j hj
    have hval := (Finset.mem_filter.mp hj).2
    refine ⟨j.castSucc, Finset.mem_filter.mpr ⟨Finset.mem_erase.mpr ⟨?_, Finset.mem_univ _⟩, hval⟩,
      Fin.ext rfl⟩
    intro heq
    have := congrArg Fin.val heq
    simp only [Fin.val_castSucc, Fin.val_last] at this
    have := j.isLt
    omega

theorem extendToEvenGraph_evenDeg {n : ℕ} (g₀ : Graph (Fin n)) :
    Comp3.EvenDeg (extendToEvenGraph g₀) := by
  have hrestrict : restrictGraph (extendToEvenGraph g₀) = g₀ := by
    apply Subtype.ext
    funext i j
    simp [restrictGraph, extendToEvenGraph]
  have hfirst : ∀ i : Fin n, deg (extendToEvenGraph g₀) i.castSucc % 2 = 0 := by
    intro i
    rw [deg_castSucc_split (extendToEvenGraph g₀) i, hrestrict]
    have hval : (extendToEvenGraph g₀).val i.castSucc (Fin.last n) =
        decide (deg g₀ i % 2 = 1) := by
      simp [extendToEvenGraph, i.isLt]
    rw [hval]
    by_cases hodd : deg g₀ i % 2 = 1
    · rw [decide_eq_true hodd]; simp; omega
    · rw [decide_eq_false hodd]; simp; omega
  intro v
  by_cases hv : v.val < n
  · have hv_eq : v = (⟨v.val, hv⟩ : Fin n).castSucc := Fin.ext rfl
    rw [hv_eq]
    exact hfirst ⟨v.val, hv⟩
  · have hv_last : v = Fin.last n := by
      apply Fin.ext
      simp only [Fin.val_last]
      have := v.isLt
      omega
    rw [hv_last]
    have hsum_even := sum_deg_mod_two_eq_zero (extendToEvenGraph g₀)
    rw [Fin.sum_univ_castSucc] at hsum_even
    have hdvd_first : 2 ∣ ∑ i : Fin n, deg (extendToEvenGraph g₀) i.castSucc :=
      Finset.dvd_sum (fun i _ => Nat.dvd_of_mod_eq_zero (hfirst i))
    have hmod_first : (∑ i : Fin n, deg (extendToEvenGraph g₀) i.castSucc) % 2 = 0 :=
      Nat.mod_eq_zero_of_dvd hdvd_first
    change deg (extendToEvenGraph g₀) (Fin.last n) % 2 = 0
    omega

/-- Exact Constructive Equivalence `{g : Graph (Fin (n + 1)) // Comp3.EvenDeg g} ≃ Graph (Fin n)`:
    proves `|{g : Graph (Fin (n + 1)) // EvenDeg g}| = |Graph (Fin n)|` (`= 2^(n(n-1)/2)`). -/
def evenDegEquivGraphPred (n : ℕ) :
    {g : Graph (Fin (n + 1)) // Comp3.EvenDeg g} ≃ Graph (Fin n) where
  toFun g := restrictGraph g.val
  invFun g₀ := ⟨extendToEvenGraph g₀, extendToEvenGraph_evenDeg g₀⟩
  left_inv := by
    rintro ⟨g, hg⟩
    apply Subtype.ext
    apply Subtype.ext
    funext x y
    by_cases hx : x.val < n <;> by_cases hy : y.val < n
    · simp [extendToEvenGraph, restrictGraph, hx, hy]
    · have hy_last : y = Fin.last n := by
        apply Fin.ext; simp only [Fin.val_last]; have := y.isLt; omega
      have hx_cast : x = (⟨x.val, hx⟩ : Fin n).castSucc := Fin.ext rfl
      have hdeg := hg x
      change deg g x % 2 = 0 at hdeg
      rw [hx_cast, deg_castSucc_split g ⟨x.val, hx⟩] at hdeg
      have hlhs : (extendToEvenGraph (restrictGraph g)).val x y =
          decide (deg (restrictGraph g) ⟨x.val, hx⟩ % 2 = 1) := by
        simp [extendToEvenGraph, hx, hy]
      have hrhs : g.val x y = g.val (⟨x.val, hx⟩ : Fin n).castSucc (Fin.last n) := by
        rw [← hx_cast, ← hy_last]
      change (extendToEvenGraph (restrictGraph g)).val x y = g.val x y
      rw [hlhs, hrhs]
      cases hb : g.val (⟨x.val, hx⟩ : Fin n).castSucc (Fin.last n)
      · simp only [hb, Bool.false_eq_true, ↓reduceIte, zero_add] at hdeg
        exact decide_eq_false (by omega)
      · simp only [hb, ↓reduceIte] at hdeg
        exact decide_eq_true (by omega)
    · have hx_last : x = Fin.last n := by
        apply Fin.ext; simp only [Fin.val_last]; have := x.isLt; omega
      have hy_cast : y = (⟨y.val, hy⟩ : Fin n).castSucc := Fin.ext rfl
      have hdeg := hg y
      change deg g y % 2 = 0 at hdeg
      rw [hy_cast, deg_castSucc_split g ⟨y.val, hy⟩] at hdeg
      have hlhs : (extendToEvenGraph (restrictGraph g)).val x y =
          decide (deg (restrictGraph g) ⟨y.val, hy⟩ % 2 = 1) := by
        simp [extendToEvenGraph, hx, hy]
      have hrhs : g.val x y = g.val (⟨y.val, hy⟩ : Fin n).castSucc (Fin.last n) := by
        calc g.val x y = g.val (Fin.last n) (⟨y.val, hy⟩ : Fin n).castSucc := by rw [← hx_last, ← hy_cast]
          _ = g.val (⟨y.val, hy⟩ : Fin n).castSucc (Fin.last n) := g.property.2 _ _
      change (extendToEvenGraph (restrictGraph g)).val x y = g.val x y
      rw [hlhs, hrhs]
      cases hb : g.val (⟨y.val, hy⟩ : Fin n).castSucc (Fin.last n)
      · simp only [hb, Bool.false_eq_true, ↓reduceIte, zero_add] at hdeg
        exact decide_eq_false (by omega)
      · simp only [hb, ↓reduceIte] at hdeg
        exact decide_eq_true (by omega)
    · have hx_last : x = Fin.last n := by
        apply Fin.ext; simp only [Fin.val_last]; have := x.isLt; omega
      have hy_last : y = Fin.last n := by
        apply Fin.ext; simp only [Fin.val_last]; have := y.isLt; omega
      have hlhs : (extendToEvenGraph (restrictGraph g)).val x y = false := by
        simp [extendToEvenGraph, hx, hy]
      change (extendToEvenGraph (restrictGraph g)).val x y = g.val x y
      rw [hlhs, hx_last, hy_last, g.property.1 (Fin.last n)]
  right_inv := by
    intro g₀
    apply Subtype.ext
    funext i j
    simp [restrictGraph, extendToEvenGraph]

/-- Composing with `Comp13.UniversalSystem` (`Comp13.universal_continuation_obstruction`):
    Under the `C76` twist-flip continuation `step () (t, g) = (!t, g)`, whenever `n` is odd, NO
    decoder on ANY `m`-cut observation space can predict the post-continuation twist bit! -/
theorem odd_n_c76_continuation_obstruction {n m : ℕ} (hodd : n % 2 = 1)
    (cuts : Fin m → Fin n → Bool) :
    let S : Comp13.UniversalSystem (EvenTwistState n) (Fin m → Fin n → Fin n → Bool) Bool Unit :=
      { record := fun w => table cuts (Comp8.maskGraph w.1 w.2.val)
        target := fun w => w.1
        step := fun _ w => (!w.1, w.2) }
    ∃ a : Unit, ¬ ∃ d : (Fin m → Fin n → Fin n → Bool) → Bool,
      ∀ h : EvenTwistState n, d (S.record h) = S.target (S.step a h) := by
  intro S
  apply Comp13.universal_continuation_obstruction S
  have hk : Comp3.EvenDeg (Comp8.complementGraph (empty : Graph (Fin n))) :=
    (evenDeg_complement_iff_of_odd hodd empty).mpr Comp3.empty_even
  refine ⟨(), (false, ⟨Comp8.complementGraph empty, hk⟩), (true, ⟨empty, Comp3.empty_even⟩), rfl, ?_⟩
  simp [S]

/-! ## Section 9: Level-4 Obelisk Complete 1-Bit Raw-Edge Anchor Self-Calibration Iff (`n ≤ 2^(m+1)`) &
    Explicit Computable Paired / Odd-Anchored Decoders -/

/-- Total symmetric cross-fiber reader for `pairedCuts n m` from any raw table `tab`. -/
def readPairedCross {n m : ℕ} (tab : Fin m → Fin n → Fin n → Bool) (u w : Fin n) : Bool :=
  if u = w then false
  else match findSepCut
      (fun j => pairedCuts n m j u != pairedCuts n m j w) (List.finRange m) with
    | some j => tab j u w && tab j w u
    | none => false

private lemma readPairedCross_symm {n m : ℕ}
    (tab : Fin m → Fin n → Fin n → Bool) (u w : Fin n) :
    readPairedCross tab u w = readPairedCross tab w u := by
  by_cases huw : u = w
  · subst huw; rfl
  · have hwu : w ≠ u := fun e => huw e.symm
    have hpred : (fun j : Fin m => pairedCuts n m j u != pairedCuts n m j w) =
        (fun j : Fin m => pairedCuts n m j w != pairedCuts n m j u) := by
      funext j
      cases pairedCuts n m j u <;> cases pairedCuts n m j w <;> rfl
    simp only [readPairedCross, huw, hwu, ↓reduceIte, hpred]
    cases findSepCut (fun j => pairedCuts n m j w != pairedCuts n m j u) (List.finRange m)
    · rfl
    · exact Bool.and_comm _ _

private lemma readPairedCross_eq_of_div_ne {n m : ℕ} (hle : n ≤ 2 ^ (m + 1))
    (H : Graph (Fin n)) {u w : Fin n} (hne_div : u.val / 2 ≠ w.val / 2) :
    readPairedCross (table (pairedCuts n m) H) u w = H.val u w := by
  have huw : u ≠ w := fun e => hne_div (congrArg (fun z : Fin n => z.val / 2) e)
  have hpow : 2 ^ (m + 1) = 2 * 2 ^ m := by rw [pow_succ, mul_comm]
  have hu_lt : u.val / 2 < 2 ^ m := by have := u.isLt; omega
  have hw_lt : w.val / 2 < 2 ^ m := by have := w.isLt; omega
  obtain ⟨j₀, hj₀⟩ : ∃ j : Fin m, pairedCuts n m j u ≠ pairedCuts n m j w := by
    by_contra hall
    push Not at hall
    exact hne_div (nat_eq_of_lt_two_pow_bitAt m (u.val / 2) (w.val / 2) hu_lt hw_lt hall)
  have hj₀_true : (pairedCuts n m j₀ u != pairedCuts n m j₀ w) = true := by
    cases h1 : pairedCuts n m j₀ u <;> cases h2 : pairedCuts n m j₀ w <;> simp_all
  simp only [readPairedCross, huw, ↓reduceIte]
  cases hfind : findSepCut
      (fun j => pairedCuts n m j u != pairedCuts n m j w) (List.finRange m) with
  | none =>
    have hfalse := findSepCut_none hfind j₀ (List.mem_finRange j₀)
    exact False.elim (by rw [hj₀_true] at hfalse; cases hfalse)
  | some j =>
    have hsep : (pairedCuts n m j u != pairedCuts n m j w) = true := findSepCut_some hfind
    have hnej : pairedCuts n m j u ≠ pairedCuts n m j w := by
      intro heq; simp [heq] at hsep
    have hnej' : pairedCuts n m j w ≠ pairedCuts n m j u := hnej.symm
    simp [table, across, hnej, hnej', H.property.2 w u]

/-- Explicit total computable `EvenDeg` graph decoder for calibrated `pairedCuts n m`. -/
def decodePairedEvenGraph {n m : ℕ} (tab : Fin m → Fin n → Fin n → Bool) : Graph (Fin n) :=
  ⟨fun u w =>
    if u = w then false
    else if u.val / 2 = w.val / 2 then
      let p := min u w
      let q := max u w
      decide (((Finset.univ.erase q).filter
        (fun x : Fin n => readPairedCross tab p x = true)).card % 2 = 1)
    else readPairedCross tab u w,
   by
     constructor
     · intro u; simp
     · intro u w
       by_cases huw : u = w
       · subst huw; simp
       · have hwu : w ≠ u := fun e => huw e.symm
         by_cases hdiv : u.val / 2 = w.val / 2
         · have hdiv' : w.val / 2 = u.val / 2 := hdiv.symm
           dsimp only
           rw [ite_eq_right huw, ite_eq_right hwu, ite_eq_left hdiv, ite_eq_left hdiv',
             min_comm u w, max_comm u w]
         · have hdiv' : w.val / 2 ≠ u.val / 2 := fun e => hdiv e.symm
           dsimp only
           rw [ite_eq_right huw, ite_eq_right hwu, ite_eq_right hdiv, ite_eq_right hdiv']
           exact readPairedCross_symm tab u w⟩

/-- Constructive Left-Inverse for Calibrated `EvenDeg` Recovery (`n ≤ 2 ^ (m + 1)`):
    `decodePairedEvenGraph` reconstructs every `EvenDeg` graph `g` from `table (pairedCuts n m) g`. -/
theorem decodePairedEvenGraph_left_inverse {n m : ℕ} (hle : n ≤ 2 ^ (m + 1))
    (g : Graph (Fin n)) (hg : Comp3.EvenDeg g) :
    decodePairedEvenGraph (table (pairedCuts n m) g) = g := by
  let tab := table (pairedCuts n m) g
  have hpair : ∀ (a b : Fin n), a ≠ b → a.val / 2 = b.val / 2 →
      decide (((Finset.univ.erase b).filter
        (fun x : Fin n => readPairedCross tab a x = true)).card % 2 = 1) = g.val a b := by
    intro a b hab hdiv_ab
    have hfilt :
        (Finset.univ.erase b).filter (fun x : Fin n => readPairedCross tab a x = true) =
        (Finset.univ.erase b).filter (fun x : Fin n => g.val a x = true) := by
      ext x
      simp only [Finset.mem_filter, Finset.mem_erase]
      by_cases hxb : x = b
      · simp [hxb]
      · by_cases hxa : x = a
        · subst hxa
          simp [readPairedCross, g.property.1 x]
        · have hab_val : a.val ≠ b.val := fun e => hab (Fin.ext e)
          have hxa_val : x.val ≠ a.val := fun e => hxa (Fin.ext e)
          have hxb_val : x.val ≠ b.val := fun e => hxb (Fin.ext e)
          have hdiv_ne : a.val / 2 ≠ x.val / 2 := by omega
          have hrc : readPairedCross tab a x = g.val a x :=
            readPairedCross_eq_of_div_ne hle g hdiv_ne
          simp [hxb, hrc]
    rw [hfilt]
    have hdeg_a : deg g a % 2 = 0 := hg a
    rw [deg_split_at g a b] at hdeg_a
    cases hb_val : g.val a b
    · simp only [hb_val, Bool.false_eq_true, ↓reduceIte, zero_add] at hdeg_a
      exact decide_eq_false (by omega)
    · simp only [hb_val, ↓reduceIte] at hdeg_a
      exact decide_eq_true (by omega)
  apply Subtype.ext
  funext u w
  change (if u = w then false
    else if u.val / 2 = w.val / 2 then
      let p := min u w
      let q := max u w
      decide (((Finset.univ.erase q).filter
        (fun x : Fin n => readPairedCross tab p x = true)).card % 2 = 1)
    else readPairedCross tab u w) = g.val u w
  by_cases huw : u = w
  · subst huw
    simp [g.property.1 u]
  · simp only [huw, ↓reduceIte]
    by_cases hdiv : u.val / 2 = w.val / 2
    · simp only [hdiv, ↓reduceIte]
      by_cases hlu : u ≤ w
      · rw [min_eq_left hlu, max_eq_right hlu]
        exact hpair u w huw hdiv
      · have hlw : w ≤ u := le_of_not_ge hlu
        rw [min_eq_right hlw, max_eq_left hlw]
        exact (hpair w u (fun e => huw e.symm) hdiv.symm).trans (g.property.2 w u)
    · simp only [hdiv, ↓reduceIte]
      exact readPairedCross_eq_of_div_ne hle g hdiv

/-- Explicit total computable odd-`n` `(twist, Graph)` decoder using 1 raw-edge anchor `g(u₀, v₀)`. -/
def decodeOddAnchoredState {n m : ℕ} (u₀ v₀ : Fin n) (rawBit : Bool)
    (tab : Fin m → Fin n → Fin n → Bool) : Bool × Graph (Fin n) :=
  let H := decodePairedEvenGraph tab
  let t_hat := xor (H.val u₀ v₀) rawBit
  (t_hat, Comp8.maskGraph t_hat H)

/-- Constructive Odd-`n` 1-Raw-Edge Left-Inverse Theorem:
    While odd `n` NEVER self-calibrates with `0` raw-edge anchors (`odd_n_even_deg_not_self_calibrated`,
    even given the entire masked graph), adding ONE single raw edge bit `g.val u₀ v₀` (`u₀ ≠ v₀`)
    to `pairedCuts n m` (`n ≤ 2 ^ (m + 1)`) constructively recovers `(t, g)` for all `(t, g)`! -/
theorem decodeOddAnchoredState_left_inverse {n m : ℕ}
    (hodd : n % 2 = 1) (hle : n ≤ 2 ^ (m + 1)) {u₀ v₀ : Fin n} (hu₀v₀ : u₀ ≠ v₀)
    (t : Bool) (g : Graph (Fin n)) (hg : Comp3.EvenDeg g) :
    decodeOddAnchoredState u₀ v₀ (g.val u₀ v₀)
      (table (pairedCuts n m) (Comp8.maskGraph t g)) = (t, g) := by
  have hH_even : Comp3.EvenDeg (Comp8.maskGraph t g) := by
    cases t
    · exact hg
    · exact (evenDeg_complement_iff_of_odd hodd g).mpr hg
  have hH_dec : decodePairedEvenGraph (table (pairedCuts n m) (Comp8.maskGraph t g)) =
      Comp8.maskGraph t g :=
    decodePairedEvenGraph_left_inverse hle (Comp8.maskGraph t g) hH_even
  unfold decodeOddAnchoredState
  dsimp only
  rw [hH_dec]
  cases t
  · simp [Comp8.maskGraph]
  · have hxor : xor ((Comp8.complementGraph g).val u₀ v₀) (g.val u₀ v₀) = true := by
      simp only [Comp8.complementGraph, hu₀v₀, ↓reduceIte]
      cases g.val u₀ v₀ <;> rfl
    simp only [Comp8.maskGraph, ↓reduceIte, hxor]
    exact Prod.ext rfl (Comp8.complementGraph_involutive g)

/-- 1-Raw-Edge Anchored Self-Calibration: observing `(g.val u₀ v₀, table cuts (maskGraph t g))`
    uniquely determines `(t, g)` across all `(t, g) ∈ Bool × EvenDeg(Fin n)`. -/
def AnchoredSelfCalibrates (n m : ℕ) (cuts : Fin m → Fin n → Bool) (u₀ v₀ : Fin n) : Prop :=
  ∀ (t₁ t₂ : Bool) (g₁ g₂ : Graph (Fin n)),
    Comp3.EvenDeg g₁ → Comp3.EvenDeg g₂ →
    g₁.val u₀ v₀ = g₂.val u₀ v₀ →
    table cuts (Comp8.maskGraph t₁ g₁) = table cuts (Comp8.maskGraph t₂ g₂) →
    t₁ = t₂ ∧ g₁ = g₂

private lemma extract_three_from_finset {α : Type*} [DecidableEq α] {S : Finset α}
    (h3 : 3 ≤ S.card) :
    ∃ a ∈ S, ∃ b ∈ S, ∃ c ∈ S, a ≠ b ∧ b ≠ c ∧ a ≠ c := by
  obtain ⟨a, ha, b, hb, hab⟩ := Finset.one_lt_card.mp (by omega : 1 < S.card)
  have hsub : ((S.erase a).erase b).Nonempty := by
    by_contra hem
    rw [Finset.not_nonempty_iff_eq_empty] at hem
    have hbin : b ∈ S.erase a := Finset.mem_erase.mpr ⟨hab.symm, hb⟩
    have hc1 := Finset.card_erase_add_one hbin
    have hc2 := Finset.card_erase_add_one ha
    rw [hem, Finset.card_empty] at hc1
    omega
  obtain ⟨c, hc⟩ := hsub
  have hcb : c ≠ b := (Finset.mem_erase.mp hc).1
  have hc_ea : c ∈ S.erase a := (Finset.mem_erase.mp hc).2
  have hca : c ≠ a := (Finset.mem_erase.mp hc_ea).1
  have hcS : c ∈ S := (Finset.mem_erase.mp hc_ea).2
  exact ⟨a, ha, b, hb, c, hcS, hab, hcb.symm, hca.symm⟩

/-- Universal Necessity for 1-Raw-Edge Anchored Self-Calibration (`n > 2 ^ (m + 1)`):
    Whenever `2 ^ (m + 1) < n`, NO `m`-cut menu and NO single raw-edge anchor `g(u₀, v₀)` (`u₀ ≠ v₀`)
    can self-calibrate `(t, g)` across `EvenDeg(Fin n)` — either an unanchored monochrome triangle
    collides at `t = false`, or `n = 2 ^ (m + 1) + 1` (odd!) and `(false, empty)` collides with
    `(true, complementGraph (triangle u₀ v₀ w))`! -/
theorem not_anchoredSelfCalibrates_of_gt_two_pow {n m : ℕ}
    (hgt : 2 ^ (m + 1) < n) {u₀ v₀ : Fin n} (hu₀v₀ : u₀ ≠ v₀)
    (cuts : Fin m → Fin n → Bool) :
    ¬ AnchoredSelfCalibrates n m cuts u₀ v₀ := by
  intro hcal
  let F : (Fin m → Bool) → Finset (Fin n) :=
    fun s => Finset.univ.filter (fun v : Fin n => signature cuts v = s)
  by_cases h3u : ∃ s : Fin m → Bool, 3 ≤ ((F s).erase u₀).card
  · obtain ⟨s, hs3⟩ := h3u
    obtain ⟨a, ha, b, hb, c, hc, hab, hbc, hac⟩ := extract_three_from_finset hs3
    have hau : a ≠ u₀ := (Finset.mem_erase.mp ha).1
    have hbu : b ≠ u₀ := (Finset.mem_erase.mp hb).1
    have hcu : c ≠ u₀ := (Finset.mem_erase.mp hc).1
    have has : signature cuts a = s := (Finset.mem_filter.mp (Finset.mem_erase.mp ha).2).2
    have hbs : signature cuts b = s := (Finset.mem_filter.mp (Finset.mem_erase.mp hb).2).2
    have hcs : signature cuts c = s := (Finset.mem_filter.mp (Finset.mem_erase.mp hc).2).2
    let T := Comp3.triangle a b c hab hbc hac
    have hraw : (empty : Graph (Fin n)).val u₀ v₀ = T.val u₀ v₀ := by
      simp [empty, T, Comp3.triangle, hau.symm, hbu.symm, hcu.symm]
    have htab : table cuts (Comp8.maskGraph false empty) = table cuts (Comp8.maskGraph false T) := by
      funext k
      exact (Comp3.triangle_across_eq hab hbc hac
        (congrFun (has.trans hbs.symm) k) (congrFun (hbs.trans hcs.symm) k)).symm
    have heq := (hcal false false empty T Comp3.empty_even
      (Comp3.triangle_even a b c hab hbc hac) hraw htab).2
    exact Comp3.triangle_ne_empty a b c hab hbc hac heq.symm
  · by_cases h3v : ∃ s : Fin m → Bool, 3 ≤ ((F s).erase v₀).card
    · obtain ⟨s, hs3⟩ := h3v
      obtain ⟨a, ha, b, hb, c, hc, hab, hbc, hac⟩ := extract_three_from_finset hs3
      have hav : a ≠ v₀ := (Finset.mem_erase.mp ha).1
      have hbv : b ≠ v₀ := (Finset.mem_erase.mp hb).1
      have hcv : c ≠ v₀ := (Finset.mem_erase.mp hc).1
      have has : signature cuts a = s := (Finset.mem_filter.mp (Finset.mem_erase.mp ha).2).2
      have hbs : signature cuts b = s := (Finset.mem_filter.mp (Finset.mem_erase.mp hb).2).2
      have hcs : signature cuts c = s := (Finset.mem_filter.mp (Finset.mem_erase.mp hc).2).2
      let T := Comp3.triangle a b c hab hbc hac
      have hraw : (empty : Graph (Fin n)).val u₀ v₀ = T.val u₀ v₀ := by
        simp [empty, T, Comp3.triangle, hav.symm, hbv.symm, hcv.symm]
      have htab : table cuts (Comp8.maskGraph false empty) = table cuts (Comp8.maskGraph false T) := by
        funext k
        exact (Comp3.triangle_across_eq hab hbc hac
          (congrFun (has.trans hbs.symm) k) (congrFun (hbs.trans hcs.symm) k)).symm
      have heq := (hcal false false empty T Comp3.empty_even
        (Comp3.triangle_even a b c hab hbc hac) hraw htab).2
      exact Comp3.triangle_ne_empty a b c hab hbc hac heq.symm
    · push Not at h3u h3v
      have hle_u : ∀ s, ((F s).erase u₀).card ≤ 2 := fun s => by have := h3u s; omega
      have hle_v : ∀ s, ((F s).erase v₀).card ≤ 2 := fun s => by have := h3v s; omega
      have hsum_n : n = ∑ s : Fin m → Bool, (F s).card := card_fin_eq_sum_fibers cuts
      have hsig_eq : signature cuts u₀ = signature cuts v₀ := by
        by_contra hne_sig
        have hall2 : ∀ s : Fin m → Bool, (F s).card ≤ 2 := by
          intro s
          by_cases hsu : s = signature cuts u₀
          · have hsv : v₀ ∉ F s := by
              simp only [F, Finset.mem_filter, Finset.mem_univ, true_and]
              exact fun e => hne_sig (hsu.symm.trans e.symm)
            have her : (F s).erase v₀ = F s := Finset.erase_eq_of_notMem hsv
            rw [← her]
            exact hle_v s
          · have hsu' : u₀ ∉ F s := by
              simp only [F, Finset.mem_filter, Finset.mem_univ, true_and]
              exact fun e => hsu e.symm
            have her : (F s).erase u₀ = F s := Finset.erase_eq_of_notMem hsu'
            rw [← her]
            exact hle_u s
        have hsum_le : ∑ s : Fin m → Bool, (F s).card ≤ ∑ _s : Fin m → Bool, 2 :=
          Finset.sum_le_sum (fun s _ => hall2 s)
        have hconst2 : ∑ _s : Fin m → Bool, 2 = 2 ^ (m + 1) := by
          simp [pow_succ, mul_comm]
        omega
      let s₀ := signature cuts u₀
      have hu0_mem : u₀ ∈ F s₀ := by simp [F, s₀]
      have hv0_mem : v₀ ∈ F s₀ := by simp [F, s₀, hsig_eq.symm]
      have hcard_s0_le : (F s₀).card ≤ 3 := by
        have hc := Finset.card_erase_add_one hu0_mem
        have := hle_u s₀
        omega
      have hcard_other : ∀ s ∈ (Finset.univ : Finset (Fin m → Bool)).erase s₀, (F s).card ≤ 2 := by
        intro s hs
        have hne_s : s ≠ s₀ := (Finset.mem_erase.mp hs).1
        have hnot : u₀ ∉ F s := by
          simp only [F, Finset.mem_filter, Finset.mem_univ, true_and]
          exact fun e => hne_s (e.symm)
        rw [← Finset.erase_eq_of_notMem hnot]
        exact hle_u s
      have hsplit : ∑ s : Fin m → Bool, (F s).card =
          (F s₀).card + ∑ s ∈ (Finset.univ : Finset (Fin m → Bool)).erase s₀, (F s).card :=
        (Finset.add_sum_erase Finset.univ (fun s => (F s).card) (Finset.mem_univ s₀)).symm
      have hother_le :
          ∑ s ∈ (Finset.univ : Finset (Fin m → Bool)).erase s₀, (F s).card ≤ 2 * (2 ^ m - 1) := by
        calc ∑ s ∈ (Finset.univ : Finset (Fin m → Bool)).erase s₀, (F s).card
            ≤ ∑ _s ∈ (Finset.univ : Finset (Fin m → Bool)).erase s₀, 2 :=
              Finset.sum_le_sum hcard_other
          _ = ((Finset.univ : Finset (Fin m → Bool)).erase s₀).card * 2 := by
              simp
          _ = 2 * (2 ^ m - 1) := by
              simp [Fintype.card_bool, mul_comm]
      have h2m_pos : 0 < 2 ^ m := Nat.two_pow_pos m
      have hpow_eq : 2 ^ (m + 1) = 2 * 2 ^ m := by rw [pow_succ, mul_comm]
      have hn_eq : n = 2 * 2 ^ m + 1 := by omega
      have hcard_s0_eq : (F s₀).card = 3 := by omega
      have hn_odd : n % 2 = 1 := by omega
      have hv_in_eu : v₀ ∈ (F s₀).erase u₀ := Finset.mem_erase.mpr ⟨hu₀v₀.symm, hv0_mem⟩
      have hw_nonempty : (((F s₀).erase u₀).erase v₀).Nonempty := by
        apply Finset.card_pos.mp
        have hc1 := Finset.card_erase_add_one hv_in_eu
        have hc2 := Finset.card_erase_add_one hu0_mem
        omega
      obtain ⟨w, hw⟩ := hw_nonempty
      have hwv : w ≠ v₀ := (Finset.mem_erase.mp hw).1
      have hw_eu : w ∈ (F s₀).erase u₀ := (Finset.mem_erase.mp hw).2
      have hwu : w ≠ u₀ := (Finset.mem_erase.mp hw_eu).1
      have hws : signature cuts w = s₀ := (Finset.mem_filter.mp (Finset.mem_erase.mp hw_eu).2).2
      let T := Comp3.triangle u₀ v₀ w hu₀v₀ hwv.symm hwu.symm
      let g₂ := Comp8.complementGraph T
      have hg₂_even : Comp3.EvenDeg g₂ :=
        (evenDeg_complement_iff_of_odd hn_odd T).mpr
          (Comp3.triangle_even u₀ v₀ w hu₀v₀ hwv.symm hwu.symm)
      have hraw : (empty : Graph (Fin n)).val u₀ v₀ = g₂.val u₀ v₀ := by
        simp [empty, g₂, Comp8.complementGraph, hu₀v₀, T, Comp3.triangle]
      have hmask₂ : Comp8.maskGraph true g₂ = T :=
        Comp8.complementGraph_involutive T
      have htab : table cuts (Comp8.maskGraph false empty) = table cuts (Comp8.maskGraph true g₂) := by
        rw [hmask₂]
        funext k
        exact (Comp3.triangle_across_eq hu₀v₀ hwv.symm hwu.symm
          (congrFun hsig_eq k) (congrFun (hsig_eq.symm.trans hws.symm) k)).symm
      have ht := (hcal false true empty g₂ Comp3.empty_even hg₂_even hraw htab).1
      exact Bool.false_ne_true ht

/-- Endpoint address map at `n = 2 ^ (m + 1)` (`m ≥ 1`):
    places `{0, 1, 2}` in fiber `0`, `{n - 1}` in singleton fiber `2^m - 1`, and intermediate
    vertices `3 .. n - 2` in paired fibers `1 .. 2^m - 2`. -/
def endpointAddr (n m : ℕ) (v : Fin n) : ℕ :=
  if v.val ≤ 2 then 0
  else if v.val = n - 1 then 2 ^ m - 1
  else 1 + (v.val - 3) / 2

/-- Endpoint `m`-cut menu attaining 1-raw-edge self-calibration at `n = 2 ^ (m + 1)`. -/
def endpointCuts (n m : ℕ) : Fin m → Fin n → Bool :=
  fun j v => bitAt (endpointAddr n m v) j.val

private lemma endpointAddr_lt_two_pow {n m : ℕ} (hm : 1 ≤ m) (hn_eq : n = 2 ^ (m + 1))
    (v : Fin n) : endpointAddr n m v < 2 ^ m := by
  have h2m : 2 ≤ 2 ^ m := by
    have := Nat.pow_le_pow_right (by omega : 1 ≤ 2) hm
    simpa using this
  have hpow : 2 ^ (m + 1) = 2 * 2 ^ m := by rw [pow_succ, mul_comm]
  have hv := v.isLt
  unfold endpointAddr
  split_ifs <;> omega

private lemma endpointAddr_eq_last_iff {n m : ℕ} (hm : 1 ≤ m) (hn_eq : n = 2 ^ (m + 1))
    (v : Fin n) : endpointAddr n m v = 2 ^ m - 1 ↔ v.val = n - 1 := by
  have h2m : 2 ≤ 2 ^ m := by
    have := Nat.pow_le_pow_right (by omega : 1 ≤ 2) hm
    simpa using this
  have hpow : 2 ^ (m + 1) = 2 * 2 ^ m := by rw [pow_succ, mul_comm]
  have hv := v.isLt
  unfold endpointAddr
  split_ifs <;> omega

private lemma endpointCuts_anchored_zero_one {n m : ℕ} (hm : 1 ≤ m) (hn_eq : n = 2 ^ (m + 1))
    (hn4 : 4 ≤ n) :
    AnchoredSelfCalibrates n m (endpointCuts n m) ⟨0, by omega⟩ ⟨1, by omega⟩ := by
  have h2m : 2 ≤ 2 ^ m := by
    have := Nat.pow_le_pow_right (by omega : 1 ≤ 2) hm
    simpa using this
  have hpow : 2 ^ (m + 1) = 2 * 2 ^ m := by rw [pow_succ, mul_comm]
  have heven : n % 2 = 0 := by omega
  intro t₁ t₂ g₁ g₂ hg₁ hg₂ hraw htab
  let H₁ := Comp8.maskGraph t₁ g₁
  let H₂ := Comp8.maskGraph t₂ g₂
  have hcrossH : ∀ {u w : Fin n}, endpointAddr n m u ≠ endpointAddr n m w →
      H₁.val u w = H₂.val u w := by
    intro u w hne_addr
    obtain ⟨j, hj⟩ : ∃ j : Fin m, endpointCuts n m j u ≠ endpointCuts n m j w := by
      by_contra hall
      push Not at hall
      exact hne_addr (nat_eq_of_lt_two_pow_bitAt m (endpointAddr n m u) (endpointAddr n m w)
        (endpointAddr_lt_two_pow hm hn_eq u) (endpointAddr_lt_two_pow hm hn_eq w) hall)
    have hev := congrFun (congrFun (congrFun htab j) u) w
    simpa [table, across, hj] using hev
  let v_last : Fin n := ⟨n - 1, by omega⟩
  have hdeg_last : deg H₁ v_last = deg H₂ v_last := by
    unfold deg
    congr 1
    ext x
    by_cases hx : x = v_last
    · subst hx
      simp [H₁.property.1 v_last, H₂.property.1 v_last]
    · have hne_addr : endpointAddr n m v_last ≠ endpointAddr n m x := by
        intro heq
        have hlast_addr : endpointAddr n m v_last = 2 ^ m - 1 :=
          (endpointAddr_eq_last_iff hm hn_eq v_last).mpr rfl
        have hx_val : x.val = n - 1 :=
          (endpointAddr_eq_last_iff hm hn_eq x).mp (heq.symm.trans hlast_addr)
        exact hx (Fin.ext hx_val)
      simp [hcrossH hne_addr]
  have ht_eq : t₁ = t₂ := by
    have hm1 := deg_maskGraph_mod_two_of_even (by omega) heven t₁ g₁ hg₁ v_last
    have hm2 := deg_maskGraph_mod_two_of_even (by omega) heven t₂ g₂ hg₂ v_last
    change deg H₁ v_last % 2 = if t₁ then 1 else 0 at hm1
    change deg H₂ v_last % 2 = if t₂ then 1 else 0 at hm2
    rw [hdeg_last] at hm1
    cases t₁ <;> cases t₂ <;> simp_all
  subst ht_eq
  refine ⟨rfl, ?_⟩
  have hcross_g : ∀ {u w : Fin n}, endpointAddr n m u ≠ endpointAddr n m w →
      g₁.val u w = g₂.val u w := by
    intro u w hne_addr
    have huw : u ≠ w := fun e => hne_addr (congrArg (endpointAddr n m) e)
    have hH := hcrossH hne_addr
    cases t₁
    · exact hH
    · simp only [H₁, H₂, Comp8.maskGraph, ↓reduceIte, Comp8.complementGraph, huw] at hH
      exact Bool.not_inj hH
  have hparity_solve : ∀ (a b : Fin n),
      (∀ x : Fin n, x ≠ b → g₁.val a x = g₂.val a x) → g₁.val a b = g₂.val a b := by
    intro a b hall_other
    have hfilt : (Finset.univ.erase b).filter (fun x => g₁.val a x = true) =
        (Finset.univ.erase b).filter (fun x => g₂.val a x = true) := by
      ext x
      by_cases hxb : x = b
      · simp [hxb]
      · simp [hxb, hall_other x hxb]
    have hd1 : deg g₁ a % 2 = 0 := hg₁ a
    have hd2 : deg g₂ a % 2 = 0 := hg₂ a
    rw [deg_split_at g₁ a b] at hd1
    rw [deg_split_at g₂ a b, ← hfilt] at hd2
    cases hb1 : g₁.val a b <;> cases hb2 : g₂.val a b
    · rfl
    · simp only [hb1, hb2, Bool.false_eq_true, ↓reduceIte] at hd1 hd2; omega
    · simp only [hb1, hb2, Bool.false_eq_true, ↓reduceIte] at hd1 hd2; omega
    · rfl
  let v₀ : Fin n := ⟨0, by omega⟩
  let v₁ : Fin n := ⟨1, by omega⟩
  let v₂ : Fin n := ⟨2, by omega⟩
  have hg_02 : g₁.val v₀ v₂ = g₂.val v₀ v₂ := by
    apply hparity_solve v₀ v₂
    intro x hx2
    by_cases hx_le2 : x.val ≤ 2
    · have hx01 : x = v₀ ∨ x = v₁ := by
        have hx_ne2 : x.val ≠ 2 := fun e => hx2 (Fin.ext e)
        rcases (by omega : x.val = 0 ∨ x.val = 1) with h0 | h1
        · exact Or.inl (Fin.ext h0)
        · exact Or.inr (Fin.ext h1)
      rcases hx01 with rfl | rfl
      · exact (g₁.property.1 v₀).trans (g₂.property.1 v₀).symm
      · exact hraw
    · have hne_addr : endpointAddr n m v₀ ≠ endpointAddr n m x := by
        have := x.isLt
        unfold endpointAddr
        simp only [v₀, Nat.zero_le, ↓reduceIte]
        split_ifs <;> omega
      exact hcross_g hne_addr
  have hg_12 : g₁.val v₁ v₂ = g₂.val v₁ v₂ := by
    apply hparity_solve v₁ v₂
    intro x hx2
    by_cases hx_le2 : x.val ≤ 2
    · have hx01 : x = v₀ ∨ x = v₁ := by
        have hx_ne2 : x.val ≠ 2 := fun e => hx2 (Fin.ext e)
        rcases (by omega : x.val = 0 ∨ x.val = 1) with h0 | h1
        · exact Or.inl (Fin.ext h0)
        · exact Or.inr (Fin.ext h1)
      rcases hx01 with rfl | rfl
      · exact (g₁.property.2 v₁ v₀).trans (hraw.trans (g₂.property.2 v₀ v₁))
      · exact (g₁.property.1 v₁).trans (g₂.property.1 v₁).symm
    · have hne_addr : endpointAddr n m v₁ ≠ endpointAddr n m x := by
        have := x.isLt
        unfold endpointAddr
        simp only [v₁, (by decide : (1 : ℕ) ≤ 2), ↓reduceIte]
        split_ifs <;> omega
      exact hcross_g hne_addr
  apply Subtype.ext
  funext u w
  by_cases huw : u = w
  · subst huw
    exact (g₁.property.1 u).trans (g₂.property.1 u).symm
  · by_cases haddr : endpointAddr n m u = endpointAddr n m w
    · by_cases hu_le2 : u.val ≤ 2
      · have hw_le2 : w.val ≤ 2 := by
          have := w.isLt
          unfold endpointAddr at haddr
          simp only [hu_le2, ↓reduceIte] at haddr
          split_ifs at haddr <;> omega
        have hu_cases : u = v₀ ∨ u = v₁ ∨ u = v₂ := by
          rcases (by omega : u.val = 0 ∨ u.val = 1 ∨ u.val = 2) with h | h | h
          · exact Or.inl (Fin.ext h)
          · exact Or.inr (Or.inl (Fin.ext h))
          · exact Or.inr (Or.inr (Fin.ext h))
        have hw_cases : w = v₀ ∨ w = v₁ ∨ w = v₂ := by
          rcases (by omega : w.val = 0 ∨ w.val = 1 ∨ w.val = 2) with h | h | h
          · exact Or.inl (Fin.ext h)
          · exact Or.inr (Or.inl (Fin.ext h))
          · exact Or.inr (Or.inr (Fin.ext h))
        rcases hu_cases with rfl | rfl | rfl <;> rcases hw_cases with rfl | rfl | rfl
        · exact (huw rfl).elim
        · exact hraw
        · exact hg_02
        · exact (g₁.property.2 v₁ v₀).trans (hraw.trans (g₂.property.2 v₀ v₁))
        · exact (huw rfl).elim
        · exact hg_12
        · exact (g₁.property.2 v₂ v₀).trans (hg_02.trans (g₂.property.2 v₀ v₂))
        · exact (g₁.property.2 v₂ v₁).trans (hg_12.trans (g₂.property.2 v₁ v₂))
        · exact (huw rfl).elim
      · apply hparity_solve u w
        intro x hxw
        by_cases hxu : x = u
        · subst hxu
          exact (g₁.property.1 x).trans (g₂.property.1 x).symm
        · have hu_not_last : u.val ≠ n - 1 := by
            intro hlast
            have h1 : endpointAddr n m u = 2 ^ m - 1 :=
              (endpointAddr_eq_last_iff hm hn_eq u).mpr hlast
            have hw_last : w.val = n - 1 :=
              (endpointAddr_eq_last_iff hm hn_eq w).mp (haddr.symm.trans h1)
            exact huw (Fin.ext (hlast.trans hw_last.symm))
          have hw_not_le2 : ¬ w.val ≤ 2 := by
            intro hw2
            unfold endpointAddr at haddr
            simp only [hu_le2, hu_not_last, hw2, ↓reduceIte] at haddr
            omega
          have hw_not_last : w.val ≠ n - 1 := by
            intro hwlast
            have h1 : endpointAddr n m w = 2 ^ m - 1 :=
              (endpointAddr_eq_last_iff hm hn_eq w).mpr hwlast
            exact hu_not_last ((endpointAddr_eq_last_iff hm hn_eq u).mp (haddr.trans h1))
          have hdiv_uw : (u.val - 3) / 2 = (w.val - 3) / 2 := by
            unfold endpointAddr at haddr
            simp only [hu_le2, hu_not_last, hw_not_le2, hw_not_last, ↓reduceIte] at haddr
            omega
          have huw_val : u.val ≠ w.val := fun e => huw (Fin.ext e)
          have hxu_val : x.val ≠ u.val := fun e => hxu (Fin.ext e)
          have hxw_val : x.val ≠ w.val := fun e => hxw (Fin.ext e)
          have hne_ux : endpointAddr n m u ≠ endpointAddr n m x := by
            intro heq_ux
            have := x.isLt
            unfold endpointAddr at heq_ux
            simp only [hu_le2, hu_not_last, ↓reduceIte] at heq_ux
            split_ifs at heq_ux <;> omega
          exact hcross_g hne_ux
    · exact hcross_g haddr

private def relabelGraph {n : ℕ} (π : Equiv.Perm (Fin n)) (g : Graph (Fin n)) : Graph (Fin n) :=
  ⟨fun i j => g.val (π.symm i) (π.symm j),
   ⟨fun i => g.property.1 (π.symm i), fun i j => g.property.2 (π.symm i) (π.symm j)⟩⟩

private lemma relabelGraph_evenDeg {n : ℕ} (π : Equiv.Perm (Fin n)) {g : Graph (Fin n)}
    (hg : Comp3.EvenDeg g) : Comp3.EvenDeg (relabelGraph π g) := by
  intro v
  have hbij : (Finset.univ.filter (fun u : Fin n => (relabelGraph π g).val v u = true)).card =
      (Finset.univ.filter (fun w : Fin n => g.val (π.symm v) w = true)).card := by
    refine Finset.card_bij (fun u _ => π.symm u) ?_ ?_ ?_
    · intro u hu
      exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, (Finset.mem_filter.mp hu).2⟩
    · intro u₁ _ u₂ _ heq
      exact π.symm.injective heq
    · intro w hw
      refine ⟨π w, Finset.mem_filter.mpr ⟨Finset.mem_univ _, ?_⟩, π.symm_apply_apply w⟩
      simpa [relabelGraph] using (Finset.mem_filter.mp hw).2
  rw [hbij]
  exact hg (π.symm v)

private lemma relabelGraph_maskGraph {n : ℕ} (π : Equiv.Perm (Fin n))
    (t : Bool) (g : Graph (Fin n)) :
    relabelGraph π (Comp8.maskGraph t g) = Comp8.maskGraph t (relabelGraph π g) := by
  cases t
  · rfl
  · apply Subtype.ext
    funext i j
    by_cases hij : i = j
    · subst hij
      simp [relabelGraph, Comp8.maskGraph, Comp8.complementGraph]
    · simp [relabelGraph, Comp8.maskGraph, Comp8.complementGraph, hij]

private lemma anchoredSelfCalibrates_relabel {n m : ℕ} {cuts₀ : Fin m → Fin n → Bool}
    {a₀ b₀ u₀ v₀ : Fin n} (h0 : AnchoredSelfCalibrates n m cuts₀ a₀ b₀)
    (π : Equiv.Perm (Fin n)) (hπu : π u₀ = a₀) (hπv : π v₀ = b₀) :
    AnchoredSelfCalibrates n m (fun j v => cuts₀ j (π v)) u₀ v₀ := by
  intro t₁ t₂ g₁ g₂ hg₁ hg₂ hraw htab
  have hsymm_a : π.symm a₀ = u₀ := by rw [← hπu, π.symm_apply_apply]
  have hsymm_b : π.symm b₀ = v₀ := by rw [← hπv, π.symm_apply_apply]
  have hraw' : (relabelGraph π g₁).val a₀ b₀ = (relabelGraph π g₂).val a₀ b₀ := by
    simpa [relabelGraph, hsymm_a, hsymm_b] using hraw
  have htab' : table cuts₀ (Comp8.maskGraph t₁ (relabelGraph π g₁)) =
      table cuts₀ (Comp8.maskGraph t₂ (relabelGraph π g₂)) := by
    rw [← relabelGraph_maskGraph, ← relabelGraph_maskGraph]
    funext j i k
    have hev := congrFun (congrFun (congrFun htab j) (π.symm i)) (π.symm k)
    simpa [table, across, relabelGraph] using hev
  obtain ⟨ht, hg_rel⟩ := h0 t₁ t₂ (relabelGraph π g₁) (relabelGraph π g₂)
    (relabelGraph_evenDeg π hg₁) (relabelGraph_evenDeg π hg₂) hraw' htab'
  refine ⟨ht, ?_⟩
  apply Subtype.ext
  funext u w
  have hev := congrFun (congrFun (congrArg Subtype.val hg_rel) (π u)) (π w)
  simpa [relabelGraph] using hev

/-- Master Level-4 Universal 1-Raw-Edge Self-Calibration Iff (`n ≥ 3, m ≥ 1`, any `u₀ ≠ v₀`):
    Augmenting `m` uncalibrated `C76`-masked cuts with ANY single raw unmasked edge bit `g(u₀, v₀)`
    self-calibrates `(t, g)` across `Bool × EvenDeg(Fin n)` **if and only if** `n ≤ 2 ^ (m + 1)`.
    Thus ONE single raw edge bit completely lifts BOTH the odd-`n` parity obstruction AND the
    power-of-two endpoint (`n = 2^(m+1)`) `+1`-cut penalty, matching the full global twist-oracle
    capacity region `n ≤ 2 ^ (m + 1)`! -/
theorem universal_one_raw_edge_self_calibration_iff {n m : ℕ}
    (hn : 3 ≤ n) (hm : 1 ≤ m) {u₀ v₀ : Fin n} (hu₀v₀ : u₀ ≠ v₀) :
    (∃ cuts : Fin m → Fin n → Bool, AnchoredSelfCalibrates n m cuts u₀ v₀) ↔
      n ≤ 2 ^ (m + 1) := by
  constructor
  · rintro ⟨cuts, hcal⟩
    by_contra hnot
    exact not_anchoredSelfCalibrates_of_gt_two_pow (by omega) hu₀v₀ cuts hcal
  · intro hle
    rcases Nat.mod_two_eq_zero_or_one n with heven | hodd
    · by_cases hlt : n < 2 ^ (m + 1)
      · refine ⟨canonicalCuts n m, ?_⟩
        intro t₁ t₂ g₁ g₂ hg₁ hg₂ _ htab
        exact canonicalCuts_self_calibrates (by omega) heven hlt t₁ t₂ g₁ g₂ hg₁ hg₂ htab
      · have hn_eq : n = 2 ^ (m + 1) := by omega
        have hn4 : 4 ≤ n := by
          have h2m : 2 ≤ 2 ^ m := by
            have := Nat.pow_le_pow_right (by omega : 1 ≤ 2) hm
            simpa using this
          rw [hn_eq, pow_succ]
          omega
        let a₀ : Fin n := ⟨0, by omega⟩
        let b₀ : Fin n := ⟨1, by omega⟩
        have ha₀b₀ : a₀ ≠ b₀ := fun e => by
          have := congrArg Fin.val e
          simp [a₀, b₀] at this
        have h0 : AnchoredSelfCalibrates n m (endpointCuts n m) a₀ b₀ :=
          endpointCuts_anchored_zero_one hm hn_eq hn4
        let π₁ : Equiv.Perm (Fin n) := Equiv.swap u₀ a₀
        let π₂ : Equiv.Perm (Fin n) := Equiv.swap (π₁ v₀) b₀
        let π : Equiv.Perm (Fin n) := π₁.trans π₂
        have ha₀_ne : a₀ ≠ π₁ v₀ := by
          intro heq
          have : π₁ u₀ = π₁ v₀ := by simpa [π₁] using heq
          exact hu₀v₀ (π₁.injective this)
        have hπu : π u₀ = a₀ := by
          change π₂ (π₁ u₀) = a₀
          rw [Equiv.swap_apply_left u₀ a₀]
          exact Equiv.swap_apply_of_ne_of_ne ha₀_ne ha₀b₀
        have hπv : π v₀ = b₀ := by
          change π₂ (π₁ v₀) = b₀
          exact Equiv.swap_apply_left (π₁ v₀) b₀
        exact ⟨fun j v => endpointCuts n m j (π v),
          anchoredSelfCalibrates_relabel h0 π hπu hπv⟩
    · refine ⟨pairedCuts n m, ?_⟩
      intro t₁ t₂ g₁ g₂ hg₁ hg₂ hraw htab
      have h1 := decodeOddAnchoredState_left_inverse hodd hle hu₀v₀ t₁ g₁ hg₁
      have h2 := decodeOddAnchoredState_left_inverse hodd hle hu₀v₀ t₂ g₂ hg₂
      rw [hraw, htab] at h1
      have heq : (t₁, g₁) = (t₂, g₂) := h1.symm.trans h2
      exact ⟨congrArg Prod.fst heq, congrArg Prod.snd heq⟩

/-! ## Section 10: Level-5 Obelisk Exact `r`-Raw-Edge Calibrated `EvenDeg` Capacity Iff (`n ≤ 2^(m+1) + r`) &
    Antisymmetric Triangle-Potential Calibration vs Sparse `C_4` Obstruction (`Synthesis.md` §3) -/

/-- Calibrated `EvenDeg` recovery using `m` cuts PLUS `r` direct raw-edge probes `anchors`. -/
def MultiRawCalibratedRecovers (n m r : ℕ)
    (cuts : Fin m → Fin n → Bool) (anchors : Fin r → Fin n × Fin n) : Prop :=
  ∀ g₁ g₂ : Graph (Fin n),
    Comp3.EvenDeg g₁ → Comp3.EvenDeg g₂ →
    (∀ i : Fin r, g₁.val (anchors i).1 (anchors i).2 = g₂.val (anchors i).1 (anchors i).2) →
    table cuts g₁ = table cuts g₂ →
    g₁ = g₂

/-- Universal `r`-Raw-Edge Impossibility (`n > 2 ^ (m + 1) + r`):
    Deleting one endpoint `(anchors i).1` per raw-edge probe leaves `≥ n - r ≥ 2^(m+1) + 1`
    completely unprobed vertices, forcing a 3-vertex single-fiber `EvenDeg` triangle collision! -/
theorem not_multiRawCalibratedRecovers_of_gt {n m r : ℕ}
    (hgt : 2 ^ (m + 1) + r < n)
    (cuts : Fin m → Fin n → Bool) (anchors : Fin r → Fin n × Fin n) :
    ¬ MultiRawCalibratedRecovers n m r cuts anchors := by
  intro hrec
  let Bad : Finset (Fin n) := Finset.univ.image (fun i : Fin r => (anchors i).1)
  have hBad_le : Bad.card ≤ r := by
    calc Bad.card ≤ (Finset.univ : Finset (Fin r)).card := Finset.card_image_le
      _ = r := by simp
  let U : Finset (Fin n) := Finset.univ \ Bad
  have hU_add : U.card + Bad.card = n := by
    simpa [U] using Finset.card_sdiff_add_card_eq_card (Finset.subset_univ Bad)
  have hU_gt : 2 ^ (m + 1) < U.card := by omega
  let U_fib : (Fin m → Bool) → Finset (Fin n) :=
    fun s => U.filter (fun v => signature cuts v = s)
  have hU_sum : U.card = ∑ s : Fin m → Bool, (U_fib s).card := by
    have hbi : ((Finset.univ : Finset (Fin m → Bool)).biUnion U_fib).card =
        ∑ s : Fin m → Bool, (U_fib s).card := by
      apply Finset.card_biUnion
      intro s₁ _ s₂ _ hne
      dsimp only [Function.onFun]
      rw [Finset.disjoint_left]
      intro v hv₁ hv₂
      exact hne ((Finset.mem_filter.mp hv₁).2.symm.trans (Finset.mem_filter.mp hv₂).2)
    have hall : (Finset.univ : Finset (Fin m → Bool)).biUnion U_fib = U := by
      ext v
      simp [U_fib]
    rw [← hbi, hall]
  have hex3 : ∃ s : Fin m → Bool, 3 ≤ (U_fib s).card := by
    by_contra hno
    push Not at hno
    have hle2 : ∀ s : Fin m → Bool, (U_fib s).card ≤ 2 := fun s => by have := hno s; omega
    have hsum_le : ∑ s : Fin m → Bool, (U_fib s).card ≤ ∑ _s : Fin m → Bool, 2 :=
      Finset.sum_le_sum (fun s _ => hle2 s)
    have hconst2 : ∑ _s : Fin m → Bool, 2 = 2 ^ (m + 1) := by
      simp [pow_succ, mul_comm]
    omega
  obtain ⟨s, hs3⟩ := hex3
  obtain ⟨a, ha, b, hb, c, hc, hab, hbc, hac⟩ := extract_three_from_finset hs3
  have haU : a ∈ U := (Finset.mem_filter.mp ha).1
  have hbU : b ∈ U := (Finset.mem_filter.mp hb).1
  have hcU : c ∈ U := (Finset.mem_filter.mp hc).1
  have has : signature cuts a = s := (Finset.mem_filter.mp ha).2
  have hbs : signature cuts b = s := (Finset.mem_filter.mp hb).2
  have hcs : signature cuts c = s := (Finset.mem_filter.mp hc).2
  let T := Comp3.triangle a b c hab hbc hac
  have hraw : ∀ i : Fin r,
      (empty : Graph (Fin n)).val (anchors i).1 (anchors i).2 =
        T.val (anchors i).1 (anchors i).2 := by
    intro i
    have hi_bad : (anchors i).1 ∈ Bad := Finset.mem_image_of_mem _ (Finset.mem_univ i)
    have hna : (anchors i).1 ≠ a := fun e => (Finset.mem_sdiff.mp haU).2 (e ▸ hi_bad)
    have hnb : (anchors i).1 ≠ b := fun e => (Finset.mem_sdiff.mp hbU).2 (e ▸ hi_bad)
    have hnc : (anchors i).1 ≠ c := fun e => (Finset.mem_sdiff.mp hcU).2 (e ▸ hi_bad)
    simp [empty, T, Comp3.triangle, hna, hnb, hnc]
  have htab : table cuts empty = table cuts T := by
    funext k
    exact (Comp3.triangle_across_eq hab hbc hac
      (congrFun (has.trans hbs.symm) k) (congrFun (hbs.trans hcs.symm) k)).symm
  have heq := hrec empty T Comp3.empty_even (Comp3.triangle_even a b c hab hbc hac) hraw htab
  exact Comp3.triangle_ne_empty a b c hab hbc hac heq.symm

/-- Multi-anchor address map for `r ≤ 2 ^ m`:
    assigns the first `3 * r` vertices to `r` 3-element fibers `{3k, 3k+1, 3k+2}` (`k < r`),
    and pairs all remaining vertices `≥ 3 * r` into `2-element` fibers `r + (v - 3*r)/2`. -/
def multiRawAddr (r : ℕ) (v : ℕ) : ℕ :=
  if v < 3 * r then v / 3 else r + (v - 3 * r) / 2

def multiRawCuts (n m r : ℕ) : Fin m → Fin n → Bool :=
  fun j v => bitAt (multiRawAddr r v.val) j.val

def multiRawAnchors (n r : ℕ) (hn : 1 ≤ n) (k : Fin r) : Fin n × Fin n :=
  if hk : 3 * k.val + 1 < n then
    (⟨3 * k.val, by omega⟩, ⟨3 * k.val + 1, hk⟩)
  else
    (⟨0, by omega⟩, ⟨0, by omega⟩)

/-- Constructive `r`-raw-edge calibrated recovery theorem (`1 ≤ n`, `r ≤ 2 ^ m`, `n ≤ 2 ^ (m + 1) + r`):
    `multiRawCuts n m r` together with `multiRawAnchors n r hn` uniquely recovers every
    calibrated `EvenDeg` graph on `Fin n`. -/
theorem multiRawCuts_calibrated_recovers {n m r : ℕ}
    (hn : 1 ≤ n) (hr : r ≤ 2 ^ m) (hle : n ≤ 2 ^ (m + 1) + r) :
    MultiRawCalibratedRecovers n m r (multiRawCuts n m r) (multiRawAnchors n r hn) := by
  intro g₁ g₂ hg₁ hg₂ hraw htab
  have hpow : 2 ^ (m + 1) = 2 * 2 ^ m := by rw [pow_succ, mul_comm]
  have haddr_lt : ∀ v : Fin n, multiRawAddr r v.val < 2 ^ m := by
    intro v
    have := v.isLt
    unfold multiRawAddr
    split_ifs <;> omega
  have hcross : ∀ {u w : Fin n}, multiRawAddr r u.val ≠ multiRawAddr r w.val →
      g₁.val u w = g₂.val u w := by
    intro u w hne_addr
    obtain ⟨j, hj⟩ : ∃ j : Fin m, multiRawCuts n m r j u ≠ multiRawCuts n m r j w := by
      by_contra hall
      push Not at hall
      exact hne_addr (nat_eq_of_lt_two_pow_bitAt m (multiRawAddr r u.val) (multiRawAddr r w.val)
        (haddr_lt u) (haddr_lt w) hall)
    have hev := congrFun (congrFun (congrFun htab j) u) w
    simpa [table, across, hj] using hev
  have hparity_solve : ∀ (a b : Fin n),
      (∀ x : Fin n, x ≠ b → g₁.val a x = g₂.val a x) → g₁.val a b = g₂.val a b := by
    intro a b hall_other
    have hfilt : (Finset.univ.erase b).filter (fun x => g₁.val a x = true) =
        (Finset.univ.erase b).filter (fun x => g₂.val a x = true) := by
      ext x
      by_cases hxb : x = b
      · simp [hxb]
      · simp [hxb, hall_other x hxb]
    have hd1 : deg g₁ a % 2 = 0 := hg₁ a
    have hd2 : deg g₂ a % 2 = 0 := hg₂ a
    rw [deg_split_at g₁ a b] at hd1
    rw [deg_split_at g₂ a b, ← hfilt] at hd2
    cases hb1 : g₁.val a b <;> cases hb2 : g₂.val a b
    · rfl
    · simp only [hb1, hb2, Bool.false_eq_true, ↓reduceIte] at hd1 hd2; omega
    · simp only [hb1, hb2, Bool.false_eq_true, ↓reduceIte] at hd1 hd2; omega
    · rfl
  apply Subtype.ext
  funext u w
  by_cases huw : u = w
  · subst huw
    exact (g₁.property.1 u).trans (g₂.property.1 u).symm
  · by_cases haddr : multiRawAddr r u.val = multiRawAddr r w.val
    · by_cases hu_lt : u.val < 3 * r
      · have hw_lt : w.val < 3 * r := by
          by_contra hnw
          unfold multiRawAddr at haddr
          simp only [hu_lt, hnw, ↓reduceIte] at haddr
          omega
        have hdiv3 : u.val / 3 = w.val / 3 := by
          unfold multiRawAddr at haddr
          simpa [hu_lt, hw_lt] using haddr
        obtain ⟨c, huc⟩ : ∃ c : ℕ, u.val / 3 = c := ⟨u.val / 3, rfl⟩
        have hc_lt : c < r := by omega
        by_cases hc2 : 3 * c + 2 < n
        · let v0 : Fin n := ⟨3 * c, by omega⟩
          let v1 : Fin n := ⟨3 * c + 1, by omega⟩
          let v2 : Fin n := ⟨3 * c + 2, hc2⟩
          have h01 : g₁.val v0 v1 = g₂.val v0 v1 := by
            have hk := hraw ⟨c, hc_lt⟩
            have hcond : 3 * c + 1 < n := by omega
            simpa [multiRawAnchors, hcond, v0, v1] using hk
          have h02 : g₁.val v0 v2 = g₂.val v0 v2 := by
            apply hparity_solve v0 v2
            intro x hx2
            by_cases hx0 : x = v0
            · subst hx0; exact (g₁.property.1 v0).trans (g₂.property.1 v0).symm
            · by_cases hx1 : x = v1
              · subst hx1; exact h01
              · have hx_ne0 : x.val ≠ 3 * c := fun e => hx0 (Fin.ext e)
                have hx_ne1 : x.val ≠ 3 * c + 1 := fun e => hx1 (Fin.ext e)
                have hx_ne2 : x.val ≠ 3 * c + 2 := fun e => hx2 (Fin.ext e)
                have hne_ax : multiRawAddr r v0.val ≠ multiRawAddr r x.val := by
                  unfold multiRawAddr
                  dsimp [v0]
                  split_ifs <;> omega
                exact hcross hne_ax
          have h12 : g₁.val v1 v2 = g₂.val v1 v2 := by
            apply hparity_solve v1 v2
            intro x hx2
            by_cases hx1 : x = v1
            · subst hx1; exact (g₁.property.1 v1).trans (g₂.property.1 v1).symm
            · by_cases hx0 : x = v0
              · subst hx0; exact (g₁.property.2 v1 v0).trans (h01.trans (g₂.property.2 v0 v1))
              · have hx_ne0 : x.val ≠ 3 * c := fun e => hx0 (Fin.ext e)
                have hx_ne1 : x.val ≠ 3 * c + 1 := fun e => hx1 (Fin.ext e)
                have hx_ne2 : x.val ≠ 3 * c + 2 := fun e => hx2 (Fin.ext e)
                have hne_ax : multiRawAddr r v1.val ≠ multiRawAddr r x.val := by
                  unfold multiRawAddr
                  dsimp [v1]
                  split_ifs <;> omega
                exact hcross hne_ax
          have hu_cases : u = v0 ∨ u = v1 ∨ u = v2 := by
            rcases (by omega : u.val = 3 * c ∨ u.val = 3 * c + 1 ∨ u.val = 3 * c + 2) with h | h | h
            · exact Or.inl (Fin.ext h)
            · exact Or.inr (Or.inl (Fin.ext h))
            · exact Or.inr (Or.inr (Fin.ext h))
          have hw_cases : w = v0 ∨ w = v1 ∨ w = v2 := by
            have hwc : w.val / 3 = c := hdiv3.symm.trans huc
            rcases (by omega : w.val = 3 * c ∨ w.val = 3 * c + 1 ∨ w.val = 3 * c + 2) with h | h | h
            · exact Or.inl (Fin.ext h)
            · exact Or.inr (Or.inl (Fin.ext h))
            · exact Or.inr (Or.inr (Fin.ext h))
          rcases hu_cases with h_u | h_u | h_u <;> rcases hw_cases with h_w | h_w | h_w <;>
            rw [h_u, h_w]
          · exact (huw (h_u.trans h_w.symm)).elim
          · exact h01
          · exact h02
          · exact (g₁.property.2 v1 v0).trans (h01.trans (g₂.property.2 v0 v1))
          · exact (huw (h_u.trans h_w.symm)).elim
          · exact h12
          · exact (g₁.property.2 v2 v0).trans (h02.trans (g₂.property.2 v0 v2))
          · exact (g₁.property.2 v2 v1).trans (h12.trans (g₂.property.2 v1 v2))
          · exact (huw (h_u.trans h_w.symm)).elim
        · apply hparity_solve u w
          intro x hxw
          by_cases hxu : x = u
          · rw [hxu]; exact (g₁.property.1 u).trans (g₂.property.1 u).symm
          · have huw_val : u.val ≠ w.val := fun e => huw (Fin.ext e)
            have hxu_val : x.val ≠ u.val := fun e => hxu (Fin.ext e)
            have hxw_val : x.val ≠ w.val := fun e => hxw (Fin.ext e)
            have hwc : w.val / 3 = c := hdiv3.symm.trans huc
            have hx_lt_n := x.isLt
            have hne_ux : multiRawAddr r u.val ≠ multiRawAddr r x.val := by
              unfold multiRawAddr
              split_ifs <;> omega
            exact hcross hne_ux
      · have hw_nlt : ¬ w.val < 3 * r := by
          intro hw_lt
          unfold multiRawAddr at haddr
          simp only [hu_lt, hw_lt, ↓reduceIte] at haddr
          omega
        have hdiv2 : (u.val - 3 * r) / 2 = (w.val - 3 * r) / 2 := by
          unfold multiRawAddr at haddr
          simp only [hu_lt, hw_nlt, ↓reduceIte] at haddr
          omega
        apply hparity_solve u w
        intro x hxw
        by_cases hxu : x = u
        · rw [hxu]; exact (g₁.property.1 u).trans (g₂.property.1 u).symm
        · have huw_val : u.val ≠ w.val := fun e => huw (Fin.ext e)
          have hxu_val : x.val ≠ u.val := fun e => hxu (Fin.ext e)
          have hxw_val : x.val ≠ w.val := fun e => hxw (Fin.ext e)
          have hne_ux : multiRawAddr r u.val ≠ multiRawAddr r x.val := by
            unfold multiRawAddr
            split_ifs <;> omega
          exact hcross hne_ux
    · exact hcross haddr

/-- Exact `r`-Raw-Edge Calibrated `EvenDeg` Capacity Iff (`1 ≤ n`, `r ≤ 2 ^ m`):
    For ALL `n ≥ 1`, `m : ℕ`, and `r ≤ 2 ^ m`, `m` cuts + `r` raw-edge probes recover every
    calibrated `EvenDeg` graph on `Fin n` **if and only if** `n ≤ 2 ^ (m + 1) + r`
    (every raw edge buys exact `+1` vertex capacity beyond `2 ^ (m + 1)`, up to `3 · 2^m`)! -/
theorem calibrated_multi_raw_edge_evendeg_iff {n m r : ℕ} (hn : 1 ≤ n) (hr : r ≤ 2 ^ m) :
    (∃ (cuts : Fin m → Fin n → Bool) (anchors : Fin r → Fin n × Fin n),
      MultiRawCalibratedRecovers n m r cuts anchors) ↔
      n ≤ 2 ^ (m + 1) + r := by
  constructor
  · rintro ⟨cuts, anchors, hrec⟩
    by_contra hnot
    exact not_multiRawCalibratedRecovers_of_gt (by omega) cuts anchors hrec
  · intro hle
    exact ⟨multiRawCuts n m r, multiRawAnchors n r hn,
      multiRawCuts_calibrated_recovers hn hr hle⟩

/-- Complete-Graph Antisymmetric Triangle-Potential Calibration Iff (`Synthesis.md` §3 line 47):
    Over ANY nonempty vertex type `V` and ANY additive abelian group `A`, an antisymmetric payment
    `g : V → V → A` (`g i j = - g j i`) admits a vertex potential `p : V → A` (`g i j = p i - p j`)
    **if and only if** every triangle sum vanishes (`∀ i j k, g i j + g j k + g k i = 0`),
    attained constructively by anchoring `p i := g i o`. -/
theorem complete_antisymmetric_triangle_potential_iff {V A : Type*} [Nonempty V] [AddCommGroup A]
    (g : V → V → A) (hanti : ∀ i j : V, g i j = - g j i) :
    (∃ p : V → A, ∀ i j : V, g i j = p i - p j) ↔
      (∀ i j k : V, g i j + g j k + g k i = 0) := by
  constructor
  · rintro ⟨p, hp⟩ i j k
    rw [hp i j, hp j k, hp k i]
    abel
  · intro htri
    obtain ⟨o⟩ := ‹Nonempty V›
    refine ⟨fun i => g i o, ?_⟩
    intro i j
    have hsum := htri i j o
    have hoi : g o i = - g i o := hanti o i
    rw [hoi] at hsum
    exact eq_sub_iff_add_eq.mpr (by
      calc g i j + g j o = (g i j + g j o + - g i o) + g i o := by abel
        _ = 0 + g i o := by rw [hsum]
        _ = g i o := zero_add _)

/-- Sparse 4-Cycle `C_4` Adjacency on `Fin 4` (for stripping complete-graph triangle sufficiency). -/
def c4Adj (i j : Fin 4) : Prop := j = i + 1 ∨ i = j + 1

instance (i j : Fin 4) : Decidable (c4Adj i j) := by
  unfold c4Adj
  infer_instance

/-- Unit antisymmetric circulation flow around `C_4` (`0 → 1 → 2 → 3 → 0`). -/
def c4Circulation (i j : Fin 4) : ℤ :=
  if j = i + 1 then 1 else if i = j + 1 then -1 else 0

/-- Assumption-Stripping Sparse Triangle-Free Circulation Obstruction (`Synthesis.md` §3 line 47):
    On the triangle-free 4-cycle `C_4` (`Fin 4`), `c4Circulation` is antisymmetric and vacuously
    has zero sum on every `C_4`-triangle, yet **admits NO vertex potential `p : Fin 4 → ℤ`
    agreeing with `c4Circulation` on the 4 edges of `C_4`** (`1 + 1 + 1 + 1 = 4 ≠ 0`)! -/
theorem sparse_c4_triangle_free_circulation_obstruction :
    (∀ i j : Fin 4, c4Circulation i j = - c4Circulation j i) ∧
    (∀ i j k : Fin 4, ¬ (c4Adj i j ∧ c4Adj j k ∧ c4Adj k i)) ∧
    (∀ i j k : Fin 4, c4Adj i j → c4Adj j k → c4Adj k i →
      c4Circulation i j + c4Circulation j k + c4Circulation k i = 0) ∧
    ¬ ∃ p : Fin 4 → ℤ, ∀ i j : Fin 4, c4Adj i j → c4Circulation i j = p i - p j := by
  refine ⟨by decide, by decide, ?_, ?_⟩
  · intro i j k hij hjk hki
    have hnot : ¬ (c4Adj i j ∧ c4Adj j k ∧ c4Adj k i) := by revert i j k; decide
    exact False.elim (hnot ⟨hij, hjk, hki⟩)
  · rintro ⟨p, hp⟩
    have h01 : c4Circulation 0 1 = p 0 - p 1 := hp 0 1 (Or.inl rfl)
    have h12 : c4Circulation 1 2 = p 1 - p 2 := hp 1 2 (Or.inl rfl)
    have h23 : c4Circulation 2 3 = p 2 - p 3 := hp 2 3 (Or.inl rfl)
    have h30 : c4Circulation 3 0 = p 3 - p 0 := hp 3 0 (Or.inl rfl)
    have hc01 : c4Circulation 0 1 = 1 := rfl
    have hc12 : c4Circulation 1 2 = 1 := rfl
    have hc23 : c4Circulation 2 3 = 1 := rfl
    have hc30 : c4Circulation 3 0 = 1 := rfl
    linarith

/-! ## Section 11: Level-6 Obelisk Exact `r`-Raw-Edge Uncalibrated Self-Calibration Dichotomy
    (`n ≤ 2 ^ (m + 1) + 2 * (r / 2)`): Even-Jump Staircase, Odd-Fiber Cut-Parity Twist Decoding,
    & Arbitrary `r`-Bit Auxiliary Oracle Collision -/

/-- Uncalibrated `(twist, EvenDeg)` self-calibration using `m` cuts PLUS `r` raw-edge probes:
    equal raw-edge values on `anchors` and equal `m`-cut tables of `maskGraph t g` force
    `t₁ = t₂` and `g₁ = g₂` across all `(t, g) ∈ Bool × EvenDeg(Fin n)`. -/
def MultiAnchoredSelfCalibrates (n m r : ℕ)
    (cuts : Fin m → Fin n → Bool) (anchors : Fin r → Fin n × Fin n) : Prop :=
  ∀ (t₁ t₂ : Bool) (g₁ g₂ : Graph (Fin n)),
    Comp3.EvenDeg g₁ → Comp3.EvenDeg g₂ →
    (∀ i : Fin r, g₁.val (anchors i).1 (anchors i).2 = g₂.val (anchors i).1 (anchors i).2) →
    table cuts (Comp8.maskGraph t₁ g₁) = table cuts (Comp8.maskGraph t₂ g₂) →
    t₁ = t₂ ∧ g₁ = g₂

/-- Loopless multi-anchor probe tuple (`2 ≤ n`): probes `(3k, 3k+1)` inside each 3-element fiber
    when `3k + 1 < n`, and probes the non-loop edge `(0, 1)` otherwise. -/
def multiRawLooplessAnchors (n r : ℕ) (hn : 2 ≤ n) (k : Fin r) : Fin n × Fin n :=
  if hk : 3 * k.val + 1 < n then
    (⟨3 * k.val, by omega⟩, ⟨3 * k.val + 1, hk⟩)
  else
    (⟨0, by omega⟩, ⟨1, by omega⟩)

theorem multiRawLooplessAnchors_ne {n r : ℕ} (hn : 2 ≤ n) (k : Fin r) :
    (multiRawLooplessAnchors n r hn k).1 ≠ (multiRawLooplessAnchors n r hn k).2 := by
  unfold multiRawLooplessAnchors
  split_ifs with hk <;> intro h <;> have hv := congrArg Fin.val h <;> dsimp at hv <;> omega

private lemma multiRawAnchors_eq_of_loopless {n r : ℕ} (hn : 2 ≤ n)
    (g₁ g₂ : Graph (Fin n))
    (hraw : ∀ k : Fin r,
      g₁.val (multiRawLooplessAnchors n r hn k).1 (multiRawLooplessAnchors n r hn k).2 =
      g₂.val (multiRawLooplessAnchors n r hn k).1 (multiRawLooplessAnchors n r hn k).2) :
    ∀ k : Fin r,
      g₁.val (multiRawAnchors n r (by omega) k).1 (multiRawAnchors n r (by omega) k).2 =
      g₂.val (multiRawAnchors n r (by omega) k).1 (multiRawAnchors n r (by omega) k).2 := by
  intro k
  by_cases hk : 3 * k.val + 1 < n
  · have h := hraw k
    simpa [multiRawLooplessAnchors, multiRawAnchors, hk] using h
  · simp [multiRawAnchors, hk, g₁.property.1 _, g₂.property.1 _]

/-- Equal `m`-cut tables under `maskGraph t` hold if and only if equal `m`-cut tables hold
    on the unmasked graphs (`complementGraph` negates every cross-cut off-diagonal entry). -/
theorem table_maskGraph_eq_iff {n m : ℕ} (cuts : Fin m → Fin n → Bool)
    (t : Bool) (g₁ g₂ : Graph (Fin n)) :
    table cuts (Comp8.maskGraph t g₁) = table cuts (Comp8.maskGraph t g₂) ↔
      table cuts g₁ = table cuts g₂ := by
  cases t
  · rfl
  · constructor <;> intro h <;> funext j u w
    · have hev := congrFun (congrFun (congrFun h j) u) w
      by_cases hcut : cuts j u = cuts j w
      · simp [table, across, hcut]
      · have huw : u ≠ w := fun e => hcut (congrArg (cuts j) e)
        simp only [table, across, Comp8.maskGraph, ↓reduceIte, Comp8.complementGraph,
          hcut, huw] at hev ⊢
        exact Bool.not_inj hev
    · have hev := congrFun (congrFun (congrFun h j) u) w
      by_cases hcut : cuts j u = cuts j w
      · simp [table, across, hcut]
      · have huw : u ≠ w := fun e => hcut (congrArg (cuts j) e)
        simp only [table, across, Comp8.maskGraph, ↓reduceIte, Comp8.complementGraph,
          hcut, huw] at hev ⊢
        exact congrArg Bool.not hev

/-- Number of edges of `g` crossing the cut `(S, Finset.univ \ S)`. -/
def cutCrossCount {n : ℕ} (g : Graph (Fin n)) (S : Finset (Fin n)) : ℕ :=
  ∑ u ∈ S, ∑ w ∈ Finset.univ \ S, (if g.val u w = true then 1 else 0)

/-- Universal `EvenDeg` Cut-Crossing Parity Theorem:
    In ANY `EvenDeg` graph `g` on `Fin n`, EVERY vertex subset `S : Finset (Fin n)` has an
    **EVEN** number of crossing edges `cutCrossCount g S % 2 = 0` (`∑_{u ∈ S} deg(u)` minus the
    induced internal degree sum `2 |E(g[S])|` is even!). -/
theorem evenDeg_cutCrossCount_even {n : ℕ} (g : Graph (Fin n)) (hg : Comp3.EvenDeg g)
    (S : Finset (Fin n)) :
    cutCrossCount g S % 2 = 0 := by
  let e : Fin S.card ≃ ↥S := (Fintype.equivFinOfCardEq (Fintype.card_coe S)).symm
  let gS : Graph (Fin S.card) :=
    ⟨fun i j => g.val (e i).val (e j).val,
     ⟨fun i => g.property.1 (e i).val,
      fun i j => g.property.2 (e i).val (e j).val⟩⟩
  have hgS_even : (∑ i : Fin S.card, deg gS i) % 2 = 0 := sum_deg_mod_two_eq_zero gS
  have hsub_sum : ∀ f : Fin n → ℕ, (∑ i : Fin S.card, f (e i).val) = ∑ u ∈ S, f u := by
    intro f
    calc ∑ i : Fin S.card, f (e i).val
        = ∑ x : ↥S, f x.val := e.sum_comp (fun x : ↥S => f x.val)
      _ = ∑ x ∈ S.attach, f x.val := rfl
      _ = ∑ u ∈ S, f u := Finset.sum_attach S f
  have hint_eq : (∑ i : Fin S.card, deg gS i) =
      ∑ u ∈ S, ∑ w ∈ S, (if g.val u w = true then 1 else 0) := by
    have hdeg_i : ∀ i : Fin S.card,
        deg gS i = ∑ w ∈ S, (if g.val (e i).val w = true then 1 else 0) := by
      intro i
      calc deg gS i
          = ∑ j : Fin S.card, (if g.val (e i).val (e j).val = true then 1 else 0) := by
            unfold deg
            simp [gS]
        _ = ∑ w ∈ S, (if g.val (e i).val w = true then 1 else 0) :=
            hsub_sum (fun w => if g.val (e i).val w = true then 1 else 0)
    calc ∑ i : Fin S.card, deg gS i
        = ∑ i : Fin S.card, ∑ w ∈ S, (if g.val (e i).val w = true then 1 else 0) :=
          Finset.sum_congr rfl (fun i _ => hdeg_i i)
      _ = ∑ u ∈ S, ∑ w ∈ S, (if g.val u w = true then 1 else 0) :=
          hsub_sum (fun u => ∑ w ∈ S, (if g.val u w = true then 1 else 0))
  have hdisj : Disjoint S (Finset.univ \ S) := Finset.disjoint_sdiff
  have hunion : S ∪ (Finset.univ \ S) = Finset.univ := Finset.union_sdiff_of_subset (Finset.subset_univ S)
  have hsplit : (∑ u ∈ S, deg g u) =
      (∑ u ∈ S, ∑ w ∈ S, (if g.val u w = true then 1 else 0)) + cutCrossCount g S := by
    unfold cutCrossCount
    rw [← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro u _
    calc deg g u = ∑ w ∈ Finset.univ, (if g.val u w = true then 1 else 0) := by
          unfold deg; simp
      _ = ∑ w ∈ S ∪ (Finset.univ \ S), (if g.val u w = true then 1 else 0) := by
          rw [hunion]
      _ = (∑ w ∈ S, (if g.val u w = true then 1 else 0)) +
          (∑ w ∈ Finset.univ \ S, (if g.val u w = true then 1 else 0)) :=
          Finset.sum_union hdisj
  have hsum_deg_even : (∑ u ∈ S, deg g u) % 2 = 0 := by
    have hdvd : 2 ∣ ∑ u ∈ S, deg g u :=
      Finset.dvd_sum (fun u _ => Nat.dvd_of_mod_eq_zero (hg u))
    exact Nat.mod_eq_zero_of_dvd hdvd
  rw [hint_eq] at hgS_even
  omega

/-- Complement Cut-Crossing Identity:
    `cutCrossCount g S + cutCrossCount (complementGraph g) S = S.card * (n - S.card)`,
    so for even `n` and ANY odd-sized subset `S` (`S.card % 2 = 1`), `cutCrossCount (maskGraph t g) S % 2`
    decodes the global `C76` twist bit `t` directly without needing ANY singleton fiber! -/
theorem cutCrossCount_add_complement {n : ℕ} (g : Graph (Fin n)) (S : Finset (Fin n)) :
    cutCrossCount g S + cutCrossCount (Comp8.complementGraph g) S = S.card * (n - S.card) := by
  have hcard_c : (Finset.univ \ S).card = n - S.card := by
    have hadd := Finset.card_sdiff_add_card_eq_card (Finset.subset_univ S)
    have huniv : (Finset.univ : Finset (Fin n)).card = n := Fintype.card_fin n
    omega
  calc cutCrossCount g S + cutCrossCount (Comp8.complementGraph g) S
      = ∑ u ∈ S, ((∑ w ∈ Finset.univ \ S, (if g.val u w = true then 1 else 0)) +
          (∑ w ∈ Finset.univ \ S, (if (Comp8.complementGraph g).val u w = true then 1 else 0))) := by
        unfold cutCrossCount
        rw [← Finset.sum_add_distrib]
    _ = ∑ u ∈ S, ∑ w ∈ Finset.univ \ S,
          ((if g.val u w = true then 1 else 0) +
            (if (Comp8.complementGraph g).val u w = true then 1 else 0)) := by
        apply Finset.sum_congr rfl
        intro u _
        rw [← Finset.sum_add_distrib]
    _ = ∑ _u ∈ S, ∑ _w ∈ Finset.univ \ S, 1 := by
        apply Finset.sum_congr rfl
        intro u hu
        apply Finset.sum_congr rfl
        intro w hw
        have huw : u ≠ w := fun e => (Finset.mem_sdiff.mp hw).2 (e ▸ hu)
        simp only [Comp8.complementGraph, huw, ↓reduceIte]
        cases g.val u w <;> rfl
    _ = S.card * (n - S.card) := by
        simp [hcard_c]

/-- Edge-wise XOR (symmetric difference) of two symmetric irreflexive graphs. -/
def xorGraph {V : Type} (g₁ g₂ : Graph V) : Graph V :=
  ⟨fun u w => xor (g₁.val u w) (g₂.val u w),
   ⟨fun u => by simp [g₁.property.1 u, g₂.property.1 u],
    fun u w => by simp [g₁.property.2 u w, g₂.property.2 u w]⟩⟩

/-- `EvenDeg` is closed under edge-wise XOR (`deg (g₁ ⊕ g₂) + 2 |N(g₁) ∩ N(g₂)| = deg g₁ + deg g₂`). -/
theorem xorGraph_evenDeg {V : Type} [Fintype V] (g₁ g₂ : Graph V)
    (h₁ : Comp3.EvenDeg g₁) (h₂ : Comp3.EvenDeg g₂) :
    Comp3.EvenDeg (xorGraph g₁ g₂) := by
  intro v
  have hd₁ : deg g₁ v % 2 = 0 := h₁ v
  have hd₂ : deg g₂ v % 2 = 0 := h₂ v
  have hpt : ∀ u : V,
      (if (xorGraph g₁ g₂).val v u = true then 1 else 0) +
        2 * (if (g₁.val v u && g₂.val v u) = true then 1 else 0) =
      (if g₁.val v u = true then 1 else 0) +
        (if g₂.val v u = true then 1 else 0) := by
    intro u
    change (if xor (g₁.val v u) (g₂.val v u) = true then 1 else 0) + _ = _
    cases g₁.val v u <;> cases g₂.val v u <;> rfl
  have hsum : ∑ u : V, ((if (xorGraph g₁ g₂).val v u = true then 1 else 0) +
        2 * (if (g₁.val v u && g₂.val v u) = true then 1 else 0)) =
      ∑ u : V, ((if g₁.val v u = true then 1 else 0) +
        (if g₂.val v u = true then 1 else 0)) :=
    Finset.sum_congr rfl (fun u _ => hpt u)
  rw [Finset.sum_add_distrib, Finset.sum_add_distrib, ← Finset.mul_sum] at hsum
  have hc_xor : (∑ u : V, (if (xorGraph g₁ g₂).val v u = true then 1 else 0)) =
      (Finset.univ.filter (fun u : V => (xorGraph g₁ g₂).val v u = true)).card := by simp
  have hc₁ : (∑ u : V, (if g₁.val v u = true then 1 else 0)) = deg g₁ v := by
    unfold deg; simp
  have hc₂ : (∑ u : V, (if g₂.val v u = true then 1 else 0)) = deg g₂ v := by
    unfold deg; simp
  rw [hc_xor, hc₁, hc₂] at hsum
  omega

/-- Iterated XOR combination of a basis family `B : Idx → Graph V` over a list `L : List Idx`. -/
def listXorGraph {Idx V : Type} (B : Idx → Graph V) (c : Idx → Bool) : List Idx → Graph V
  | [] => empty
  | i :: L => if c i then xorGraph (B i) (listXorGraph B c L) else listXorGraph B c L

private lemma listXorGraph_evenDeg {Idx V : Type} [Fintype V]
    (B : Idx → Graph V) (hB : ∀ i : Idx, Comp3.EvenDeg (B i))
    (c : Idx → Bool) : ∀ L : List Idx, Comp3.EvenDeg (listXorGraph B c L)
  | [] => Comp3.empty_even
  | i :: L => by
      dsimp [listXorGraph]
      split_ifs
      · exact xorGraph_evenDeg (B i) (listXorGraph B c L) (hB i) (listXorGraph_evenDeg B hB c L)
      · exact listXorGraph_evenDeg B hB c L

private lemma listXorGraph_table_eq_empty {Idx V : Type} {m : ℕ}
    (cuts : Fin m → V → Bool) (B : Idx → Graph V)
    (hB_zero : ∀ i : Idx, table cuts (B i) = table cuts empty)
    (c : Idx → Bool) : ∀ L : List Idx, table cuts (listXorGraph B c L) = table cuts empty
  | [] => rfl
  | i :: L => by
      have ih := listXorGraph_table_eq_empty cuts B hB_zero c L
      dsimp [listXorGraph]
      split_ifs
      · funext j u w
        have hBi := congrFun (congrFun (congrFun (hB_zero i) j) u) w
        have hL := congrFun (congrFun (congrFun ih j) u) w
        by_cases hcut : cuts j u = cuts j w
        · simp [table, across, hcut]
        · simp only [table, across, empty, hcut, ↓reduceIte] at hBi hL ⊢
          change xor ((B i).val u w) ((listXorGraph B c L).val u w) = false
          rw [hBi, hL]
          rfl
      · exact ih

private lemma listXorGraph_val_false_of_all_false {Idx V : Type}
    (B : Idx → Graph V) (c : Idx → Bool) (u w : V) :
    ∀ L : List Idx, (∀ j ∈ L, (B j).val u w = false) → (listXorGraph B c L).val u w = false
  | [], _ => rfl
  | j :: L, hall => by
      have hj : (B j).val u w = false := hall j List.mem_cons_self
      have hL : (listXorGraph B c L).val u w = false :=
        listXorGraph_val_false_of_all_false B c u w L (fun x hx => hall x (List.mem_cons_of_mem _ hx))
      dsimp [listXorGraph]
      split_ifs
      · change xor ((B j).val u w) ((listXorGraph B c L).val u w) = false
        rw [hj, hL]
        rfl
      · exact hL

private lemma listXorGraph_val_on_private_edge {Idx V : Type} [DecidableEq Idx]
    (B : Idx → Graph V) (c : Idx → Bool) (i₀ : Idx) (u w : V)
    (hi₀ : (B i₀).val u w = true)
    (hother : ∀ j : Idx, j ≠ i₀ → (B j).val u w = false) :
    ∀ L : List Idx, L.Nodup → i₀ ∈ L → (listXorGraph B c L).val u w = c i₀
  | [], _, hmem => False.elim (List.not_mem_nil hmem)
  | j :: L, hnodup, hmem => by
      obtain ⟨hj_not_mem, hnodup_L⟩ := List.nodup_cons.mp hnodup
      by_cases hji : j = i₀
      · subst hji
        have htail : (listXorGraph B c L).val u w = false :=
          listXorGraph_val_false_of_all_false B c u w L
            (fun x hx => hother x (fun hxi => hj_not_mem (hxi ▸ hx)))
        dsimp [listXorGraph]
        cases hc : c j
        · simp
          exact htail
        · simp only [↓reduceIte]
          change xor ((B j).val u w) ((listXorGraph B c L).val u w) = true
          rw [hi₀, htail]
          rfl
      · have hi_in_L : i₀ ∈ L := by
          rcases List.mem_cons.mp hmem with h | h
          · exact False.elim (hji h.symm)
          · exact h
        have ih := listXorGraph_val_on_private_edge B c i₀ u w hi₀ hother L hnodup_L hi_in_L
        have hj_false : (B j).val u w = false := hother j hji
        dsimp [listXorGraph]
        split_ifs
        · change xor ((B j).val u w) ((listXorGraph B c L).val u w) = c i₀
          rw [hj_false, ih]
          cases c i₀ <;> rfl
        · exact ih

/-- Universal Odd-`n` Arbitrary `r`-Bit Auxiliary Oracle Collision (`n % 2 = 1`, `2 ^ (m + 1) + r ≤ n`):
    Whenever `n` is odd and `n ≥ 2 ^ (m + 1) + r`, EVERY `m`-cut menu `cuts` admits at least
    `2 ^ (r + 1)` distinct `(twist, EvenDeg)` states all sharing the identically ZERO `m`-cut table
    `table cuts empty`, so **ANY** auxiliary hint `aux : Graph (Fin n) → Y` with `|Y| ≤ 2 ^ r`
    (not merely `r` raw-edge probes, even arbitrary nonlinear `r`-bit summaries of `g`!) suffers
    an explicit witness collision `(t₁, g₁) ≠ (t₂, g₂)`! -/
theorem odd_n_zero_table_arbitrary_oracle_collision {n m r : ℕ} {Y : Type*} [Fintype Y]
    (hodd : n % 2 = 1) (hge : 2 ^ (m + 1) + r ≤ n) (hY : Fintype.card Y ≤ 2 ^ r)
    (cuts : Fin m → Fin n → Bool) (aux : Graph (Fin n) → Y) :
    ∃ (t₁ t₂ : Bool) (g₁ g₂ : Graph (Fin n)),
      Comp3.EvenDeg g₁ ∧ Comp3.EvenDeg g₂ ∧
      (t₁, g₁) ≠ (t₂, g₂) ∧
      aux g₁ = aux g₂ ∧
      table cuts (Comp8.maskGraph t₁ g₁) = table cuts empty ∧
      table cuts (Comp8.maskGraph t₂ g₂) = table cuts empty := by
  let F : (Fin m → Bool) → Finset (Fin n) :=
    fun s => Finset.univ.filter (fun v : Fin n => signature cuts v = s)
  have hF_sum : ∑ s : Fin m → Bool, (F s).card = n := by
    have hbi : ((Finset.univ : Finset (Fin m → Bool)).biUnion F).card =
        ∑ s : Fin m → Bool, (F s).card := by
      apply Finset.card_biUnion
      intro s₁ _ s₂ _ hne
      dsimp only [Function.onFun]
      rw [Finset.disjoint_left]
      intro v hv₁ hv₂
      exact hne ((Finset.mem_filter.mp hv₁).2.symm.trans (Finset.mem_filter.mp hv₂).2)
    have hall : (Finset.univ : Finset (Fin m → Bool)).biUnion F = Finset.univ := by
      ext v; simp [F]
    rw [← hbi, hall]
    simp
  let Idx := Σ s : Fin m → Bool, Fin ((F s).card - 2)
  have hr_le_idx : r ≤ Fintype.card Idx := by
    have hcard_idx : Fintype.card Idx = ∑ s : Fin m → Bool, ((F s).card - 2) := by
      simp [Idx]
    have hle_sum : ∑ s : Fin m → Bool, (F s).card ≤
        ∑ s : Fin m → Bool, (2 + ((F s).card - 2)) :=
      Finset.sum_le_sum (fun s _ => by omega)
    rw [Finset.sum_add_distrib] at hle_sum
    have hconst2 : ∑ _s : Fin m → Bool, 2 = 2 ^ (m + 1) := by
      simp [pow_succ, mul_comm]
    rw [hF_sum, hconst2, ← hcard_idx] at hle_sum
    omega
  let eF : ∀ s : Fin m → Bool, Fin (F s).card ≃ ↥(F s) :=
    fun s => (Fintype.equivFinOfCardEq (Fintype.card_coe (F s))).symm
  let vBase0 : Idx → Fin n := fun ⟨s, i⟩ => (eF s ⟨0, by have := i.isLt; omega⟩).val
  let vBase1 : Idx → Fin n := fun ⟨s, i⟩ => (eF s ⟨1, by have := i.isLt; omega⟩).val
  let vLeaf : Idx → Fin n := fun ⟨s, i⟩ => (eF s ⟨i.val + 2, by have := i.isLt; omega⟩).val
  have hv_ne01 : ∀ idx : Idx, vBase0 idx ≠ vBase1 idx := by
    rintro ⟨s, i⟩ h
    have heq := (eF s).injective (Subtype.ext h)
    have hv := congrArg Fin.val heq
    dsimp at hv
    omega
  have hv_ne1L : ∀ idx : Idx, vBase1 idx ≠ vLeaf idx := by
    rintro ⟨s, i⟩ h
    have heq := (eF s).injective (Subtype.ext h)
    have hv := congrArg Fin.val heq
    dsimp at hv
    omega
  have hv_ne0L : ∀ idx : Idx, vBase0 idx ≠ vLeaf idx := by
    rintro ⟨s, i⟩ h
    have heq := (eF s).injective (Subtype.ext h)
    have hv := congrArg Fin.val heq
    dsimp at hv
    omega
  let B : Idx → Graph (Fin n) :=
    fun idx => Comp3.triangle (vBase0 idx) (vBase1 idx) (vLeaf idx)
      (hv_ne01 idx) (hv_ne1L idx) (hv_ne0L idx)
  have hB_even : ∀ idx : Idx, Comp3.EvenDeg (B idx) :=
    fun idx => Comp3.triangle_even _ _ _ _ _ _
  have hB_zero : ∀ idx : Idx, table cuts (B idx) = table cuts empty := by
    rintro ⟨s, i⟩
    have hs0 : signature cuts (vBase0 ⟨s, i⟩) = s :=
      (Finset.mem_filter.mp (eF s ⟨0, by have := i.isLt; omega⟩).property).2
    have hs1 : signature cuts (vBase1 ⟨s, i⟩) = s :=
      (Finset.mem_filter.mp (eF s ⟨1, by have := i.isLt; omega⟩).property).2
    have hsL : signature cuts (vLeaf ⟨s, i⟩) = s :=
      (Finset.mem_filter.mp (eF s ⟨i.val + 2, by have := i.isLt; omega⟩).property).2
    funext k
    exact Comp3.triangle_across_eq (hv_ne01 ⟨s, i⟩) (hv_ne1L ⟨s, i⟩) (hv_ne0L ⟨s, i⟩)
      (congrFun (hs0.trans hs1.symm) k) (congrFun (hs1.trans hsL.symm) k)
  let allIdx : List Idx := (Finset.univ : Finset Idx).toList
  let G : (Idx → Bool) → Graph (Fin n) := fun c => listXorGraph B c allIdx
  have hG_inj : Function.Injective G := by
    intro c₁ c₂ hGeq
    funext idx
    have hself : (B idx).val (vBase0 idx) (vLeaf idx) = true := by
      simp [B, Comp3.triangle]
    have hother : ∀ j : Idx, j ≠ idx → (B j).val (vBase0 idx) (vLeaf idx) = false := by
      rcases idx with ⟨s, i⟩
      rintro ⟨s', j⟩ hne
      by_cases hss : s' = s
      · subst hss
        have hji : j ≠ i := fun e => hne (congrArg (Sigma.mk s') e)
        have hne_L0 : vLeaf ⟨s', i⟩ ≠ vBase0 ⟨s', j⟩ := by
          intro h
          have hv := congrArg Fin.val ((eF s').injective (Subtype.ext h))
          dsimp at hv; omega
        have hne_L1 : vLeaf ⟨s', i⟩ ≠ vBase1 ⟨s', j⟩ := by
          intro h
          have hv := congrArg Fin.val ((eF s').injective (Subtype.ext h))
          dsimp at hv; omega
        have hne_LL : vLeaf ⟨s', i⟩ ≠ vLeaf ⟨s', j⟩ := by
          intro h
          have hv := congrArg Fin.val ((eF s').injective (Subtype.ext h))
          dsimp at hv
          exact hji (Fin.ext (by omega))
        simp [B, Comp3.triangle, hne_L0, hne_L1, hne_LL]
      · have hs0 : signature cuts (vBase0 ⟨s, i⟩) = s :=
          (Finset.mem_filter.mp (eF s ⟨0, by have := i.isLt; omega⟩).property).2
        have hs0' : signature cuts (vBase0 ⟨s', j⟩) = s' :=
          (Finset.mem_filter.mp (eF s' ⟨0, by have := j.isLt; omega⟩).property).2
        have hs1' : signature cuts (vBase1 ⟨s', j⟩) = s' :=
          (Finset.mem_filter.mp (eF s' ⟨1, by have := j.isLt; omega⟩).property).2
        have hsL' : signature cuts (vLeaf ⟨s', j⟩) = s' :=
          (Finset.mem_filter.mp (eF s' ⟨j.val + 2, by have := j.isLt; omega⟩).property).2
        have hn0 : vBase0 ⟨s, i⟩ ≠ vBase0 ⟨s', j⟩ := fun h => hss (hs0'.symm.trans ((congrArg (signature cuts) h).symm.trans hs0))
        have hn1 : vBase0 ⟨s, i⟩ ≠ vBase1 ⟨s', j⟩ := fun h => hss (hs1'.symm.trans ((congrArg (signature cuts) h).symm.trans hs0))
        have hnL : vBase0 ⟨s, i⟩ ≠ vLeaf ⟨s', j⟩ := fun h => hss (hsL'.symm.trans ((congrArg (signature cuts) h).symm.trans hs0))
        simp [B, Comp3.triangle, hn0, hn1, hnL]
    have hnodup : allIdx.Nodup := Finset.nodup_toList _
    have hmem : idx ∈ allIdx := Finset.mem_toList.mpr (Finset.mem_univ idx)
    have hev₁ := listXorGraph_val_on_private_edge B c₁ idx (vBase0 idx) (vLeaf idx)
      hself hother allIdx hnodup hmem
    have hev₂ := listXorGraph_val_on_private_edge B c₂ idx (vBase0 idx) (vLeaf idx)
      hself hother allIdx hnodup hmem
    have heq_val := congrFun (congrFun (congrArg Subtype.val hGeq) (vBase0 idx)) (vLeaf idx)
    exact hev₁.symm.trans (heq_val.trans hev₂)
  let stateGraph : Bool × (Idx → Bool) → Graph (Fin n) :=
    fun tc => if tc.1 then Comp8.complementGraph (G tc.2) else G tc.2
  have hcard_lt : Fintype.card Y < Fintype.card (Bool × (Idx → Bool)) := by
    have hdom : Fintype.card (Bool × (Idx → Bool)) = 2 ^ (Fintype.card Idx + 1) := by
      simp [pow_succ, mul_comm]
    have hpow_lt : 2 ^ r < 2 ^ (Fintype.card Idx + 1) :=
      Nat.pow_lt_pow_right (by omega : 1 < 2) (by omega : r < Fintype.card Idx + 1)
    omega
  obtain ⟨tc₁, tc₂, htc_ne, haux_eq⟩ :=
    Fintype.exists_ne_map_eq_of_card_lt (fun tc : Bool × (Idx → Bool) => aux (stateGraph tc)) hcard_lt
  refine ⟨tc₁.1, tc₂.1, stateGraph tc₁, stateGraph tc₂, ?_, ?_, ?_, haux_eq, ?_, ?_⟩
  · have hGe : Comp3.EvenDeg (G tc₁.2) := listXorGraph_evenDeg B hB_even tc₁.2 allIdx
    cases h1 : tc₁.1
    · simpa [stateGraph, h1] using hGe
    · simpa [stateGraph, h1] using (evenDeg_complement_iff_of_odd hodd (G tc₁.2)).mpr hGe
  · have hGe : Comp3.EvenDeg (G tc₂.2) := listXorGraph_evenDeg B hB_even tc₂.2 allIdx
    cases h2 : tc₂.1
    · simpa [stateGraph, h2] using hGe
    · simpa [stateGraph, h2] using (evenDeg_complement_iff_of_odd hodd (G tc₂.2)).mpr hGe
  · intro hpair
    apply htc_ne
    have ht : tc₁.1 = tc₂.1 := (Prod.mk.inj hpair).1
    have hg : stateGraph tc₁ = stateGraph tc₂ := (Prod.mk.inj hpair).2
    cases tc₁ with
    | mk t₁ c₁ =>
      cases tc₂ with
      | mk t₂ c₂ =>
        dsimp at ht
        subst ht
        cases t₁
        · dsimp [stateGraph] at hg
          exact congrArg (Prod.mk false) (hG_inj hg)
        · dsimp [stateGraph] at hg
          have hg' : G c₁ = G c₂ := by
            calc G c₁ = Comp8.complementGraph (Comp8.complementGraph (G c₁)) :=
                  (Comp8.complementGraph_involutive _).symm
              _ = Comp8.complementGraph (Comp8.complementGraph (G c₂)) := by rw [hg]
              _ = G c₂ := Comp8.complementGraph_involutive _
          exact congrArg (Prod.mk true) (hG_inj hg')
  · cases h1 : tc₁.1
    · simpa [stateGraph, h1, Comp8.maskGraph] using listXorGraph_table_eq_empty cuts B hB_zero tc₁.2 allIdx
    · simp only [stateGraph, h1, ↓reduceIte, Comp8.maskGraph, Comp8.complementGraph_involutive]
      exact listXorGraph_table_eq_empty cuts B hB_zero tc₁.2 allIdx
  · cases h2 : tc₂.1
    · simpa [stateGraph, h2, Comp8.maskGraph] using listXorGraph_table_eq_empty cuts B hB_zero tc₂.2 allIdx
    · simp only [stateGraph, h2, ↓reduceIte, Comp8.maskGraph, Comp8.complementGraph_involutive]
      exact listXorGraph_table_eq_empty cuts B hB_zero tc₂.2 allIdx

/-- Master Level-6 Universal `r`-Raw-Edge Uncalibrated Self-Calibration Staircase Dichotomy
    (`2 ≤ n`, `1 ≤ m`, `1 ≤ r ≤ 2 ^ m`):
    Whereas calibrated `m` cuts + `r` raw edges recover `EvenDeg(Fin n)` iff `n ≤ 2 ^ (m + 1) + r`
    (unit `+1` gain per anchor), **uncalibrated** `(twist, EvenDeg(Fin n))` self-calibrates under
    `m` cuts + `r` raw-edge probes **if and only if**:
    **`n ≤ 2 ^ (m + 1) + 2 * (r / 2)`** (an exact even-jump `+2` staircase every TWO raw edges!),
    attained by loopless anchors (`∀ i, (anchors i).1 ≠ (anchors i).2`)! -/
theorem universal_multi_raw_edge_self_calibration_iff {n m r : ℕ}
    (hn : 2 ≤ n) (hm : 1 ≤ m) (hr1 : 1 ≤ r) (hr : r ≤ 2 ^ m) :
    (∃ (cuts : Fin m → Fin n → Bool) (anchors : Fin r → Fin n × Fin n),
      (∀ i : Fin r, (anchors i).1 ≠ (anchors i).2) ∧
      MultiAnchoredSelfCalibrates n m r cuts anchors) ↔
      n ≤ 2 ^ (m + 1) + 2 * (r / 2) := by
  have hpow : 2 ^ (m + 1) = 2 * 2 ^ m := by rw [pow_succ, mul_comm]
  constructor
  · rintro ⟨cuts, anchors, _, hcal⟩
    by_contra hnot
    by_cases hgt_r : 2 ^ (m + 1) + r < n
    · apply not_multiRawCalibratedRecovers_of_gt hgt_r cuts anchors
      intro g₁ g₂ hg₁ hg₂ hraw htab
      exact (hcal false false g₁ g₂ hg₁ hg₂ hraw htab).2
    · have hn_eq : n = 2 ^ (m + 1) + r := by omega
      have hr_odd : r % 2 = 1 := by omega
      have hn_odd : n % 2 = 1 := by omega
      have hcard_fin : Fintype.card (Fin r → Bool) ≤ 2 ^ r := by simp
      obtain ⟨t₁, t₂, g₁, g₂, hg₁, hg₂, hne, haux, htab₁, htab₂⟩ :=
        odd_n_zero_table_arbitrary_oracle_collision hn_odd (by omega) hcard_fin cuts
          (fun g (i : Fin r) => g.val (anchors i).1 (anchors i).2)
      have hraw : ∀ i : Fin r, g₁.val (anchors i).1 (anchors i).2 =
          g₂.val (anchors i).1 (anchors i).2 := fun i => congrFun haux i
      have hres := hcal t₁ t₂ g₁ g₂ hg₁ hg₂ hraw (htab₁.trans htab₂.symm)
      exact hne (Prod.ext hres.1 hres.2)
  · intro hle
    by_cases hle_base : n ≤ 2 ^ (m + 1)
    · let u₀ : Fin n := ⟨0, by omega⟩
      let v₀ : Fin n := ⟨1, by omega⟩
      have hu₀v₀ : u₀ ≠ v₀ := fun e => by have := congrArg Fin.val e; dsimp [u₀, v₀] at this; omega
      by_cases hn2 : n = 2
      · refine ⟨canonicalCuts n m, fun _ => (u₀, v₀), fun _ => hu₀v₀, ?_⟩
        intro t₁ t₂ g₁ g₂ hg₁ hg₂ _ htab
        have hlt2 : n < 2 ^ (m + 1) := by
          have h2m : 2 ≤ 2 ^ m := by
            have := Nat.pow_le_pow_right (by omega : 1 ≤ 2) hm
            simpa using this
          omega
        exact canonicalCuts_self_calibrates hn (by omega) hlt2 t₁ t₂ g₁ g₂ hg₁ hg₂ htab
      · obtain ⟨cuts, hanch⟩ :=
          (universal_one_raw_edge_self_calibration_iff (by omega) hm hu₀v₀).mpr hle_base
        refine ⟨cuts, fun _ => (u₀, v₀), fun _ => hu₀v₀, ?_⟩
        intro t₁ t₂ g₁ g₂ hg₁ hg₂ hraw htab
        exact hanch t₁ t₂ g₁ g₂ hg₁ hg₂ (hraw ⟨0, hr1⟩) htab
    · have hr2 : 2 ≤ r := by omega
      have h2m : 2 ≤ 2 ^ m := by omega
      rcases Nat.mod_two_eq_zero_or_one n with heven | hodd
      · -- Subcase 2B: Even n > 2^(m+1), decode twist from 3-element fiber S₀ = {0, 1, 2} cut parity!
        have hn6 : 6 ≤ n := by omega
        have hle_r : n ≤ 2 ^ (m + 1) + r := by omega
        refine ⟨multiRawCuts n m r, multiRawLooplessAnchors n r hn,
          multiRawLooplessAnchors_ne hn, ?_⟩
        intro t₁ t₂ g₁ g₂ hg₁ hg₂ hraw htab
        let H₁ := Comp8.maskGraph t₁ g₁
        let H₂ := Comp8.maskGraph t₂ g₂
        have haddr_lt : ∀ v : Fin n, multiRawAddr r v.val < 2 ^ m := by
          intro v; have := v.isLt; unfold multiRawAddr; split_ifs <;> omega
        have hcrossH : ∀ {u w : Fin n}, multiRawAddr r u.val ≠ multiRawAddr r w.val →
            H₁.val u w = H₂.val u w := by
          intro u w hne_addr
          obtain ⟨j, hj⟩ : ∃ j : Fin m, multiRawCuts n m r j u ≠ multiRawCuts n m r j w := by
            by_contra hall
            push Not at hall
            exact hne_addr (nat_eq_of_lt_two_pow_bitAt m (multiRawAddr r u.val) (multiRawAddr r w.val)
              (haddr_lt u) (haddr_lt w) hall)
          have hev := congrFun (congrFun (congrFun htab j) u) w
          simpa [table, across, hj] using hev
        let v₀ : Fin n := ⟨0, by omega⟩
        let v₁ : Fin n := ⟨1, by omega⟩
        let v₂ : Fin n := ⟨2, by omega⟩
        let S₀ : Finset (Fin n) := {v₀, v₁, v₂}
        have hv01 : v₀ ≠ v₁ := fun e => by have := congrArg Fin.val e; dsimp [v₀, v₁] at this; omega
        have hv12 : v₁ ≠ v₂ := fun e => by have := congrArg Fin.val e; dsimp [v₁, v₂] at this; omega
        have hv02 : v₀ ≠ v₂ := fun e => by have := congrArg Fin.val e; dsimp [v₀, v₂] at this; omega
        have hS₀_card : S₀.card = 3 := by
          have hn0 : v₀ ∉ ({v₁, v₂} : Finset (Fin n)) := by simp [hv01, hv02]
          change (insert v₀ ({v₁, v₂} : Finset (Fin n))).card = 3
          rw [Finset.card_insert_of_notMem hn0, Finset.card_pair hv12]
        have hS₀_iff : ∀ v : Fin n, v ∈ S₀ ↔ multiRawAddr r v.val = 0 := by
          intro v
          simp only [S₀, Finset.mem_insert, Finset.mem_singleton]
          constructor
          · rintro (rfl | rfl | rfl) <;> (unfold multiRawAddr; dsimp [v₀, v₁, v₂]; split_ifs <;> omega)
          · intro h0
            unfold multiRawAddr at h0
            split_ifs at h0 with hlt
            · rcases (by omega : v.val = 0 ∨ v.val = 1 ∨ v.val = 2) with h | h | h
              · exact Or.inl (Fin.ext h)
              · exact Or.inr (Or.inl (Fin.ext h))
              · exact Or.inr (Or.inr (Fin.ext h))
            · omega
        have hcross_eq : cutCrossCount H₁ S₀ = cutCrossCount H₂ S₀ := by
          unfold cutCrossCount
          apply Finset.sum_congr rfl
          intro u hu
          apply Finset.sum_congr rfl
          intro w hw
          have hu0 : multiRawAddr r u.val = 0 := (hS₀_iff u).mp hu
          have hw0 : multiRawAddr r w.val ≠ 0 :=
            fun h => (Finset.mem_sdiff.mp hw).2 ((hS₀_iff w).mpr h)
          rw [hcrossH (by omega)]
        have hmod_mask : ∀ (t : Bool) (g : Graph (Fin n)), Comp3.EvenDeg g →
            cutCrossCount (Comp8.maskGraph t g) S₀ % 2 = if t then 1 else 0 := by
          intro t g hg
          have hge := evenDeg_cutCrossCount_even g hg S₀
          cases t
          · simpa [Comp8.maskGraph] using hge
          · simp only [Comp8.maskGraph, ↓reduceIte]
            have hadd := cutCrossCount_add_complement g S₀
            rw [hS₀_card] at hadd
            omega
        have ht_eq : t₁ = t₂ := by
          have hm1 := hmod_mask t₁ g₁ hg₁
          have hm2 := hmod_mask t₂ g₂ hg₂
          change cutCrossCount H₁ S₀ % 2 = if t₁ then 1 else 0 at hm1
          change cutCrossCount H₂ S₀ % 2 = if t₂ then 1 else 0 at hm2
          rw [hcross_eq] at hm1
          cases t₁ <;> cases t₂ <;> simp_all
        subst ht_eq
        refine ⟨rfl, ?_⟩
        have htab_g : table (multiRawCuts n m r) g₁ = table (multiRawCuts n m r) g₂ :=
          (table_maskGraph_eq_iff (multiRawCuts n m r) t₁ g₁ g₂).mp htab
        exact multiRawCuts_calibrated_recovers (by omega) hr hle_r g₁ g₂ hg₁ hg₂
          (multiRawAnchors_eq_of_loopless hn g₁ g₂ hraw) htab_g
      · -- Subcase 2A: Odd n with 2^(m+1) < n ≤ 2^(m+1) + 2*(r/2) - 1 ≤ 2^(m+1) + (r - 1):
        -- use r' = r - 1 intra-fiber anchors + 1 cross-fiber anchor (0, 3) to decode twist t!
        have hn5 : 5 ≤ n := by omega
        let r' : ℕ := r - 1
        have hr'1 : 1 ≤ r' := by omega
        have hr'_le : r' ≤ 2 ^ m := by omega
        have hle_r' : n ≤ 2 ^ (m + 1) + r' := by omega
        let v₀ : Fin n := ⟨0, by omega⟩
        let v₃ : Fin n := ⟨3, by omega⟩
        have hv03 : v₀ ≠ v₃ := fun e => by have := congrArg Fin.val e; dsimp [v₀, v₃] at this; omega
        let oddAnchors : Fin r → Fin n × Fin n := fun k =>
          if hk : k.val < r' then
            multiRawLooplessAnchors n r' hn ⟨k.val, hk⟩
          else
            (v₀, v₃)
        have hoddAnchors_ne : ∀ k : Fin r, (oddAnchors k).1 ≠ (oddAnchors k).2 := by
          intro k
          dsimp [oddAnchors]
          split_ifs with hk
          · exact multiRawLooplessAnchors_ne hn ⟨k.val, hk⟩
          · exact hv03
        refine ⟨multiRawCuts n m r', oddAnchors, hoddAnchors_ne, ?_⟩
        intro t₁ t₂ g₁ g₂ hg₁ hg₂ hraw htab
        have haddr_lt : ∀ v : Fin n, multiRawAddr r' v.val < 2 ^ m := by
          intro v; have := v.isLt; unfold multiRawAddr; split_ifs <;> omega
        have hne_03 : multiRawAddr r' v₀.val ≠ multiRawAddr r' v₃.val := by
          change multiRawAddr r' 0 ≠ multiRawAddr r' 3
          unfold multiRawAddr
          split_ifs <;> omega
        obtain ⟨j₀, hj₀⟩ : ∃ j : Fin m, multiRawCuts n m r' j v₀ ≠ multiRawCuts n m r' j v₃ := by
          by_contra hall
          push Not at hall
          exact hne_03 (nat_eq_of_lt_two_pow_bitAt m (multiRawAddr r' v₀.val) (multiRawAddr r' v₃.val)
            (haddr_lt v₀) (haddr_lt v₃) hall)
        have hH03 : (Comp8.maskGraph t₁ g₁).val v₀ v₃ = (Comp8.maskGraph t₂ g₂).val v₀ v₃ := by
          have hev := congrFun (congrFun (congrFun htab j₀) v₀) v₃
          simpa [table, across, hj₀] using hev
        have hg03 : g₁.val v₀ v₃ = g₂.val v₀ v₃ := by
          have hk := hraw ⟨r', by omega⟩
          have hnot : ¬ (r' < r') := Nat.lt_irrefl r'
          simpa [oddAnchors, hnot] using hk
        have hmask_xor : ∀ (t : Bool) (g : Graph (Fin n)),
            (Comp8.maskGraph t g).val v₀ v₃ = xor t (g.val v₀ v₃) := by
          intro t g
          cases t
          · simp [Comp8.maskGraph]
          · simp only [Comp8.maskGraph, ↓reduceIte, Comp8.complementGraph, hv03]
            cases g.val v₀ v₃ <;> rfl
        have ht_eq : t₁ = t₂ := by
          rw [hmask_xor t₁ g₁, hmask_xor t₂ g₂, hg03] at hH03
          cases t₁ <;> cases t₂ <;> cases g₂.val v₀ v₃ <;> simp_all
        subst ht_eq
        refine ⟨rfl, ?_⟩
        have htab_g : table (multiRawCuts n m r') g₁ = table (multiRawCuts n m r') g₂ :=
          (table_maskGraph_eq_iff (multiRawCuts n m r') t₁ g₁ g₂).mp htab
        have hraw_r' : ∀ k' : Fin r',
            g₁.val (multiRawLooplessAnchors n r' hn k').1 (multiRawLooplessAnchors n r' hn k').2 =
            g₂.val (multiRawLooplessAnchors n r' hn k').1 (multiRawLooplessAnchors n r' hn k').2 := by
          intro k'
          have hk := hraw ⟨k'.val, by omega⟩
          simpa [oddAnchors, k'.isLt] using hk
        exact multiRawCuts_calibrated_recovers (by omega) hr'_le hle_r' g₁ g₂ hg₁ hg₂
          (multiRawAnchors_eq_of_loopless hn g₁ g₂ hraw_r') htab_g

/-! ## Section 12: Level-7 Obelisk Complete Unrestricted All-`(n, m, r)` Calibrated `EvenDeg`
    Quadratic-Convexity Phase Transition (`minCalibratedAnchors n m ≤ r` for ALL `n ≥ 1, m, r : ℕ`) -/

/-- Intra-fiber `EvenDeg` degree-of-freedom count `C(k - 1, 2) = (k - 1) * (k - 2) / 2`
    for a cut fiber of cardinality `k : ℕ`. -/
def fiberAnchorCost (k : ℕ) : ℕ :=
  (k - 1) * (k - 2) / 2

/-- Universal Minimum Raw-Edge Anchor Budget across `2^m` cut fibers on `Fin n` (for ALL `n, m : ℕ`):
    attained by balancing the `2^m` fibers into `n % 2^m` fibers of size `n / 2^m + 1` and
    `2^m - n % 2^m` fibers of size `n / 2^m`. -/
def minCalibratedAnchors (n m : ℕ) : ℕ :=
  (2 ^ m - n % 2 ^ m) * fiberAnchorCost (n / 2 ^ m) +
    (n % 2 ^ m) * fiberAnchorCost (n / 2 ^ m + 1)

/-- Ordered strict pairs `{(u, w) ∈ T × T | u < w}` inside any subset `T : Finset (Fin n)`. -/
def strictPairsOf {n : ℕ} (T : Finset (Fin n)) : Finset (Fin n × Fin n) :=
  (T ×ˢ T).filter (fun p => p.1 < p.2)

theorem strictPairsOf_card {n : ℕ} (T : Finset (Fin n)) :
    (strictPairsOf T).card = T.card * (T.card - 1) / 2 := by
  let gtPairs : Finset (Fin n × Fin n) := (T ×ˢ T).filter (fun p => p.2 < p.1)
  let eqPairs : Finset (Fin n × Fin n) := (T ×ˢ T).filter (fun p => p.1 = p.2)
  have hgt_card : gtPairs.card = (strictPairsOf T).card := by
    apply Finset.card_bij (fun p _ => (p.2, p.1))
    · intro p hp
      rcases Finset.mem_filter.mp hp with ⟨hprod, hlt⟩
      rcases Finset.mem_product.mp hprod with ⟨h1, h2⟩
      exact Finset.mem_filter.mpr ⟨Finset.mem_product.mpr ⟨h2, h1⟩, hlt⟩
    · intro p₁ _ p₂ _ heq
      exact Prod.ext (Prod.mk.inj heq).2 (Prod.mk.inj heq).1
    · intro p hp
      rcases Finset.mem_filter.mp hp with ⟨hprod, hlt⟩
      rcases Finset.mem_product.mp hprod with ⟨h1, h2⟩
      exact ⟨(p.2, p.1), Finset.mem_filter.mpr ⟨Finset.mem_product.mpr ⟨h2, h1⟩, hlt⟩,
        Prod.ext rfl rfl⟩
  have heq_card : eqPairs.card = T.card := by
    apply Finset.card_bij (fun p _ => p.1)
    · intro p hp
      exact (Finset.mem_product.mp (Finset.mem_filter.mp hp).1).1
    · intro p₁ hp₁ p₂ hp₂ he1
      have h1 : p₁.1 = p₁.2 := (Finset.mem_filter.mp hp₁).2
      have h2 : p₂.1 = p₂.2 := (Finset.mem_filter.mp hp₂).2
      exact Prod.ext he1 (h1.symm.trans (he1.trans h2))
    · intro u hu
      exact ⟨(u, u), Finset.mem_filter.mpr ⟨Finset.mem_product.mpr ⟨hu, hu⟩, rfl⟩, rfl⟩
  have hdisj12 : Disjoint (strictPairsOf T) gtPairs := by
    rw [Finset.disjoint_left]
    intro p h1 h2
    exact lt_asymm (Finset.mem_filter.mp h1).2 (Finset.mem_filter.mp h2).2
  have hdisj12_3 : Disjoint (strictPairsOf T ∪ gtPairs) eqPairs := by
    rw [Finset.disjoint_left]
    intro p h12 h3
    have he : p.1 = p.2 := (Finset.mem_filter.mp h3).2
    rcases Finset.mem_union.mp h12 with h1 | h2
    · exact ne_of_lt (Finset.mem_filter.mp h1).2 he
    · exact ne_of_gt (Finset.mem_filter.mp h2).2 he
  have hunion : (strictPairsOf T ∪ gtPairs) ∪ eqPairs = T ×ˢ T := by
    ext p
    simp only [strictPairsOf, gtPairs, eqPairs, Finset.mem_union, Finset.mem_filter]
    constructor
    · rintro ((⟨hp, _⟩ | ⟨hp, _⟩) | ⟨hp, _⟩) <;> exact hp
    · intro hp
      rcases lt_trichotomy p.1 p.2 with hlt | heq | hgt
      · exact Or.inl (Or.inl ⟨hp, hlt⟩)
      · exact Or.inr ⟨hp, heq⟩
      · exact Or.inl (Or.inr ⟨hp, hgt⟩)
  have hsum : 2 * (strictPairsOf T).card + T.card = T.card * T.card := by
    have hc : ((strictPairsOf T ∪ gtPairs) ∪ eqPairs).card = (T ×ˢ T).card :=
      congrArg Finset.card hunion
    rw [Finset.card_union_of_disjoint hdisj12_3, Finset.card_union_of_disjoint hdisj12,
      hgt_card, heq_card, Finset.card_product] at hc
    omega
  cases hk : T.card with
  | zero =>
      rw [hk] at hsum
      omega
  | succ d =>
      rw [hk] at hsum
      have hsq : (d + 1) * d + (d + 1) = (d + 1) * (d + 1) := by ring
      simp only [Nat.add_sub_cancel]
      omega

theorem two_mul_fiberAnchorCost (k : ℕ) :
    2 * fiberAnchorCost k = (k - 1) * (k - 2) := by
  unfold fiberAnchorCost
  have hdvd : 2 ∣ (k - 1) * (k - 2) := by
    by_cases hk : k ≤ 2
    · interval_cases k <;> decide
    · rcases Nat.mod_two_eq_zero_or_one k with h0 | h1
      · exact dvd_mul_of_dvd_right (by omega : 2 ∣ k - 2) (k - 1)
      · exact dvd_mul_of_dvd_left (by omega : 2 ∣ k - 1) (k - 2)
  exact Nat.mul_div_cancel' hdvd

private lemma two_mul_fiberAnchorCost_int {k : ℕ} (hk : 1 ≤ k) :
    2 * (fiberAnchorCost k : ℤ) = ((k : ℤ) - 1) * ((k : ℤ) - 2) := by
  by_cases hk1 : k = 1
  · subst hk1; norm_num [fiberAnchorCost]
  · have hk2 : 2 ≤ k := by omega
    have hnat := two_mul_fiberAnchorCost k
    have hcast : ((2 * fiberAnchorCost k : ℕ) : ℤ) = (((k - 1) * (k - 2) : ℕ) : ℤ) :=
      congrArg Nat.cast hnat
    push_cast [Nat.cast_sub (by omega : 1 ≤ k), Nat.cast_sub hk2] at hcast
    exact hcast

private lemma fiberAnchorCost_succ {q : ℕ} (hq : 1 ≤ q) :
    fiberAnchorCost (q + 1) = fiberAnchorCost q + (q - 1) := by
  rcases q with _ | d
  · omega
  · rcases d with _ | e
    · rfl
    · have h1 := two_mul_fiberAnchorCost (e + 3)
      have h2 := two_mul_fiberAnchorCost (e + 2)
      change 2 * fiberAnchorCost (e + 3) = (e + 2) * (e + 1) at h1
      change 2 * fiberAnchorCost (e + 2) = (e + 1) * e at h2
      have hring : (e + 2) * (e + 1) = (e + 1) * e + 2 * (e + 1) := by ring
      change fiberAnchorCost (e + 3) = fiberAnchorCost (e + 2) + (e + 1)
      omega

private lemma fiberAnchorCost_supporting_hyperplane {q : ℕ} (hq : 1 ≤ q) (k : ℕ) :
    (fiberAnchorCost q : ℤ) + ((q : ℤ) - 1) * ((k : ℤ) - (q : ℤ)) ≤ (fiberAnchorCost k : ℤ) := by
  have h2q := two_mul_fiberAnchorCost_int hq
  rcases k with _ | m
  · have h0 : (fiberAnchorCost 0 : ℤ) = 0 := by rfl
    rw [h0]
    have hq_ge1 : (1 : ℤ) ≤ (q : ℤ) := by exact_mod_cast hq
    have hprod_nn : 0 ≤ ((q : ℤ) - 1) * ((q : ℤ) + 2) :=
      mul_nonneg (by linarith) (by linarith)
    have hid : 2 * ((fiberAnchorCost q : ℤ) + ((q : ℤ) - 1) * ((0 : ℕ) - (q : ℤ))) =
        - (((q : ℤ) - 1) * ((q : ℤ) + 2)) := by
      push_cast
      linarith [h2q, (by ring : ((q : ℤ) - 1) * ((q : ℤ) - 2) + 2 * (((q : ℤ) - 1) * (- (q : ℤ))) =
        - (((q : ℤ) - 1) * ((q : ℤ) + 2)))]
    linarith
  · have hm1 : 1 ≤ m + 1 := Nat.succ_pos m
    have h2k := two_mul_fiberAnchorCost_int hm1
    set d : ℤ := ((m + 1 : ℕ) : ℤ) - (q : ℤ)
    have hd_nn : 0 ≤ d * (d - 1) := by
      by_cases hd1 : 1 ≤ d
      · exact mul_nonneg (by linarith) (by linarith)
      · have hneg : d * (d - 1) = (-d) * (-(d - 1)) := by ring
        rw [hneg]
        exact mul_nonneg (by linarith) (by linarith)
    have hring_d : (((m + 1 : ℕ) : ℤ) - 1) * (((m + 1 : ℕ) : ℤ) - 2) -
        (((q : ℤ) - 1) * ((q : ℤ) - 2) +
          2 * (((q : ℤ) - 1) * (((m + 1 : ℕ) : ℤ) - (q : ℤ)))) = d * (d - 1) := by
      dsimp [d]
      ring
    linarith

/-- Universal Discrete-Convexity Cut-Partition Lower Bound:
    For EVERY `m`-cut menu `cuts : Fin m → Fin n → Bool`, the sum of intra-fiber `EvenDeg`
    anchor costs `∑_s C(|F_s| - 1, 2)` is at least `minCalibratedAnchors n m`. -/
theorem minCalibratedAnchors_le_sum_fibers {n m : ℕ} (cuts : Fin m → Fin n → Bool) :
    minCalibratedAnchors n m ≤
      ∑ s : Fin m → Bool,
        fiberAnchorCost (Finset.univ.filter (fun v : Fin n => signature cuts v = s)).card := by
  let F : (Fin m → Bool) → Finset (Fin n) :=
    fun s => Finset.univ.filter (fun v : Fin n => signature cuts v = s)
  by_cases hlt : n < 2 ^ m
  · have hdiv0 : n / 2 ^ m = 0 := Nat.div_eq_zero_iff.mpr (Or.inr hlt)
    have hmin0 : minCalibratedAnchors n m = 0 := by
      unfold minCalibratedAnchors
      rw [hdiv0]
      rfl
    rw [hmin0]
    exact Nat.zero_le _
  · have hP_pos : 0 < 2 ^ m := pow_pos (by omega) m
    have hq1 : 1 ≤ n / 2 ^ m := Nat.div_pos (by omega) hP_pos
    let q : ℕ := n / 2 ^ m
    have hsum_F : ∑ s : Fin m → Bool, (F s).card = n := (card_fin_eq_sum_fibers cuts).symm
    have hsum_hyp : ∑ s : Fin m → Bool,
        ((fiberAnchorCost q : ℤ) + ((q : ℤ) - 1) * (((F s).card : ℤ) - (q : ℤ))) ≤
        ∑ s : Fin m → Bool, (fiberAnchorCost (F s).card : ℤ) :=
      Finset.sum_le_sum (fun s _ => fiberAnchorCost_supporting_hyperplane hq1 (F s).card)
    have hcard_sig : (Finset.univ : Finset (Fin m → Bool)).card = 2 ^ m := by
      simp [Fintype.card_bool]
    have hlhs : (∑ s : Fin m → Bool,
        ((fiberAnchorCost q : ℤ) + ((q : ℤ) - 1) * (((F s).card : ℤ) - (q : ℤ)))) =
        (2 ^ m : ℤ) * (fiberAnchorCost q : ℤ) +
          ((q : ℤ) - 1) * ((n : ℤ) - (2 ^ m : ℤ) * (q : ℤ)) := by
      rw [Finset.sum_add_distrib, ← Finset.mul_sum, Finset.sum_sub_distrib]
      have hc1 : (∑ _s : Fin m → Bool, (fiberAnchorCost q : ℤ)) =
          (2 ^ m : ℤ) * (fiberAnchorCost q : ℤ) := by
        simp [hcard_sig]
      have hc2 : (∑ _s : Fin m → Bool, (q : ℤ)) = (2 ^ m : ℤ) * (q : ℤ) := by
        simp [hcard_sig]
      have hcF : (∑ s : Fin m → Bool, ((F s).card : ℤ)) = (n : ℤ) := by
        exact_mod_cast hsum_F
      rw [hc1, hc2, hcF]
    have hmin_eq : (minCalibratedAnchors n m : ℤ) =
        (2 ^ m : ℤ) * (fiberAnchorCost q : ℤ) +
          ((q : ℤ) - 1) * ((n : ℤ) - (2 ^ m : ℤ) * (q : ℤ)) := by
      have hrem_lt : n % 2 ^ m < 2 ^ m := Nat.mod_lt n hP_pos
      have hdiv_mod : 2 ^ m * q + n % 2 ^ m = n := Nat.div_add_mod n (2 ^ m)
      have hf_succ : fiberAnchorCost (q + 1) = fiberAnchorCost q + (q - 1) :=
        fiberAnchorCost_succ hq1
      have hmin_nat : minCalibratedAnchors n m =
          2 ^ m * fiberAnchorCost q + (n % 2 ^ m) * (q - 1) := by
        unfold minCalibratedAnchors
        change (2 ^ m - n % 2 ^ m) * fiberAnchorCost q +
          (n % 2 ^ m) * fiberAnchorCost (q + 1) = _
        rw [hf_succ, Nat.mul_add, ← add_assoc, ← Nat.add_mul,
          Nat.sub_add_cancel (le_of_lt hrem_lt)]
      have hcast : (minCalibratedAnchors n m : ℤ) =
          (2 ^ m : ℤ) * (fiberAnchorCost q : ℤ) + ((n % 2 ^ m : ℕ) : ℤ) * ((q : ℤ) - 1) := by
        rw [hmin_nat, Nat.cast_add, Nat.cast_mul, Nat.cast_mul, Nat.cast_pow, Nat.cast_ofNat,
          Nat.cast_sub hq1, Nat.cast_one]
      have hrem_int : ((n % 2 ^ m : ℕ) : ℤ) = (n : ℤ) - (2 ^ m : ℤ) * (q : ℤ) := by
        have hd_int : ((2 ^ m * q + n % 2 ^ m : ℕ) : ℤ) = (n : ℤ) :=
          congrArg Nat.cast hdiv_mod
        rw [Nat.cast_add, Nat.cast_mul, Nat.cast_pow, Nat.cast_ofNat] at hd_int
        linarith
      rw [hcast, hrem_int]
      ring
    rw [hlhs, ← hmin_eq] at hsum_hyp
    exact_mod_cast hsum_hyp

/-- Universal Calibrated Arbitrary-Oracle Collision Theorem (`r < minCalibratedAnchors n m`):
    Whenever `r < minCalibratedAnchors n m`, for EVERY `m`-cut menu `cuts` and **EVERY** auxiliary
    `r`-bit summary `aux : Graph (Fin n) → Y` (`|Y| ≤ 2^r`), there exist two distinct `EvenDeg`
    graphs `g₁ ≠ g₂` sharing `aux g₁ = aux g₂` and `table cuts g₁ = table cuts g₂ = table cuts empty`! -/
theorem arbitrary_oracle_collision_below_minCalibratedAnchors {n m r : ℕ} {Y : Type*} [Fintype Y]
    (hlt : r < minCalibratedAnchors n m) (hY : Fintype.card Y ≤ 2 ^ r)
    (cuts : Fin m → Fin n → Bool) (aux : Graph (Fin n) → Y) :
    ∃ g₁ g₂ : Graph (Fin n),
      Comp3.EvenDeg g₁ ∧ Comp3.EvenDeg g₂ ∧
      g₁ ≠ g₂ ∧
      aux g₁ = aux g₂ ∧
      table cuts g₁ = table cuts empty ∧
      table cuts g₂ = table cuts empty := by
  let F : (Fin m → Bool) → Finset (Fin n) :=
    fun s => Finset.univ.filter (fun v : Fin n => signature cuts v = s)
  let nonApex : (Fin m → Bool) → Finset (Fin n) :=
    fun s => if hne : (F s).Nonempty then (F s).erase ((F s).min' hne) else ∅
  have hnonApex_sub : ∀ s : Fin m → Bool, nonApex s ⊆ F s := by
    intro s
    dsimp [nonApex]
    split_ifs with hne
    · exact Finset.erase_subset _ _
    · exact Finset.empty_subset _
  have hstrict_card : ∀ s : Fin m → Bool,
      (strictPairsOf (nonApex s)).card = fiberAnchorCost (F s).card := by
    intro s
    rw [strictPairsOf_card]
    dsimp [nonApex]
    split_ifs with hne
    · have hmem : (F s).min' hne ∈ F s := Finset.min'_mem (F s) hne
      have hce : ((F s).erase ((F s).min' hne)).card = (F s).card - 1 :=
        Finset.card_erase_of_mem hmem
      rw [hce]
      rfl
    · rw [Finset.not_nonempty_iff_eq_empty.mp hne]
      rfl
  let AllPairs : Finset (Fin n × Fin n) :=
    Finset.univ.biUnion (fun s : Fin m → Bool => strictPairsOf (nonApex s))
  have hdisj_pairs : ∀ s₁ ∈ (Finset.univ : Finset (Fin m → Bool)),
      ∀ s₂ ∈ (Finset.univ : Finset (Fin m → Bool)), s₁ ≠ s₂ →
        Disjoint (strictPairsOf (nonApex s₁)) (strictPairsOf (nonApex s₂)) := by
    intro s₁ _ s₂ _ hne
    rw [Finset.disjoint_left]
    intro p hp₁ hp₂
    have hu₁ : p.1 ∈ F s₁ := hnonApex_sub s₁ (Finset.mem_product.mp (Finset.mem_filter.mp hp₁).1).1
    have hu₂ : p.1 ∈ F s₂ := hnonApex_sub s₂ (Finset.mem_product.mp (Finset.mem_filter.mp hp₂).1).1
    exact hne ((Finset.mem_filter.mp hu₁).2.symm.trans (Finset.mem_filter.mp hu₂).2)
  have hAll_card : minCalibratedAnchors n m ≤ AllPairs.card := by
    have hc : AllPairs.card = ∑ s : Fin m → Bool, fiberAnchorCost (F s).card := by
      dsimp [AllPairs]
      rw [Finset.card_biUnion hdisj_pairs]
      exact Finset.sum_congr rfl (fun s _ => hstrict_card s)
    rw [hc]
    exact minCalibratedAnchors_le_sum_fibers cuts
  let Idx := ↥AllPairs
  have hpair_props : ∀ idx : Idx,
      let u := idx.val.1
      let w := idx.val.2
      let s := signature cuts u
      ∃ hne : (F s).Nonempty,
        (F s).min' hne < u ∧ u < w ∧ signature cuts w = s := by
    intro idx
    rcases Finset.mem_biUnion.mp idx.property with ⟨s₀, _, hp⟩
    rcases Finset.mem_filter.mp hp with ⟨hprod, huw_lt⟩
    rcases Finset.mem_product.mp hprod with ⟨hu_na, hw_na⟩
    have hsu : signature cuts idx.val.1 = s₀ :=
      (Finset.mem_filter.mp (hnonApex_sub s₀ hu_na)).2
    have hsw : signature cuts idx.val.2 = s₀ :=
      (Finset.mem_filter.mp (hnonApex_sub s₀ hw_na)).2
    subst hsu
    have hne : (F (signature cuts idx.val.1)).Nonempty :=
      ⟨idx.val.1, hnonApex_sub _ hu_na⟩
    have hu_er : idx.val.1 ∈ (F (signature cuts idx.val.1)).erase
        ((F (signature cuts idx.val.1)).min' hne) := by
      simpa [nonApex, hne] using hu_na
    have hu_ne_min : idx.val.1 ≠ (F (signature cuts idx.val.1)).min' hne :=
      (Finset.mem_erase.mp hu_er).1
    have hmin_le : (F (signature cuts idx.val.1)).min' hne ≤ idx.val.1 :=
      Finset.min'_le _ _ (Finset.mem_erase.mp hu_er).2
    exact ⟨hne, lt_of_le_of_ne hmin_le hu_ne_min.symm, huw_lt, hsw⟩
  let apexOf : Idx → Fin n := fun idx =>
    (F (signature cuts idx.val.1)).min' (hpair_props idx).choose
  have hapex_lt_u : ∀ idx : Idx, apexOf idx < idx.val.1 :=
    fun idx => (hpair_props idx).choose_spec.1
  have hu_lt_w : ∀ idx : Idx, idx.val.1 < idx.val.2 :=
    fun idx => (hpair_props idx).choose_spec.2.1
  have hw_sig : ∀ idx : Idx, signature cuts idx.val.2 = signature cuts idx.val.1 :=
    fun idx => (hpair_props idx).choose_spec.2.2
  have hapex_sig : ∀ idx : Idx, signature cuts (apexOf idx) = signature cuts idx.val.1 := by
    intro idx
    have hmem : apexOf idx ∈ F (signature cuts idx.val.1) :=
      Finset.min'_mem _ (hpair_props idx).choose
    exact (Finset.mem_filter.mp hmem).2
  let B : Idx → Graph (Fin n) := fun idx =>
    Comp3.triangle (apexOf idx) idx.val.1 idx.val.2
      (ne_of_lt (hapex_lt_u idx))
      (ne_of_lt (hu_lt_w idx))
      (ne_of_lt (lt_trans (hapex_lt_u idx) (hu_lt_w idx)))
  have hB_even : ∀ idx : Idx, Comp3.EvenDeg (B idx) :=
    fun idx => Comp3.triangle_even _ _ _ _ _ _
  have hB_zero : ∀ idx : Idx, table cuts (B idx) = table cuts empty := by
    intro idx
    funext k
    exact Comp3.triangle_across_eq
      (ne_of_lt (hapex_lt_u idx))
      (ne_of_lt (hu_lt_w idx))
      (ne_of_lt (lt_trans (hapex_lt_u idx) (hu_lt_w idx)))
      (congrFun (hapex_sig idx) k)
      (congrFun (hw_sig idx).symm k)
  let allIdx : List Idx := (Finset.univ : Finset Idx).toList
  let G : (Idx → Bool) → Graph (Fin n) := fun c => listXorGraph B c allIdx
  have hG_inj : Function.Injective G := by
    intro c₁ c₂ hGeq
    funext idx
    have hself : (B idx).val idx.val.1 idx.val.2 = true := by
      simp [B, Comp3.triangle]
    have hother : ∀ j : Idx, j ≠ idx → (B j).val idx.val.1 idx.val.2 = false := by
      intro j hne
      by_cases hsig : signature cuts j.val.1 = signature cuts idx.val.1
      · have hapex_eq : apexOf j = apexOf idx := by
          dsimp [apexOf]
          generalize_proofs pf1 pf2
          revert pf1 pf2
          rw [hsig]
          intro pf1 pf2
          rfl
        have hu_ne_ap : idx.val.1 ≠ apexOf j := by
          rw [hapex_eq]; exact ne_of_gt (hapex_lt_u idx)
        have hw_ne_ap : idx.val.2 ≠ apexOf j := by
          rw [hapex_eq]; exact ne_of_gt (lt_trans (hapex_lt_u idx) (hu_lt_w idx))
        have hpair_ne : j.val ≠ idx.val := fun e => hne (Subtype.ext e)
        have hu_lt := hu_lt_w idx
        have hju_lt := hu_lt_w j
        simp only [B, Comp3.triangle, decide_eq_false_iff_not]
        rintro (⟨h1, _⟩ | ⟨_, h2⟩ | ⟨h1, h2⟩ | ⟨h1, h2⟩ | ⟨h1, _⟩ | ⟨_, h2⟩)
        · exact hu_ne_ap h1
        · exact hw_ne_ap h2
        · exact hpair_ne (Prod.ext h1.symm h2.symm)
        · exact lt_asymm hu_lt (by rw [h1, h2]; exact hju_lt)
        · exact hu_ne_ap h1
        · exact hw_ne_ap h2
      · have hn0 : idx.val.1 ≠ apexOf j := fun h =>
          hsig ((hapex_sig j).symm.trans (congrArg (signature cuts) h.symm))
        have hn1 : idx.val.1 ≠ j.val.1 := fun h =>
          hsig (congrArg (signature cuts) h.symm)
        have hn2 : idx.val.1 ≠ j.val.2 := fun h =>
          hsig ((hw_sig j).symm.trans (congrArg (signature cuts) h.symm))
        simp [B, Comp3.triangle, hn0, hn1, hn2]
    have hnodup : allIdx.Nodup := Finset.nodup_toList _
    have hmem : idx ∈ allIdx := Finset.mem_toList.mpr (Finset.mem_univ idx)
    have hev₁ := listXorGraph_val_on_private_edge B c₁ idx idx.val.1 idx.val.2
      hself hother allIdx hnodup hmem
    have hev₂ := listXorGraph_val_on_private_edge B c₂ idx idx.val.1 idx.val.2
      hself hother allIdx hnodup hmem
    have heq_val := congrFun (congrFun (congrArg Subtype.val hGeq) idx.val.1) idx.val.2
    exact hev₁.symm.trans (heq_val.trans hev₂)
  have hcard_lt : Fintype.card Y < Fintype.card (Idx → Bool) := by
    have hidx_card : Fintype.card Idx = AllPairs.card := Fintype.card_coe AllPairs
    have hdom : Fintype.card (Idx → Bool) = 2 ^ AllPairs.card := by
      simp [hidx_card]
    have hpow_lt : 2 ^ r < 2 ^ AllPairs.card :=
      Nat.pow_lt_pow_right (by omega : 1 < 2) (by omega : r < AllPairs.card)
    omega
  obtain ⟨c₁, c₂, hc_ne, haux_eq⟩ :=
    Fintype.exists_ne_map_eq_of_card_lt (fun c : Idx → Bool => aux (G c)) hcard_lt
  exact ⟨G c₁, G c₂,
    listXorGraph_evenDeg B hB_even c₁ allIdx,
    listXorGraph_evenDeg B hB_even c₂ allIdx,
    fun hEq => hc_ne (hG_inj hEq),
    haux_eq,
    listXorGraph_table_eq_empty cuts B hB_zero c₁ allIdx,
    listXorGraph_table_eq_empty cuts B hB_zero c₂ allIdx⟩

/-- Balanced residue-modulo-`2^m` cut menu `j, v ↦ bitAt (v % 2^m) j`. -/
def modPowCuts (n m : ℕ) : Fin m → Fin n → Bool :=
  fun j v => bitAt (v.val % 2 ^ m) j.val

/-- Non-apex intra-fiber ordered pairs `{(u, w) | u < w, u % 2^m = w % 2^m, 2^m ≤ u}` for `modPowCuts n m`. -/
def nonApexSameModPairs (n m : ℕ) : Finset (Fin n × Fin n) :=
  Finset.univ.filter (fun p : Fin n × Fin n =>
    p.1.val < p.2.val ∧
    p.1.val % 2 ^ m = p.2.val % 2 ^ m ∧
    2 ^ m ≤ p.1.val)

theorem nonApexSameModPairs_card (n m : ℕ) :
    (nonApexSameModPairs n m).card = minCalibratedAnchors n m := by
  let P : ℕ := 2 ^ m
  have hP_pos : 0 < P := pow_pos (by omega) m
  let q : ℕ := n / P
  let rem : ℕ := n % P
  have hn_decomp : P * q + rem = n := Nat.div_add_mod n P
  let nonApexR : Fin P → Finset (Fin n) := fun a =>
    Finset.univ.filter (fun v : Fin n => v.val % P = a.val ∧ P ≤ v.val)
  have hbi_eq : nonApexSameModPairs n m =
      Finset.univ.biUnion (fun a : Fin P => strictPairsOf (nonApexR a)) := by
    ext p
    simp only [nonApexSameModPairs, strictPairsOf, nonApexR, P,
      Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_biUnion, Finset.mem_product]
    constructor
    · rintro ⟨hlt, hmod, hge⟩
      have ha_lt : p.1.val % 2 ^ m < 2 ^ m := Nat.mod_lt _ hP_pos
      refine ⟨⟨p.1.val % 2 ^ m, ha_lt⟩, ⟨⟨rfl, hge⟩, ⟨hmod.symm, by omega⟩⟩, hlt⟩
    · rintro ⟨a, ⟨⟨h1m, h1g⟩, ⟨h2m, _⟩⟩, hlt⟩
      exact ⟨hlt, h1m.trans h2m.symm, h1g⟩
  have hdisj_R : ∀ a₁ ∈ (Finset.univ : Finset (Fin P)),
      ∀ a₂ ∈ (Finset.univ : Finset (Fin P)), a₁ ≠ a₂ →
        Disjoint (strictPairsOf (nonApexR a₁)) (strictPairsOf (nonApexR a₂)) := by
    intro a₁ _ a₂ _ hne
    rw [Finset.disjoint_left]
    intro p hp₁ hp₂
    have hm1 := (Finset.mem_filter.mp (Finset.mem_product.mp (Finset.mem_filter.mp hp₁).1).1).2.1
    have hm2 := (Finset.mem_filter.mp (Finset.mem_product.mp (Finset.mem_filter.mp hp₂).1).1).2.1
    exact hne (Fin.ext (hm1.symm.trans hm2))
  have hcard_R : ∀ a : Fin P,
      (nonApexR a).card = if a.val < rem then q else q - 1 := by
    intro a
    let L : ℕ := if a.val < rem then q else q - 1
    have hlt_n_iff : ∀ t : ℕ, a.val + (t + 1) * P < n ↔ t < L := by
      intro t
      dsimp [L]
      split_ifs with ha_rem
      · constructor
        · intro hlt_n
          by_contra hnot
          have hle_mul := Nat.mul_le_mul_right P (by omega : q + 1 ≤ t + 1)
          rw [Nat.succ_mul, mul_comm q P] at hle_mul
          have hrem_lt : rem < P := Nat.mod_lt n hP_pos
          omega
        · intro ht
          have hle_mul := Nat.mul_le_mul_right P (by omega : t + 1 ≤ q)
          rw [mul_comm q P] at hle_mul
          omega
      · constructor
        · intro hlt_n
          by_contra hnot
          by_cases hq0 : q = 0
          · have : P * q = 0 := by simp [hq0]
            omega
          · have hle_mul := Nat.mul_le_mul_right P (by omega : q ≤ t + 1)
            rw [mul_comm q P] at hle_mul
            omega
        · intro ht
          have hq1 : 1 ≤ q := by omega
          have hle_mul := Nat.mul_le_mul_right P (by omega : (t + 1) + 1 ≤ q)
          rw [Nat.succ_mul, mul_comm q P] at hle_mul
          have ha_lt : a.val < P := a.isLt
          omega
    have hbij : (Finset.univ : Finset (Fin L)).card = (nonApexR a).card := by
      apply Finset.card_bij (fun (t : Fin L) _ =>
        (⟨a.val + (t.val + 1) * P, (hlt_n_iff t.val).mpr t.isLt⟩ : Fin n))
      · intro t _
        refine Finset.mem_filter.mpr ⟨Finset.mem_univ _, ?_, ?_⟩
        · dsimp only
          rw [Nat.add_mul_mod_self_right, Nat.mod_eq_of_lt a.isLt]
        · dsimp only
          have h1 : 1 * P ≤ (t.val + 1) * P := Nat.mul_le_mul_right P (by omega)
          omega
      · intro t₁ _ t₂ _ heq
        have hv := congrArg Fin.val heq
        dsimp at hv
        have hmul : (t₁.val + 1) * P = (t₂.val + 1) * P := by omega
        have hsucc := Nat.eq_of_mul_eq_mul_right hP_pos hmul
        exact Fin.ext (by omega)
      · intro v hv
        rcases Finset.mem_filter.mp hv with ⟨_, hv_mod, hv_ge⟩
        have hq_pos : 1 ≤ v.val / P := Nat.div_pos hv_ge hP_pos
        let t : ℕ := v.val / P - 1
        have hv_eq : a.val + (t + 1) * P = v.val := by
          have hd := Nat.div_add_mod v.val P
          have ht1 : t + 1 = v.val / P := by omega
          rw [ht1, ← hv_mod, mul_comm, add_comm]
          exact hd
        have ht_lt : t < L := (hlt_n_iff t).mp (by rw [hv_eq]; exact v.isLt)
        exact ⟨⟨t, ht_lt⟩, Finset.mem_univ _, Fin.ext hv_eq⟩
    simpa [L] using hbij.symm
  have hstrict_R : ∀ a : Fin P,
      (strictPairsOf (nonApexR a)).card =
        if a.val < rem then fiberAnchorCost (q + 1) else fiberAnchorCost q := by
    intro a
    rw [strictPairsOf_card, hcard_R a]
    split_ifs
    · rfl
    · rfl
  rw [hbi_eq, Finset.card_biUnion hdisj_R]
  have hsum_split : (∑ a : Fin P, (strictPairsOf (nonApexR a)).card) =
      ∑ a : Fin P, (if a.val < rem then fiberAnchorCost (q + 1) else fiberAnchorCost q) :=
    Finset.sum_congr rfl (fun a _ => hstrict_R a)
  rw [hsum_split]
  let Low : Finset (Fin P) := Finset.univ.filter (fun a : Fin P => a.val < rem)
  let High : Finset (Fin P) := Finset.univ.filter (fun a : Fin P => ¬ (a.val < rem))
  have hdisj_LH : Disjoint Low High := by
    rw [Finset.disjoint_left]
    intro a h1 h2
    exact (Finset.mem_filter.mp h2).2 (Finset.mem_filter.mp h1).2
  have hunion_LH : Low ∪ High = Finset.univ := by
    ext a
    by_cases h : a.val < rem
    · simp [Low, High, h]
    · simp only [Low, High, Finset.mem_union, Finset.mem_filter, Finset.mem_univ, true_and, h,
        false_or, not_false_eq_true]
  have hLow_card : Low.card = rem := by
    have hrem_lt : rem < P := Nat.mod_lt n hP_pos
    have hb : (Finset.univ : Finset (Fin rem)).card = Low.card := by
      apply Finset.card_bij (fun (i : Fin rem) _ => (⟨i.val, lt_trans i.isLt hrem_lt⟩ : Fin P))
      · intro i _; exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, i.isLt⟩
      · intro i₁ _ i₂ _ he; exact Fin.ext (Fin.mk.inj he)
      · intro a ha
        have hal : a.val < rem := (Finset.mem_filter.mp ha).2
        exact ⟨⟨a.val, hal⟩, Finset.mem_univ _, Fin.ext rfl⟩
    simpa using hb.symm
  have hHigh_card : High.card = P - rem := by
    have hc : (Low ∪ High).card = (Finset.univ : Finset (Fin P)).card :=
      congrArg Finset.card hunion_LH
    rw [Finset.card_union_of_disjoint hdisj_LH, hLow_card, Finset.card_univ, Fintype.card_fin] at hc
    omega
  rw [← hunion_LH, Finset.sum_union hdisj_LH]
  have hsL : (∑ a ∈ Low, (if a.val < rem then fiberAnchorCost (q + 1) else fiberAnchorCost q)) =
      rem * fiberAnchorCost (q + 1) := by
    have hcon : ∀ a ∈ Low,
        (if a.val < rem then fiberAnchorCost (q + 1) else fiberAnchorCost q) =
          fiberAnchorCost (q + 1) := by
      intro a ha
      simp [(Finset.mem_filter.mp ha).2]
    rw [Finset.sum_congr rfl hcon]
    simp [hLow_card]
  have hsH : (∑ a ∈ High, (if a.val < rem then fiberAnchorCost (q + 1) else fiberAnchorCost q)) =
      (P - rem) * fiberAnchorCost q := by
    have hcon : ∀ a ∈ High,
        (if a.val < rem then fiberAnchorCost (q + 1) else fiberAnchorCost q) =
          fiberAnchorCost q := by
      intro a ha
      have hna : ¬ (a.val < rem) := (Finset.mem_filter.mp ha).2
      simp only [hna, ↓reduceIte]
    rw [Finset.sum_congr rfl hcon]
    simp [hHigh_card]
  rw [hsL, hsH, add_comm]
  rfl

/-- Master Level-7 Complete Unrestricted All-`(n, m, r)` Calibrated `EvenDeg` Phase Transition
    (`1 ≤ n`, ALL `m : ℕ` including `m = 0`, ALL `r : ℕ` with ZERO upper cap on `r`!):
    `m` cuts + `r` raw-edge probes recover every calibrated `EvenDeg` graph on `Fin n`
    **if and only if** `minCalibratedAnchors n m ≤ r`! -/
theorem all_nmr_calibrated_evendeg_iff {n m r : ℕ} (hn : 1 ≤ n) :
    (∃ (cuts : Fin m → Fin n → Bool) (anchors : Fin r → Fin n × Fin n),
      MultiRawCalibratedRecovers n m r cuts anchors) ↔
      minCalibratedAnchors n m ≤ r := by
  constructor
  · rintro ⟨cuts, anchors, hrec⟩
    by_contra hnot
    have hlt : r < minCalibratedAnchors n m := by omega
    have hY : Fintype.card (Fin r → Bool) ≤ 2 ^ r := by simp
    obtain ⟨g₁, g₂, hg₁, hg₂, hne, haux, htab₁, htab₂⟩ :=
      arbitrary_oracle_collision_below_minCalibratedAnchors hlt hY cuts
        (fun g (i : Fin r) => g.val (anchors i).1 (anchors i).2)
    have hraw : ∀ i : Fin r,
        g₁.val (anchors i).1 (anchors i).2 = g₂.val (anchors i).1 (anchors i).2 :=
      fun i => congrFun haux i
    exact hne (hrec g₁ g₂ hg₁ hg₂ hraw (htab₁.trans htab₂.symm))
  · intro hle
    let Pairs := nonApexSameModPairs n m
    have hPairs_le : Pairs.card ≤ r := by
      rw [nonApexSameModPairs_card n m]; exact hle
    let eP : Fin Pairs.card ≃ ↥Pairs :=
      (Fintype.equivFinOfCardEq (Fintype.card_coe Pairs)).symm
    let anchors : Fin r → Fin n × Fin n := fun k =>
      if hk : k.val < Pairs.card then (eP ⟨k.val, hk⟩).val else (⟨0, hn⟩, ⟨0, hn⟩)
    refine ⟨modPowCuts n m, anchors, ?_⟩
    intro g₁ g₂ hg₁ hg₂ hraw htab
    have hP_pos : 0 < 2 ^ m := pow_pos (by omega) m
    have hcross : ∀ {u w : Fin n}, u.val % 2 ^ m ≠ w.val % 2 ^ m →
        g₁.val u w = g₂.val u w := by
      intro u w hne_mod
      obtain ⟨j, hj⟩ : ∃ j : Fin m, modPowCuts n m j u ≠ modPowCuts n m j w := by
        by_contra hall
        push Not at hall
        exact hne_mod (nat_eq_of_lt_two_pow_bitAt m (u.val % 2 ^ m) (w.val % 2 ^ m)
          (Nat.mod_lt _ hP_pos) (Nat.mod_lt _ hP_pos) hall)
      have hev := congrFun (congrFun (congrFun htab j) u) w
      simpa [table, across, hj] using hev
    have hnonApex_eq : ∀ {u w : Fin n},
        u ≠ w → u.val % 2 ^ m = w.val % 2 ^ m →
        2 ^ m ≤ u.val → 2 ^ m ≤ w.val →
        g₁.val u w = g₂.val u w := by
      intro u w huw hmod hu_ge hw_ge
      have hpair_mem : ∀ {x y : Fin n},
          x.val < y.val → x.val % 2 ^ m = y.val % 2 ^ m → 2 ^ m ≤ x.val →
          g₁.val x y = g₂.val x y := by
        intro x y hxy hxy_mod hx_ge
        have hmem : (x, y) ∈ Pairs :=
          Finset.mem_filter.mpr ⟨Finset.mem_univ _, hxy, hxy_mod, hx_ge⟩
        let idxP : Fin Pairs.card := eP.symm ⟨(x, y), hmem⟩
        have hk_lt : idxP.val < r := lt_of_lt_of_le idxP.isLt hPairs_le
        have hanc_eq : anchors ⟨idxP.val, hk_lt⟩ = (x, y) := by
          have hcond : (⟨idxP.val, hk_lt⟩ : Fin r).val < Pairs.card := idxP.isLt
          simp only [anchors, hcond, ↓reduceDIte]
          exact congrArg Subtype.val (eP.apply_symm_apply _)
        have hk_raw := hraw ⟨idxP.val, hk_lt⟩
        rwa [hanc_eq] at hk_raw
      rcases lt_trichotomy u.val w.val with hlt | heq | hgt
      · exact hpair_mem hlt hmod hu_ge
      · exact False.elim (huw (Fin.ext heq))
      · exact (g₁.property.2 u w).trans
          ((hpair_mem hgt hmod.symm hw_ge).trans (g₂.property.2 w u))
    have hparity_solve : ∀ (a b : Fin n),
        (∀ x : Fin n, x ≠ b → g₁.val a x = g₂.val a x) → g₁.val a b = g₂.val a b := by
      intro a b hall_other
      have hfilt : (Finset.univ.erase b).filter (fun x => g₁.val a x = true) =
          (Finset.univ.erase b).filter (fun x => g₂.val a x = true) := by
        ext x
        by_cases hxb : x = b
        · simp [hxb]
        · simp [hxb, hall_other x hxb]
      have hd1 : deg g₁ a % 2 = 0 := hg₁ a
      have hd2 : deg g₂ a % 2 = 0 := hg₂ a
      rw [deg_split_at g₁ a b] at hd1
      rw [deg_split_at g₂ a b, ← hfilt] at hd2
      cases hb1 : g₁.val a b <;> cases hb2 : g₂.val a b
      · rfl
      · simp only [hb1, hb2, Bool.false_eq_true, ↓reduceIte] at hd1 hd2; omega
      · simp only [hb1, hb2, Bool.false_eq_true, ↓reduceIte] at hd1 hd2; omega
      · rfl
    have hapex_right : ∀ {u w : Fin n},
        u ≠ w → u.val % 2 ^ m = w.val % 2 ^ m → w.val < 2 ^ m →
        g₁.val u w = g₂.val u w := by
      intro u w huw hmod hw_lt
      have hw_eq : w.val % 2 ^ m = w.val := Nat.mod_eq_of_lt hw_lt
      have hu_ge : 2 ^ m ≤ u.val := by
        by_contra hu_lt
        have hu_eq : u.val % 2 ^ m = u.val := Nat.mod_eq_of_lt (by omega)
        exact huw (Fin.ext (by omega))
      apply hparity_solve u w
      intro x hxw
      by_cases hxu : x = u
      · rw [hxu]; exact (g₁.property.1 u).trans (g₂.property.1 u).symm
      · by_cases hx_mod : u.val % 2 ^ m = x.val % 2 ^ m
        · have hx_ge : 2 ^ m ≤ x.val := by
            by_contra hx_lt
            have hx_eq : x.val % 2 ^ m = x.val := Nat.mod_eq_of_lt (by omega)
            exact hxw (Fin.ext (by omega))
          exact hnonApex_eq (fun e => hxu e.symm) hx_mod hu_ge hx_ge
        · exact hcross hx_mod
    apply Subtype.ext
    funext u w
    by_cases huw : u = w
    · subst huw
      exact (g₁.property.1 u).trans (g₂.property.1 u).symm
    · by_cases hmod : u.val % 2 ^ m = w.val % 2 ^ m
      · by_cases hw_lt : w.val < 2 ^ m
        · exact hapex_right huw hmod hw_lt
        · by_cases hu_lt : u.val < 2 ^ m
          · exact (g₁.property.2 u w).trans
              ((hapex_right (fun e => huw e.symm) hmod.symm hu_lt).trans (g₂.property.2 w u))
          · exact hnonApex_eq huw hmod (by omega) (by omega)
      · exact hcross hmod

/-- Concrete Quadratic-Convexity Phase-Jump Certificate at `(n = 7, m = 1)`:
    While `n = 6, m = 1` requires only `minCalibratedAnchors 6 1 = 2` raw edges (`6 - 4 = 2`),
    stepping by `+1` vertex to `n = 7, m = 1` forces a `(4, 3)` fiber split whose minimum anchor
    budget jumps by `+2` to **`minCalibratedAnchors 7 1 = 4`** (strictly refuting the linear formula
    `7 - 2^(1+1) = 3`: `r = 3` raw edges fail for EVERY `1`-cut menu on `Fin 7`, while `r = 4` succeeds)! -/
theorem n7_m1_quadratic_jump_r3_fails_r4_succeeds :
    minCalibratedAnchors 6 1 = 2 ∧
    minCalibratedAnchors 7 1 = 4 ∧
    (¬ ∃ (cuts : Fin 1 → Fin 7 → Bool) (anchors : Fin 3 → Fin 7 × Fin 7),
        MultiRawCalibratedRecovers 7 1 3 cuts anchors) ∧
    (∃ (cuts : Fin 1 → Fin 7 → Bool) (anchors : Fin 4 → Fin 7 × Fin 7),
        MultiRawCalibratedRecovers 7 1 4 cuts anchors) := by
  refine ⟨by decide, by decide, ?_, ?_⟩
  · rw [all_nmr_calibrated_evendeg_iff (by omega : 1 ≤ 7)]
    decide
  · rw [all_nmr_calibrated_evendeg_iff (by omega : 1 ≤ 7)]
    decide

/-! ## Section 13: Level-8 Complete Unrestricted All-`(n, m, r)` Uncalibrated `(twist, EvenDeg)` Master Phase Law -/

/-- Exact minimum raw-edge anchor budget `minSelfCalAnchors n m` for uncalibrated `(twist, EvenDeg)`
    self-calibration on `Fin n` with `m ≥ 1` cuts:
    equals `minCalibratedAnchors n m` plus an irreducible `+1` twist-disambiguation bit if and only if
    either `n` is odd (`complementGraph` preserves `EvenDeg`) or `2 ^ (m + 1) ∣ n`
    (the balanced residue partition has all even fiber sizes `q = n / 2^m`, enabling the `EvenDeg`
    complete-multipartite complement twist `K_{q,...,q}`, while every odd-fiber unbalanced split
    incurs `≥ +1` discrete-convexity intra-fiber triangle cost!). -/
def minSelfCalAnchors (n m : ℕ) : ℕ :=
  minCalibratedAnchors n m + if n % 2 = 1 ∨ 2 ^ (m + 1) ∣ n then 1 else 0

/-- At `m = 0` cuts, uncalibrated `(twist, EvenDeg)` NEVER self-calibrates for ANY `n` or `r`:
    with zero cross-cut observations (`Fin 0` empty), `(false, empty)` and `(true, empty)` share
    the same unmasked graph `empty` on all `r` raw-edge anchors and vacuous `0`-cut tables. -/
theorem zero_cuts_never_self_calibrates {n r : ℕ}
    (cuts : Fin 0 → Fin n → Bool) (anchors : Fin r → Fin n × Fin n) :
    ¬ MultiAnchoredSelfCalibrates n 0 r cuts anchors := by
  intro hcal
  have htab : table cuts (Comp8.maskGraph false (empty : Graph (Fin n))) =
      table cuts (Comp8.maskGraph true (empty : Graph (Fin n))) := by
    funext j
    exact Fin.elim0 j
  have ht := (hcal false true empty empty Comp3.empty_even Comp3.empty_even
    (fun _ => rfl) htab).1
  exact Bool.false_ne_true ht

private lemma xorGraph_cancel_left {V : Type} (K g : Graph V) :
    xorGraph K (xorGraph K g) = g := by
  apply Subtype.ext
  funext u w
  change xor (K.val u w) (xor (K.val u w) (g.val u w)) = g.val u w
  cases K.val u w <;> cases g.val u w <;> rfl

private lemma fiberAnchorCost_supporting_hyperplane_strict_below {q k : ℕ}
    (hq2 : 2 ≤ q) (hk : k ≤ q - 1) :
    ((fiberAnchorCost q : ℤ) + ((q : ℤ) - 1) * ((k : ℤ) - (q : ℤ))) + 1 ≤
      (fiberAnchorCost k : ℤ) := by
  have hq1 : 1 ≤ q := by omega
  have h2q := two_mul_fiberAnchorCost_int hq1
  rcases k with _ | m
  · have h0 : (fiberAnchorCost 0 : ℤ) = 0 := rfl
    rw [h0]
    have hq_ge2 : (2 : ℤ) ≤ (q : ℤ) := by exact_mod_cast hq2
    have hprod_ge4 : (4 : ℤ) ≤ ((q : ℤ) - 1) * ((q : ℤ) + 2) := by nlinarith
    have hid : 2 * ((fiberAnchorCost q : ℤ) + ((q : ℤ) - 1) * ((0 : ℕ) - (q : ℤ))) =
        - (((q : ℤ) - 1) * ((q : ℤ) + 2)) := by
      push_cast
      linarith [h2q, (by ring : ((q : ℤ) - 1) * ((q : ℤ) - 2) + 2 * (((q : ℤ) - 1) * (- (q : ℤ))) =
        - (((q : ℤ) - 1) * ((q : ℤ) + 2)))]
    linarith
  · have hm1 : 1 ≤ m + 1 := Nat.succ_pos m
    have h2k := two_mul_fiberAnchorCost_int hm1
    have hk_le_q : ((m + 1 : ℕ) : ℤ) ≤ (q : ℤ) - 1 := by omega
    set u : ℤ := (q : ℤ) - ((m + 1 : ℕ) : ℤ)
    have hu1 : 1 ≤ u := by dsimp [u]; omega
    have hu_ge2 : 2 ≤ u * (u + 1) := by nlinarith
    have hring_u : (((m + 1 : ℕ) : ℤ) - 1) * (((m + 1 : ℕ) : ℤ) - 2) -
        (((q : ℤ) - 1) * ((q : ℤ) - 2) +
          2 * (((q : ℤ) - 1) * (((m + 1 : ℕ) : ℤ) - (q : ℤ)))) = u * (u + 1) := by
      dsimp [u]
      ring
    linarith

private lemma sum_fibers_ge_succ_of_div_two_pow_succ_and_odd_fiber {n m : ℕ}
    (hn : 1 ≤ n) (hdiv : 2 ^ (m + 1) ∣ n) (cuts : Fin m → Fin n → Bool)
    (hodd_fib : ∃ s₀ : Fin m → Bool,
      (Finset.univ.filter (fun v : Fin n => signature cuts v = s₀)).card % 2 = 1) :
    minCalibratedAnchors n m + 1 ≤
      ∑ s : Fin m → Bool,
        fiberAnchorCost (Finset.univ.filter (fun v : Fin n => signature cuts v = s)).card := by
  let F : (Fin m → Bool) → Finset (Fin n) :=
    fun s => Finset.univ.filter (fun v : Fin n => signature cuts v = s)
  let P : ℕ := 2 ^ m
  have hP_pos : 0 < P := pow_pos (by omega) m
  obtain ⟨c, hc⟩ := hdiv
  have hc1 : 1 ≤ c := by
    rcases c with _ | c'
    · simp at hc; omega
    · omega
  have hn_eq : n = P * (2 * c) := by
    rw [hc, pow_succ]
    dsimp [P]
    ring
  have hq_eq : n / P = 2 * c := by
    rw [hn_eq, mul_comm P (2 * c), Nat.mul_div_cancel _ hP_pos]
  have hrem_eq : n % P = 0 := by
    rw [hn_eq, Nat.mul_mod_right]
  let q : ℕ := n / P
  have hq2 : 2 ≤ q := by dsimp [q]; omega
  have hq1 : 1 ≤ q := by omega
  have hq_even : q % 2 = 0 := by dsimp [q]; omega
  have hsum_F : ∑ s : Fin m → Bool, (F s).card = n := (card_fin_eq_sum_fibers cuts).symm
  have hcard_sig : (Finset.univ : Finset (Fin m → Bool)).card = P := by
    simp [P, Fintype.card_bool]
  have hex_lt : ∃ s₁ : Fin m → Bool, (F s₁).card ≤ q - 1 := by
    by_contra hnot
    push Not at hnot
    have hge_q : ∀ s : Fin m → Bool, q ≤ (F s).card := fun s => by
      have := hnot s; omega
    have hsum_q : ∑ _s : Fin m → Bool, q = ∑ s : Fin m → Bool, (F s).card := by
      simp only [Finset.sum_const, hcard_sig, smul_eq_mul, hsum_F]
      dsimp [q]
      rw [hq_eq, hn_eq]
    have hall_q : ∀ s ∈ (Finset.univ : Finset (Fin m → Bool)), q = (F s).card :=
      (Finset.sum_eq_sum_iff_of_le (fun s _ => hge_q s)).mp hsum_q
    obtain ⟨s₀, hs₀_odd⟩ := hodd_fib
    have hs₀_eq : (F s₀).card = q := (hall_q s₀ (Finset.mem_univ s₀)).symm
    change (F s₀).card % 2 = 1 at hs₀_odd
    omega
  obtain ⟨s₁, hs₁⟩ := hex_lt
  let hypTerm : (Fin m → Bool) → ℤ := fun s =>
    (fiberAnchorCost q : ℤ) + ((q : ℤ) - 1) * (((F s).card : ℤ) - (q : ℤ))
  have hs₁_strict : hypTerm s₁ + 1 ≤ (fiberAnchorCost (F s₁).card : ℤ) :=
    fiberAnchorCost_supporting_hyperplane_strict_below hq2 hs₁
  have hrest_le : ∑ s ∈ (Finset.univ : Finset (Fin m → Bool)).erase s₁, hypTerm s ≤
      ∑ s ∈ (Finset.univ : Finset (Fin m → Bool)).erase s₁, (fiberAnchorCost (F s).card : ℤ) :=
    Finset.sum_le_sum (fun s _ => fiberAnchorCost_supporting_hyperplane hq1 (F s).card)
  have htot_le : (∑ s : Fin m → Bool, hypTerm s) + 1 ≤
      ∑ s : Fin m → Bool, (fiberAnchorCost (F s).card : ℤ) := by
    have hsplitL := (Finset.add_sum_erase (Finset.univ : Finset (Fin m → Bool))
      hypTerm (Finset.mem_univ s₁)).symm
    have hsplitR := (Finset.add_sum_erase (Finset.univ : Finset (Fin m → Bool))
      (fun s => (fiberAnchorCost (F s).card : ℤ)) (Finset.mem_univ s₁)).symm
    linarith
  have hlhs_eq : (∑ s : Fin m → Bool, hypTerm s) = (minCalibratedAnchors n m : ℤ) := by
    dsimp [hypTerm]
    rw [Finset.sum_add_distrib, ← Finset.mul_sum, Finset.sum_sub_distrib]
    have hc1' : (∑ _s : Fin m → Bool, (fiberAnchorCost q : ℤ)) =
        (P : ℤ) * (fiberAnchorCost q : ℤ) := by simp [hcard_sig]
    have hc2' : (∑ _s : Fin m → Bool, (q : ℤ)) = (P : ℤ) * (q : ℤ) := by simp [hcard_sig]
    have hcF : (∑ s : Fin m → Bool, ((F s).card : ℤ)) = (n : ℤ) := by exact_mod_cast hsum_F
    have hPq : (n : ℤ) - (P : ℤ) * (q : ℤ) = 0 := by
      have hnat : P * q = n := by dsimp [q]; rw [hq_eq, hn_eq]
      have hint : ((P * q : ℕ) : ℤ) = (n : ℤ) := congrArg Nat.cast hnat
      push_cast at hint
      linarith
    have hmin_nat : minCalibratedAnchors n m = P * fiberAnchorCost q := by
      unfold minCalibratedAnchors
      change (P - n % P) * fiberAnchorCost q + (n % P) * fiberAnchorCost (q + 1) = _
      rw [hrem_eq]
      simp
    rw [hc1', hc2', hcF, hPq, mul_zero, add_zero, hmin_nat]
    push_cast
    rfl
  rw [hlhs_eq] at htot_le
  exact_mod_cast htot_le

private lemma complement_fiberPairGraph_evenDeg_of_all_even_fibers {n m : ℕ}
    (heven_n : n % 2 = 0) (cuts : Fin m → Fin n → Bool)
    (hall_even : ∀ s : Fin m → Bool,
      (Finset.univ.filter (fun v : Fin n => signature cuts v = s)).card % 2 = 0) :
    Comp3.EvenDeg (Comp8.complementGraph (fiberPairGraph cuts)) := by
  let F : (Fin m → Bool) → Finset (Fin n) :=
    fun s => Finset.univ.filter (fun v : Fin n => signature cuts v = s)
  let h := fiberPairGraph cuts
  intro v
  have hfilt : Finset.univ.filter (fun u => h.val v u = true) =
      (F (signature cuts v)).erase v := by
    ext u
    simp only [h, fiberPairGraph, F, Finset.mem_filter, Finset.mem_univ, true_and,
      Finset.mem_erase, decide_eq_true_eq]
    constructor
    · rintro ⟨hvu, hs⟩; exact ⟨hvu.symm, hs.symm⟩
    · rintro ⟨huv, hs⟩; exact ⟨huv.symm, hs.symm⟩
  have hv_mem : v ∈ F (signature cuts v) := by simp [F]
  have hcard_er := Finset.card_erase_add_one hv_mem
  have hfib_even : (F (signature cuts v)).card % 2 = 0 := hall_even (signature cuts v)
  have hdeg_h : deg h v = ((F (signature cuts v)).erase v).card := by
    unfold deg; rw [hfilt]
  have hn_pos : 1 ≤ n := lt_of_le_of_lt (Nat.zero_le v.val) v.isLt
  have hadd := deg_add_deg_complement h v
  simp only [Fintype.card_fin] at hadd
  change deg (Comp8.complementGraph h) v % 2 = 0
  omega

/-- Universal Uncalibrated Arbitrary-Oracle Collision Theorem (`r < minSelfCalAnchors n m`):
    For ALL `n ≥ 2`, `m ≥ 1`, and `r < minSelfCalAnchors n m`, EVERY `m`-cut menu `cuts` and
    **EVERY** `r`-bit auxiliary summary `aux : Graph (Fin n) → Y` (`|Y| ≤ 2 ^ r`) suffers a
    zero-cut-table `(twist, EvenDeg)` witness collision `(t₁, g₁) ≠ (t₂, g₂)`! -/
theorem uncalibrated_arbitrary_oracle_collision_below_minSelfCalAnchors
    {n m r : ℕ} {Y : Type*} [Fintype Y]
    (hn : 2 ≤ n) (hlt : r < minSelfCalAnchors n m) (hY : Fintype.card Y ≤ 2 ^ r)
    (cuts : Fin m → Fin n → Bool) (aux : Graph (Fin n) → Y) :
    ∃ (t₁ t₂ : Bool) (g₁ g₂ : Graph (Fin n)),
      Comp3.EvenDeg g₁ ∧ Comp3.EvenDeg g₂ ∧
      (t₁, g₁) ≠ (t₂, g₂) ∧
      aux g₁ = aux g₂ ∧
      table cuts (Comp8.maskGraph t₁ g₁) = table cuts empty ∧
      table cuts (Comp8.maskGraph t₂ g₂) = table cuts empty := by
  by_cases hpen : n % 2 = 1 ∨ 2 ^ (m + 1) ∣ n
  · have hr_le : r ≤ minCalibratedAnchors n m := by
      unfold minSelfCalAnchors at hlt
      simp only [hpen, ↓reduceIte] at hlt
      omega
    let F : (Fin m → Bool) → Finset (Fin n) :=
      fun s => Finset.univ.filter (fun v : Fin n => signature cuts v = s)
    let nonApex : (Fin m → Bool) → Finset (Fin n) :=
      fun s => if hne : (F s).Nonempty then (F s).erase ((F s).min' hne) else ∅
    have hnonApex_sub : ∀ s : Fin m → Bool, nonApex s ⊆ F s := by
      intro s; dsimp [nonApex]; split_ifs with hne
      · exact Finset.erase_subset _ _
      · exact Finset.empty_subset _
    have hstrict_card : ∀ s : Fin m → Bool,
        (strictPairsOf (nonApex s)).card = fiberAnchorCost (F s).card := by
      intro s
      rw [strictPairsOf_card]
      dsimp [nonApex]
      split_ifs with hne
      · rw [Finset.card_erase_of_mem (Finset.min'_mem (F s) hne)]; rfl
      · rw [Finset.not_nonempty_iff_eq_empty.mp hne]; rfl
    let AllPairs : Finset (Fin n × Fin n) :=
      Finset.univ.biUnion (fun s : Fin m → Bool => strictPairsOf (nonApex s))
    have hdisj_pairs : ∀ s₁ ∈ (Finset.univ : Finset (Fin m → Bool)),
        ∀ s₂ ∈ (Finset.univ : Finset (Fin m → Bool)), s₁ ≠ s₂ →
          Disjoint (strictPairsOf (nonApex s₁)) (strictPairsOf (nonApex s₂)) := by
      intro s₁ _ s₂ _ hne
      rw [Finset.disjoint_left]
      intro p hp₁ hp₂
      have hu₁ : p.1 ∈ F s₁ := hnonApex_sub s₁ (Finset.mem_product.mp (Finset.mem_filter.mp hp₁).1).1
      have hu₂ : p.1 ∈ F s₂ := hnonApex_sub s₂ (Finset.mem_product.mp (Finset.mem_filter.mp hp₂).1).1
      exact hne ((Finset.mem_filter.mp hu₁).2.symm.trans (Finset.mem_filter.mp hu₂).2)
    have hAll_eq : AllPairs.card = ∑ s : Fin m → Bool, fiberAnchorCost (F s).card := by
      dsimp [AllPairs]
      rw [Finset.card_biUnion hdisj_pairs]
      exact Finset.sum_congr rfl (fun s _ => hstrict_card s)
    have hAll_ge : minCalibratedAnchors n m ≤ AllPairs.card := by
      rw [hAll_eq]
      exact minCalibratedAnchors_le_sum_fibers cuts
    let Idx := ↥AllPairs
    have hpair_props : ∀ idx : Idx,
        let u := idx.val.1
        let w := idx.val.2
        let s := signature cuts u
        ∃ hne : (F s).Nonempty,
          (F s).min' hne < u ∧ u < w ∧ signature cuts w = s := by
      intro idx
      rcases Finset.mem_biUnion.mp idx.property with ⟨s₀, _, hp⟩
      rcases Finset.mem_filter.mp hp with ⟨hprod, huw_lt⟩
      rcases Finset.mem_product.mp hprod with ⟨hu_na, hw_na⟩
      have hsu : signature cuts idx.val.1 = s₀ :=
        (Finset.mem_filter.mp (hnonApex_sub s₀ hu_na)).2
      have hsw : signature cuts idx.val.2 = s₀ :=
        (Finset.mem_filter.mp (hnonApex_sub s₀ hw_na)).2
      subst hsu
      have hne : (F (signature cuts idx.val.1)).Nonempty :=
        ⟨idx.val.1, hnonApex_sub _ hu_na⟩
      have hu_er : idx.val.1 ∈ (F (signature cuts idx.val.1)).erase
          ((F (signature cuts idx.val.1)).min' hne) := by
        simpa [nonApex, hne] using hu_na
      exact ⟨hne,
        lt_of_le_of_ne (Finset.min'_le _ _ (Finset.mem_erase.mp hu_er).2)
          (Finset.mem_erase.mp hu_er).1.symm,
        huw_lt, hsw⟩
    let apexOf : Idx → Fin n := fun idx =>
      (F (signature cuts idx.val.1)).min' (hpair_props idx).choose
    have hapex_lt_u : ∀ idx : Idx, apexOf idx < idx.val.1 :=
      fun idx => (hpair_props idx).choose_spec.1
    have hu_lt_w : ∀ idx : Idx, idx.val.1 < idx.val.2 :=
      fun idx => (hpair_props idx).choose_spec.2.1
    have hw_sig : ∀ idx : Idx, signature cuts idx.val.2 = signature cuts idx.val.1 :=
      fun idx => (hpair_props idx).choose_spec.2.2
    have hapex_sig : ∀ idx : Idx, signature cuts (apexOf idx) = signature cuts idx.val.1 := by
      intro idx
      exact (Finset.mem_filter.mp (Finset.min'_mem _ (hpair_props idx).choose)).2
    let B : Idx → Graph (Fin n) := fun idx =>
      Comp3.triangle (apexOf idx) idx.val.1 idx.val.2
        (ne_of_lt (hapex_lt_u idx))
        (ne_of_lt (hu_lt_w idx))
        (ne_of_lt (lt_trans (hapex_lt_u idx) (hu_lt_w idx)))
    have hB_even : ∀ idx : Idx, Comp3.EvenDeg (B idx) :=
      fun idx => Comp3.triangle_even _ _ _ _ _ _
    have hB_zero : ∀ idx : Idx, table cuts (B idx) = table cuts empty := by
      intro idx; funext k
      exact Comp3.triangle_across_eq
        (ne_of_lt (hapex_lt_u idx))
        (ne_of_lt (hu_lt_w idx))
        (ne_of_lt (lt_trans (hapex_lt_u idx) (hu_lt_w idx)))
        (congrFun (hapex_sig idx) k)
        (congrFun (hw_sig idx).symm k)
    let allIdx : List Idx := (Finset.univ : Finset Idx).toList
    let G : (Idx → Bool) → Graph (Fin n) := fun c => listXorGraph B c allIdx
    have hG_even : ∀ c : Idx → Bool, Comp3.EvenDeg (G c) :=
      fun c => listXorGraph_evenDeg B hB_even c allIdx
    have hG_zero : ∀ c : Idx → Bool, table cuts (G c) = table cuts empty :=
      fun c => listXorGraph_table_eq_empty cuts B hB_zero c allIdx
    have hG_inj : Function.Injective G := by
      intro c₁ c₂ hGeq
      funext idx
      have hself : (B idx).val idx.val.1 idx.val.2 = true := by simp [B, Comp3.triangle]
      have hother : ∀ j : Idx, j ≠ idx → (B j).val idx.val.1 idx.val.2 = false := by
        intro j hne
        by_cases hsig : signature cuts j.val.1 = signature cuts idx.val.1
        · have hapex_eq : apexOf j = apexOf idx := by
            dsimp [apexOf]
            generalize_proofs pf1 pf2
            revert pf1 pf2
            rw [hsig]
            intro pf1 pf2
            rfl
          have hu_ne_ap : idx.val.1 ≠ apexOf j := by
            rw [hapex_eq]; exact ne_of_gt (hapex_lt_u idx)
          have hw_ne_ap : idx.val.2 ≠ apexOf j := by
            rw [hapex_eq]; exact ne_of_gt (lt_trans (hapex_lt_u idx) (hu_lt_w idx))
          have hpair_ne : j.val ≠ idx.val := fun e => hne (Subtype.ext e)
          have hu_lt := hu_lt_w idx
          have hju_lt := hu_lt_w j
          simp only [B, Comp3.triangle, decide_eq_false_iff_not]
          rintro (⟨h1, _⟩ | ⟨_, h2⟩ | ⟨h1, h2⟩ | ⟨h1, h2⟩ | ⟨h1, _⟩ | ⟨_, h2⟩)
          · exact hu_ne_ap h1
          · exact hw_ne_ap h2
          · exact hpair_ne (Prod.ext h1.symm h2.symm)
          · exact lt_asymm hu_lt (by rw [h1, h2]; exact hju_lt)
          · exact hu_ne_ap h1
          · exact hw_ne_ap h2
        · have hn0 : idx.val.1 ≠ apexOf j := fun h =>
            hsig ((hapex_sig j).symm.trans (congrArg (signature cuts) h.symm))
          have hn1 : idx.val.1 ≠ j.val.1 := fun h =>
            hsig (congrArg (signature cuts) h.symm)
          have hn2 : idx.val.1 ≠ j.val.2 := fun h =>
            hsig ((hw_sig j).symm.trans (congrArg (signature cuts) h.symm))
          simp [B, Comp3.triangle, hn0, hn1, hn2]
      have hnodup : allIdx.Nodup := Finset.nodup_toList _
      have hmem : idx ∈ allIdx := Finset.mem_toList.mpr (Finset.mem_univ idx)
      have hev₁ := listXorGraph_val_on_private_edge B c₁ idx idx.val.1 idx.val.2
        hself hother allIdx hnodup hmem
      have hev₂ := listXorGraph_val_on_private_edge B c₂ idx idx.val.1 idx.val.2
        hself hother allIdx hnodup hmem
      have heq_val := congrFun (congrFun (congrArg Subtype.val hGeq) idx.val.1) idx.val.2
      exact hev₁.symm.trans (heq_val.trans hev₂)
    have hidx_card : Fintype.card Idx = AllPairs.card := Fintype.card_coe AllPairs
    by_cases hodd_n : n % 2 = 1
    · -- Subcase A: Odd n — complementGraph preserves EvenDeg, doubling zero-table states!
      let stateGraph : Bool × (Idx → Bool) → Graph (Fin n) := fun tc =>
        if tc.1 then Comp8.complementGraph (G tc.2) else G tc.2
      have hcard_lt : Fintype.card Y < Fintype.card (Bool × (Idx → Bool)) := by
        have hdom : Fintype.card (Bool × (Idx → Bool)) = 2 ^ (AllPairs.card + 1) := by
          simp [Fintype.card_prod, hidx_card, pow_succ, mul_comm]
        have hpow_lt : 2 ^ r < 2 ^ (AllPairs.card + 1) :=
          Nat.pow_lt_pow_right (by omega : 1 < 2) (by omega : r < AllPairs.card + 1)
        omega
      obtain ⟨tc₁, tc₂, htc_ne, haux_eq⟩ :=
        Fintype.exists_ne_map_eq_of_card_lt (fun tc => aux (stateGraph tc)) hcard_lt
      have hst_even : ∀ tc : Bool × (Idx → Bool), Comp3.EvenDeg (stateGraph tc) := by
        intro tc
        cases h : tc.1
        · simpa [stateGraph, h] using hG_even tc.2
        · simp only [stateGraph, h, ↓reduceIte]
          exact (evenDeg_complement_iff_of_odd hodd_n (G tc.2)).mpr (hG_even tc.2)
      have hst_zero : ∀ tc : Bool × (Idx → Bool),
          table cuts (Comp8.maskGraph tc.1 (stateGraph tc)) = table cuts empty := by
        intro tc
        cases h : tc.1
        · simpa [stateGraph, h, Comp8.maskGraph] using hG_zero tc.2
        · simp only [stateGraph, h, ↓reduceIte, Comp8.maskGraph, Comp8.complementGraph_involutive]
          exact hG_zero tc.2
      refine ⟨tc₁.1, tc₂.1, stateGraph tc₁, stateGraph tc₂,
        hst_even tc₁, hst_even tc₂, ?_, haux_eq, hst_zero tc₁, hst_zero tc₂⟩
      intro hEq
      have ht : tc₁.1 = tc₂.1 := (Prod.mk.inj hEq).1
      have hg : stateGraph tc₁ = stateGraph tc₂ := (Prod.mk.inj hEq).2
      apply htc_ne
      rcases tc₁ with ⟨t₁, c₁⟩
      rcases tc₂ with ⟨t₂, c₂⟩
      dsimp at ht
      subst ht
      cases t₁
      · exact congrArg (Prod.mk false) (hG_inj hg)
      · dsimp [stateGraph] at hg
        have hg' : G c₁ = G c₂ := by
          calc G c₁ = Comp8.complementGraph (Comp8.complementGraph (G c₁)) :=
                (Comp8.complementGraph_involutive _).symm
            _ = Comp8.complementGraph (Comp8.complementGraph (G c₂)) := by rw [hg]
            _ = G c₂ := Comp8.complementGraph_involutive _
        exact congrArg (Prod.mk true) (hG_inj hg')
    · -- Even n with 2^(m+1) ∣ n:
      have heven_n : n % 2 = 0 := by omega
      have hdiv : 2 ^ (m + 1) ∣ n := hpen.resolve_left hodd_n
      by_cases hodd_fib : ∃ s₀ : Fin m → Bool, (F s₀).card % 2 = 1
      · -- Subcase B: Some fiber is odd — strict discrete convexity forces AllPairs.card ≥ minCalibratedAnchors + 1!
        have hAll_strict : minCalibratedAnchors n m + 1 ≤ AllPairs.card := by
          rw [hAll_eq]
          exact sum_fibers_ge_succ_of_div_two_pow_succ_and_odd_fiber (by omega) hdiv cuts hodd_fib
        have hcard_lt : Fintype.card Y < Fintype.card (Idx → Bool) := by
          have hdom : Fintype.card (Idx → Bool) = 2 ^ AllPairs.card := by simp [hidx_card]
          have hpow_lt : 2 ^ r < 2 ^ AllPairs.card :=
            Nat.pow_lt_pow_right (by omega : 1 < 2) (by omega : r < AllPairs.card)
          omega
        obtain ⟨c₁, c₂, hc_ne, haux_eq⟩ :=
          Fintype.exists_ne_map_eq_of_card_lt (fun c : Idx → Bool => aux (G c)) hcard_lt
        refine ⟨false, false, G c₁, G c₂, hG_even c₁, hG_even c₂, ?_, haux_eq,
          by simpa [Comp8.maskGraph] using hG_zero c₁,
          by simpa [Comp8.maskGraph] using hG_zero c₂⟩
        intro hEq
        exact hc_ne (hG_inj (congrArg Prod.snd hEq))
      · -- Subcase C: Every fiber is even — K = complementGraph (fiberPairGraph cuts) is EvenDeg, doubling states!
        have hall_even : ∀ s : Fin m → Bool, (F s).card % 2 = 0 := by
          intro s
          by_contra hs
          exact hodd_fib ⟨s, by omega⟩
        let K := Comp8.complementGraph (fiberPairGraph cuts)
        have hK_even : Comp3.EvenDeg K :=
          complement_fiberPairGraph_evenDeg_of_all_even_fibers heven_n cuts hall_even
        let stateGraph : Bool × (Idx → Bool) → Graph (Fin n) := fun tc =>
          if tc.1 then xorGraph K (G tc.2) else G tc.2
        have hcard_lt : Fintype.card Y < Fintype.card (Bool × (Idx → Bool)) := by
          have hdom : Fintype.card (Bool × (Idx → Bool)) = 2 ^ (AllPairs.card + 1) := by
            simp [Fintype.card_prod, hidx_card, pow_succ, mul_comm]
          have hpow_lt : 2 ^ r < 2 ^ (AllPairs.card + 1) :=
            Nat.pow_lt_pow_right (by omega : 1 < 2) (by omega : r < AllPairs.card + 1)
          omega
        obtain ⟨tc₁, tc₂, htc_ne, haux_eq⟩ :=
          Fintype.exists_ne_map_eq_of_card_lt (fun tc => aux (stateGraph tc)) hcard_lt
        have hst_even : ∀ tc : Bool × (Idx → Bool), Comp3.EvenDeg (stateGraph tc) := by
          intro tc
          cases h : tc.1
          · simpa [stateGraph, h] using hG_even tc.2
          · simp only [stateGraph, h, ↓reduceIte]
            exact xorGraph_evenDeg K (G tc.2) hK_even (hG_even tc.2)
        have hst_zero : ∀ tc : Bool × (Idx → Bool),
            table cuts (Comp8.maskGraph tc.1 (stateGraph tc)) = table cuts empty := by
          intro tc
          cases h : tc.1
          · simpa [stateGraph, h, Comp8.maskGraph] using hG_zero tc.2
          · simp only [stateGraph, h, ↓reduceIte, Comp8.maskGraph]
            funext j u w
            by_cases hcut : cuts j u = cuts j w
            · simp [table, across, hcut]
            · have huw : u ≠ w := fun e => hcut (congrArg (cuts j) e)
              have hsig : signature cuts u ≠ signature cuts w := fun e => hcut (congrFun e j)
              have hg0 : (G tc.2).val u w = false := by
                have hev := congrFun (congrFun (congrFun (hG_zero tc.2) j) u) w
                simpa [table, across, empty, hcut] using hev
              have hK1 : K.val u w = true := by
                simp [K, Comp8.complementGraph, huw, fiberPairGraph, hsig]
              simp only [table, across, empty, hcut, ↓reduceIte, Comp8.complementGraph, huw]
              simp [xorGraph, hK1, hg0]
        refine ⟨tc₁.1, tc₂.1, stateGraph tc₁, stateGraph tc₂,
          hst_even tc₁, hst_even tc₂, ?_, haux_eq, hst_zero tc₁, hst_zero tc₂⟩
        intro hEq
        have ht : tc₁.1 = tc₂.1 := (Prod.mk.inj hEq).1
        have hg : stateGraph tc₁ = stateGraph tc₂ := (Prod.mk.inj hEq).2
        apply htc_ne
        rcases tc₁ with ⟨t₁, c₁⟩
        rcases tc₂ with ⟨t₂, c₂⟩
        dsimp at ht
        subst ht
        cases t₁
        · exact congrArg (Prod.mk false) (hG_inj hg)
        · dsimp [stateGraph] at hg
          have hg' : G c₁ = G c₂ := by
            calc G c₁ = xorGraph K (xorGraph K (G c₁)) := (xorGraph_cancel_left K (G c₁)).symm
              _ = xorGraph K (xorGraph K (G c₂)) := by rw [hg]
              _ = G c₂ := xorGraph_cancel_left K (G c₂)
          exact congrArg (Prod.mk true) (hG_inj hg')
  · have hlt_cal : r < minCalibratedAnchors n m := by
      unfold minSelfCalAnchors at hlt
      simp only [hpen, ↓reduceIte, add_zero] at hlt
      exact hlt
    obtain ⟨g₁, g₂, hg₁, hg₂, hne, haux, htab₁, htab₂⟩ :=
      arbitrary_oracle_collision_below_minCalibratedAnchors hlt_cal hY cuts aux
    exact ⟨false, false, g₁, g₂, hg₁, hg₂,
      fun hEq => hne (Prod.mk.inj hEq).2, haux,
      by simpa [Comp8.maskGraph] using htab₁,
      by simpa [Comp8.maskGraph] using htab₂⟩

/-- Unified loopless raw-edge anchor family on `Fin n` (`2 ≤ n`):
    enumerates `nonApexSameModPairs n m` (`minCalibratedAnchors n m` intra-fiber pairs) and pads
    all remaining slots `k ≥ minCalibratedAnchors n m` with the cross-fiber loopless pair `(0, 1)`! -/
noncomputable def modPowLooplessAnchors (n m r : ℕ) (hn : 2 ≤ n) : Fin r → Fin n × Fin n :=
  let Pairs := nonApexSameModPairs n m
  let eP : Fin Pairs.card ≃ ↥Pairs :=
    (Fintype.equivFinOfCardEq (Fintype.card_coe Pairs)).symm
  fun k =>
    if hk : k.val < Pairs.card then
      (eP ⟨k.val, hk⟩).val
    else
      (⟨0, by omega⟩, ⟨1, by omega⟩)

theorem modPowLooplessAnchors_ne {n m r : ℕ} (hn : 2 ≤ n) (k : Fin r) :
    (modPowLooplessAnchors n m r hn k).1 ≠ (modPowLooplessAnchors n m r hn k).2 := by
  unfold modPowLooplessAnchors
  split_ifs with hk
  · set p := ((Fintype.equivFinOfCardEq
        (Fintype.card_coe (nonApexSameModPairs n m))).symm ⟨k.val, hk⟩)
    have hlt : p.val.1.val < p.val.2.val :=
      (Finset.mem_filter.mp p.property).2.1
    exact fun e => Nat.ne_of_lt hlt (congrArg Fin.val e)
  · intro e
    have hv := congrArg Fin.val e
    dsimp at hv
    omega

private lemma modPowCuts_calibrated_recovers_with_loopless {n m r : ℕ}
    (hn : 2 ≤ n) (hle : minCalibratedAnchors n m ≤ r) :
    MultiRawCalibratedRecovers n m r (modPowCuts n m) (modPowLooplessAnchors n m r hn) := by
  let Pairs := nonApexSameModPairs n m
  have hPairs_le : Pairs.card ≤ r := by
    rw [nonApexSameModPairs_card n m]; exact hle
  let eP : Fin Pairs.card ≃ ↥Pairs :=
    (Fintype.equivFinOfCardEq (Fintype.card_coe Pairs)).symm
  intro g₁ g₂ hg₁ hg₂ hraw htab
  have hP_pos : 0 < 2 ^ m := pow_pos (by omega) m
  have hcross : ∀ {u w : Fin n}, u.val % 2 ^ m ≠ w.val % 2 ^ m →
      g₁.val u w = g₂.val u w := by
    intro u w hne_mod
    obtain ⟨j, hj⟩ : ∃ j : Fin m, modPowCuts n m j u ≠ modPowCuts n m j w := by
      by_contra hall
      push Not at hall
      exact hne_mod (nat_eq_of_lt_two_pow_bitAt m (u.val % 2 ^ m) (w.val % 2 ^ m)
        (Nat.mod_lt _ hP_pos) (Nat.mod_lt _ hP_pos) hall)
    have hev := congrFun (congrFun (congrFun htab j) u) w
    simpa [table, across, hj] using hev
  have hnonApex_eq : ∀ {u w : Fin n},
      u ≠ w → u.val % 2 ^ m = w.val % 2 ^ m →
      2 ^ m ≤ u.val → 2 ^ m ≤ w.val →
      g₁.val u w = g₂.val u w := by
    intro u w huw hmod hu_ge hw_ge
    have hpair_mem : ∀ {x y : Fin n},
        x.val < y.val → x.val % 2 ^ m = y.val % 2 ^ m → 2 ^ m ≤ x.val →
        g₁.val x y = g₂.val x y := by
      intro x y hxy hxy_mod hx_ge
      have hmem : (x, y) ∈ Pairs :=
        Finset.mem_filter.mpr ⟨Finset.mem_univ _, hxy, hxy_mod, hx_ge⟩
      let idxP : Fin Pairs.card := eP.symm ⟨(x, y), hmem⟩
      have hk_lt : idxP.val < r := lt_of_lt_of_le idxP.isLt hPairs_le
      have hanc_eq : modPowLooplessAnchors n m r hn ⟨idxP.val, hk_lt⟩ = (x, y) := by
        have hcond : (⟨idxP.val, hk_lt⟩ : Fin r).val < Pairs.card := idxP.isLt
        unfold modPowLooplessAnchors
        simp only [Pairs] at hcond ⊢
        simp only [hcond, ↓reduceDIte]
        exact congrArg Subtype.val (eP.apply_symm_apply _)
      have hk_raw := hraw ⟨idxP.val, hk_lt⟩
      rwa [hanc_eq] at hk_raw
    rcases lt_trichotomy u.val w.val with hlt | heq | hgt
    · exact hpair_mem hlt hmod hu_ge
    · exact False.elim (huw (Fin.ext heq))
    · exact (g₁.property.2 u w).trans
        ((hpair_mem hgt hmod.symm hw_ge).trans (g₂.property.2 w u))
  have hparity_solve : ∀ (a b : Fin n),
      (∀ x : Fin n, x ≠ b → g₁.val a x = g₂.val a x) → g₁.val a b = g₂.val a b := by
    intro a b hall_other
    have hfilt : (Finset.univ.erase b).filter (fun x => g₁.val a x = true) =
        (Finset.univ.erase b).filter (fun x => g₂.val a x = true) := by
      ext x
      by_cases hxb : x = b
      · simp [hxb]
      · simp [hxb, hall_other x hxb]
    have hd1 : deg g₁ a % 2 = 0 := hg₁ a
    have hd2 : deg g₂ a % 2 = 0 := hg₂ a
    rw [deg_split_at g₁ a b] at hd1
    rw [deg_split_at g₂ a b, ← hfilt] at hd2
    cases hb1 : g₁.val a b <;> cases hb2 : g₂.val a b
    · rfl
    · simp only [hb1, hb2, Bool.false_eq_true, ↓reduceIte] at hd1 hd2; omega
    · simp only [hb1, hb2, Bool.false_eq_true, ↓reduceIte] at hd1 hd2; omega
    · rfl
  have hapex_right : ∀ {u w : Fin n},
      u ≠ w → u.val % 2 ^ m = w.val % 2 ^ m → w.val < 2 ^ m →
      g₁.val u w = g₂.val u w := by
    intro u w huw hmod hw_lt
    have hw_eq : w.val % 2 ^ m = w.val := Nat.mod_eq_of_lt hw_lt
    have hu_ge : 2 ^ m ≤ u.val := by
      by_contra hu_lt
      have hu_eq : u.val % 2 ^ m = u.val := Nat.mod_eq_of_lt (by omega)
      exact huw (Fin.ext (by omega))
    apply hparity_solve u w
    intro x hxw
    by_cases hxu : x = u
    · rw [hxu]; exact (g₁.property.1 u).trans (g₂.property.1 u).symm
    · by_cases hx_mod : u.val % 2 ^ m = x.val % 2 ^ m
      · have hx_ge : 2 ^ m ≤ x.val := by
          by_contra hx_lt
          have hx_eq : x.val % 2 ^ m = x.val := Nat.mod_eq_of_lt (by omega)
          exact hxw (Fin.ext (by omega))
        exact hnonApex_eq (fun e => hxu e.symm) hx_mod hu_ge hx_ge
      · exact hcross hx_mod
  apply Subtype.ext
  funext u w
  by_cases huw : u = w
  · subst huw
    exact (g₁.property.1 u).trans (g₂.property.1 u).symm
  · by_cases hmod : u.val % 2 ^ m = w.val % 2 ^ m
    · by_cases hw_lt : w.val < 2 ^ m
      · exact hapex_right huw hmod hw_lt
      · by_cases hu_lt : u.val < 2 ^ m
        · exact (g₁.property.2 u w).trans
            ((hapex_right (fun e => huw e.symm) hmod.symm hu_lt).trans (g₂.property.2 w u))
        · exact hnonApex_eq huw hmod (by omega) (by omega)
    · exact hcross hmod

private lemma modFiber_card (n m a : ℕ) (ha : a < 2 ^ m) :
    (Finset.univ.filter (fun v : Fin n => v.val % 2 ^ m = a)).card =
      if a < n % 2 ^ m then n / 2 ^ m + 1 else n / 2 ^ m := by
  let P : ℕ := 2 ^ m
  have hP_pos : 0 < P := pow_pos (by omega) m
  let q : ℕ := n / P
  let rem : ℕ := n % P
  have hn_decomp : P * q + rem = n := Nat.div_add_mod n P
  let L : ℕ := if a < rem then q + 1 else q
  have hlt_n_iff : ∀ t : ℕ, a + t * P < n ↔ t < L := by
    intro t
    dsimp [L]
    split_ifs with ha_rem
    · constructor
      · intro hlt_n
        by_contra hnot
        have hle_mul := Nat.mul_le_mul_right P (by omega : q + 1 ≤ t)
        rw [Nat.succ_mul, mul_comm q P] at hle_mul
        have hrem_lt : rem < P := Nat.mod_lt n hP_pos
        omega
      · intro ht
        have hle_mul := Nat.mul_le_mul_right P (by omega : t ≤ q)
        rw [mul_comm q P] at hle_mul
        omega
    · constructor
      · intro hlt_n
        by_contra hnot
        have hle_mul := Nat.mul_le_mul_right P (by omega : q ≤ t)
        rw [mul_comm q P] at hle_mul
        omega
      · intro ht
        have hq1 : 1 ≤ q := by omega
        have hle_mul := Nat.mul_le_mul_right P (by omega : t + 1 ≤ q)
        rw [Nat.succ_mul, mul_comm q P] at hle_mul
        have ha_lt : a < P := ha
        omega
  have hbij : (Finset.univ : Finset (Fin L)).card =
      (Finset.univ.filter (fun v : Fin n => v.val % P = a)).card := by
    apply Finset.card_bij (fun (t : Fin L) _ =>
      (⟨a + t.val * P, (hlt_n_iff t.val).mpr t.isLt⟩ : Fin n))
    · intro t _
      refine Finset.mem_filter.mpr ⟨Finset.mem_univ _, ?_⟩
      dsimp only
      rw [Nat.add_mul_mod_self_right, Nat.mod_eq_of_lt ha]
    · intro t₁ _ t₂ _ heq
      have hv := congrArg Fin.val heq
      dsimp at hv
      have hmul : t₁.val * P = t₂.val * P := by omega
      exact Fin.ext (Nat.eq_of_mul_eq_mul_right hP_pos hmul)
    · intro v hv
      have hv_mod : v.val % P = a := (Finset.mem_filter.mp hv).2
      let t : ℕ := v.val / P
      have hv_eq : a + t * P = v.val := by
        have hd := Nat.div_add_mod v.val P
        dsimp [t]
        rw [← hv_mod, mul_comm, add_comm]
        exact hd
      have ht_lt : t < L := (hlt_n_iff t).mp (by rw [hv_eq]; exact v.isLt)
      exact ⟨⟨t, ht_lt⟩, Finset.mem_univ _, Fin.ext hv_eq⟩
  simpa [L, P, q, rem] using hbij.symm

/-- Explicit Attainment Theorem for `(modPowCuts n m, modPowLooplessAnchors n m r hn)`:
    Whenever `2 ≤ n`, `1 ≤ m`, and `minSelfCalAnchors n m ≤ r`, the unified balanced residue menu
    `modPowCuts n m` paired with `modPowLooplessAnchors n m r hn` self-calibrates `(twist, EvenDeg(Fin n))`! -/
theorem modPowCuts_uncalibrated_self_calibrates {n m r : ℕ}
    (hn : 2 ≤ n) (hm : 1 ≤ m) (hle : minSelfCalAnchors n m ≤ r) :
    MultiAnchoredSelfCalibrates n m r (modPowCuts n m) (modPowLooplessAnchors n m r hn) := by
  intro t₁ t₂ g₁ g₂ hg₁ hg₂ hraw htab
  have h2m : 2 ≤ 2 ^ m := by
    have := Nat.pow_le_pow_right (by omega : 1 ≤ 2) hm
    simpa using this
  have hP_pos : 0 < 2 ^ m := by omega
  have hcal_le : minCalibratedAnchors n m ≤ r := by
    unfold minSelfCalAnchors at hle
    omega
  have ht_eq : t₁ = t₂ := by
    by_cases hpen : n % 2 = 1 ∨ 2 ^ (m + 1) ∣ n
    · -- Twist decoded directly by the padding cross-fiber anchor (0, 1) at index Pairs.card < r!
      have hlt_r : minCalibratedAnchors n m < r := by
        unfold minSelfCalAnchors at hle
        simp only [hpen, ↓reduceIte] at hle
        omega
      let k₀ : Fin r := ⟨(nonApexSameModPairs n m).card,
        by rw [nonApexSameModPairs_card n m]; exact hlt_r⟩
      let v₀ : Fin n := ⟨0, by omega⟩
      let v₁ : Fin n := ⟨1, by omega⟩
      have hv01 : v₀ ≠ v₁ := fun e => by
        have := congrArg Fin.val e; dsimp [v₀, v₁] at this; omega
      have hanc_k₀ : modPowLooplessAnchors n m r hn k₀ = (v₀, v₁) := by
        have hnot : ¬ (k₀.val < (nonApexSameModPairs n m).card) := Nat.lt_irrefl _
        unfold modPowLooplessAnchors
        simp [hnot, v₀, v₁]
      have hg01 : g₁.val v₀ v₁ = g₂.val v₀ v₁ := by
        have hk := hraw k₀
        rwa [hanc_k₀] at hk
      have hmod01 : v₀.val % 2 ^ m ≠ v₁.val % 2 ^ m := by
        have h0 : (0 : ℕ) % 2 ^ m = 0 := Nat.zero_mod _
        have h1 : (1 : ℕ) % 2 ^ m = 1 := Nat.mod_eq_of_lt (by omega : 1 < 2 ^ m)
        dsimp [v₀, v₁]
        omega
      obtain ⟨j₀, hj₀⟩ : ∃ j : Fin m, modPowCuts n m j v₀ ≠ modPowCuts n m j v₁ := by
        by_contra hall
        push Not at hall
        exact hmod01 (nat_eq_of_lt_two_pow_bitAt m (v₀.val % 2 ^ m) (v₁.val % 2 ^ m)
          (Nat.mod_lt _ hP_pos) (Nat.mod_lt _ hP_pos) hall)
      have hH01 : (Comp8.maskGraph t₁ g₁).val v₀ v₁ = (Comp8.maskGraph t₂ g₂).val v₀ v₁ := by
        have hev := congrFun (congrFun (congrFun htab j₀) v₀) v₁
        simpa [table, across, hj₀] using hev
      have hmask_xor : ∀ (t : Bool) (g : Graph (Fin n)),
          (Comp8.maskGraph t g).val v₀ v₁ = xor t (g.val v₀ v₁) := by
        intro t g
        cases t
        · simp [Comp8.maskGraph]
        · simp only [Comp8.maskGraph, ↓reduceIte, Comp8.complementGraph, hv01]
          cases g.val v₀ v₁ <;> rfl
      rw [hmask_xor t₁ g₁, hmask_xor t₂ g₂, hg01] at hH01
      cases t₁ <;> cases t₂ <;> cases g₂.val v₀ v₁ <;> simp_all
    · -- Even n with ¬ (2^(m+1) ∣ n): modPowCuts n m automatically has an odd-sized fiber S_odd!
      push Not at hpen
      have heven_n : n % 2 = 0 := by have := hpen.1; omega
      have hndiv : ¬ (2 ^ (m + 1) ∣ n) := hpen.2
      obtain ⟨a₀, _, ha₀_odd⟩ : ∃ a₀ : ℕ, a₀ < 2 ^ m ∧
          (Finset.univ.filter (fun v : Fin n => v.val % 2 ^ m = a₀)).card % 2 = 1 := by
        by_cases hrem0 : n % 2 ^ m = 0
        · refine ⟨0, hP_pos, ?_⟩
          rw [modFiber_card n m 0 hP_pos, hrem0]
          simp only [lt_self_iff_false, ↓reduceIte]
          by_contra hq_not_odd
          have hq_even : (n / 2 ^ m) % 2 = 0 := by omega
          have hn_div : n = 2 ^ m * (n / 2 ^ m) := by
            have hd := Nat.div_add_mod n (2 ^ m)
            omega
          have h2dvd : 2 ∣ (n / 2 ^ m) := Nat.dvd_of_mod_eq_zero hq_even
          obtain ⟨k, hk⟩ := h2dvd
          apply hndiv
          refine ⟨k, ?_⟩
          rw [hn_div, hk, pow_succ]
          ring
        · by_cases hq1_odd : (n / 2 ^ m + 1) % 2 = 1
          · refine ⟨0, hP_pos, ?_⟩
            rw [modFiber_card n m 0 hP_pos]
            have hpos_rem : 0 < n % 2 ^ m := by omega
            simp [hpos_rem, hq1_odd]
          · refine ⟨2 ^ m - 1, by omega, ?_⟩
            rw [modFiber_card n m (2 ^ m - 1) (by omega)]
            have hrem_lt : n % 2 ^ m < 2 ^ m := Nat.mod_lt n hP_pos
            have hnot_lt : ¬ (2 ^ m - 1 < n % 2 ^ m) := by omega
            have hq_odd : (n / 2 ^ m) % 2 = 1 := by omega
            simp [hnot_lt, hq_odd]
      let S_odd : Finset (Fin n) :=
        Finset.univ.filter (fun v : Fin n => v.val % 2 ^ m = a₀)
      have hS_le_n : S_odd.card ≤ n := by
        have := Finset.card_le_univ S_odd
        simpa using this
      have hcrossH : ∀ {u w : Fin n}, u ∈ S_odd → w ∈ Finset.univ \ S_odd →
          (Comp8.maskGraph t₁ g₁).val u w = (Comp8.maskGraph t₂ g₂).val u w := by
        intro u w hu hw
        have hu_mod : u.val % 2 ^ m = a₀ := (Finset.mem_filter.mp hu).2
        have hw_mod : w.val % 2 ^ m ≠ a₀ := fun h =>
          (Finset.mem_sdiff.mp hw).2 (Finset.mem_filter.mpr ⟨Finset.mem_univ _, h⟩)
        have hne_mod : u.val % 2 ^ m ≠ w.val % 2 ^ m := by omega
        obtain ⟨j, hj⟩ : ∃ j : Fin m, modPowCuts n m j u ≠ modPowCuts n m j w := by
          by_contra hall
          push Not at hall
          exact hne_mod (nat_eq_of_lt_two_pow_bitAt m (u.val % 2 ^ m) (w.val % 2 ^ m)
            (Nat.mod_lt _ hP_pos) (Nat.mod_lt _ hP_pos) hall)
        have hev := congrFun (congrFun (congrFun htab j) u) w
        simpa [table, across, hj] using hev
      have hcnt_eq : cutCrossCount (Comp8.maskGraph t₁ g₁) S_odd =
          cutCrossCount (Comp8.maskGraph t₂ g₂) S_odd := by
        unfold cutCrossCount
        exact Finset.sum_congr rfl (fun u hu =>
          Finset.sum_congr rfl (fun w hw => by rw [hcrossH hu hw]))
      have hprod_odd : (S_odd.card * (n - S_odd.card)) % 2 = 1 := by
        have h1 : S_odd.card % 2 = 1 := ha₀_odd
        have h2 : (n - S_odd.card) % 2 = 1 := by omega
        rw [Nat.mul_mod, h1, h2]
      have hmod_mask : ∀ (t : Bool) (g : Graph (Fin n)), Comp3.EvenDeg g →
          cutCrossCount (Comp8.maskGraph t g) S_odd % 2 = if t then 1 else 0 := by
        intro t g hg
        have hge := evenDeg_cutCrossCount_even g hg S_odd
        cases t
        · simpa [Comp8.maskGraph] using hge
        · simp only [Comp8.maskGraph, ↓reduceIte]
          have hadd := cutCrossCount_add_complement g S_odd
          omega
      have hm1 := hmod_mask t₁ g₁ hg₁
      have hm2 := hmod_mask t₂ g₂ hg₂
      rw [hcnt_eq] at hm1
      cases t₁ <;> cases t₂ <;> simp_all
  subst ht_eq
  refine ⟨rfl, ?_⟩
  have htab_g : table (modPowCuts n m) g₁ = table (modPowCuts n m) g₂ :=
    (table_maskGraph_eq_iff (modPowCuts n m) t₁ g₁ g₂).mp htab
  exact modPowCuts_calibrated_recovers_with_loopless hn hcal_le g₁ g₂ hg₁ hg₂ hraw htab_g

/-- Master Level-8 Complete Unrestricted All-`(n, m, r)` Uncalibrated `(twist, EvenDeg)` Phase Law
    (`2 ≤ n`, ALL `m : ℕ` including `m = 0`, ALL `r : ℕ` with ZERO upper cap on `r`!):
    The coupled `(twist, EvenDeg(Fin n))` model `(t, g) ↦ maskGraph t g` self-calibrates under an
    `m`-cut menu + `r` raw-edge probes (with or without the loopless anchor constraint!)
    **if and only if** **`1 ≤ m ∧ minSelfCalAnchors n m ≤ r`**! -/
theorem all_nmr_uncalibrated_self_calibration_iff {n m r : ℕ} (hn : 2 ≤ n) :
    ((∃ (cuts : Fin m → Fin n → Bool) (anchors : Fin r → Fin n × Fin n),
        (∀ i : Fin r, (anchors i).1 ≠ (anchors i).2) ∧
        MultiAnchoredSelfCalibrates n m r cuts anchors) ↔
      (1 ≤ m ∧ minSelfCalAnchors n m ≤ r)) ∧
    ((∃ (cuts : Fin m → Fin n → Bool) (anchors : Fin r → Fin n × Fin n),
        MultiAnchoredSelfCalibrates n m r cuts anchors) ↔
      (1 ≤ m ∧ minSelfCalAnchors n m ≤ r)) := by
  have hgen : (∃ (cuts : Fin m → Fin n → Bool) (anchors : Fin r → Fin n × Fin n),
      MultiAnchoredSelfCalibrates n m r cuts anchors) ↔
      (1 ≤ m ∧ minSelfCalAnchors n m ≤ r) := by
    constructor
    · rintro ⟨cuts, anchors, hcal⟩
      rcases m with _ | m'
      · exact False.elim (zero_cuts_never_self_calibrates cuts anchors hcal)
      · refine ⟨Nat.succ_pos m', ?_⟩
        by_contra hnot
        have hlt : r < minSelfCalAnchors n (m' + 1) := by omega
        have hY : Fintype.card (Fin r → Bool) ≤ 2 ^ r := by simp
        obtain ⟨t₁, t₂, g₁, g₂, hg₁, hg₂, hne, haux, htab₁, htab₂⟩ :=
          uncalibrated_arbitrary_oracle_collision_below_minSelfCalAnchors hn hlt hY cuts
            (fun g (i : Fin r) => g.val (anchors i).1 (anchors i).2)
        have hraw : ∀ i : Fin r,
            g₁.val (anchors i).1 (anchors i).2 = g₂.val (anchors i).1 (anchors i).2 :=
          fun i => congrFun haux i
        have hres := hcal t₁ t₂ g₁ g₂ hg₁ hg₂ hraw (htab₁.trans htab₂.symm)
        exact hne (Prod.ext hres.1 hres.2)
    · rintro ⟨hm, hle⟩
      exact ⟨modPowCuts n m, modPowLooplessAnchors n m r hn,
        modPowCuts_uncalibrated_self_calibrates hn hm hle⟩
  refine ⟨?_, hgen⟩
  constructor
  · rintro ⟨cuts, anchors, _, hcal⟩
    exact hgen.mp ⟨cuts, anchors, hcal⟩
  · rintro ⟨hm, hle⟩
    exact ⟨modPowCuts n m, modPowLooplessAnchors n m r hn,
      modPowLooplessAnchors_ne hn, modPowCuts_uncalibrated_self_calibrates hn hm hle⟩

/-- Concrete `2^(m + 1) ∣ n` Even-Resonance Twist Penalty Certificate (`n = 8` vs `n = 10` at `m = 1`):
    Even though BOTH `n = 8` and `n = 10` are even:
    - At `n = 8, m = 1` (`2^(1 + 1) = 4 ∣ 8`), the balanced `(4, 4)` split has EVEN fiber sizes so
      `K_{4,4}` is `EvenDeg`, forcing an extra `+1` twist anchor (`minCalibratedAnchors 8 1 = 6`
      yet **`minSelfCalAnchors 8 1 = 7`**: `r = 6` fails for EVERY `1`-cut menu on `Fin 8`, while `r = 7` succeeds)!
    - At `n = 10, m = 1` (`4 ∤ 10`), the balanced `(5, 5)` split has ODD fiber sizes so cut-crossing
      parity decodes the twist for FREE (`minCalibratedAnchors 10 1 = 12 = minSelfCalAnchors 10 1`)! -/
theorem n8_vs_n10_m1_k44_parity_resonance_certificate :
    minCalibratedAnchors 8 1 = 6 ∧
    minSelfCalAnchors 8 1 = 7 ∧
    (¬ ∃ (cuts : Fin 1 → Fin 8 → Bool) (anchors : Fin 6 → Fin 8 × Fin 8),
        MultiAnchoredSelfCalibrates 8 1 6 cuts anchors) ∧
    (∃ (cuts : Fin 1 → Fin 8 → Bool) (anchors : Fin 7 → Fin 8 × Fin 8),
        MultiAnchoredSelfCalibrates 8 1 7 cuts anchors) ∧
    minCalibratedAnchors 10 1 = 12 ∧
    minSelfCalAnchors 10 1 = 12 := by
  refine ⟨by decide, by decide, ?_, ?_, by decide, by decide⟩
  · rw [(all_nmr_uncalibrated_self_calibration_iff (by omega : 2 ≤ 8)).2]
    decide
  · rw [(all_nmr_uncalibrated_self_calibration_iff (by omega : 2 ≤ 8)).2]
    decide

/-! ## Section 14: Level-9 Universal Adaptive = Static All-`(n, m, r)` Uncalibrated Self-Calibration Law -/

private lemma transcript_eq_empty_of_table_zeroCuts {n m : ℕ}
    (choose : Policy (V := Fin n) m) (H : Graph (Fin n))
    (htab : table (zeroCuts choose) H = table (zeroCuts choose) empty) :
    ∀ k (hk : k ≤ m), transcript H choose k hk = transcript empty choose k hk := by
  intro k
  induction k with
  | zero => intro _; rfl
  | succ k ih =>
    intro hk
    have hp := ih (by omega)
    simp only [transcript, hp]
    apply congrArg (fun z => (transcript empty choose k (by omega), z))
    have hev := congrFun htab ⟨k, by omega⟩
    simpa [table, zeroCuts] using hev

/-- Universal Level-9 Adaptive Policy + Post-Transcript Arbitrary `r`-Bit Oracle Collision:
    For ALL `n ≥ 2`, `m : ℕ`, and ANY adaptive `m`-cut policy `choose : Policy (V := Fin n) m`
    paired with ANY `r`-bit post-transcript oracle `aux : Trace (Fin n) m → Graph (Fin n) → Y`
    (`|Y| ≤ 2 ^ r`), whenever `m = 0 ∨ r < minSelfCalAnchors n m`, there exist two distinct
    `(twist, EvenDeg)` states `(t₁, g₁) ≠ (t₂, g₂)` producing the exact same adaptive transcript
    AND the exact same post-transcript `Y` summary! -/
theorem adaptive_policy_arbitrary_oracle_collision_below_minSelfCalAnchors
    {n m r : ℕ} {Y : Type*} [Fintype Y]
    (hn : 2 ≤ n) (hfail : m = 0 ∨ r < minSelfCalAnchors n m) (hY : Fintype.card Y ≤ 2 ^ r)
    (choose : Policy (V := Fin n) m)
    (aux : dialogue (V := Fin n) m → Graph (Fin n) → Y) :
    ∃ (t₁ t₂ : Bool) (g₁ g₂ : Graph (Fin n)),
      Comp3.EvenDeg g₁ ∧ Comp3.EvenDeg g₂ ∧
      (t₁, g₁) ≠ (t₂, g₂) ∧
      transcript (Comp8.maskGraph t₁ g₁) choose m (Nat.le_refl m) =
        transcript (Comp8.maskGraph t₂ g₂) choose m (Nat.le_refl m) ∧
      aux (transcript (Comp8.maskGraph t₁ g₁) choose m (Nat.le_refl m)) g₁ =
        aux (transcript (Comp8.maskGraph t₂ g₂) choose m (Nat.le_refl m)) g₂ := by
  rcases hfail with rfl | hlt
  · exact ⟨false, true, empty, empty, Comp3.empty_even, Comp3.empty_even,
      fun h => Bool.false_ne_true (Prod.mk.inj h).1, rfl, rfl⟩
  · let zTr : dialogue (V := Fin n) m := transcript empty choose m (Nat.le_refl m)
    obtain ⟨t₁, t₂, g₁, g₂, hg₁, hg₂, hne, haux, htab₁, htab₂⟩ :=
      uncalibrated_arbitrary_oracle_collision_below_minSelfCalAnchors hn hlt hY
        (zeroCuts choose) (fun g => aux zTr g)
    have htr₁ : transcript (Comp8.maskGraph t₁ g₁) choose m (Nat.le_refl m) = zTr :=
      transcript_eq_empty_of_table_zeroCuts choose (Comp8.maskGraph t₁ g₁) htab₁ m (Nat.le_refl m)
    have htr₂ : transcript (Comp8.maskGraph t₂ g₂) choose m (Nat.le_refl m) = zTr :=
      transcript_eq_empty_of_table_zeroCuts choose (Comp8.maskGraph t₂ g₂) htab₂ m (Nat.le_refl m)
    refine ⟨t₁, t₂, g₁, g₂, hg₁, hg₂, hne, htr₁.trans htr₂.symm, ?_⟩
    rw [htr₁, htr₂]
    exact haux

/-- Master Level-9 Adaptive = Static All-`(n, m, r)` Uncalibrated Self-Calibration Equivalence:
    Across the ENTIRE 3D `(n ≥ 2, m : ℕ, r : ℕ)` phase space, adaptivity buys ZERO bits:
    an adaptive `m`-cut policy paired with an arbitrary `r`-bit post-transcript oracle self-calibrates
    `(twist, EvenDeg(Fin n))` **if and only if** `1 ≤ m ∧ minSelfCalAnchors n m ≤ r`! -/
theorem all_nmr_adaptive_uncalibrated_self_calibration_iff {n m r : ℕ} (hn : 2 ≤ n) :
    (∃ (choose : Policy (V := Fin n) m) (aux : dialogue (V := Fin n) m → Graph (Fin n) → (Fin r → Bool)),
      ∀ (t₁ t₂ : Bool) (g₁ g₂ : Graph (Fin n)),
        Comp3.EvenDeg g₁ → Comp3.EvenDeg g₂ →
        transcript (Comp8.maskGraph t₁ g₁) choose m (Nat.le_refl m) =
          transcript (Comp8.maskGraph t₂ g₂) choose m (Nat.le_refl m) →
        aux (transcript (Comp8.maskGraph t₁ g₁) choose m (Nat.le_refl m)) g₁ =
          aux (transcript (Comp8.maskGraph t₂ g₂) choose m (Nat.le_refl m)) g₂ →
        t₁ = t₂ ∧ g₁ = g₂) ↔
      (1 ≤ m ∧ minSelfCalAnchors n m ≤ r) := by
  constructor
  · rintro ⟨choose, aux, hrec⟩
    by_contra hnot
    have hfail : m = 0 ∨ r < minSelfCalAnchors n m := by omega
    have hY : Fintype.card (Fin r → Bool) ≤ 2 ^ r := by simp
    obtain ⟨t₁, t₂, g₁, g₂, hg₁, hg₂, hne, htr, haux⟩ :=
      adaptive_policy_arbitrary_oracle_collision_below_minSelfCalAnchors hn hfail hY choose aux
    have hres := hrec t₁ t₂ g₁ g₂ hg₁ hg₂ htr haux
    exact hne (Prod.ext hres.1 hres.2)
  · rintro ⟨hm, hle⟩
    let cuts := modPowCuts n m
    let anchors := modPowLooplessAnchors n m r hn
    let choose : Policy (V := Fin n) m := fun k hk _ => cuts ⟨k, hk⟩
    let aux : dialogue (V := Fin n) m → Graph (Fin n) → (Fin r → Bool) :=
      fun _ g i => g.val (anchors i).1 (anchors i).2
    have htr_to_tab : ∀ (H₁ H₂ : Graph (Fin n)) (k : ℕ) (hk : k ≤ m),
        transcript H₁ choose k hk = transcript H₂ choose k hk →
        ∀ (j : ℕ) (hj : j < k), across (cuts ⟨j, by omega⟩) H₁ = across (cuts ⟨j, by omega⟩) H₂ := by
      intro H₁ H₂ k
      induction k with
      | zero => intro _ _ _ hj; omega
      | succ k ih =>
        intro hk heq j hj
        simp only [transcript] at heq
        have hfst := congrArg Prod.fst heq
        have hsnd := congrArg Prod.snd heq
        by_cases hjk : j = k
        · subst hjk; simpa [choose] using hsnd
        · exact ih (by omega) hfst j (by omega)
    refine ⟨choose, aux, ?_⟩
    intro t₁ t₂ g₁ g₂ hg₁ hg₂ htr haux
    have hraw : ∀ i : Fin r,
        g₁.val (anchors i).1 (anchors i).2 = g₂.val (anchors i).1 (anchors i).2 :=
      fun i => congrFun haux i
    have htab : table cuts (Comp8.maskGraph t₁ g₁) = table cuts (Comp8.maskGraph t₂ g₂) := by
      funext j
      exact htr_to_tab _ _ m (Nat.le_refl m) htr j.val j.isLt
    exact modPowCuts_uncalibrated_self_calibrates hn hm hle t₁ t₂ g₁ g₂ hg₁ hg₂ hraw htab

/-! ## Section 15: Level-10 Non-Monotone Parity-Inversion Breakthrough (`Fin n ↪ Fin (n + 1)` Strictly Easier!) -/

/-- Foundational Non-Monotone Parity-Inversion Theorem (`m ≥ 2`, odd `n` with `3 ≤ n < 2^(m + 1) - 1`):
    Although `minCalibratedAnchors n m` is monotonically non-decreasing in `n`, the exact uncalibrated
    self-calibration budget `minSelfCalAnchors n m` is **strictly non-monotone** in `n` for EVERY
    `m ≥ 2` and EVERY odd `n < 2 ^ (m + 1) - 1`:
    adding one vertex (`Fin n ↪ Fin (n + 1)`) **strictly drops** the exact minimum anchor budget
    from `1` to `0` (`Fin n` fails at `r = 0` even adaptively, while `Fin (n + 1)` self-calibrates
    at `r = 0` with zero anchors!) — a pure parity-symmetry-breaking phase inversion! -/
theorem non_monotone_parity_inversion_self_calibration {n m : ℕ}
    (hm : 2 ≤ m) (hn3 : 3 ≤ n) (hodd : n % 2 = 1) (hlt : n + 1 < 2 ^ (m + 1)) :
    minSelfCalAnchors n m = 1 ∧
    minSelfCalAnchors (n + 1) m = 0 ∧
    (¬ ∃ (cuts : Fin m → Fin n → Bool) (anchors : Fin 0 → Fin n × Fin n),
        MultiAnchoredSelfCalibrates n m 0 cuts anchors) ∧
    (∃ (cuts : Fin m → Fin (n + 1) → Bool) (anchors : Fin 0 → Fin (n + 1) × Fin (n + 1)),
        MultiAnchoredSelfCalibrates (n + 1) m 0 cuts anchors) := by
  have hpow : 2 ^ (m + 1) = 2 * 2 ^ m := by rw [pow_succ, mul_comm]
  have hP_pos : 0 < 2 ^ m := pow_pos (by omega) m
  have hcal_zero : ∀ k : ℕ, k < 2 ^ (m + 1) → minCalibratedAnchors k m = 0 := by
    intro k hk
    unfold minCalibratedAnchors
    have hq_lt2 : k / 2 ^ m < 2 := Nat.div_lt_of_lt_mul (by rw [← pow_succ]; exact hk)
    match hq : k / 2 ^ m with
    | 0 => simp [fiberAnchorCost]
    | 1 => simp [fiberAnchorCost]
    | q' + 2 => omega
  have hcal_n : minCalibratedAnchors n m = 0 := hcal_zero n (by omega)
  have hcal_n1 : minCalibratedAnchors (n + 1) m = 0 := hcal_zero (n + 1) hlt
  have hself_n : minSelfCalAnchors n m = 1 := by
    unfold minSelfCalAnchors
    rw [hcal_n]
    have hpen : n % 2 = 1 ∨ 2 ^ (m + 1) ∣ n := Or.inl hodd
    simp [hpen]
  have hself_n1 : minSelfCalAnchors (n + 1) m = 0 := by
    unfold minSelfCalAnchors
    rw [hcal_n1]
    have hnot_odd : ¬ ((n + 1) % 2 = 1) := by omega
    have hnot_div : ¬ (2 ^ (m + 1) ∣ n + 1) := by
      intro hdvd
      have hle := Nat.le_of_dvd (by omega) hdvd
      omega
    have hnot_pen : ¬ ((n + 1) % 2 = 1 ∨ 2 ^ (m + 1) ∣ n + 1) := by tauto
    simp [hnot_pen]
  refine ⟨hself_n, hself_n1, ?_, ?_⟩
  · rw [(all_nmr_uncalibrated_self_calibration_iff (by omega : 2 ≤ n)).2, hself_n]
    omega
  · rw [(all_nmr_uncalibrated_self_calibration_iff (by omega : 2 ≤ n + 1)).2, hself_n1]
    omega

/-! ## Section 16: Level-11 Calibrated Monotonicity vs. Uncalibrated Non-Monotonicity Separation -/

private lemma fiberAnchorCost_mono {a b : ℕ} (hab : a ≤ b) :
    fiberAnchorCost a ≤ fiberAnchorCost b := by
  unfold fiberAnchorCost
  exact Nat.div_le_div_right (Nat.mul_le_mul (Nat.sub_le_sub_right hab 1) (Nat.sub_le_sub_right hab 2))

/-- Calibrated Anchor Monotonicity (`minCalibratedAnchors n m ≤ minCalibratedAnchors (n + 1) m`):
    Adding a vertex NEVER reduces the calibrated anchor budget — in sharp contrast to
    `non_monotone_parity_inversion_self_calibration`, proving that size-monotonicity breaks
    irreducibly under the hidden `C76` complement twist! -/
theorem calibrated_monotone_vs_uncalibrated_nonmonotone_separation :
    (∀ n m : ℕ, minCalibratedAnchors n m ≤ minCalibratedAnchors (n + 1) m) ∧
    (∀ {n m : ℕ}, 2 ≤ m → 3 ≤ n → n % 2 = 1 → n + 1 < 2 ^ (m + 1) →
      minSelfCalAnchors (n + 1) m < minSelfCalAnchors n m) := by
  refine ⟨?_, ?_⟩
  · intro n m
    let P : ℕ := 2 ^ m
    have hP_pos : 0 < P := pow_pos (by omega) m
    have hrem_lt : n % P < P := Nat.mod_lt n hP_pos
    unfold minCalibratedAnchors
    change (P - n % P) * fiberAnchorCost (n / P) + (n % P) * fiberAnchorCost (n / P + 1) ≤
      (P - (n + 1) % P) * fiberAnchorCost ((n + 1) / P) +
        ((n + 1) % P) * fiberAnchorCost ((n + 1) / P + 1)
    by_cases hwrap : n % P + 1 = P
    · have hdiv1 : (n + 1) / P = n / P + 1 := by
        have hd := Nat.div_add_mod n P
        have hn1 : n + 1 = P * (n / P + 1) := by
          rw [Nat.mul_add, mul_one]; omega
        rw [hn1, mul_comm, Nat.mul_div_cancel _ hP_pos]
      have hmod1 : (n + 1) % P = 0 := by
        have hd := Nat.div_add_mod n P
        have hn1 : n + 1 = P * (n / P + 1) := by
          rw [Nat.mul_add, mul_one]; omega
        rw [hn1, Nat.mul_mod_right]
      rw [hdiv1, hmod1]
      have h1 : P - n % P = 1 := by omega
      have h2 : n % P = P - 1 := by omega
      have hmono : fiberAnchorCost (n / P) ≤ fiberAnchorCost (n / P + 1) :=
        fiberAnchorCost_mono (Nat.le_succ _)
      have htot : (P - 0) * fiberAnchorCost (n / P + 1) =
          1 * fiberAnchorCost (n / P + 1) + (P - 1) * fiberAnchorCost (n / P + 1) := by
        rw [Nat.sub_zero, ← Nat.add_mul, Nat.add_sub_cancel' hP_pos]
      rw [h1, h2, zero_mul, add_zero, htot]
      exact Nat.add_le_add_right (by simpa using hmono) _
    · have hlt_next : n % P + 1 < P := by omega
      have hdiv1 : (n + 1) / P = n / P := by
        have hd := Nat.div_add_mod n P
        have hn1 : n + 1 = n % P + 1 + P * (n / P) := by omega
        rw [hn1, Nat.add_mul_div_left _ _ hP_pos, Nat.div_eq_of_lt hlt_next, zero_add]
      have hmod1 : (n + 1) % P = n % P + 1 := by
        have hd := Nat.div_add_mod n P
        have hn1 : n + 1 = n % P + 1 + P * (n / P) := by omega
        rw [hn1, Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt hlt_next]
      rw [hdiv1, hmod1]
      have hmono : fiberAnchorCost (n / P) ≤ fiberAnchorCost (n / P + 1) :=
        fiberAnchorCost_mono (Nat.le_succ _)
      have hsub : P - n % P = (P - (n % P + 1)) + 1 := by omega
      rw [hsub, Nat.add_mul, one_mul, Nat.add_mul, one_mul]
      omega
  · intro n m hm hn3 hodd hlt
    have h := non_monotone_parity_inversion_self_calibration hm hn3 hodd hlt
    omega


end Lane2.UniversalEvenDegSelfCalibration

#print axioms Lane2.UniversalEvenDegSelfCalibration.deg_add_deg_complement
#print axioms Lane2.UniversalEvenDegSelfCalibration.odd_n_even_deg_not_self_calibrated
#print axioms Lane2.UniversalEvenDegSelfCalibration.fourCycle_even
#print axioms Lane2.UniversalEvenDegSelfCalibration.exists_zero_table_collision_of_ge_two_pow
#print axioms Lane2.UniversalEvenDegSelfCalibration.canonicalCuts_self_calibrates
#print axioms Lane2.UniversalEvenDegSelfCalibration.universal_evendeg_self_calibration_iff
#print axioms Lane2.UniversalEvenDegSelfCalibration.universal_evendeg_recover_iff
#print axioms Lane2.UniversalEvenDegSelfCalibration.universal_evendeg_adaptive_self_calibration_iff
#print axioms Lane2.UniversalEvenDegSelfCalibration.comp8_and_higher_rung_instantiations
#print axioms Lane2.UniversalEvenDegSelfCalibration.decodeCanonicalState_left_inverse
#print axioms Lane2.UniversalEvenDegSelfCalibration.calibrated_evendeg_recovery_iff
#print axioms Lane2.UniversalEvenDegSelfCalibration.obelisk_self_calibration_minimum_repair_separation
#print axioms Lane2.UniversalEvenDegSelfCalibration.obelisk_evendeg_assumption_stripping
#print axioms Lane2.UniversalEvenDegSelfCalibration.sum_deg_mod_two_eq_zero
#print axioms Lane2.UniversalEvenDegSelfCalibration.evenDegEquivGraphPred
#print axioms Lane2.UniversalEvenDegSelfCalibration.odd_n_c76_continuation_obstruction
#print axioms Lane2.UniversalEvenDegSelfCalibration.decodePairedEvenGraph_left_inverse
#print axioms Lane2.UniversalEvenDegSelfCalibration.decodeOddAnchoredState_left_inverse
#print axioms Lane2.UniversalEvenDegSelfCalibration.not_anchoredSelfCalibrates_of_gt_two_pow
#print axioms Lane2.UniversalEvenDegSelfCalibration.universal_one_raw_edge_self_calibration_iff
#print axioms Lane2.UniversalEvenDegSelfCalibration.not_multiRawCalibratedRecovers_of_gt
#print axioms Lane2.UniversalEvenDegSelfCalibration.multiRawCuts_calibrated_recovers
#print axioms Lane2.UniversalEvenDegSelfCalibration.calibrated_multi_raw_edge_evendeg_iff
#print axioms Lane2.UniversalEvenDegSelfCalibration.complete_antisymmetric_triangle_potential_iff
#print axioms Lane2.UniversalEvenDegSelfCalibration.sparse_c4_triangle_free_circulation_obstruction
#print axioms Lane2.UniversalEvenDegSelfCalibration.table_maskGraph_eq_iff
#print axioms Lane2.UniversalEvenDegSelfCalibration.evenDeg_cutCrossCount_even
#print axioms Lane2.UniversalEvenDegSelfCalibration.cutCrossCount_add_complement
#print axioms Lane2.UniversalEvenDegSelfCalibration.xorGraph_evenDeg
#print axioms Lane2.UniversalEvenDegSelfCalibration.odd_n_zero_table_arbitrary_oracle_collision
#print axioms Lane2.UniversalEvenDegSelfCalibration.universal_multi_raw_edge_self_calibration_iff
#print axioms Lane2.UniversalEvenDegSelfCalibration.strictPairsOf_card
#print axioms Lane2.UniversalEvenDegSelfCalibration.minCalibratedAnchors_le_sum_fibers
#print axioms Lane2.UniversalEvenDegSelfCalibration.arbitrary_oracle_collision_below_minCalibratedAnchors
#print axioms Lane2.UniversalEvenDegSelfCalibration.nonApexSameModPairs_card
#print axioms Lane2.UniversalEvenDegSelfCalibration.all_nmr_calibrated_evendeg_iff
#print axioms Lane2.UniversalEvenDegSelfCalibration.n7_m1_quadratic_jump_r3_fails_r4_succeeds
#print axioms Lane2.UniversalEvenDegSelfCalibration.zero_cuts_never_self_calibrates
#print axioms Lane2.UniversalEvenDegSelfCalibration.uncalibrated_arbitrary_oracle_collision_below_minSelfCalAnchors
#print axioms Lane2.UniversalEvenDegSelfCalibration.modPowLooplessAnchors_ne
#print axioms Lane2.UniversalEvenDegSelfCalibration.modPowCuts_uncalibrated_self_calibrates
#print axioms Lane2.UniversalEvenDegSelfCalibration.all_nmr_uncalibrated_self_calibration_iff
#print axioms Lane2.UniversalEvenDegSelfCalibration.n8_vs_n10_m1_k44_parity_resonance_certificate
#print axioms Lane2.UniversalEvenDegSelfCalibration.adaptive_policy_arbitrary_oracle_collision_below_minSelfCalAnchors
#print axioms Lane2.UniversalEvenDegSelfCalibration.all_nmr_adaptive_uncalibrated_self_calibration_iff
#print axioms Lane2.UniversalEvenDegSelfCalibration.non_monotone_parity_inversion_self_calibration
#print axioms Lane2.UniversalEvenDegSelfCalibration.calibrated_monotone_vs_uncalibrated_nonmonotone_separation
