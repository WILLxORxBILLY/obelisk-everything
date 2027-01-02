import Comp3_CutsParityAndCopy
import Comp13_MaximalUnifiedGeneralization
import Mathlib.Combinatorics.SimpleGraph.Basic
import Obelisk.Readings.Continuations
import Obelisk.Readings.Five

set_option autoImplicit false
set_option maxHeartbeats 800000

namespace Lane2.ChromaticCutBlindness

open CutRecovery

/-!
# Universal Chromatic Cut Blindness (`T60`), Linked-Reading Width (`T59`), & 14-Row Packing

Via the Obelisk compulsory-distinction and fiber-constancy algorithm
(`Obelisk.recovery_iff_constant_on_fibres` / `Comp13.universal_recovery_iff`):
1. A symmetric irreflexive graph `G` forces an unidentifiable monochromatic edge under every
   `t`-cut menu `cuts : Fin t → V → Bool` (and admits an adversarial `Comp3.toggleEdge` collision
   on `G`-supported graphs) if and only if `G` has no proper `2^t`-coloring.
2. Instantiates to `C_5` at `t = 1` (`χ(C_5) = 3 > 2`, triangle-free), `K_5` at `t = 2`
   (recovering `Comp3.k5_two_cut_parity_collision`), vertex-critical edge lower bounds, and
   the unit-multiplicity `14`-row agreement packing lower bound on `462` balanced cuts
   (`7 * 46 + 6 * 22 = 454 < 462`).
3. Universalizes `T59` linked-reading width over `ZMod 2`: proves single-row extension
   (`75 → 76` quartet repair vs triangle stall) and adaptive depth-`k` query-tree population
   indistinguishability whenever a target parity frequency lies outside width `k`.
-/

/-! ## Section 1: Universal Chromatic Cut Blindness (`T60`) & Obelisk Subgraph Recovery -/

/-- A `CutRecovery.Graph V` is supported in `G : SimpleGraph V` when all active edges lie in `G`. -/
def SupportedIn {V : Type} (G : SimpleGraph V) (g : Graph V) : Prop :=
  ∀ u v : V, g.val u v = true → G.Adj u v

theorem empty_supportedIn {V : Type} [DecidableEq V] (G : SimpleGraph V) :
    SupportedIn G (empty : Graph V) := by
  intro u v h
  simp [empty] at h

theorem oneEdge_supportedIn {V : Type} [DecidableEq V] (G : SimpleGraph V)
    {u v : V} (hAdj : G.Adj u v) :
    SupportedIn G (oneEdge u v (G.ne_of_adj hAdj)) := by
  intro i j hij
  simp only [oneEdge, decide_eq_true_eq] at hij
  rcases hij with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  · exact hAdj
  · exact G.adj_symm hAdj

theorem toggleEdge_supportedIn {V : Type} [DecidableEq V] (G : SimpleGraph V)
    {u v : V} (hAdj : G.Adj u v) {g : Graph V} (hg : SupportedIn G g) :
    SupportedIn G (Comp3.toggleEdge u v (G.ne_of_adj hAdj) g) := by
  intro i j hij
  simp only [Comp3.toggleEdge] at hij
  split_ifs at hij with hp
  · rcases hp with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · exact hAdj
    · exact G.adj_symm hAdj
  · exact hg i j hij

/-- Toggling an uncut edge `(u, v)` is a fixed-point-free involution preserving `table cuts`. -/
theorem toggleEdge_uncut_collision {V : Type} [DecidableEq V] {t : ℕ}
    (cuts : Fin t → V → Bool) {u v : V} (huv : u ≠ v)
    (huncut : ∀ k : Fin t, cuts k u = cuts k v) (g : Graph V) :
    table cuts (Comp3.toggleEdge u v huv g) = table cuts g ∧
    Comp3.toggleEdge u v huv (Comp3.toggleEdge u v huv g) = g ∧
    Comp3.toggleEdge u v huv g ≠ g := by
  refine ⟨?_, ?_, ?_⟩
  · funext k i j
    simp only [table, across, Comp3.toggleEdge]
    by_cases hij : cuts k i = cuts k j
    · simp [hij]
    · have hne_pair : ¬ ((i = u ∧ j = v) ∨ (i = v ∧ j = u)) := by
        rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩)
        · exact hij (huncut k)
        · exact hij (huncut k).symm
      simp [hij, hne_pair]
  · apply Subtype.ext
    funext i j
    simp only [Comp3.toggleEdge]
    split_ifs <;> simp
  · intro heq
    have hev := congrFun (congrFun (congrArg Subtype.val heq) u) v
    simp [Comp3.toggleEdge] at hev

/-- Universal Chromatic Cut-Blindness Theorem (`T60`):
    For ANY finite vertex type `V`, any symmetric irreflexive graph `G : SimpleGraph V`,
    and any `t : ℕ`, `G` has a monochromatic/unidentifiable edge under EVERY `t`-cut menu
    `cuts : Fin t → V → Bool` if and only if `G` has NO proper `2^t`-coloring
    (`∀ c : V → (Fin t → Bool), ∃ u v, G.Adj u v ∧ c u = c v`). -/
theorem universal_chromatic_cut_blindness_iff {V : Type*} [Fintype V]
    (G : SimpleGraph V) (t : ℕ) :
    (∀ cuts : Fin t → V → Bool, ∃ u v : V, G.Adj u v ∧ ∀ k : Fin t, cuts k u = cuts k v) ↔
      (∀ c : V → (Fin t → Bool), ∃ u v : V, G.Adj u v ∧ c u = c v) := by
  constructor
  · intro hcuts c
    obtain ⟨u, v, hAdj, hEq⟩ := hcuts (fun k w => c w k)
    exact ⟨u, v, hAdj, funext hEq⟩
  · intro hcol cuts
    obtain ⟨u, v, hAdj, hEq⟩ := hcol (fun w k => cuts k w)
    exact ⟨u, v, hAdj, fun k => congrFun hEq k⟩

/-- Equivalent formulation with explicit `Fin (2 ^ t)` color palette (`|Fin t → Bool| = 2^t`). -/
theorem universal_chromatic_cut_blindness_fin_pow_iff {V : Type*} [Fintype V]
    (G : SimpleGraph V) (t : ℕ) :
    (∀ cuts : Fin t → V → Bool, ∃ u v : V, G.Adj u v ∧ ∀ k : Fin t, cuts k u = cuts k v) ↔
      (∀ c : V → Fin (2 ^ t), ∃ u v : V, G.Adj u v ∧ c u = c v) := by
  rw [universal_chromatic_cut_blindness_iff]
  have hcard : Fintype.card (Fin t → Bool) = 2 ^ t := by
    simp
  let e : (Fin t → Bool) ≃ Fin (2 ^ t) := Fintype.equivFinOfCardEq hcard
  constructor
  · intro h c
    obtain ⟨u, v, hAdj, hEq⟩ := h (fun w => e.symm (c w))
    exact ⟨u, v, hAdj, by simpa using congrArg e hEq⟩
  · intro h c
    obtain ⟨u, v, hAdj, hEq⟩ := h (fun w => e (c w))
    exact ⟨u, v, hAdj, e.injective hEq⟩

/-- Obelisk Fiber-Constancy Subgraph Recovery Equivalence:
    A fixed `t`-cut menu `cuts` recovers all `G`-supported graphs from `table cuts`
    (via `Obelisk.recovery_iff_constant_on_fibres`) if and only if `signature cuts`
    is a proper `(Fin t → Bool)`-coloring of `G`. -/
theorem obelisk_subgraph_recovery_iff_proper_coloring {V : Type} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) {t : ℕ} (cuts : Fin t → V → Bool) :
    (∃ decode : {r // ∃ g : {g : Graph V // SupportedIn G g}, table cuts g.val = r} →
        {g : Graph V // SupportedIn G g},
      ∀ g : {g : Graph V // SupportedIn G g}, decode ⟨table cuts g.val, g, rfl⟩ = g) ↔
      (∀ u v : V, G.Adj u v → signature cuts u ≠ signature cuts v) := by
  change (∃ decode : {r // ∃ g : {g : Graph V // SupportedIn G g}, table cuts g.val = r} →
      {g : Graph V // SupportedIn G g},
    ∀ g : {g : Graph V // SupportedIn G g}, decode ⟨table cuts g.val, g, rfl⟩ = id g) ↔ _
  rw [Obelisk.recovery_iff_constant_on_fibres
    (fun g : {g : Graph V // SupportedIn G g} => table cuts g.val) id]
  constructor
  · intro hfib u v hAdj hsig
    have huv : u ≠ v := G.ne_of_adj hAdj
    let g0 : {g : Graph V // SupportedIn G g} := ⟨empty, empty_supportedIn G⟩
    let g1 : {g : Graph V // SupportedIn G g} :=
      ⟨oneEdge u v huv, oneEdge_supportedIn G hAdj⟩
    have htab : table cuts g1.val = table cuts g0.val := by
      funext k
      exact invisible huv (congrFun hsig k)
    have heq := congrArg Subtype.val (hfib g1 g0 htab)
    exact collision u v huv heq
  · intro hcol g1 g2 htab
    apply Subtype.ext
    apply Subtype.ext
    funext i j
    by_cases hAdj : G.Adj i j
    · have hne : signature cuts i ≠ signature cuts j := hcol i j hAdj
      obtain ⟨k, hk⟩ : ∃ k : Fin t, cuts k i ≠ cuts k j := by
        by_contra hall
        push Not at hall
        exact hne (funext hall)
      have hij := congrFun (congrFun (congrFun htab k) i) j
      simpa [table, across, hk] using hij
    · have h1 : g1.val.val i j = false := by
        cases hbool : g1.val.val i j
        · rfl
        · exact False.elim (hAdj (g1.2 i j hbool))
      have h2 : g2.val.val i j = false := by
        cases hbool : g2.val.val i j
        · rfl
        · exact False.elim (hAdj (g2.2 i j hbool))
      exact h1.trans h2.symm

/-- Operational Subgraph Blindness Theorem (via Obelisk fiber collision + `Comp3.toggleEdge`):
    Every `t`-cut menu admits two distinct `G`-supported graphs with identical `t`-cut tables
    if and only if `G` has no proper `2^t`-coloring. -/
theorem operational_subgraph_blindness_iff {V : Type} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) (t : ℕ) :
    (∀ cuts : Fin t → V → Bool,
      ∃ g₁ g₂ : Graph V, SupportedIn G g₁ ∧ SupportedIn G g₂ ∧
        g₁ ≠ g₂ ∧ table cuts g₁ = table cuts g₂) ↔
      (∀ c : V → (Fin t → Bool), ∃ u v : V, G.Adj u v ∧ c u = c v) := by
  rw [← universal_chromatic_cut_blindness_iff]
  constructor
  · intro hblind cuts
    by_contra hproper
    push Not at hproper
    have hcol : ∀ u v : V, G.Adj u v → signature cuts u ≠ signature cuts v := by
      intro u v hAdj hsig
      obtain ⟨k, hk⟩ := hproper u v hAdj
      exact hk (congrFun hsig k)
    obtain ⟨decode, hdec⟩ := (obelisk_subgraph_recovery_iff_proper_coloring G cuts).mpr hcol
    obtain ⟨g₁, g₂, hg₁, hg₂, hne, htab⟩ := hblind cuts
    have hdec' : ∀ g : {g : Graph V // SupportedIn G g}, decode ⟨table cuts g.val, g, rfl⟩ = id g :=
      hdec
    have hfib := (Obelisk.recovery_iff_constant_on_fibres
      (fun g : {g : Graph V // SupportedIn G g} => table cuts g.val) id).mp ⟨decode, hdec'⟩
    exact hne (congrArg Subtype.val (hfib ⟨g₁, hg₁⟩ ⟨g₂, hg₂⟩ htab))
  · intro hcuts cuts
    obtain ⟨u, v, hAdj, huncut⟩ := hcuts cuts
    have huv : u ≠ v := G.ne_of_adj hAdj
    have hcol := toggleEdge_uncut_collision cuts huv huncut empty
    refine ⟨Comp3.toggleEdge u v huv empty, empty,
      toggleEdge_supportedIn G hAdj (empty_supportedIn G),
      empty_supportedIn G, hcol.2.2, hcol.1⟩

/-- Adaptive Zero-Transcript Chromatic Cut-Blindness:
    Even an adaptive `t`-cut policy `choose` fails to distinguish a `G`-supported single-edge
    graph from `empty` whenever `G` has no proper `2^t`-coloring. -/
theorem adaptive_chromatic_cut_blindness {V : Type} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) {t : ℕ}
    (hno : ∀ c : V → (Fin t → Bool), ∃ u v : V, G.Adj u v ∧ c u = c v)
    (choose : Policy (V := V) t) :
    ∃ g : Graph V, SupportedIn G g ∧ g ≠ empty ∧
      transcript g choose t (Nat.le_refl t) = transcript empty choose t (Nat.le_refl t) := by
  obtain ⟨u, v, hAdj, hsig⟩ := hno (signature (zeroCuts choose))
  have huv : u ≠ v := G.ne_of_adj hAdj
  refine ⟨oneEdge u v huv, oneEdge_supportedIn G hAdj, collision u v huv, ?_⟩
  exact zero_collision choose huv hsig t (Nat.le_refl t)

/-- Vertex-Critical Minimum Degree Theorem (`Synthesis.md` §3):
    If `G` has no proper `k`-coloring (`k ≥ 1`), yet removing any single vertex `v` admits a
    proper `k`-coloring, then `V` is nonempty and every vertex `v` has at least `k` neighbors. -/
theorem vertex_critical_min_degree {V : Type*} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) [DecidableRel G.Adj] {k : ℕ} (_hk : 1 ≤ k)
    (hno : ∀ c : V → Fin k, ∃ u w : V, G.Adj u w ∧ c u = c w)
    (hcrit : ∀ v : V, ∃ cv : {x : V // x ≠ v} → Fin k,
      ∀ x y : {x : V // x ≠ v}, G.Adj x.val y.val → cv x ≠ cv y) :
    Nonempty V ∧ ∀ v : V, k ≤ (Finset.univ.filter (fun u => G.Adj v u)).card := by
  have hne : Nonempty V := by
    by_contra hempty
    rw [not_nonempty_iff] at hempty
    obtain ⟨u, _, _, _⟩ := hno (fun v => False.elim (IsEmpty.false v))
    exact IsEmpty.false u
  refine ⟨hne, ?_⟩
  intro v
  obtain ⟨cv, hcv⟩ := hcrit v
  by_contra hlt
  have hcard_lt : (Finset.univ.filter (fun u => G.Adj v u)).card < k := by omega
  let nbrSub : Finset {x : V // x ≠ v} :=
    Finset.univ.filter (fun x : {x : V // x ≠ v} => G.Adj v x.val)
  have hnbr_le : nbrSub.card ≤ (Finset.univ.filter (fun u => G.Adj v u)).card := by
    have hinj : ∀ a ∈ nbrSub, ∀ b ∈ nbrSub, a.val = b.val → a = b :=
      fun _ _ _ _ h => Subtype.ext h
    have himg : nbrSub.image Subtype.val ⊆ Finset.univ.filter (fun u => G.Adj v u) := by
      intro u hu
      rcases Finset.mem_image.mp hu with ⟨x, hx, rfl⟩
      simp only [nbrSub, Finset.mem_filter, Finset.mem_univ, true_and] at hx ⊢
      exact hx
    calc nbrSub.card = (nbrSub.image Subtype.val).card := (Finset.card_image_of_injOn hinj).symm
      _ ≤ (Finset.univ.filter (fun u => G.Adj v u)).card := Finset.card_le_card himg
  let usedColors : Finset (Fin k) := nbrSub.image cv
  have hused_lt : usedColors.card < (Finset.univ : Finset (Fin k)).card := by
    have hle : usedColors.card ≤ nbrSub.card := Finset.card_image_le
    simp only [Finset.card_univ, Fintype.card_fin]
    omega
  have havail : (Finset.univ \ usedColors).Nonempty := by
    by_contra hem
    rw [Finset.not_nonempty_iff_eq_empty, Finset.sdiff_eq_empty_iff_subset] at hem
    exact Nat.not_le_of_gt hused_lt (Finset.card_le_card hem)
  obtain ⟨c0, hc0⟩ := havail
  have hc0_not : c0 ∉ usedColors := (Finset.mem_sdiff.mp hc0).2
  let c : V → Fin k := fun x => if hx : x = v then c0 else cv ⟨x, hx⟩
  obtain ⟨u, w, hAdj_uw, heq_uw⟩ := hno c
  by_cases huv : u = v
  · subst huv
    have hwv : w ≠ u := (G.ne_of_adj hAdj_uw).symm
    have hmem : cv ⟨w, hwv⟩ ∈ usedColors := by
      apply Finset.mem_image.mpr
      exact ⟨⟨w, hwv⟩, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hAdj_uw⟩, rfl⟩
    simp only [c, ↓reduceDIte, hwv] at heq_uw
    exact hc0_not (heq_uw ▸ hmem)
  · by_cases hwv : w = v
    · subst hwv
      have hmem : cv ⟨u, huv⟩ ∈ usedColors := by
        apply Finset.mem_image.mpr
        exact ⟨⟨u, huv⟩, Finset.mem_filter.mpr ⟨Finset.mem_univ _, G.adj_symm hAdj_uw⟩, rfl⟩
      simp only [c, huv, ↓reduceDIte] at heq_uw
      exact hc0_not (heq_uw.symm ▸ hmem)
    · simp only [c, huv, hwv, ↓reduceDIte] at heq_uw
      exact hcv ⟨u, huv⟩ ⟨w, hwv⟩ hAdj_uw heq_uw

/-- Any nonempty simple graph with minimum degree `≥ k` has `|V| ≥ k + 1` and degree sum
    `∑ v, deg(v) ≥ k * (k + 1)` (hence at least `k * (k + 1) / 2` undirected edges; `10` at `k = 4`). -/
theorem min_degree_sum_lower_bound {V : Type*} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) [DecidableRel G.Adj] [Nonempty V] (k : ℕ)
    (hdeg : ∀ v : V, k ≤ (Finset.univ.filter (fun u => G.Adj v u)).card) :
    k + 1 ≤ Fintype.card V ∧
    k * (k + 1) ≤ ∑ v : V, (Finset.univ.filter (fun u => G.Adj v u)).card := by
  let v0 : V := Classical.arbitrary V
  have hsub : Finset.univ.filter (fun u => G.Adj v0 u) ⊆ Finset.univ.erase v0 := by
    intro u hu
    rw [Finset.mem_filter] at hu
    exact Finset.mem_erase.mpr ⟨(G.ne_of_adj hu.2).symm, Finset.mem_univ u⟩
  have hv0_le : (Finset.univ.filter (fun u => G.Adj v0 u)).card ≤ Fintype.card V - 1 := by
    have hc := Finset.card_le_card hsub
    simpa [Finset.card_erase_of_mem (Finset.mem_univ v0)] using hc
  have hpos : 1 ≤ Fintype.card V := Fintype.card_pos
  have hcard : k + 1 ≤ Fintype.card V := by
    have hk0 := hdeg v0
    omega
  refine ⟨hcard, ?_⟩
  calc k * (k + 1) ≤ k * Fintype.card V := Nat.mul_le_mul_left k hcard
    _ = ∑ _v : V, k := by simp [Nat.mul_comm]
    _ ≤ ∑ v : V, (Finset.univ.filter (fun u => G.Adj v u)).card :=
      Finset.sum_le_sum (fun v _ => hdeg v)

/-! ## Section 2: Concrete Instantiations — `C_5` (`t = 1`) and `K_5` (`t = 2`, `Comp3`) -/

/-- The 5-cycle `C_5` on `Fin 5`: triangle-free (`ω = 2`) with `χ(C_5) = 3 > 2^1`. -/
def C5Graph : SimpleGraph (Fin 5) where
  Adj u v := (u.val + 1) % 5 = v.val ∨ (v.val + 1) % 5 = u.val
  symm := ⟨fun _ _ h => Or.symm h⟩
  loopless := ⟨fun u h => by
    rcases h with h1 | h2 <;> omega⟩

instance : DecidableRel C5Graph.Adj := fun u v =>
  inferInstanceAs (Decidable ((u.val + 1) % 5 = v.val ∨ (v.val + 1) % 5 = u.val))

/-- `C_5` contains NO triangle (`K_3`), refuting any clique-only reading of cut blindness. -/
theorem c5_triangle_free :
    ∀ u v w : Fin 5, ¬ (C5Graph.Adj u v ∧ C5Graph.Adj v w ∧ C5Graph.Adj u w) := by
  decide

/-- `C_5` has a proper 3-coloring (`χ(C_5) ≤ 3`). -/
theorem c5_three_colorable :
    ∃ c : Fin 5 → Fin 3, ∀ u v : Fin 5, C5Graph.Adj u v → c u ≠ c v := by
  refine ⟨![0, 1, 0, 1, 2], ?_⟩
  decide

/-- `C_5` has NO proper `2^1`-coloring (`χ(C_5) = 3 > 2`). -/
theorem c5_no_two_coloring :
    ∀ c : Fin 5 → (Fin 1 → Bool), ∃ u v : Fin 5, C5Graph.Adj u v ∧ c u = c v := by
  intro c
  by_contra h
  push Not at h
  have h01 : c 0 0 ≠ c 1 0 := fun e => h 0 1 (Or.inl rfl) (funext fun i => by fin_cases i; exact e)
  have h12 : c 1 0 ≠ c 2 0 := fun e => h 1 2 (Or.inl rfl) (funext fun i => by fin_cases i; exact e)
  have h23 : c 2 0 ≠ c 3 0 := fun e => h 2 3 (Or.inl rfl) (funext fun i => by fin_cases i; exact e)
  have h34 : c 3 0 ≠ c 4 0 := fun e => h 3 4 (Or.inl rfl) (funext fun i => by fin_cases i; exact e)
  have h40 : c 4 0 ≠ c 0 0 := fun e => h 4 0 (Or.inl rfl) (funext fun i => by fin_cases i; exact e)
  cases hc0 : c 0 0 <;> cases hc1 : c 1 0 <;> cases hc2 : c 2 0 <;>
    cases hc3 : c 3 0 <;> cases hc4 : c 4 0 <;> simp_all

/-- Instantiating `universal_chromatic_cut_blindness_iff` at `(C_5, t = 1)`:
    every 1-cut menu leaves an edge of `C_5` monochromatic and toggle-unidentifiable. -/
theorem c5_one_cut_blindness (cuts : Fin 1 → Fin 5 → Bool) :
    ∃ (u v : Fin 5) (hAdj : C5Graph.Adj u v),
      cuts 0 u = cuts 0 v ∧
      ∀ g : Graph (Fin 5),
        table cuts (Comp3.toggleEdge u v (C5Graph.ne_of_adj hAdj) g) = table cuts g := by
  obtain ⟨u, v, hAdj, huncut⟩ :=
    (universal_chromatic_cut_blindness_iff C5Graph 1).mpr c5_no_two_coloring cuts
  refine ⟨u, v, hAdj, huncut 0, fun g => ?_⟩
  exact (toggleEdge_uncut_collision cuts (C5Graph.ne_of_adj hAdj) huncut g).1

/-- `K_5` (`⊤` on `Fin 5`) has no proper `2^2`-coloring by `Comp13.universal_pigeonhole_collision`. -/
theorem k5_no_four_coloring :
    ∀ c : Fin 5 → (Fin 2 → Bool), ∃ u v : Fin 5, (⊤ : SimpleGraph (Fin 5)).Adj u v ∧ c u = c v := by
  intro c
  exact Comp13.universal_pigeonhole_collision (by decide) c

/-- Instantiating `universal_chromatic_cut_blindness_iff` at `(K_5, t = 2)` directly recovers
    `Comp3.k5_two_cut_parity_collision`. -/
theorem k5_two_cut_parity_collision_from_universal (cuts : Fin 2 → Fin 5 → Bool) :
    ∃ (a b : Fin 5) (hab : a ≠ b),
      ∀ g : Graph (Fin 5), table cuts (Comp3.toggleEdge a b hab g) = table cuts g ∧
        Comp3.toggleEdge a b hab (Comp3.toggleEdge a b hab g) = g := by
  obtain ⟨a, b, hAdj, huncut⟩ :=
    (universal_chromatic_cut_blindness_iff (⊤ : SimpleGraph (Fin 5)) 2).mpr k5_no_four_coloring cuts
  have hab : a ≠ b := hAdj
  refine ⟨a, b, hab, fun g => ?_⟩
  have hcol := toggleEdge_uncut_collision cuts hab huncut g
  exact ⟨hcol.1, hcol.2.1⟩

/-! ## Section 3: Unit-Multiplicity 14-Row Agreement Packing Lower Bound on 462 Balanced Cuts -/

/-- All balanced `5 | 6` cuts on `Fin 11` (`11 choose 5 = 462`). -/
def balancedCuts11 : Finset (Finset (Fin 11)) :=
  (Finset.univ : Finset (Fin 11)).powersetCard 5

theorem balancedCuts11_card : balancedCuts11.card = 462 := by
  simp only [balancedCuts11, Finset.card_powersetCard, Finset.card_univ, Fintype.card_fin]
  decide

/-- Obelisk Unit-Multiplicity Agreement Partition (`Switch.md` §1):
    If `N` has unique per-cut agreement witnesses over cut set `B` for a row `x`, then the
    nonempty agreement fibers `{c ∈ B | agree x y c}` over `y ∈ W` partition `B`, and if `M`
    is another unit-multiplicity menu with `x ∈ M \ N`, then `W ⊆ N \ M`. -/
theorem obelisk_unit_multiplicity_agreement_partition {Row Cut : Type*}
    [DecidableEq Row] [DecidableEq Cut]
    (agree : Row → Row → Cut → Bool)
    (hrefl : ∀ r c, agree r r c = true)
    (B : Finset Cut) (M N : Finset Row) (x : Row)
    (_hxM : x ∈ M) (hxN : x ∉ N)
    (huniqN : ∀ c ∈ B, ∃! y, y ∈ N ∧ agree x y c = true)
    (huniqM : ∀ c ∈ B, ∀ y ∈ M, agree x y c = true → y = x) :
    let agreeSet : Row → Finset Cut := fun y => B.filter (fun c => agree x y c = true)
    let W : Finset Row := N.filter (fun y => (agreeSet y).Nonempty)
    W ⊆ N \ M ∧
    (∀ y₁ ∈ W, ∀ y₂ ∈ W, y₁ ≠ y₂ → Disjoint (agreeSet y₁) (agreeSet y₂)) ∧
    B.card = ∑ y ∈ W, (agreeSet y).card := by
  intro agreeSet W
  have hsub : W ⊆ N \ M := by
    intro y hy
    rcases Finset.mem_filter.mp hy with ⟨hyN, c, hc⟩
    rcases Finset.mem_filter.mp hc with ⟨hcB, hxy⟩
    refine Finset.mem_sdiff.mpr ⟨hyN, ?_⟩
    intro hyM
    have hyx : y = x := huniqM c hcB y hyM hxy
    exact hxN (hyx ▸ hyN)
  have hdisj : ∀ y₁ ∈ W, ∀ y₂ ∈ W, y₁ ≠ y₂ → Disjoint (agreeSet y₁) (agreeSet y₂) := by
    intro y₁ hy₁ y₂ hy₂ hne
    rw [Finset.disjoint_left]
    intro c hc₁ hc₂
    have hy₁N : y₁ ∈ N := (Finset.mem_filter.mp hy₁).1
    have hy₂N : y₂ ∈ N := (Finset.mem_filter.mp hy₂).1
    rcases Finset.mem_filter.mp hc₁ with ⟨hcB, ha₁⟩
    rcases Finset.mem_filter.mp hc₂ with ⟨_, ha₂⟩
    obtain ⟨y, _, hyu⟩ := huniqN c hcB
    have e1 : y₁ = y := hyu y₁ ⟨hy₁N, ha₁⟩
    have e2 : y₂ = y := hyu y₂ ⟨hy₂N, ha₂⟩
    exact hne (e1.trans e2.symm)
  have hbi : W.biUnion agreeSet = B := by
    ext c
    simp only [Finset.mem_biUnion]
    constructor
    · rintro ⟨y, _, hc⟩
      exact (Finset.mem_filter.mp hc).1
    · intro hcB
      obtain ⟨y, ⟨hyN, hay⟩, _⟩ := huniqN c hcB
      have hc_mem : c ∈ agreeSet y := Finset.mem_filter.mpr ⟨hcB, hay⟩
      exact ⟨y, Finset.mem_filter.mpr ⟨hyN, ⟨c, hc_mem⟩⟩, hc_mem⟩
  have hcard : B.card = ∑ y ∈ W, (agreeSet y).card := by
    rw [← hbi, Finset.card_biUnion]
    intro y₁ hy₁ y₂ hy₂ hne
    exact hdisj y₁ hy₁ y₂ hy₂ hne
  have _ := hrefl x
  exact ⟨hsub, hdisj, hcard⟩

/-- Maximum balanced `5 | 6` agreeing cuts by difference-graph forest rank `1..10` (`Switch.md`). -/
def maxAgreeCuts : ℕ → ℕ
  | 1 => 210
  | 2 => 98
  | 3 => 46
  | 4 => 22
  | 5 => 10
  | 6 => 6
  | 7 => 3
  | 8 => 2
  | 9 => 1
  | _ => 0

theorem maxAgreeCuts_le_22_of_ge_4 {r : ℕ} (hr : 4 ≤ r) : maxAgreeCuts r ≤ 22 := by
  match r with
  | 0 | 1 | 2 | 3 => omega
  | 4 | 5 | 6 | 7 | 8 | 9 => simp [maxAgreeCuts]
  | n + 10 => simp [maxAgreeCuts]

theorem maxAgreeCuts_le_10_of_ge_5 {r : ℕ} (hr : 5 ≤ r) : maxAgreeCuts r ≤ 10 := by
  match r with
  | 0 | 1 | 2 | 3 | 4 => omega
  | 5 | 6 | 7 | 8 | 9 => simp [maxAgreeCuts]
  | n + 10 => simp [maxAgreeCuts]

/-- Thirteen-Row Deficit Identity (`7 * 46 + 6 * 22 = 454 < 462`). -/
theorem thirteen_rows_rank3_deficit :
    7 * 46 + 6 * 22 = 454 ∧ 7 * 46 + 6 * 22 < 462 := by
  decide

/-- Finite-Set 13-Row Upper Bound (`min rank ≥ 3`, Seven-Forest cap `≤ 7` rank-3 witnesses):
    at most 13 witnesses can cover at most `7 * 46 + 6 * 22 = 454 < 462` cuts. -/
theorem thirteen_witnesses_cover_at_most_454 {Row : Type*} [DecidableEq Row]
    (W W₃ : Finset Row) (cover : Row → ℕ)
    (hsub : W₃ ⊆ W) (hcap3 : W₃.card ≤ 7) (hw : W.card ≤ 13)
    (hcov3 : ∀ y ∈ W₃, cover y ≤ 46)
    (hcov4 : ∀ y ∈ W \ W₃, cover y ≤ 22) :
    ∑ y ∈ W, cover y ≤ 454 := by
  have hsplit : ∑ y ∈ W, cover y = (∑ y ∈ W₃, cover y) + ∑ y ∈ W \ W₃, cover y := by
    rw [← Finset.sum_sdiff hsub, add_comm]
  have hb3 : ∑ y ∈ W₃, cover y ≤ W₃.card * 46 := by
    calc ∑ y ∈ W₃, cover y ≤ ∑ _y ∈ W₃, 46 := Finset.sum_le_sum hcov3
      _ = W₃.card * 46 := by simp
  have hb4 : ∑ y ∈ W \ W₃, cover y ≤ (W \ W₃).card * 22 := by
    calc ∑ y ∈ W \ W₃, cover y ≤ ∑ _y ∈ W \ W₃, 22 := Finset.sum_le_sum hcov4
      _ = (W \ W₃).card * 22 := by simp
  have hcard_sdiff : (W \ W₃).card + W₃.card = W.card := Finset.card_sdiff_add_card_eq_card hsub
  rw [hsplit]
  omega

/-- Full Fourteen-Row Packing Lower Bound across ALL witness ranks (`1..10`) on `462` balanced cuts:
    if `W` covers `462` cuts (`462 ≤ ∑ y ∈ W, cover y`), pairwise distinct witnesses have union
    rank `≥ 6`, and at most `7` witnesses have rank `3` (Seven-Forest Theorem), then `14 ≤ W.card`. -/
theorem fourteen_row_all_ranks_lower_bound {Row : Type*} [DecidableEq Row]
    (W : Finset Row) (rk cover : Row → ℕ)
    (htotal : 462 ≤ ∑ y ∈ W, cover y)
    (hrk_pos : ∀ y ∈ W, 1 ≤ rk y)
    (hcov : ∀ y ∈ W, cover y ≤ maxAgreeCuts (rk y))
    (hunion : ∀ y₁ ∈ W, ∀ y₂ ∈ W, y₁ ≠ y₂ → 6 ≤ rk y₁ + rk y₂)
    (hforest7 : (W.filter (fun y => rk y = 3)).card ≤ 7) :
    14 ≤ W.card := by
  by_contra hlt14
  have hw13 : W.card ≤ 13 := by omega
  by_cases hr1 : ∃ y₀ ∈ W, rk y₀ = 1
  · obtain ⟨y₀, hy₀W, hy₀1⟩ := hr1
    have hsplit : ∑ y ∈ W, cover y = cover y₀ + ∑ y ∈ W.erase y₀, cover y :=
      (Finset.add_sum_erase W cover hy₀W).symm
    have h0 : cover y₀ ≤ 210 := by simpa [hy₀1, maxAgreeCuts] using hcov y₀ hy₀W
    have hrest : ∑ y ∈ W.erase y₀, cover y ≤ (W.erase y₀).card * 10 := by
      calc ∑ y ∈ W.erase y₀, cover y ≤ ∑ _y ∈ W.erase y₀, 10 := by
            apply Finset.sum_le_sum
            intro y hy
            rcases Finset.mem_erase.mp hy with ⟨hne, hyW⟩
            have hu := hunion y₀ hy₀W y hyW hne.symm
            exact (hcov y hyW).trans (maxAgreeCuts_le_10_of_ge_5 (by omega))
        _ = (W.erase y₀).card * 10 := by simp
    have hce : (W.erase y₀).card ≤ 12 := by
      have := Finset.card_erase_add_one hy₀W
      omega
    omega
  · by_cases hr2 : ∃ y₀ ∈ W, rk y₀ = 2
    · obtain ⟨y₀, hy₀W, hy₀2⟩ := hr2
      have hsplit : ∑ y ∈ W, cover y = cover y₀ + ∑ y ∈ W.erase y₀, cover y :=
        (Finset.add_sum_erase W cover hy₀W).symm
      have h0 : cover y₀ ≤ 98 := by simpa [hy₀2, maxAgreeCuts] using hcov y₀ hy₀W
      have hrest : ∑ y ∈ W.erase y₀, cover y ≤ (W.erase y₀).card * 22 := by
        calc ∑ y ∈ W.erase y₀, cover y ≤ ∑ _y ∈ W.erase y₀, 22 := by
              apply Finset.sum_le_sum
              intro y hy
              rcases Finset.mem_erase.mp hy with ⟨hne, hyW⟩
              have hu := hunion y₀ hy₀W y hyW hne.symm
              exact (hcov y hyW).trans (maxAgreeCuts_le_22_of_ge_4 (by omega))
          _ = (W.erase y₀).card * 22 := by simp
      have hce : (W.erase y₀).card ≤ 12 := by
        have := Finset.card_erase_add_one hy₀W
        omega
      omega
    · push Not at hr1 hr2
      let W₃ := W.filter (fun y => rk y = 3)
      have h454 : ∑ y ∈ W, cover y ≤ 454 := by
        apply thirteen_witnesses_cover_at_most_454 W W₃ cover (Finset.filter_subset _ W) hforest7 hw13
        · intro y hy
          rcases Finset.mem_filter.mp hy with ⟨hyW, hy3⟩
          simpa [hy3, maxAgreeCuts] using hcov y hyW
        · intro y hy
          rcases Finset.mem_sdiff.mp hy with ⟨hyW, hyNot3⟩
          have hne3 : rk y ≠ 3 := fun e => hyNot3 (Finset.mem_filter.mpr ⟨hyW, e⟩)
          have hpos := hrk_pos y hyW
          have hne1 := hr1 y hyW
          have hne2 := hr2 y hyW
          exact (hcov y hyW).trans (maxAgreeCuts_le_22_of_ge_4 (by omega))
      omega

/-! ## Section 4: Universal Linked-Reading Width & 76-Check Quartet Repair (`T59`, `Width.md`) -/

/-- Frequency `v` is reachable within width `k` from detector menu `D` if `v` is a sum of at most
    `k` detectors in `D`. -/
def XorReachable {V : Type*} [AddCommGroup V] (D : Set V) (k : ℕ) (v : V) : Prop :=
  ∃ L : List V, (∀ a ∈ L, a ∈ D) ∧ L.length ≤ k ∧ L.sum = v

theorem xorReachable_mono {V : Type*} [AddCommGroup V] {D : Set V} {k₁ k₂ : ℕ}
    (hle : k₁ ≤ k₂) {v : V} (h : XorReachable D k₁ v) : XorReachable D k₂ v := by
  rcases h with ⟨L, hD, hlen, hsum⟩
  exact ⟨L, hD, hlen.trans hle, hsum⟩

private def dropElem {V : Type*} [DecidableEq V] (a : V) : List V → List V
  | [] => []
  | b :: bs => if b = a then dropElem a bs else b :: dropElem a bs

private theorem dropElem_mem {V : Type*} [DecidableEq V] (a : V) :
    ∀ {L : List V} {x : V}, x ∈ dropElem a L → x ∈ L ∧ x ≠ a
  | [], _, hx => by simp [dropElem] at hx
  | b :: bs, x, hx => by
    unfold dropElem at hx
    split_ifs at hx with hba
    · obtain ⟨hmem, hne⟩ := dropElem_mem a hx
      exact ⟨List.mem_cons_of_mem b hmem, hne⟩
    · rcases List.mem_cons.mp hx with rfl | hrest
      · exact ⟨List.mem_cons_self, hba⟩
      · obtain ⟨hmem, hne⟩ := dropElem_mem a hrest
        exact ⟨List.mem_cons_of_mem b hmem, hne⟩

private theorem dropElem_parity_sum {V : Type*} [AddCommGroup V] [DecidableEq V]
    (hchar2 : ∀ x : V, x + x = 0) (a : V) :
    ∀ L : List V,
      ((dropElem a L).length ≤ L.length ∧ L.sum = (dropElem a L).sum) ∨
      ((dropElem a L).length + 1 ≤ L.length ∧ L.sum = (dropElem a L).sum + a)
  | [] => Or.inl ⟨le_refl 0, rfl⟩
  | b :: bs => by
    by_cases hba : b = a
    · subst hba
      rcases dropElem_parity_sum hchar2 b bs with ⟨hlen, hsum⟩ | ⟨hlen, hsum⟩
      · right
        simp only [dropElem, ↓reduceIte, List.length_cons, List.sum_cons]
        exact ⟨by omega, by rw [hsum, add_comm]⟩
      · left
        simp only [dropElem, ↓reduceIte, List.length_cons, List.sum_cons]
        refine ⟨by omega, ?_⟩
        rw [hsum]
        calc b + ((dropElem b bs).sum + b) = (dropElem b bs).sum + (b + b) := by abel
          _ = (dropElem b bs).sum := by rw [hchar2 b, add_zero]
    · rcases dropElem_parity_sum hchar2 a bs with ⟨hlen, hsum⟩ | ⟨hlen, hsum⟩
      · left
        simp only [dropElem, hba, ↓reduceIte, List.length_cons, List.sum_cons]
        exact ⟨by omega, by rw [hsum]⟩
      · right
        simp only [dropElem, hba, ↓reduceIte, List.length_cons, List.sum_cons]
        exact ⟨by omega, by rw [hsum, add_assoc]⟩

/-- Exact Single-Row Extension Width Law (`Width.md` §5):
    Over any binary group (`x + x = 0`), appending detector `a` reaches `v` in `≤ k` readings
    if and only if `D` already reaches `v` in `≤ k` readings OR `k ≥ 1` and `D` reaches `v + a`
    in `≤ k - 1` readings (since two uses of `a` cancel). -/
theorem xorReachable_insert_iff {V : Type*} [AddCommGroup V] [DecidableEq V]
    (hchar2 : ∀ x : V, x + x = 0) (D : Set V) (a v : V) (k : ℕ) :
    XorReachable (insert a D) k v ↔
      XorReachable D k v ∨ (1 ≤ k ∧ XorReachable D (k - 1) (v + a)) := by
  constructor
  · rintro ⟨L, hLD, hlen, hsum⟩
    have hL'D : ∀ b ∈ dropElem a L, b ∈ D := by
      intro b hb
      obtain ⟨hmem, hne⟩ := dropElem_mem a hb
      rcases hLD b hmem with rfl | hbD
      · exact False.elim (hne rfl)
      · exact hbD
    rcases dropElem_parity_sum hchar2 a L with ⟨hl, hs⟩ | ⟨hl, hs⟩
    · left
      exact ⟨dropElem a L, hL'D, hl.trans hlen, hs.symm.trans hsum⟩
    · right
      refine ⟨by omega, dropElem a L, hL'D, by omega, ?_⟩
      calc (dropElem a L).sum = (dropElem a L).sum + (a + a) := by rw [hchar2 a, add_zero]
        _ = ((dropElem a L).sum + a) + a := by abel
        _ = v + a := by rw [← hs, hsum]
  · rintro (⟨L, hLD, hlen, hsum⟩ | ⟨hk1, L, hLD, hlen, hsum⟩)
    · exact ⟨L, fun b hb => Or.inr (hLD b hb), hlen, hsum⟩
    · refine ⟨a :: L, ?_, ?_, ?_⟩
      · intro b hb
        rcases List.mem_cons.mp hb with rfl | hbL
        · exact Or.inl rfl
        · exact Or.inr (hLD b hbL)
      · simp only [List.length_cons]; omega
      · simp only [List.sum_cons, hsum]
        calc a + (v + a) = v + (a + a) := by abel
          _ = v := by rw [hchar2 a, add_zero]

/-- Universal 76-Check Quartet Repair vs Triangle Failure Theorem (`T59`, `Width.md` §5):
    When a 75-check panel `D` covers every `u ≠ v₀` in `Target` within width `8` and misses `v₀`
    at width `8`, adding a quartet `q` with `L(v₀ + q) ≤ 7` (e.g. `6`) achieves full width `8` at
    `76` checks, whereas adding any triangle `t` with `¬ XorReachable D 7 (v₀ + t)` still misses
    `v₀` at width `8`. -/
theorem seventy_six_check_quartet_vs_triangle {V : Type*} [AddCommGroup V] [DecidableEq V]
    (hchar2 : ∀ x : V, x + x = 0)
    (D : Finset V) (Target : Set V) (v₀ q t : V)
    (_hcard75 : D.card = 75)
    (hmiss : ¬ XorReachable (D : Set V) 8 v₀)
    (hothers : ∀ u ∈ Target, u ≠ v₀ → XorReachable (D : Set V) 8 u)
    (hquartet : XorReachable (D : Set V) 6 (v₀ + q))
    (htriangle : ¬ XorReachable (D : Set V) 7 (v₀ + t)) :
    (∀ u ∈ Target, XorReachable (insert q (D : Set V)) 8 u) ∧
    ¬ XorReachable (insert t (D : Set V)) 8 v₀ := by
  refine ⟨?_, ?_⟩
  · intro u hu
    by_cases huv : u = v₀
    · subst huv
      rw [xorReachable_insert_iff hchar2]
      exact Or.inr ⟨by decide, xorReachable_mono (by decide : 6 ≤ 8 - 1) hquartet⟩
    · rw [xorReachable_insert_iff hchar2]
      exact Or.inl (hothers u hu huv)
  · rw [xorReachable_insert_iff hchar2]
    rintro (h1 | ⟨_, h2⟩)
    · exact hmiss h1
    · exact htriangle h2

/-- Binary dot product on `Fin r → ZMod 2`. -/
def dot2 {r : ℕ} (a x : Fin r → ZMod 2) : ZMod 2 :=
  ∑ i : Fin r, a i * x i

private lemma dot2_add_right {r : ℕ} (a x y : Fin r → ZMod 2) :
    dot2 a (x + y) = dot2 a x + dot2 a y := by
  simp only [dot2, Pi.add_apply, mul_add, Finset.sum_add_distrib]

private lemma zmod2_eq_zero_or_one (c : ZMod 2) : c = 0 ∨ c = 1 := by
  fin_cases c
  · exact Or.inl rfl
  · exact Or.inr rfl

private lemma span_list_zmod2_sublist_sum {r : ℕ} :
    ∀ (L : List (Fin r → ZMod 2)) (u : Fin r → ZMod 2),
      u ∈ Submodule.span (ZMod 2) {a | a ∈ L} →
      ∃ S : List (Fin r → ZMod 2), (∀ a ∈ S, a ∈ L) ∧ S.length ≤ L.length ∧ S.sum = u
  | [], u, hu => by
    have hbot : ({a : Fin r → ZMod 2 | a ∈ ([] : List (Fin r → ZMod 2))} : Set _) = ∅ := by ext; simp
    rw [hbot, Submodule.span_empty, Submodule.mem_bot] at hu
    exact ⟨[], by simp, le_refl 0, hu.symm⟩
  | b :: bs, u, hu => by
    have hset : ({a : Fin r → ZMod 2 | a ∈ b :: bs} : Set _) = insert b {a | a ∈ bs} := by
      ext x; simp
    rw [hset, Submodule.mem_span_insert] at hu
    rcases hu with ⟨c, z, hz, rfl⟩
    obtain ⟨S, hS_mem, hS_len, hS_sum⟩ := span_list_zmod2_sublist_sum bs z hz
    rcases zmod2_eq_zero_or_one c with rfl | rfl
    · refine ⟨S, fun a ha => List.mem_cons_of_mem b (hS_mem a ha), by simp; omega, ?_⟩
      simpa using hS_sum
    · refine ⟨b :: S, ?_, by simp; omega, ?_⟩
      · intro a ha
        rcases List.mem_cons.mp ha with rfl | haS
        · exact List.mem_cons_self
        · exact List.mem_cons_of_mem b (hS_mem a haS)
      · simp [hS_sum]

private lemma exists_dual_shift_zmod2 {r : ℕ} (L : List (Fin r → ZMod 2)) (v : Fin r → ZMod 2)
    (hnot : v ∉ Submodule.span (ZMod 2) {a | a ∈ L}) :
    ∃ w : Fin r → ZMod 2, (∀ a ∈ L, dot2 a w = 0) ∧ dot2 v w = 1 := by
  let p := Submodule.span (ZMod 2) {a | a ∈ L}
  obtain ⟨f, hfv, hfp⟩ := Submodule.exists_dual_map_eq_bot_of_notMem (p := p) hnot inferInstance
  let w : Fin r → ZMod 2 := fun i => f (Pi.single i 1)
  have hdot : ∀ u : Fin r → ZMod 2, dot2 u w = f u := by
    intro u
    have hu_eq : u = ∑ i : Fin r, u i • Pi.single i (1 : ZMod 2) := by
      ext j
      simp [Pi.single_apply]
    conv_rhs => rw [hu_eq, map_sum]
    simp only [dot2, w, map_smul, smul_eq_mul]
  refine ⟨w, ?_, ?_⟩
  · intro a ha
    rw [hdot a]
    have hmem : a ∈ p := Submodule.subset_span ha
    have hmap : f a ∈ Submodule.map f p := Submodule.mem_map_of_mem hmem
    rw [hfp, Submodule.mem_bot] at hmap
    exact hmap
  · rw [hdot v]
    rcases zmod2_eq_zero_or_one (f v) with h0 | h1
    · exact False.elim (hfv h0)
    · exact h1

/-- Adaptive depth-`k` parity query tree over `Fin r → ZMod 2` using detectors from `D`. -/
inductive AdaptiveParityTree (r : ℕ) (D : Set (Fin r → ZMod 2)) (β : Type) : ℕ → Type
  | stop {k : ℕ} (out : β) : AdaptiveParityTree r D β k
  | ask {k : ℕ} (a : Fin r → ZMod 2) (ha : a ∈ D)
      (next : ZMod 2 → AdaptiveParityTree r D β k) : AdaptiveParityTree r D β (k + 1)

def AdaptiveParityTree.run {r : ℕ} {D : Set (Fin r → ZMod 2)} {β : Type} :
    {k : ℕ} → AdaptiveParityTree r D β k → (Fin r → ZMod 2) → β
  | _, .stop out, _ => out
  | _, .ask a _ next, x => (next (dot2 a x)).run x

private theorem adaptive_tree_branch_balance {r : ℕ} {D : Set (Fin r → ZMod 2)}
    {β : Type} [DecidableEq β] (v : Fin r → ZMod 2) (k₀ : ℕ)
    (hmiss : ¬ XorReachable D k₀ v) :
    ∀ {k : ℕ} (T : AdaptiveParityTree r D β k)
      (asked : List (Fin r → ZMod 2)) (cond : (Fin r → ZMod 2) → Prop) [DecidablePred cond],
      (∀ a ∈ asked, a ∈ D) →
      asked.length + k ≤ k₀ →
      (∀ w : Fin r → ZMod 2, (∀ a ∈ asked, dot2 a w = 0) → ∀ x, cond (x + w) ↔ cond x) →
      ∀ out : β,
        (Finset.univ.filter (fun x => cond x ∧ dot2 v x = 0 ∧ T.run x = out)).card =
        (Finset.univ.filter (fun x => cond x ∧ dot2 v x = 1 ∧ T.run x = out)).card
  | _, .stop out₀, asked, cond, _, haskedD, hbudget, hcond_inv, out => by
    by_cases hout : out₀ = out
    · subst hout
      have hnot_span : v ∉ Submodule.span (ZMod 2) {a | a ∈ asked} := by
        intro hspan
        obtain ⟨S, hSL, hSlen, hSsum⟩ := span_list_zmod2_sublist_sum asked v hspan
        exact hmiss ⟨S, fun a ha => haskedD a (hSL a ha), by omega, hSsum⟩
      obtain ⟨w, hw0, hwv⟩ := exists_dual_shift_zmod2 asked v hnot_span
      apply Finset.card_bij (fun x _ => x + w)
      · intro x hx
        simp only [Finset.mem_filter, Finset.mem_univ, true_and, AdaptiveParityTree.run] at hx ⊢
        refine ⟨(hcond_inv w hw0 x).mpr hx.1, ?_, trivial⟩
        rw [dot2_add_right, hx.2.1, hwv, zero_add]
      · intro x₁ _ x₂ _ heq
        exact add_right_cancel heq
      · intro y hy
        simp only [Finset.mem_filter, Finset.mem_univ, true_and, AdaptiveParityTree.run] at hy
        have hww : y + w + w = y := by
          ext i
          have h2 : w i + w i = 0 := by
            rcases zmod2_eq_zero_or_one (w i) with hw_i | hw_i <;> rw [hw_i] <;> decide
          rw [Pi.add_apply, Pi.add_apply, add_assoc, h2, add_zero]
        refine ⟨y + w, ?_, hww⟩
        simp only [Finset.mem_filter, Finset.mem_univ, true_and, AdaptiveParityTree.run]
        refine ⟨(hcond_inv w hw0 y).mpr hy.1, ?_, trivial⟩
        rw [dot2_add_right, hy.2.1, hwv]
        decide
    · simp only [AdaptiveParityTree.run, hout, and_false, Finset.filter_false]
  | k + 1, .ask a ha next, asked, cond, _, haskedD, hbudget, hcond_inv, out => by
    have ih_branch : ∀ b : ZMod 2,
        (Finset.univ.filter (fun x => (cond x ∧ dot2 a x = b) ∧ dot2 v x = 0 ∧ (next b).run x = out)).card =
        (Finset.univ.filter (fun x => (cond x ∧ dot2 a x = b) ∧ dot2 v x = 1 ∧ (next b).run x = out)).card := by
      intro b
      apply adaptive_tree_branch_balance v k₀ hmiss (next b) (a :: asked)
        (fun x => cond x ∧ dot2 a x = b)
      · intro u hu
        rcases List.mem_cons.mp hu with rfl | hu'
        · exact ha
        · exact haskedD u hu'
      · simp only [List.length_cons]; omega
      · intro w hw x
        have haw : dot2 a w = 0 := hw a List.mem_cons_self
        have hprev : ∀ u ∈ asked, dot2 u w = 0 := fun u hu => hw u (List.mem_cons_of_mem a hu)
        rw [dot2_add_right, haw, add_zero]
        exact and_congr_left (fun _ => hcond_inv w hprev x)
    have hpart : ∀ c : ZMod 2,
        (Finset.univ.filter (fun x => cond x ∧ dot2 v x = c ∧ (AdaptiveParityTree.ask a ha next).run x = out)).card =
        (Finset.univ.filter (fun x => (cond x ∧ dot2 a x = 0) ∧ dot2 v x = c ∧ (next 0).run x = out)).card +
        (Finset.univ.filter (fun x => (cond x ∧ dot2 a x = 1) ∧ dot2 v x = c ∧ (next 1).run x = out)).card := by
      intro c
      rw [← Finset.card_union_of_disjoint]
      · congr 1
        ext x
        rw [Finset.mem_filter, Finset.mem_union, Finset.mem_filter, Finset.mem_filter]
        simp only [Finset.mem_univ, true_and, AdaptiveParityTree.run]
        rcases zmod2_eq_zero_or_one (dot2 a x) with h0 | h1
        · simp [h0]
        · simp [h1]
      · rw [Finset.disjoint_left]
        intro x hx0 hx1
        simp only [Finset.mem_filter] at hx0 hx1
        have : (0 : ZMod 2) = 1 := hx0.2.1.2.symm.trans hx1.2.1.2
        exact zero_ne_one this
    rw [hpart 0, hpart 1, ih_branch 0, ih_branch 1]

/-- Universal Linked-Reading Adaptive Population Theorem (`T59`, `Width.md` §2):
    If target parity `v` is NOT reachable within `k` detector readings from `D`, then EVERY
    adaptive depth-`k` parity query tree `T` produces identical outcome counts on the uniform
    `v · x = 0` and `v · x = 1` populations. -/
theorem adaptive_linked_reading_population_blindness {r : ℕ} {D : Set (Fin r → ZMod 2)}
    {β : Type} [DecidableEq β] (v : Fin r → ZMod 2) (k : ℕ)
    (hmiss : ¬ XorReachable D k v)
    (T : AdaptiveParityTree r D β k) (out : β) :
    (Finset.univ.filter (fun x => dot2 v x = 0 ∧ T.run x = out)).card =
    (Finset.univ.filter (fun x => dot2 v x = 1 ∧ T.run x = out)).card := by
  simpa using adaptive_tree_branch_balance v k hmiss T [] (fun _ => True)
    (by simp) (by simp) (fun _ _ _ => Iff.rfl) out

/-! ## Section 5: Explicit Computable Decoder, Population Parity Bijection, & Grötzsch / Petersen -/

private def findSepCut {t : ℕ} (p : Fin t → Bool) : List (Fin t) → Option (Fin t)
  | [] => none
  | k :: ks => if p k then some k else findSepCut p ks

private theorem findSepCut_some {t : ℕ} {p : Fin t → Bool} :
    ∀ {L : List (Fin t)} {k : Fin t}, findSepCut p L = some k → p k = true
  | [], _, h => by simp [findSepCut] at h
  | k₀ :: ks, k, h => by
    unfold findSepCut at h
    by_cases hp : p k₀ = true
    · simp only [hp, ↓reduceIte, Option.some.injEq] at h
      exact h ▸ hp
    · have hpf : p k₀ = false := Bool.eq_false_iff.mpr hp
      simp only [hpf, Bool.false_eq_true, ↓reduceIte] at h
      exact findSepCut_some h

private theorem findSepCut_none {t : ℕ} {p : Fin t → Bool} :
    ∀ {L : List (Fin t)}, findSepCut p L = none → ∀ k ∈ L, p k = false
  | [], _, k, hk => by simp at hk
  | k₀ :: ks, h, k, hk => by
    unfold findSepCut at h
    by_cases hp : p k₀ = true
    · simp [hp] at h
    · have hpf : p k₀ = false := Bool.eq_false_iff.mpr hp
      simp only [hpf, Bool.false_eq_true, ↓reduceIte] at h
      rcases List.mem_cons.mp hk with rfl | hmem
      · exact hpf
      · exact findSepCut_none h k hmem

/-- Explicit computable total subgraph decoder from any `t`-cut table `tab` (zero `Classical.choice`):
    finds the first cut `k` separating `i` and `j` and reads `tab k i j && tab k j i`. -/
def decodeSubgraphComputable {V : Type} [DecidableEq V] {t : ℕ}
    (cuts : Fin t → V → Bool) (tab : Fin t → V → V → Bool) : Graph V :=
  ⟨fun i j =>
    if i = j then false
    else match findSepCut (fun k => cuts k i != cuts k j) (List.finRange t) with
      | some k => tab k i j && tab k j i
      | none => false,
   by
     constructor
     · intro i
       simp
     · intro i j
       by_cases hij : i = j
       · subst hij; simp
       · have hji : j ≠ i := fun e => hij e.symm
         have hpred : (fun k : Fin t => cuts k i != cuts k j) =
             (fun k : Fin t => cuts k j != cuts k i) := by
           funext k
           cases cuts k i <;> cases cuts k j <;> rfl
         simp only [hij, hji, ↓reduceIte, hpred]
         cases findSepCut (fun k => cuts k j != cuts k i) (List.finRange t)
         · rfl
         · exact Bool.and_comm _ _⟩

/-- Constructive Left-Inverse Theorem: if `cuts` separates every edge of `G`, then
    `decodeSubgraphComputable cuts` recovers EVERY `G`-supported graph `g` from `table cuts g`
    with ZERO use of `Classical.choice`. -/
theorem decodeSubgraphComputable_left_inverse {V : Type} [DecidableEq V]
    (G : SimpleGraph V) {t : ℕ} (cuts : Fin t → V → Bool)
    (hproper : ∀ u v : V, G.Adj u v → ∃ k : Fin t, cuts k u ≠ cuts k v)
    (g : Graph V) (hg : SupportedIn G g) :
    decodeSubgraphComputable cuts (table cuts g) = g := by
  apply Subtype.ext
  funext i j
  by_cases hij : i = j
  · subst hij
    simp [decodeSubgraphComputable, g.property.1 i]
  · simp only [decodeSubgraphComputable, hij, ↓reduceIte]
    by_cases hAdj : G.Adj i j
    · obtain ⟨k₀, hk₀⟩ := hproper i j hAdj
      have hk₀_true : (cuts k₀ i != cuts k₀ j) = true := by
        cases h1 : cuts k₀ i <;> cases h2 : cuts k₀ j <;> simp_all
      cases hfind : findSepCut (fun k => cuts k i != cuts k j) (List.finRange t) with
      | none =>
        have hfalse := findSepCut_none hfind k₀ (List.mem_finRange k₀)
        exact False.elim (by rw [hk₀_true] at hfalse; cases hfalse)
      | some k =>
        have hsep : (cuts k i != cuts k j) = true := findSepCut_some hfind
        have hne_k : cuts k i ≠ cuts k j := by
          intro heq
          simp [heq] at hsep
        have hne_k' : cuts k j ≠ cuts k i := hne_k.symm
        simp [table, across, hne_k, hne_k', g.property.2 j i]
    · have hg_false : g.val i j = false := by
        cases hb : g.val i j
        · rfl
        · exact False.elim (hAdj (hg i j hb))
      have hg_false' : g.val j i = false := (g.property.2 j i).trans hg_false
      cases findSepCut (fun k => cuts k i != cuts k j) (List.finRange t) with
      | none => exact hg_false.symm
      | some k => simp [table, across, hg_false, hg_false']

/-- Number of active undirected (`i < j`) edges in a graph on `Fin n`. -/
def undirectedEdgeCount {n : ℕ} (g : Graph (Fin n)) : ℕ :=
  (Finset.univ.filter (fun p : Fin n × Fin n => p.1 < p.2 ∧ g.val p.1 p.2 = true)).card

/-- Toggling any off-diagonal edge `(u, v)` flips the undirected edge-count parity (`mod 2`). -/
theorem undirectedEdgeCount_toggleEdge_mod_two {n : ℕ} (u v : Fin n) (huv : u ≠ v)
    (g : Graph (Fin n)) :
    undirectedEdgeCount (Comp3.toggleEdge u v huv g) % 2 = 1 - undirectedEdgeCount g % 2 := by
  let p₀ : Fin n × Fin n := if u < v then (u, v) else (v, u)
  have hp₀_lt : p₀.1 < p₀.2 := by
    by_cases hlt : u < v
    · simp [p₀, hlt]
    · have hgt : v < u := lt_of_le_of_ne (le_of_not_gt hlt) huv.symm
      simp [p₀, hlt, hgt]
  have hp₀_match : (p₀.1 = u ∧ p₀.2 = v) ∨ (p₀.1 = v ∧ p₀.2 = u) := by
    by_cases hlt : u < v <;> simp [p₀, hlt]
  have hother : ∀ p ∈ (Finset.univ : Finset (Fin n × Fin n)).erase p₀,
      (p.1 < p.2 ∧ (Comp3.toggleEdge u v huv g).val p.1 p.2 = true) ↔
      (p.1 < p.2 ∧ g.val p.1 p.2 = true) := by
    intro p hp
    have hp_ne : p ≠ p₀ := (Finset.mem_erase.mp hp).1
    constructor <;> rintro ⟨hlt, hval⟩
    · refine ⟨hlt, ?_⟩
      simp only [Comp3.toggleEdge] at hval
      split_ifs at hval with hp_uv
      · exfalso
        apply hp_ne
        rcases hp_uv with ⟨h1, h2⟩ | ⟨h1, h2⟩
        · have hlt_uv : u < v := h1 ▸ h2 ▸ hlt
          ext <;> simp [p₀, hlt_uv, h1, h2]
        · have hlt_vu : v < u := h1 ▸ h2 ▸ hlt
          have hnot : ¬ u < v := not_lt.mpr (le_of_lt hlt_vu)
          ext <;> simp [p₀, hnot, h1, h2]
      · exact hval
    · refine ⟨hlt, ?_⟩
      simp only [Comp3.toggleEdge]
      split_ifs with hp_uv
      · exfalso
        apply hp_ne
        rcases hp_uv with ⟨h1, h2⟩ | ⟨h1, h2⟩
        · have hlt_uv : u < v := h1 ▸ h2 ▸ hlt
          ext <;> simp [p₀, hlt_uv, h1, h2]
        · have hlt_vu : v < u := h1 ▸ h2 ▸ hlt
          have hnot : ¬ u < v := not_lt.mpr (le_of_lt hlt_vu)
          ext <;> simp [p₀, hnot, h1, h2]
      · exact hval
  have hsplit : ∀ h : Graph (Fin n),
      undirectedEdgeCount h =
        (if h.val p₀.1 p₀.2 = true then 1 else 0) +
        ((Finset.univ.erase p₀).filter (fun p : Fin n × Fin n => p.1 < p.2 ∧ h.val p.1 p.2 = true)).card := by
    intro h
    unfold undirectedEdgeCount
    have huniv : (Finset.univ : Finset (Fin n × Fin n)) = insert p₀ (Finset.univ.erase p₀) :=
      (Finset.insert_erase (Finset.mem_univ p₀)).symm
    conv_lhs => rw [huniv, Finset.filter_insert]
    simp only [hp₀_lt, true_and]
    split_ifs with hb
    · rw [Finset.card_insert_of_notMem (by simp), add_comm]
    · simp
  have herase_eq :
      ((Finset.univ.erase p₀).filter
        (fun p : Fin n × Fin n => p.1 < p.2 ∧ (Comp3.toggleEdge u v huv g).val p.1 p.2 = true)) =
      ((Finset.univ.erase p₀).filter
        (fun p : Fin n × Fin n => p.1 < p.2 ∧ g.val p.1 p.2 = true)) := by
    apply Finset.filter_congr
    intro p hp
    exact hother p hp
  have htoggle_p₀ : (Comp3.toggleEdge u v huv g).val p₀.1 p₀.2 = !(g.val p₀.1 p₀.2) := by
    simp [Comp3.toggleEdge, hp₀_match]
  rw [hsplit (Comp3.toggleEdge u v huv g), hsplit g, herase_eq, htoggle_p₀]
  cases g.val p₀.1 p₀.2 <;> simp <;> omega

section PopulationParity
open scoped Classical

noncomputable instance instFintypeGraph {V : Type} [Fintype V] : Fintype (Graph V) :=
  Subtype.fintype _

/-- Universal Population Checkerboard Parity Fiber Bijection (`Synthesis.md` §3):
    Whenever `G : SimpleGraph (Fin n)` has no proper `2^t`-coloring, under EVERY `t`-cut menu
    `cuts : Fin t → Fin n → Bool` and EVERY observation table `obs`, the number of even-edge
    `G`-supported graphs landing on `obs` equals the number of odd-edge `G`-supported graphs
    landing on `obs`. -/
theorem population_even_odd_fiber_bijection {n t : ℕ}
    (G : SimpleGraph (Fin n))
    (hno : ∀ c : Fin n → (Fin t → Bool), ∃ u v : Fin n, G.Adj u v ∧ c u = c v)
    (cuts : Fin t → Fin n → Bool) (obs : Fin t → Fin n → Fin n → Bool) :
    ((Finset.univ : Finset (Graph (Fin n))).filter (fun g =>
      SupportedIn G g ∧ undirectedEdgeCount g % 2 = 0 ∧ table cuts g = obs)).card =
    ((Finset.univ : Finset (Graph (Fin n))).filter (fun g =>
      SupportedIn G g ∧ undirectedEdgeCount g % 2 = 1 ∧ table cuts g = obs)).card := by
  obtain ⟨u, v, hAdj, huncut⟩ :=
    (universal_chromatic_cut_blindness_iff G t).mpr hno cuts
  have huv : u ≠ v := G.ne_of_adj hAdj
  apply Finset.card_bij (fun g _ => Comp3.toggleEdge u v huv g)
  · intro g hg
    rcases (Finset.mem_filter.mp hg).2 with ⟨hsup, heven, htab⟩
    apply Finset.mem_filter.mpr
    refine ⟨Finset.mem_univ _, toggleEdge_supportedIn G hAdj hsup, ?_, ?_⟩
    · rw [undirectedEdgeCount_toggleEdge_mod_two u v huv g, heven]
    · exact (toggleEdge_uncut_collision cuts huv huncut g).1.trans htab
  · intro g₁ _ g₂ _ heq
    have h1 := (toggleEdge_uncut_collision cuts huv huncut g₁).2.1
    have h2 := (toggleEdge_uncut_collision cuts huv huncut g₂).2.1
    rw [← h1, ← h2, heq]
  · intro g hg
    rcases (Finset.mem_filter.mp hg).2 with ⟨hsup, hodd, htab⟩
    have hcol := toggleEdge_uncut_collision cuts huv huncut g
    refine ⟨Comp3.toggleEdge u v huv g, ?_, hcol.2.1⟩
    apply Finset.mem_filter.mpr
    refine ⟨Finset.mem_univ _, toggleEdge_supportedIn G hAdj hsup, ?_, hcol.1.trans htab⟩
    rw [undirectedEdgeCount_toggleEdge_mod_two u v huv g, hodd]

end PopulationParity

/-- Petersen Graph on `Fin 10` (outer 5-cycle `0..4`, inner pentagram `5..9`, spokes `(i, i+5)`). -/
def petersenAdjBool (u v : Fin 10) : Bool :=
  let a := u.val
  let b := v.val
  if a < 5 && b < 5 then decide ((a + 1) % 5 = b ∨ (b + 1) % 5 = a)
  else if 5 ≤ a && 5 ≤ b then decide (((a - 5) + 2) % 5 = b - 5 ∨ ((b - 5) + 2) % 5 = a - 5)
  else decide (a + 5 = b ∨ b + 5 = a)

def PetersenGraph : SimpleGraph (Fin 10) where
  Adj u v := petersenAdjBool u v = true
  symm := ⟨by
    intro u v h
    revert u v h
    decide⟩
  loopless := ⟨by
    intro u h
    revert u h
    decide⟩

instance : DecidableRel PetersenGraph.Adj := fun u v =>
  inferInstanceAs (Decidable (petersenAdjBool u v = true))

theorem petersen_triangle_free :
    ∀ u v w : Fin 10, ¬ (PetersenGraph.Adj u v ∧ PetersenGraph.Adj v w ∧ PetersenGraph.Adj u w) := by
  decide

theorem petersen_three_colorable :
    ∃ c : Fin 10 → Fin 3, ∀ u v : Fin 10, PetersenGraph.Adj u v → c u ≠ c v := by
  refine ⟨![0, 1, 0, 1, 2, 1, 2, 2, 0, 0], ?_⟩
  decide

/-- Grötzsch Graph (`M_4`, Mycielskian of `C_5`) on `Fin 11` (20 edges, triangle-free `ω = 2`, `χ = 4`). -/
def grotzschAdjBool (u v : Fin 11) : Bool :=
  let a := u.val
  let b := v.val
  if a < 5 && b < 5 then decide ((a + 1) % 5 = b ∨ (b + 1) % 5 = a)
  else if a < 5 && (5 ≤ b && b < 10) then decide ((a + 1) % 5 = b - 5 ∨ ((b - 5) + 1) % 5 = a)
  else if (5 ≤ a && a < 10) && b < 5 then decide (((a - 5) + 1) % 5 = b ∨ (b + 1) % 5 = a - 5)
  else if (5 ≤ a && a < 10) && b = 10 then true
  else if a = 10 && (5 ≤ b && b < 10) then true
  else false

def GrotzschGraph : SimpleGraph (Fin 11) where
  Adj u v := grotzschAdjBool u v = true
  symm := ⟨by
    intro u v h
    revert u v h
    decide⟩
  loopless := ⟨by
    intro u h
    revert u h
    decide⟩

instance : DecidableRel GrotzschGraph.Adj := fun u v =>
  inferInstanceAs (Decidable (grotzschAdjBool u v = true))

/-- Grötzsch graph is strictly triangle-free (`ω(Grötzsch) = 2`). -/
theorem grotzsch_triangle_free :
    ∀ u v w : Fin 11, ¬ (GrotzschGraph.Adj u v ∧ GrotzschGraph.Adj v w ∧ GrotzschGraph.Adj u w) := by
  decide

/-- Explicit proper 4-coloring of Grötzsch (`χ(Grötzsch) ≤ 4 = 2^2`), encoded as a 2-cut menu! -/
def grotzschCuts2 : Fin 2 → Fin 11 → Bool
  | 0, v => (![false, true, false, true, false, false, true, false, true, false, true] : Fin 11 → Bool) v
  | 1, v => (![false, false, false, false, true, false, false, false, false, true, true] : Fin 11 → Bool) v

theorem grotzsch_two_cuts_separate_all_edges :
    ∀ u v : Fin 11, GrotzschGraph.Adj u v → ∃ k : Fin 2, grotzschCuts2 k u ≠ grotzschCuts2 k v := by
  decide

/-- Constructive 2-cut recovery of EVERY `GrotzschGraph`-supported subgraph via `decodeSubgraphComputable`
    (zero `Classical.choice`!). -/
theorem grotzsch_two_cut_computable_recovery (g : Graph (Fin 11))
    (hg : SupportedIn GrotzschGraph g) :
    decodeSubgraphComputable grotzschCuts2 (table grotzschCuts2 g) = g :=
  decodeSubgraphComputable_left_inverse GrotzschGraph grotzschCuts2
    grotzsch_two_cuts_separate_all_edges g hg

/-- Non-Vacuous Inhabitance & Sharpness of `fourteen_row_all_ranks_lower_bound` (`CANON.md` §1):
    7 witnesses of rank 3 (each covering 46 cuts) and 7 witnesses of rank 4 (each covering 20 cuts)
    satisfy every rank, union-rank (`≥ 6`), and Seven-Forest (`≤ 7`) premise on `Fin 14` and cover
    `7 * 46 + 7 * 20 = 462` cuts with `W.card = 14`, proving the `14`-row bound is inhabited & sharp. -/
theorem fourteen_row_bound_sharp_inhabitant :
    let W : Finset (Fin 14) := Finset.univ
    let rk : Fin 14 → ℕ := fun i => if i.val < 7 then 3 else 4
    let cover : Fin 14 → ℕ := fun i => if i.val < 7 then 46 else 20
    (∑ y ∈ W, cover y = 462) ∧
    (∀ y ∈ W, 1 ≤ rk y) ∧
    (∀ y ∈ W, cover y ≤ maxAgreeCuts (rk y)) ∧
    (∀ y₁ ∈ W, ∀ y₂ ∈ W, y₁ ≠ y₂ → 6 ≤ rk y₁ + rk y₂) ∧
    ((W.filter (fun y => rk y = 3)).card = 7) ∧
    (W.card = 14) := by
  decide

/-! ## Section 6: Obelisk Multiplicity-Stripping — Universal Triangle Trade 4-Row Minimum & Attainment
    (`Switch.md` §§2–3: stripping unit-multiplicity `λ = 1` drops the minimum undetectable switch from
    `≥ 14` rows to **strictly `4` rows per side**, attained by the even/odd subgraphs of a triangle!) -/

/-- Every pair of off-diagonal edges `{u₁, v₁}` and `{u₂, v₂}` on ANY vertex type `V` is
    simultaneously cut (`side u₁ ≠ side v₁ ∧ side u₂ ≠ side v₂`) by a single cut `side : V → Bool`. -/
theorem exists_cut_separating_two_edges {V : Type*} [DecidableEq V]
    {u₁ v₁ u₂ v₂ : V} (h₁ : u₁ ≠ v₁) (h₂ : u₂ ≠ v₂) :
    ∃ side : V → Bool, side u₁ ≠ side v₁ ∧ side u₂ ≠ side v₂ := by
  by_cases h_u1u2 : u₁ = u₂
  · subst h_u1u2
    refine ⟨fun x => decide (x = u₁), ?_, ?_⟩
    · simp [h₁.symm]
    · simp [h₂.symm]
  · by_cases h_u1v2 : u₁ = v₂
    · subst h_u1v2
      refine ⟨fun x => decide (x = u₁), ?_, ?_⟩
      · simp [h₁.symm]
      · simp [h₂]
    · by_cases h_v1u2 : v₁ = u₂
      · subst h_v1u2
        refine ⟨fun x => decide (x = v₁), ?_, ?_⟩
        · simp [h₁]
        · simp [h₂.symm]
      · by_cases h_v1v2 : v₁ = v₂
        · subst h_v1v2
          refine ⟨fun x => decide (x = v₁), ?_, ?_⟩
          · simp [h₁]
          · simp [h₂]
        · refine ⟨fun x => decide (x = u₁ ∨ x = u₂), ?_, ?_⟩
          · have hn1 : ¬ (v₁ = u₁ ∨ v₁ = u₂) := by
              rintro (rfl | h)
              · exact h₁ rfl
              · exact h_v1u2 h
            simp [hn1]
          · have hn2 : ¬ (v₂ = u₁ ∨ v₂ = u₂) := by
              rintro (h | rfl)
              · exact h_u1v2 h.symm
              · exact h₂ rfl
            simp [hn2]

section TriangleTrade
open scoped Classical

private theorem pushforward_histogram_eq {α β γ : Type*}
    (M₀ M₁ : Finset α) (f : α → β)
    (hfib : ∀ y : β, (M₀.filter (fun x => f x = y)).card = (M₁.filter (fun x => f x = y)).card)
    (π : β → γ) (z : γ) :
    (M₀.filter (fun x => π (f x) = z)).card = (M₁.filter (fun x => π (f x) = z)).card := by
  let S : Finset β := ((M₀ ∪ M₁).image f).filter (fun y => π y = z)
  have hdecomp : ∀ M : Finset α, M ⊆ M₀ ∪ M₁ →
      (M.filter (fun x => π (f x) = z)).card =
        ∑ y ∈ S, (M.filter (fun x => f x = y)).card := by
    intro M hM
    rw [← Finset.card_biUnion]
    · congr 1
      ext x
      simp only [Finset.mem_filter, Finset.mem_biUnion, S, Finset.mem_image, Finset.mem_union]
      constructor
      · rintro ⟨hxM, hπ⟩
        refine ⟨f x, ⟨⟨x, ?_, rfl⟩, hπ⟩, hxM, rfl⟩
        exact Finset.mem_union.mp (hM hxM)
      · rintro ⟨y, ⟨_, hπ⟩, hxM, hfx⟩
        exact ⟨hxM, hfx ▸ hπ⟩
    · intro y₁ _ y₂ _ hne
      dsimp only [Function.onFun]
      rw [Finset.disjoint_left]
      intro x hx₁ hx₂
      exact hne ((Finset.mem_filter.mp hx₁).2.symm.trans (Finset.mem_filter.mp hx₂).2)
  rw [hdecomp M₀ Finset.subset_union_left, hdecomp M₁ Finset.subset_union_right]
  exact Finset.sum_congr rfl (fun y _ => hfib y)

/-- Universal Triangle Trade 4-Row Lower Bound (`Switch.md` §3):
    On ANY vertex type `V`, NO two disjoint nonempty menus `M₀, M₁ : Finset (Graph V)` with
    `M₀.card ≤ 3` can have identical projected `across side` histograms on every cut `side : V → Bool`. -/
theorem no_all_cut_trade_of_card_le_three {V : Type} [DecidableEq V]
    (M₀ M₁ : Finset (Graph V))
    (hdisj : Disjoint M₀ M₁) (hne₀ : M₀.Nonempty) (hle3 : M₀.card ≤ 3) :
    ¬ (∀ (side : V → Bool) (r : V → V → Bool),
        (M₀.filter (fun g => across side g = r)).card =
        (M₁.filter (fun g => across side g = r)).card) := by
  intro hall
  have hcard_eq : M₀.card = M₁.card := by
    have hu := pushforward_histogram_eq M₀ M₁ (across (fun _ => false))
      (hall (fun _ => false)) (fun _ => ()) ()
    simpa using hu
  have hpair_eq : ∀ {u₁ v₁ u₂ v₂ : V}, u₁ ≠ v₁ → u₂ ≠ v₂ → ∀ (b₁ b₂ : Bool),
      (M₀.filter (fun g => g.val u₁ v₁ = b₁ ∧ g.val u₂ v₂ = b₂)).card =
      (M₁.filter (fun g => g.val u₁ v₁ = b₁ ∧ g.val u₂ v₂ = b₂)).card := by
    intro u₁ v₁ u₂ v₂ h₁ h₂ b₁ b₂
    obtain ⟨side, hs₁, hs₂⟩ := exists_cut_separating_two_edges h₁ h₂
    have hp := pushforward_histogram_eq M₀ M₁ (across side) (hall side)
      (fun r => (r u₁ v₁, r u₂ v₂)) (b₁, b₂)
    convert hp using 2 <;> (ext g; simp [across, hs₁, hs₂])
  have hsingle_eq : ∀ {u₁ v₁ : V}, u₁ ≠ v₁ → ∀ b₁ : Bool,
      (M₀.filter (fun g => g.val u₁ v₁ = b₁)).card =
      (M₁.filter (fun g => g.val u₁ v₁ = b₁)).card := by
    intro u₁ v₁ h₁ b₁
    simpa using hpair_eq h₁ h₁ b₁ b₁
  by_cases hex1 : ∃ (u₁ v₁ : V), u₁ ≠ v₁ ∧
      ∃ b₁ : Bool, (M₀.filter (fun g => g.val u₁ v₁ = b₁)).card = 1
  · rcases hex1 with ⟨u₁, v₁, h₁, b₁, hc₀⟩
    have hc₁ : (M₁.filter (fun g => g.val u₁ v₁ = b₁)).card = 1 :=
      (hsingle_eq h₁ b₁).symm.trans hc₀
    obtain ⟨g₀, hg₀_set⟩ := Finset.card_eq_one.mp hc₀
    obtain ⟨h₀, hh₀_set⟩ := Finset.card_eq_one.mp hc₁
    have hg₀_mem : g₀ ∈ M₀.filter (fun g => g.val u₁ v₁ = b₁) := by rw [hg₀_set]; simp
    have hh₀_mem : h₀ ∈ M₁.filter (fun g => g.val u₁ v₁ = b₁) := by rw [hh₀_set]; simp
    have hg₀M : g₀ ∈ M₀ := (Finset.mem_filter.mp hg₀_mem).1
    have hh₀M : h₀ ∈ M₁ := (Finset.mem_filter.mp hh₀_mem).1
    have heq_gh : g₀ = h₀ := by
      apply Subtype.ext
      funext u₂ v₂
      by_cases h₂ : u₂ = v₂
      · subst h₂
        exact (g₀.property.1 u₂).trans (h₀.property.1 u₂).symm
      · have hp2 := hpair_eq h₁ h₂ b₁ true
        have hf₀ : M₀.filter (fun g => g.val u₁ v₁ = b₁ ∧ g.val u₂ v₂ = true) =
            ({g₀} : Finset (Graph V)).filter (fun g => g.val u₂ v₂ = true) := by
          rw [← hg₀_set, Finset.filter_filter]
        have hf₁ : M₁.filter (fun g => g.val u₁ v₁ = b₁ ∧ g.val u₂ v₂ = true) =
            ({h₀} : Finset (Graph V)).filter (fun g => g.val u₂ v₂ = true) := by
          rw [← hh₀_set, Finset.filter_filter]
        rw [hf₀, hf₁] at hp2
        cases hb_g : g₀.val u₂ v₂ <;> cases hb_h : h₀.val u₂ v₂
        · rfl
        · simp [Finset.filter_singleton, hb_g, hb_h] at hp2
        · simp [Finset.filter_singleton, hb_g, hb_h] at hp2
        · rfl
    exact Finset.disjoint_left.mp hdisj hg₀M (heq_gh ▸ hh₀M)
  · push Not at hex1
    obtain ⟨g₀, hg₀M⟩ := hne₀
    have hne₁ : M₁.Nonempty := Finset.card_pos.mp (by rw [← hcard_eq]; exact Finset.Nonempty.card_pos ⟨g₀, hg₀M⟩)
    obtain ⟨h₀, hh₀M⟩ := hne₁
    have heq_gh : g₀ = h₀ := by
      apply Subtype.ext
      funext u₁ v₁
      by_cases h₁ : u₁ = v₁
      · subst h₁
        exact (g₀.property.1 u₁).trans (h₀.property.1 u₁).symm
      · let b₁ := g₀.val u₁ v₁
        have hc_pos : 1 ≤ (M₀.filter (fun g => g.val u₁ v₁ = b₁)).card :=
          Finset.card_pos.mpr ⟨g₀, Finset.mem_filter.mpr ⟨hg₀M, rfl⟩⟩
        have hc_ne1 : (M₀.filter (fun g => g.val u₁ v₁ = b₁)).card ≠ 1 := hex1 u₁ v₁ h₁ b₁
        have hc_not_ne1 : (M₀.filter (fun g => g.val u₁ v₁ = !b₁)).card ≠ 1 := hex1 u₁ v₁ h₁ (!b₁)
        have hsum_b : (M₀.filter (fun g => g.val u₁ v₁ = b₁)).card +
            (M₀.filter (fun g => g.val u₁ v₁ = !b₁)).card = M₀.card := by
          rw [← Finset.card_union_of_disjoint]
          · congr 1
            ext g
            simp only [Finset.mem_union, Finset.mem_filter]
            cases g.val u₁ v₁ <;> cases b₁ <;> simp
          · rw [Finset.disjoint_left]
            intro g hg1 hg2
            have e1 := (Finset.mem_filter.mp hg1).2
            have e2 := (Finset.mem_filter.mp hg2).2
            rw [e1] at e2
            cases b₁ <;> simp at e2
        have hc_zero_M₀ : (M₀.filter (fun g => g.val u₁ v₁ = !b₁)).card = 0 := by omega
        have hc_zero_M₁ : (M₁.filter (fun g => g.val u₁ v₁ = !b₁)).card = 0 :=
          (hsingle_eq h₁ (!b₁)).symm.trans hc_zero_M₀
        have hempty_M₁ : M₁.filter (fun g => g.val u₁ v₁ = !b₁) = ∅ :=
          Finset.card_eq_zero.mp hc_zero_M₁
        have hnot_in : h₀ ∉ M₁.filter (fun g => g.val u₁ v₁ = !b₁) := by simp [hempty_M₁]
        have hval_ne : h₀.val u₁ v₁ ≠ !b₁ := fun e => hnot_in (Finset.mem_filter.mpr ⟨hh₀M, e⟩)
        cases hh_b : h₀.val u₁ v₁ <;> cases hb_b : b₁ <;> simp_all [b₁]
    exact Finset.disjoint_left.mp hdisj hg₀M (heq_gh ▸ hh₀M)

/-- Explicit 8-subgraph family supported on triangle `{a, b, c}` indexed by `(eab, ebc, eac)`. -/
def triSubgraph {V : Type} [DecidableEq V] (a b c : V)
    (hab : a ≠ b) (hbc : b ≠ c) (hac : a ≠ c)
    (p : Bool × Bool × Bool) : Graph V :=
  ⟨fun i j =>
    if (i = a ∧ j = b) ∨ (i = b ∧ j = a) then p.1
    else if (i = b ∧ j = c) ∨ (i = c ∧ j = b) then p.2.1
    else if (i = a ∧ j = c) ∨ (i = c ∧ j = a) then p.2.2
    else false,
   by
     constructor
     · intro i
       have h1 : ¬ ((i = a ∧ i = b) ∨ (i = b ∧ i = a)) := by
         rintro (⟨rfl, h⟩ | ⟨rfl, h⟩) <;> exact hab (by first | exact h | exact h.symm)
       have h2 : ¬ ((i = b ∧ i = c) ∨ (i = c ∧ i = b)) := by
         rintro (⟨rfl, h⟩ | ⟨rfl, h⟩) <;> exact hbc (by first | exact h | exact h.symm)
       have h3 : ¬ ((i = a ∧ i = c) ∨ (i = c ∧ i = a)) := by
         rintro (⟨rfl, h⟩ | ⟨rfl, h⟩) <;> exact hac (by first | exact h | exact h.symm)
       simp [h1, h2, h3]
     · intro i j
       have e1 : ((i = a ∧ j = b) ∨ (i = b ∧ j = a)) ↔ ((j = a ∧ i = b) ∨ (j = b ∧ i = a)) := by tauto
       have e2 : ((i = b ∧ j = c) ∨ (i = c ∧ j = b)) ↔ ((j = b ∧ i = c) ∨ (j = c ∧ i = b)) := by tauto
       have e3 : ((i = a ∧ j = c) ∨ (i = c ∧ j = a)) ↔ ((j = a ∧ i = c) ∨ (j = c ∧ i = a)) := by tauto
       by_cases c1 : (i = a ∧ j = b) ∨ (i = b ∧ j = a)
       · simp [c1, e1.mp c1]
       · have c1' : ¬ ((j = a ∧ i = b) ∨ (j = b ∧ i = a)) := mt e1.mpr c1
         by_cases c2 : (i = b ∧ j = c) ∨ (i = c ∧ j = b)
         · simp [c1, c1', c2, e2.mp c2]
         · have c2' : ¬ ((j = b ∧ i = c) ∨ (j = c ∧ i = b)) := mt e2.mpr c2
           by_cases c3 : (i = a ∧ j = c) ∨ (i = c ∧ j = a)
           · simp [c1, c1', c2, c2', c3, e3.mp c3]
           · simp [c1, c1', c2, c2', c3, mt e3.mpr c3]⟩

private theorem triSubgraph_injective {V : Type} [DecidableEq V] (a b c : V)
    (hab : a ≠ b) (hbc : b ≠ c) (hac : a ≠ c) :
    Function.Injective (triSubgraph a b c hab hbc hac) := by
  intro p q heq
  have h1 := congrFun (congrFun (congrArg Subtype.val heq) a) b
  have h2 := congrFun (congrFun (congrArg Subtype.val heq) b) c
  have h3 := congrFun (congrFun (congrArg Subtype.val heq) a) c
  have n2_ab : ¬ ((b = a ∧ c = b) ∨ (b = b ∧ c = a)) := by
    rintro (⟨h, _⟩ | ⟨_, h⟩)
    · exact hab h.symm
    · exact hac h.symm
  have n3_ab : ¬ ((a = a ∧ c = b) ∨ (a = b ∧ c = a)) := by
    rintro (⟨_, h⟩ | ⟨h, _⟩)
    · exact hbc h.symm
    · exact hab h
  have n3_bc : ¬ ((a = b ∧ c = c) ∨ (a = c ∧ c = b)) := by
    rintro (⟨h, _⟩ | ⟨h, _⟩)
    · exact hab h
    · exact hac h
  have m1_ab : (a = a ∧ b = b) ∨ (a = b ∧ b = a) := Or.inl ⟨rfl, rfl⟩
  have m2_bc : (b = b ∧ c = c) ∨ (b = c ∧ c = b) := Or.inl ⟨rfl, rfl⟩
  have m3_ac : (a = a ∧ c = c) ∨ (a = c ∧ c = a) := Or.inl ⟨rfl, rfl⟩
  dsimp only [triSubgraph] at h1 h2 h3
  rw [ite_eq_left m1_ab, ite_eq_left m1_ab] at h1
  rw [ite_eq_right n2_ab, ite_eq_left m2_bc, ite_eq_right n2_ab, ite_eq_left m2_bc] at h2
  rw [ite_eq_right n3_ab, ite_eq_right n3_bc, ite_eq_left m3_ac,
      ite_eq_right n3_ab, ite_eq_right n3_bc, ite_eq_left m3_ac] at h3
  rcases p with ⟨p1, p2, p3⟩
  rcases q with ⟨q1, q2, q3⟩
  simp_all

/-- Universal Triangle Trade 4-Row Attainment Theorem (`Switch.md` §§2–3):
    For ANY 3 distinct vertices `a, b, c : V`, the 4 even-parity subgraphs `M₀` and 4 odd-parity
    subgraphs `M₁` of triangle `{a, b, c}` are disjoint (`Disjoint M₀ M₁`), each have exact
    cardinality `4` (sharp against `no_all_cut_trade_of_card_le_three`!), and produce **identical
    projected histograms across EVERY cut `side : V → Bool`**. -/
theorem triangle_trade_four_row_attains {V : Type} [DecidableEq V] (a b c : V)
    (hab : a ≠ b) (hbc : b ≠ c) (hac : a ≠ c) :
    let E : Finset (Bool × Bool × Bool) :=
      Finset.univ.filter (fun p => xor (xor p.1 p.2.1) p.2.2 = false)
    let O : Finset (Bool × Bool × Bool) :=
      Finset.univ.filter (fun p => xor (xor p.1 p.2.1) p.2.2 = true)
    let M₀ : Finset (Graph V) := E.image (triSubgraph a b c hab hbc hac)
    let M₁ : Finset (Graph V) := O.image (triSubgraph a b c hab hbc hac)
    M₀.card = 4 ∧ M₁.card = 4 ∧ Disjoint M₀ M₁ ∧
    ∀ (side : V → Bool) (r : V → V → Bool),
      (M₀.filter (fun g => across side g = r)).card =
      (M₁.filter (fun g => across side g = r)).card := by
  intro E O M₀ M₁
  have hinj := triSubgraph_injective a b c hab hbc hac
  have hE_card : E.card = 4 := by decide
  have hO_card : O.card = 4 := by decide
  have hM₀_card : M₀.card = 4 := (Finset.card_image_of_injective E hinj).trans hE_card
  have hM₁_card : M₁.card = 4 := (Finset.card_image_of_injective O hinj).trans hO_card
  have hdisj : Disjoint M₀ M₁ := by
    rw [Finset.disjoint_left]
    intro g hg₀ hg₁
    rcases Finset.mem_image.mp hg₀ with ⟨p, hpE, rfl⟩
    rcases Finset.mem_image.mp hg₁ with ⟨q, hqO, heq⟩
    have hpq : p = q := hinj heq.symm
    subst hpq
    have h0 := (Finset.mem_filter.mp hpE).2
    have h1 := (Finset.mem_filter.mp hqO).2
    exact Bool.false_ne_true (h0.symm.trans h1)
  refine ⟨hM₀_card, hM₁_card, hdisj, ?_⟩
  intro side r
  have hpigeon : side a = side b ∨ side b = side c ∨ side a = side c := by
    cases side a <;> cases side b <;> cases side c <;> simp
  let flip : Bool × Bool × Bool → Bool × Bool × Bool :=
    if side a = side b then fun p => (!p.1, p.2.1, p.2.2)
    else if side b = side c then fun p => (p.1, !p.2.1, p.2.2)
    else fun p => (p.1, p.2.1, !p.2.2)
  have hflip_inv : ∀ p, flip (flip p) = p := by
    intro ⟨p1, p2, p3⟩
    dsimp only [flip]
    split_ifs <;> simp
  have hflip_xor : ∀ p, xor (xor (flip p).1 (flip p).2.1) (flip p).2.2 =
      !(xor (xor p.1 p.2.1) p.2.2) := by
    intro ⟨p1, p2, p3⟩
    dsimp only [flip]
    split_ifs <;> (cases p1 <;> cases p2 <;> cases p3 <;> rfl)
  have hflip_across : ∀ p,
      across side (triSubgraph a b c hab hbc hac (flip p)) =
      across side (triSubgraph a b c hab hbc hac p) := by
    intro ⟨p1, p2, p3⟩
    funext i j
    by_cases hij : side i = side j
    · simp [across, hij]
    · dsimp only [across]
      rw [ite_eq_right hij, ite_eq_right hij]
      by_cases hs_ab : side a = side b
      · have hflip1 : flip (p1, p2, p3) = (!p1, p2, p3) := by
          dsimp only [flip]
          rw [ite_eq_left hs_ab]
        have hnot_ab : ¬ ((i = a ∧ j = b) ∨ (i = b ∧ j = a)) := by
          rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩)
          · exact hij hs_ab
          · exact hij hs_ab.symm
        rw [hflip1]
        dsimp only [triSubgraph]
        rw [ite_eq_right hnot_ab, ite_eq_right hnot_ab]
      · by_cases hs_bc : side b = side c
        · have hflip2 : flip (p1, p2, p3) = (p1, !p2, p3) := by
            dsimp only [flip]
            rw [ite_eq_right hs_ab, ite_eq_left hs_bc]
          have hnot_bc : ¬ ((i = b ∧ j = c) ∨ (i = c ∧ j = b)) := by
            rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩)
            · exact hij hs_bc
            · exact hij hs_bc.symm
          rw [hflip2]
          dsimp only [triSubgraph]
          by_cases hab_ij : (i = a ∧ j = b) ∨ (i = b ∧ j = a)
          · rw [ite_eq_left hab_ij, ite_eq_left hab_ij]
          · rw [ite_eq_right hab_ij, ite_eq_right hab_ij, ite_eq_right hnot_bc, ite_eq_right hnot_bc]
        · have hflip3 : flip (p1, p2, p3) = (p1, p2, !p3) := by
            dsimp only [flip]
            rw [ite_eq_right hs_ab, ite_eq_right hs_bc]
          have hs_ac : side a = side c := by
            rcases hpigeon with h | h | h
            · exact False.elim (hs_ab h)
            · exact False.elim (hs_bc h)
            · exact h
          have hnot_ac : ¬ ((i = a ∧ j = c) ∨ (i = c ∧ j = a)) := by
            rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩)
            · exact hij hs_ac
            · exact hij hs_ac.symm
          rw [hflip3]
          dsimp only [triSubgraph]
          by_cases hab_ij : (i = a ∧ j = b) ∨ (i = b ∧ j = a)
          · rw [ite_eq_left hab_ij, ite_eq_left hab_ij]
          · rw [ite_eq_right hab_ij, ite_eq_right hab_ij]
            by_cases hbc_ij : (i = b ∧ j = c) ∨ (i = c ∧ j = b)
            · rw [ite_eq_left hbc_ij, ite_eq_left hbc_ij]
            · rw [ite_eq_right hbc_ij, ite_eq_right hbc_ij, ite_eq_right hnot_ac, ite_eq_right hnot_ac]
  have hcard_pre : ∀ S : Finset (Bool × Bool × Bool),
      ((S.image (triSubgraph a b c hab hbc hac)).filter (fun g => across side g = r)).card =
      (S.filter (fun p => across side (triSubgraph a b c hab hbc hac p) = r)).card := by
    intro S
    rw [Finset.filter_image]
    exact Finset.card_image_of_injective _ hinj
  rw [hcard_pre E, hcard_pre O]
  apply Finset.card_bij (fun p _ => flip p)
  · intro p hp
    rcases Finset.mem_filter.mp hp with ⟨hpE, hpr⟩
    have hx := (Finset.mem_filter.mp hpE).2
    refine Finset.mem_filter.mpr ⟨Finset.mem_filter.mpr ⟨Finset.mem_univ _, ?_⟩, ?_⟩
    · rw [hflip_xor, hx]; rfl
    · rw [hflip_across, hpr]
  · intro p₁ _ p₂ _ heq
    have := congrArg flip heq
    rwa [hflip_inv, hflip_inv] at this
  · intro q hq
    rcases Finset.mem_filter.mp hq with ⟨hqO, hqr⟩
    have hx := (Finset.mem_filter.mp hqO).2
    refine ⟨flip q, Finset.mem_filter.mpr ⟨Finset.mem_filter.mpr ⟨Finset.mem_univ _, ?_⟩, ?_⟩,
      hflip_inv q⟩
    · rw [hflip_xor, hx]; rfl
    · rw [hflip_across, hqr]

end TriangleTrade

/-! ## Section 9: Level-4 Obelisk Universal `2^(|E|-1)` Checkerboard Rigidity (`Synthesis.md` §3) &
    Continuation-Memory Bridge (`ObeliskSearch.recovery_memory` / `Five`) -/

section CheckerboardAndContinuations

/-- Hamming weight (number of active edges/coordinates) of `x : E → Bool`. -/
def hammingWeight {E : Type*} [Fintype E] (x : E → Bool) : ℕ :=
  (Finset.univ.filter (fun e : E => x e = true)).card

theorem hammingWeight_update_true_eq_succ {E : Type*} [Fintype E] [DecidableEq E]
    (x : E → Bool) (e : E) :
    hammingWeight (Function.update x e true) =
      hammingWeight (Function.update x e false) + 1 := by
  let S₀ : Finset E := Finset.univ.filter (fun i : E => Function.update x e false i = true)
  let S₁ : Finset E := Finset.univ.filter (fun i : E => Function.update x e true i = true)
  have he_not : e ∉ S₀ := by simp [S₀]
  have hins : S₁ = insert e S₀ := by
    ext i
    by_cases hie : i = e
    · subst hie; simp [S₁]
    · simp [S₀, S₁, hie]
  change S₁.card = S₀.card + 1
  rw [hins, Finset.card_insert_of_notMem he_not]

/-- Universal Codimension-1 Zero-Marginal Checkerboard Rigidity (`Synthesis.md` §3):
    Any signed difference `d : (E → Bool) → ℚ` whose codimension-1 marginals all vanish
    (`d(x[e := false]) + d(x[e := true]) = 0` for all `e, x`) equals `(-1)^(|x|) * d(0)`. -/
theorem checkerboard_of_zero_codim1_marginals {E : Type*} [Fintype E] [DecidableEq E]
    (d : (E → Bool) → ℚ)
    (hzero : ∀ (e : E) (x : E → Bool),
      d (Function.update x e false) + d (Function.update x e true) = 0) :
    ∀ x : E → Bool, d x = (-1 : ℚ) ^ hammingWeight x * d (fun _ => false) := by
  suffices h : ∀ (k : ℕ) (x : E → Bool),
      hammingWeight x = k → d x = (-1 : ℚ) ^ k * d (fun _ => false) by
    intro x
    exact h (hammingWeight x) x rfl
  intro k
  induction k with
  | zero =>
    intro x hx
    have hfalse : x = (fun _ => false) := by
      funext i
      cases hxi : x i
      · rfl
      · have hi : i ∈ Finset.univ.filter (fun j : E => x j = true) := by simp [hxi]
        have hpos : 0 < hammingWeight x := Finset.card_pos.mpr ⟨i, hi⟩
        omega
    rw [hfalse]
    simp
  | succ m ih =>
    intro x hx
    have hpos : 0 < (Finset.univ.filter (fun j : E => x j = true)).card := by
      change 0 < hammingWeight x
      omega
    obtain ⟨e, he⟩ := Finset.card_pos.mp hpos
    have hxe : x e = true := (Finset.mem_filter.mp he).2
    have hupd_true : Function.update x e true = x := by
      funext i
      by_cases hie : i = e
      · subst hie; simp [hxe]
      · simp [hie]
    have hstep := hammingWeight_update_true_eq_succ x e
    rw [hupd_true] at hstep
    have hm : hammingWeight (Function.update x e false) = m := by omega
    have hih := ih (Function.update x e false) hm
    have hsum := hzero e x
    rw [hupd_true] at hsum
    have hdx : d x = - d (Function.update x e false) := by linarith
    rw [hdx, hih, pow_succ]
    ring

theorem even_odd_hammingWeight_card {E : Type*} [Fintype E] [DecidableEq E] [Nonempty E] :
    (Finset.univ.filter (fun x : E → Bool => hammingWeight x % 2 = 0)).card =
      2 ^ (Fintype.card E - 1) ∧
    (Finset.univ.filter (fun x : E → Bool => hammingWeight x % 2 = 1)).card =
      2 ^ (Fintype.card E - 1) := by
  obtain ⟨e₀⟩ := ‹Nonempty E›
  let Ev : Finset (E → Bool) := Finset.univ.filter (fun x => hammingWeight x % 2 = 0)
  let Od : Finset (E → Bool) := Finset.univ.filter (fun x => hammingWeight x % 2 = 1)
  let flip₀ : (E → Bool) → (E → Bool) := fun x => Function.update x e₀ (!x e₀)
  have hflip_inv : ∀ x, flip₀ (flip₀ x) = x := by
    intro x
    funext i
    by_cases hi : i = e₀
    · subst hi; simp [flip₀]
    · simp [flip₀, hi]
  have hflip_mod : ∀ x, hammingWeight (flip₀ x) % 2 = 1 - hammingWeight x % 2 := by
    intro x
    have hstep := hammingWeight_update_true_eq_succ x e₀
    cases hx0 : x e₀
    · have h0 : Function.update x e₀ false = x := by
        funext i; by_cases hi : i = e₀ <;> simp [hi, hx0]
      have h1 : flip₀ x = Function.update x e₀ true := by simp [flip₀, hx0]
      rw [h1, hstep, h0]
      omega
    · have h1 : Function.update x e₀ true = x := by
        funext i; by_cases hi : i = e₀ <;> simp [hi, hx0]
      have h0 : flip₀ x = Function.update x e₀ false := by simp [flip₀, hx0]
      rw [h1] at hstep
      rw [h0]
      omega
  have hbij : Ev.card = Od.card := by
    refine Finset.card_bij (fun x _ => flip₀ x) ?_ ?_ ?_
    · intro x hx
      have hxe := (Finset.mem_filter.mp hx).2
      have hm := hflip_mod x
      exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, by omega⟩
    · intro x₁ _ x₂ _ heq
      have := congrArg flip₀ heq
      rwa [hflip_inv, hflip_inv] at this
    · intro y hy
      have hyo := (Finset.mem_filter.mp hy).2
      have hm := hflip_mod y
      refine ⟨flip₀ y, Finset.mem_filter.mpr ⟨Finset.mem_univ _, by omega⟩, hflip_inv y⟩
  have hunion : Ev ∪ Od = Finset.univ := by
    ext x
    simp only [Ev, Od, Finset.mem_union, Finset.mem_filter, Finset.mem_univ, true_and, iff_true]
    exact Nat.mod_two_eq_zero_or_one (hammingWeight x)
  have hdisj : Disjoint Ev Od := by
    rw [Finset.disjoint_left]
    intro x hxe hxo
    have h1 := (Finset.mem_filter.mp hxe).2
    have h2 := (Finset.mem_filter.mp hxo).2
    omega
  have hsum : Ev.card + Od.card = 2 ^ Fintype.card E := by
    calc Ev.card + Od.card = (Ev ∪ Od).card := (Finset.card_union_of_disjoint hdisj).symm
      _ = (Finset.univ : Finset (E → Bool)).card := by rw [hunion]
      _ = 2 ^ Fintype.card E := by simp [Fintype.card_bool]
  have hpos : 0 < Fintype.card E := Fintype.card_pos
  have hpow : 2 ^ Fintype.card E = 2 * 2 ^ (Fintype.card E - 1) := by
    have hcard_eq : Fintype.card E = (Fintype.card E - 1) + 1 := by omega
    conv_lhs => rw [hcard_eq]
    rw [pow_succ, mul_comm]
  rw [hpow] at hsum
  change Ev.card = 2 ^ (Fintype.card E - 1) ∧ Od.card = 2 ^ (Fintype.card E - 1)
  constructor <;> omega

private theorem neg_one_pow_of_mod_two_eq_zero {k : ℕ} (hk : k % 2 = 0) :
    (-1 : ℚ) ^ k = 1 := by
  have hdiv : k = 2 * (k / 2) := by omega
  rw [hdiv, pow_mul]
  norm_num

private theorem neg_one_pow_of_mod_two_eq_one {k : ℕ} (hk : k % 2 = 1) :
    (-1 : ℚ) ^ k = -1 := by
  have hdiv : k = 2 * (k / 2) + 1 := by omega
  rw [hdiv, pow_succ, pow_mul]
  norm_num

/-- Universal `2^(|E|-1)` Population Support Lower Bound (`Synthesis.md` §3 line 43):
    If two distinct nonnegative laws `p ≠ q` on `E → Bool` agree on every codimension-1 marginal,
    then BOTH `p` and `q` have support size at least `2 ^ (Fintype.card E - 1)`. -/
theorem population_submarginal_support_lower_bound {E : Type*} [Fintype E] [DecidableEq E]
    [Nonempty E] (p q : (E → Bool) → ℚ)
    (hnonneg : ∀ x, 0 ≤ p x ∧ 0 ≤ q x)
    (hmarg : ∀ (e : E) (x : E → Bool),
      p (Function.update x e false) + p (Function.update x e true) =
        q (Function.update x e false) + q (Function.update x e true))
    (hne : p ≠ q) :
    2 ^ (Fintype.card E - 1) ≤ (Finset.univ.filter (fun x => p x ≠ 0)).card ∧
    2 ^ (Fintype.card E - 1) ≤ (Finset.univ.filter (fun x => q x ≠ 0)).card := by
  let d : (E → Bool) → ℚ := fun x => p x - q x
  have hzero : ∀ (e : E) (x : E → Bool),
      d (Function.update x e false) + d (Function.update x e true) = 0 := by
    intro e x
    have hm := hmarg e x
    dsimp [d]
    linarith
  have hchk := checkerboard_of_zero_codim1_marginals d hzero
  have hd0 : d (fun _ => false) ≠ 0 := by
    intro h0
    apply hne
    funext x
    have hx := hchk x
    rw [h0, mul_zero] at hx
    dsimp [d] at hx
    linarith
  have hcards := even_odd_hammingWeight_card (E := E)
  rcases lt_or_gt_of_ne hd0 with hlt | hgt
  · constructor
    · rw [← hcards.2]
      apply Finset.card_le_card
      intro x hx
      have hxo : hammingWeight x % 2 = 1 := (Finset.mem_filter.mp hx).2
      have hdx : p x - q x = - d (fun _ => false) := by
        have := hchk x
        rw [neg_one_pow_of_mod_two_eq_one hxo] at this
        simpa [d] using this
      have hqx := (hnonneg x).2
      exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, by linarith⟩
    · rw [← hcards.1]
      apply Finset.card_le_card
      intro x hx
      have hxe : hammingWeight x % 2 = 0 := (Finset.mem_filter.mp hx).2
      have hdx : p x - q x = d (fun _ => false) := by
        have := hchk x
        rw [neg_one_pow_of_mod_two_eq_zero hxe, one_mul] at this
        exact this
      have hpx := (hnonneg x).1
      exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, by linarith⟩
  · constructor
    · rw [← hcards.1]
      apply Finset.card_le_card
      intro x hx
      have hxe : hammingWeight x % 2 = 0 := (Finset.mem_filter.mp hx).2
      have hdx : p x - q x = d (fun _ => false) := by
        have := hchk x
        rw [neg_one_pow_of_mod_two_eq_zero hxe, one_mul] at this
        exact this
      have hqx := (hnonneg x).2
      exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, by linarith⟩
    · rw [← hcards.2]
      apply Finset.card_le_card
      intro x hx
      have hxo : hammingWeight x % 2 = 1 := (Finset.mem_filter.mp hx).2
      have hdx : p x - q x = - d (fun _ => false) := by
        have := hchk x
        rw [neg_one_pow_of_mod_two_eq_one hxo] at this
        simpa [d] using this
      have hpx := (hnonneg x).1
      exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, by linarith⟩

/-- Contrapositive Sparse-Population Identifiability (`Synthesis.md` §3 — the `511` threshold):
    Any nonnegative law `p` supported on strictly fewer than `2 ^ (|E| - 1)` configurations is
    uniquely determined among all nonnegative laws `q` by its codimension-1 marginals! -/
theorem sparse_population_identifiable_of_lt_half_cube {E : Type*} [Fintype E] [DecidableEq E]
    [Nonempty E] (p q : (E → Bool) → ℚ)
    (hnonneg : ∀ x, 0 ≤ p x ∧ 0 ≤ q x)
    (hmarg : ∀ (e : E) (x : E → Bool),
      p (Function.update x e false) + p (Function.update x e true) =
        q (Function.update x e false) + q (Function.update x e true))
    (hsparse : (Finset.univ.filter (fun x => p x ≠ 0)).card < 2 ^ (Fintype.card E - 1)) :
    p = q := by
  by_contra hne
  have hlb := (population_submarginal_support_lower_bound p q hnonneg hmarg hne).1
  omega

/-- Uniform probability distribution on even-Hamming-weight configurations of `E → Bool`. -/
def evenCubeLaw {E : Type*} [Fintype E] (x : E → Bool) : ℚ :=
  if hammingWeight x % 2 = 0 then ((2 ^ (Fintype.card E - 1) : ℕ) : ℚ)⁻¹ else 0

/-- Uniform probability distribution on odd-Hamming-weight configurations of `E → Bool`. -/
def oddCubeLaw {E : Type*} [Fintype E] (x : E → Bool) : ℚ :=
  if hammingWeight x % 2 = 1 then ((2 ^ (Fintype.card E - 1) : ℕ) : ℚ)⁻¹ else 0

/-- Exact Attainment of the `2 ^ (|E| - 1)` Threshold & `K_5` `511` vs `512` Instantiation:
    `evenCubeLaw` and `oddCubeLaw` are valid probability distributions of support size
    `2 ^ (|E| - 1)` (`= 512` at `|E(K_5)| = 10`) that agree on EVERY codimension-1 marginal
    yet satisfy `evenCubeLaw ≠ oddCubeLaw`. -/
theorem checkerboard_laws_attain_half_cube_threshold {E : Type*} [Fintype E] [DecidableEq E]
    [Nonempty E] :
    (∀ x : E → Bool, 0 ≤ evenCubeLaw x ∧ 0 ≤ oddCubeLaw x) ∧
    (∑ x : E → Bool, evenCubeLaw x = 1) ∧
    (∑ x : E → Bool, oddCubeLaw x = 1) ∧
    (Finset.univ.filter (fun x : E → Bool => evenCubeLaw x ≠ 0)).card =
      2 ^ (Fintype.card E - 1) ∧
    (Finset.univ.filter (fun x : E → Bool => oddCubeLaw x ≠ 0)).card =
      2 ^ (Fintype.card E - 1) ∧
    (∀ (e : E) (x : E → Bool),
      evenCubeLaw (Function.update x e false) + evenCubeLaw (Function.update x e true) =
        oddCubeLaw (Function.update x e false) + oddCubeLaw (Function.update x e true)) ∧
    evenCubeLaw (E := E) ≠ oddCubeLaw (E := E) ∧
    2 ^ (Fintype.card (Fin 10) - 1) = 512 := by
  have hcards := even_odd_hammingWeight_card (E := E)
  have hpow_ne : ((2 ^ (Fintype.card E - 1) : ℕ) : ℚ) ≠ 0 := by positivity
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, by norm_num⟩
  · intro x
    unfold evenCubeLaw oddCubeLaw
    constructor <;> (split_ifs <;> positivity)
  · unfold evenCubeLaw
    rw [← Finset.sum_filter, Finset.sum_const, hcards.1, nsmul_eq_mul, mul_inv_cancel₀ hpow_ne]
  · unfold oddCubeLaw
    rw [← Finset.sum_filter, Finset.sum_const, hcards.2, nsmul_eq_mul, mul_inv_cancel₀ hpow_ne]
  · have hfeq : Finset.univ.filter (fun x : E → Bool => evenCubeLaw x ≠ 0) =
        Finset.univ.filter (fun x : E → Bool => hammingWeight x % 2 = 0) := by
      ext x
      simp [evenCubeLaw]
    rw [hfeq, hcards.1]
  · have hfoq : Finset.univ.filter (fun x : E → Bool => oddCubeLaw x ≠ 0) =
        Finset.univ.filter (fun x : E → Bool => hammingWeight x % 2 = 1) := by
      ext x
      simp [oddCubeLaw]
    rw [hfoq, hcards.2]
  · intro e x
    have hstep := hammingWeight_update_true_eq_succ x e
    unfold evenCubeLaw oddCubeLaw
    by_cases hm : hammingWeight (Function.update x e false) % 2 = 0
    · have hm1 : hammingWeight (Function.update x e true) % 2 = 1 := by omega
      simp [hm, hm1, add_comm]
    · have hm0 : hammingWeight (Function.update x e false) % 2 = 1 := by omega
      have hm1 : hammingWeight (Function.update x e true) % 2 = 0 := by omega
      simp [hm0, hm1, add_comm]
  · intro heq
    have h0 := congrFun heq (fun _ => false)
    have hwf : hammingWeight (fun _ : E => false) = 0 := by simp [hammingWeight]
    simp only [evenCubeLaw, oddCubeLaw, hwf] at h0
    simp at h0

/-- Ordered undirected vertex pairs `u < v` on `Fin n`. -/
abbrev OrderedEdge (n : ℕ) := {uv : Fin n × Fin n // uv.1 < uv.2}

/-- Cut-separation conflict relation on `OrderedEdge n` (`Obelisk.Readings.Continuations`). -/
def orderedEdgeSep (n : ℕ) (e : OrderedEdge n) (cut : Fin n → Bool) : Prop :=
  cut e.val.1 ≠ cut e.val.2

/-- Direct Bridge to Guarded `ObeliskSearch.recovery_memory` & `Five` (`Continuations.lean` / `Five.lean`):
    1. Distinct undirected edges `OrderedEdge n` form an `ObeliskSearch.Irredundant` family of
       cut-separation conflict edges, so `ObeliskSearch.recovery_memory` characterizes cut-menu
       continuation memory across arbitrary future cut additions by edge-hit agreement!
    2. Guarded `Five.ownership` partitions all `10` edges of `K_5` uniquely across `5` cyclic
       directions (`Five.spread` giving `1` invisible direction per nontrivial cut), matching our
       universal `t = 2` `K_5` parity collision and `512`-point checkerboard threshold. -/
theorem obelisk_continuation_cut_edge_memory_bridge :
    (∀ n : ℕ, ObeliskSearch.Irredundant (orderedEdgeSep n)) ∧
    (∀ (n : ℕ) {R : Type} (read : ((Fin n → Bool) → Prop) → R),
      (∃ decode : {r // ∃ s, read s = r} → (((Fin n → Bool) → Prop) → Prop),
        ∀ s, decode ⟨read s, s, rfl⟩ =
          fun u => ObeliskSearch.Success (orderedEdgeSep n) (ObeliskSearch.Join s u)) ↔
      (∀ s t, read s = read t →
        ∀ e : OrderedEdge n,
          ObeliskSearch.Hit (orderedEdgeSep n e) s ↔
          ObeliskSearch.Hit (orderedEdgeSep n e) t)) ∧
    (∀ a b : Fin 5, a ≠ b →
      ((List.finRange 5).filter fun i => decide (Five.edge i a b)).length = 1) := by
  have hirr_all : ∀ n : ℕ, ObeliskSearch.Irredundant (orderedEdgeSep n) := by
    intro n e₁ e₂ hne
    have he₂_ne : e₂.val.1 ≠ e₂.val.2 := ne_of_lt e₂.property
    by_cases h1 : e₂.val.1 ≠ e₁.val.1 ∧ e₂.val.1 ≠ e₁.val.2
    · refine ⟨fun v => decide (v = e₂.val.1), ?_, ?_⟩
      · simp [orderedEdgeSep, he₂_ne.symm]
      · simp [orderedEdgeSep, h1.1.symm, h1.2.symm]
    · have h2 : e₂.val.2 ≠ e₁.val.1 ∧ e₂.val.2 ≠ e₁.val.2 := by
        constructor
        · intro heq
          apply h1
          have := e₁.property
          have := e₂.property
          constructor <;> (intro h'; omega)
        · intro heq
          apply h1
          refine ⟨?_, ?_⟩
          · intro h'
            exact hne (Subtype.ext (Prod.ext h'.symm heq.symm))
          · have := e₂.property
            intro h'
            omega
      refine ⟨fun v => decide (v = e₂.val.2), ?_, ?_⟩
      · simp [orderedEdgeSep, he₂_ne]
      · simp [orderedEdgeSep, h2.1.symm, h2.2.symm]
  exact ⟨hirr_all, fun n _ read => ObeliskSearch.recovery_memory (hirr_all n) read, Five.ownership⟩

end CheckerboardAndContinuations

/-! ## Section 10: Level-5 Obelisk Universal Linear-Channel Population Tomography (`Width.md` §1) &
    `K_8` 28-Edge Star-Flip Triangle/Matching Kernel Separation (`Width.md` §3) -/

section PopulationTomographyAndK8

/-- Finite rational probability distributions on preparation space `X`. -/
abbrev ProbDist (X : Type*) [Fintype X] :=
  {p : X → ℚ // (∀ x : X, 0 ≤ p x) ∧ ∑ x : X, p x = 1}

/-- Linear channel output vector `o ↦ ∑_x K(o, x) p(x)`. -/
def channelRead {X Obs : Type*} [Fintype X] (K : Obs → (X → ℚ)) (p : ProbDist X) : Obs → ℚ :=
  fun o => ∑ x : X, K o x * p.val x

/-- Target statistic expectation `∑_x g(x) p(x)`. -/
def statExpect {X : Type*} [Fintype X] (g : X → ℚ) (p : ProbDist X) : ℚ :=
  ∑ x : X, g x * p.val x

/-- Disjoint-Support Positive/Negative Split Collision (`Width.md` §1 lines 11–12):
    Whenever target statistic `g : X → ℚ` lies outside `span ℚ (range K)` (with the unit row in
    `span ℚ (range K)`), there exist two **disjoint-support** probability distributions `p, q`
    producing identical channel expectations across ALL `o : Obs` yet disagreeing on `statExpect g`. -/
theorem disjoint_prob_collision_of_notMem_span {X Obs : Type*} [Fintype X] [DecidableEq X]
    (K : Obs → (X → ℚ))
    (hnorm : (fun _ : X => (1 : ℚ)) ∈ Submodule.span ℚ (Set.range K))
    {g : X → ℚ} (hg_not : g ∉ Submodule.span ℚ (Set.range K)) :
    ∃ p q : ProbDist X,
      (∀ x : X, p.val x = 0 ∨ q.val x = 0) ∧
      channelRead K p = channelRead K q ∧
      statExpect g p ≠ statExpect g q := by
  let S : Submodule ℚ (X → ℚ) := Submodule.span ℚ (Set.range K)
  obtain ⟨φ, hφ_ne, hφ_bot⟩ := Submodule.exists_dual_map_eq_bot_of_notMem hg_not inferInstance
  have hφ_zero : ∀ f ∈ S, φ f = 0 := by
    intro f hf
    have hmem : φ f ∈ Submodule.map φ S := Submodule.mem_map_of_mem hf
    rw [hφ_bot] at hmem
    exact hmem
  let z : X → ℚ := fun x => φ (Pi.single x (1 : ℚ))
  have hpi_decomp : ∀ f : X → ℚ, f = ∑ x : X, f x • Pi.single x (1 : ℚ) := by
    intro f
    funext y
    simp [Finset.sum_apply, Pi.single_apply]
  have hφ_eval : ∀ f : X → ℚ, φ f = ∑ x : X, f x * z x := by
    intro f
    conv_lhs => rw [hpi_decomp f]
    rw [map_sum]
    apply Finset.sum_congr rfl
    intro x _
    rw [map_smul, smul_eq_mul]
  have hz_sum : ∑ x : X, z x = 0 := by
    have h1 := hφ_zero (fun _ => 1) hnorm
    rw [hφ_eval] at h1
    simpa using h1
  let zPos : X → ℚ := fun x => max (z x) 0
  let zNeg : X → ℚ := fun x => max (- z x) 0
  have hz_split : ∀ x : X, zPos x - zNeg x = z x := by
    intro x
    dsimp [zPos, zNeg]
    by_cases h : 0 ≤ z x
    · rw [max_eq_left h, max_eq_right (by linarith : - z x ≤ 0)]
      ring
    · rw [max_eq_right (by linarith : z x ≤ 0), max_eq_left (by linarith : 0 ≤ - z x)]
      ring
  have hz_disj : ∀ x : X, zPos x = 0 ∨ zNeg x = 0 := by
    intro x
    dsimp [zPos, zNeg]
    by_cases h : 0 ≤ z x
    · exact Or.inr (max_eq_right (by linarith))
    · exact Or.inl (max_eq_right (by linarith))
  let M : ℚ := ∑ x : X, zPos x
  have hNeg_sum : ∑ x : X, zNeg x = M := by
    have hdiff : ∑ x : X, (zPos x - zNeg x) = 0 := by
      simp_rw [hz_split]
      exact hz_sum
    rw [Finset.sum_sub_distrib] at hdiff
    dsimp [M]
    linarith
  have hM_nonneg : 0 ≤ M := Finset.sum_nonneg (fun x _ => le_max_right (z x) 0)
  have hM_ne : M ≠ 0 := by
    intro hM0
    have hPos0 : ∀ x : X, zPos x = 0 := fun x =>
      (Finset.sum_eq_zero_iff_of_nonneg (fun y _ => le_max_right (z y) 0)).mp hM0 x
        (Finset.mem_univ x)
    have hNeg0 : ∀ x : X, zNeg x = 0 := fun x =>
      (Finset.sum_eq_zero_iff_of_nonneg (fun y _ => le_max_right (- z y) 0)).mp
        (hNeg_sum.trans hM0) x (Finset.mem_univ x)
    have hz0 : ∀ x : X, z x = 0 := fun x => by
      rw [← hz_split x, hPos0 x, hNeg0 x, sub_zero]
    apply hφ_ne
    rw [hφ_eval]
    simp [hz0]
  have hM_pos : 0 < M := lt_of_le_of_ne hM_nonneg hM_ne.symm
  let p : ProbDist X :=
    ⟨fun x => zPos x / M,
     ⟨fun x => div_nonneg (le_max_right (z x) 0) hM_pos.le,
      by dsimp; rw [← Finset.sum_div]; exact div_self hM_ne⟩⟩
  let q : ProbDist X :=
    ⟨fun x => zNeg x / M,
     ⟨fun x => div_nonneg (le_max_right (- z x) 0) hM_pos.le,
      by dsimp; rw [← Finset.sum_div, hNeg_sum]; exact div_self hM_ne⟩⟩
  have hexp_diff : ∀ f : X → ℚ,
      (∑ x : X, f x * p.val x) - (∑ x : X, f x * q.val x) = (φ f) / M := by
    intro f
    rw [hφ_eval f, ← Finset.sum_sub_distrib, Finset.sum_div]
    apply Finset.sum_congr rfl
    intro x _
    dsimp [p, q]
    have hsp := hz_split x
    calc f x * (zPos x / M) - f x * (zNeg x / M)
        = (f x * (zPos x - zNeg x)) / M := by ring
      _ = (f x * z x) / M := by rw [hsp]
  refine ⟨p, q, ?_, ?_, ?_⟩
  · intro x
    rcases hz_disj x with h0 | h0
    · exact Or.inl (by simp [p, h0])
    · exact Or.inr (by simp [q, h0])
  · funext o
    have hKo : φ (K o) = 0 := hφ_zero (K o) (Submodule.subset_span ⟨o, rfl⟩)
    have hd := hexp_diff (K o)
    rw [hKo, zero_div] at hd
    unfold channelRead
    linarith
  · intro heq
    have hd := hexp_diff g
    unfold statExpect at heq
    rw [heq, sub_self] at hd
    have hdiv0 : φ g / M = 0 := hd.symm
    exact hφ_ne ((div_eq_zero_iff.mp hdiv0).resolve_right hM_ne)

/-- Universal Population-Expectation Tomography Iff (`Width.md` §1 lines 9–12):
    Via `Obelisk.recovery_iff_constant_on_fibres`, unrestricted nonlinear decodability of
    `statExpect g` from `channelRead K` across `ProbDist X` is equivalent to fiber constancy AND
    equivalent to linear row-span membership `g ∈ Submodule.span ℚ (Set.range K)`! -/
theorem universal_population_tomography_iff {X Obs : Type} [Fintype X] [DecidableEq X]
    (K : Obs → (X → ℚ))
    (hnorm : (fun _ : X => (1 : ℚ)) ∈ Submodule.span ℚ (Set.range K))
    (g : X → ℚ) :
    ((∃ decode : {y : Obs → ℚ // ∃ p : ProbDist X, channelRead K p = y} → ℚ,
        ∀ p : ProbDist X, decode ⟨channelRead K p, p, rfl⟩ = statExpect g p) ↔
      g ∈ Submodule.span ℚ (Set.range K)) ∧
    ((∀ p q : ProbDist X, channelRead K p = channelRead K q → statExpect g p = statExpect g q) ↔
      g ∈ Submodule.span ℚ (Set.range K)) := by
  have hfib_iff :
      (∀ p q : ProbDist X, channelRead K p = channelRead K q → statExpect g p = statExpect g q) ↔
        g ∈ Submodule.span ℚ (Set.range K) := by
    constructor
    · intro hfib
      by_contra hg_not
      obtain ⟨p, q, _, hread, hne⟩ := disjoint_prob_collision_of_notMem_span K hnorm hg_not
      exact hne (hfib p q hread)
    · intro hg_mem p q hread
      let EqSub : Submodule ℚ (X → ℚ) :=
        { carrier := {f : X → ℚ | ∑ x : X, f x * p.val x = ∑ x : X, f x * q.val x}
          zero_mem' := by simp
          add_mem' := fun {f₁ f₂} h₁ h₂ => by
            change ∑ x : X, (f₁ x + f₂ x) * p.val x = ∑ x : X, (f₁ x + f₂ x) * q.val x
            simp_rw [add_mul, Finset.sum_add_distrib]
            rw [h₁, h₂]
          smul_mem' := fun c {f} hf => by
            change ∑ x : X, (c * f x) * p.val x = ∑ x : X, (c * f x) * q.val x
            simp_rw [mul_assoc, ← Finset.mul_sum]
            rw [hf] }
      have hle : Submodule.span ℚ (Set.range K) ≤ EqSub := by
        rw [Submodule.span_le]
        rintro _ ⟨o, rfl⟩
        exact congrFun hread o
      exact hle hg_mem
  refine ⟨?_, hfib_iff⟩
  rw [Obelisk.recovery_iff_constant_on_fibres (channelRead K) (statExpect g)]
  exact hfib_iff

/-- Star-flip vector on the `28` edges of `K_8` (`OrderedEdge 8`): flips the `7` edges at `v₀`. -/
def k8StarFlip (v₀ : Fin 8) (e : OrderedEdge 8) : Bool :=
  decide (e.val.1 = v₀ ∨ e.val.2 = v₀)

/-- `K_8` 28-Edge Star-Flip Triangle vs Perfect-Matching Kernel Separation (`Width.md` §3 line 46):
    1. `K_8` has `28` undirected edges (`OrderedEdge 8`), and `k8StarFlip v₀` flips `7` edges,
    2. **Every triangle `{a, b, c}` (`a < b < c : Fin 8`) sees `0` or `2` flips (even parity `0 mod 2`,
       so `k8StarFlip v₀ ∈ ker L`)**,
    3. **Every perfect matching `m : Fin 4 → OrderedEdge 8` (covering each vertex of `Fin 8` once)
       sees EXACTLY `1` flip (odd parity `1 mod 2`, so `k8StarFlip v₀ ∉ ker C` and `∉ ker T`)**! -/
theorem k8_star_flip_separates_triangles_and_matchings :
    (Finset.univ : Finset (OrderedEdge 8)).card = 28 ∧
    (∀ v₀ : Fin 8,
      (Finset.univ.filter (fun e : OrderedEdge 8 => k8StarFlip v₀ e = true)).card = 7) ∧
    (∀ (v₀ a b c : Fin 8) (hab : a < b) (hbc : b < c),
      ((if k8StarFlip v₀ ⟨(a, b), hab⟩ then 1 else 0) +
       (if k8StarFlip v₀ ⟨(b, c), hbc⟩ then 1 else 0) +
       (if k8StarFlip v₀ ⟨(a, c), lt_trans hab hbc⟩ then 1 else 0)) % 2 = 0) ∧
    (∀ (v₀ : Fin 8) (m : Fin 4 → OrderedEdge 8),
      (∀ v : Fin 8,
        (Finset.univ.filter (fun k : Fin 4 => (m k).val.1 = v ∨ (m k).val.2 = v)).card = 1) →
      (Finset.univ.filter (fun k : Fin 4 => k8StarFlip v₀ (m k) = true)).card = 1) := by
  refine ⟨by decide, by decide, ?_, ?_⟩
  · intro v₀ a b c hab hbc
    have hac : a < c := lt_trans hab hbc
    have hab_ne : a ≠ b := ne_of_lt hab
    have hbc_ne : b ≠ c := ne_of_lt hbc
    have hac_ne : a ≠ c := ne_of_lt hac
    by_cases hva : v₀ = a
    · subst hva
      simp [k8StarFlip, hab_ne.symm, hac_ne.symm]
    · by_cases hvb : v₀ = b
      · subst hvb
        simp [k8StarFlip, hab_ne, hbc_ne.symm]
      · by_cases hvc : v₀ = c
        · subst hvc
          simp [k8StarFlip, hbc_ne, hac_ne]
        · have hav : a ≠ v₀ := fun e => hva e.symm
          have hbv : b ≠ v₀ := fun e => hvb e.symm
          have hcv : c ≠ v₀ := fun e => hvc e.symm
          simp [k8StarFlip, hav, hbv, hcv]
  · intro v₀ m hpm
    have hfeq : Finset.univ.filter (fun k : Fin 4 => k8StarFlip v₀ (m k) = true) =
        Finset.univ.filter (fun k : Fin 4 => (m k).val.1 = v₀ ∨ (m k).val.2 = v₀) := by
      ext k
      simp [k8StarFlip]
    rw [hfeq]
    exact hpm v₀

end PopulationTomographyAndK8

/-! ## Section 11: Level-6 Obelisk Error-Correction Minimum-Distance Dichotomy (`Width.md` §5),
    Walsh Primal Weight Identity (`Width.md` §6), & `K_8` `75`-Check `(1 + 8)` Panel Law (`Width.md` §5) -/

section ErrorDistanceWalshAnd75Panel

/-- Pointwise XOR of binary configurations on `E`. -/
def xorVec {E : Type*} (x y : E → Bool) : E → Bool :=
  fun i => xor (x i) (y i)

theorem hammingWeight_xorVec_le {E : Type*} [Fintype E] [DecidableEq E]
    (x y : E → Bool) :
    hammingWeight (xorVec x y) ≤ hammingWeight x + hammingWeight y := by
  have hsub : Finset.univ.filter (fun i : E => xorVec x y i = true) ⊆
      Finset.univ.filter (fun i : E => x i = true) ∪
        Finset.univ.filter (fun i : E => y i = true) := by
    intro i hi
    have hxy : xor (x i) (y i) = true := (Finset.mem_filter.mp hi).2
    rw [Finset.mem_union]
    cases hx : x i <;> cases hy : y i
    · simp [hx, hy] at hxy
    · exact Or.inr (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hy⟩)
    · exact Or.inl (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hx⟩)
    · simp [hx, hy] at hxy
  calc hammingWeight (xorVec x y)
      ≤ (Finset.univ.filter (fun i : E => x i = true) ∪
          Finset.univ.filter (fun i : E => y i = true)).card := Finset.card_le_card hsub
    _ ≤ hammingWeight x + hammingWeight y := Finset.card_union_le _ _

/-- Universal Linear Error-Correction Minimum-Distance Dichotomy (`Width.md` §5 line 66):
    An `𝔽_2`-linear syndrome map `syn : (E → Bool) → Y` uniquely distinguishes all error patterns
    of Hamming weight `≤ e` (`Obelisk.recovery_iff_constant_on_fibres` on the weight-`≤ e` ball)
    **if and only if** every nonzero kernel word `z ≠ 0` has Hamming weight `≥ 2 * e + 1`. -/
theorem linear_error_correction_distance_iff {E Y : Type*} [Fintype E] [DecidableEq E]
    (syn : (E → Bool) → Y)
    (hlin : ∀ x y : E → Bool, syn x = syn y ↔ syn (xorVec x y) = syn (fun _ => false))
    (e : ℕ) :
    (∀ x y : E → Bool,
      hammingWeight x ≤ e → hammingWeight y ≤ e → syn x = syn y → x = y) ↔
    (∀ z : E → Bool,
      z ≠ (fun _ => false) → syn z = syn (fun _ => false) → 2 * e + 1 ≤ hammingWeight z) := by
  constructor
  · intro hinj z hzne hsyn0
    by_contra hlt
    have hle2e : hammingWeight z ≤ 2 * e := by omega
    let S : Finset E := Finset.univ.filter (fun i : E => z i = true)
    have hS_card : S.card = hammingWeight z := rfl
    obtain ⟨A, hAS, hA_card⟩ := Finset.exists_subset_card_eq (min_le_right e S.card)
    have hA_le : A.card ≤ e := by
      rw [hA_card]
      exact min_le_left e S.card
    have hdiff_add : (S \ A).card + A.card = S.card :=
      Finset.card_sdiff_add_card_eq_card hAS
    have hB_le : (S \ A).card ≤ e := by
      rcases le_total e S.card with h | h
      · rw [min_eq_left h] at hA_card
        omega
      · rw [min_eq_right h] at hA_card
        omega
    let x : E → Bool := fun i => decide (i ∈ A)
    let y : E → Bool := fun i => decide (i ∈ S \ A)
    have hwx : hammingWeight x = A.card := by
      have hfeq : Finset.univ.filter (fun i : E => x i = true) = A := by
        ext i; simp [x]
      unfold hammingWeight
      rw [hfeq]
    have hwy : hammingWeight y = (S \ A).card := by
      have hfeq : Finset.univ.filter (fun i : E => y i = true) = S \ A := by
        ext i; simp [y]
      unfold hammingWeight
      rw [hfeq]
    have hxor_eq : xorVec x y = z := by
      funext i
      by_cases hiA : i ∈ A
      · have hiS : i ∈ S := hAS hiA
        have hzi : z i = true := (Finset.mem_filter.mp hiS).2
        simp [xorVec, x, y, hiA, hiS, hzi]
      · by_cases hiS : i ∈ S
        · have hzi : z i = true := (Finset.mem_filter.mp hiS).2
          simp [xorVec, x, y, hiA, hiS, hzi]
        · have hzi : z i = false := by
            cases hz_val : z i
            · rfl
            · exact False.elim (hiS (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hz_val⟩))
          simp [xorVec, x, y, hiA, hiS, hzi]
    have hsyn_xy : syn x = syn y := by
      rw [hlin x y, hxor_eq]
      exact hsyn0
    have hxy := hinj x y (by omega) (by omega) hsyn_xy
    have hxor0 : xorVec x y = (fun _ => false) := by
      rw [hxy]
      funext i
      unfold xorVec
      cases y i <;> rfl
    exact hzne (hxor_eq.symm.trans hxor0)
  · intro hdist x y hx hy hsyn
    by_contra hne
    have hzne : xorVec x y ≠ (fun _ => false) := by
      intro hz0
      apply hne
      funext i
      have hi : xor (x i) (y i) = false := congrFun hz0 i
      cases hx_i : x i <;> cases hy_i : y i
      · rfl
      · rw [hx_i, hy_i] at hi; cases hi
      · rw [hx_i, hy_i] at hi; cases hi
      · rfl
    have hlb := hdist (xorVec x y) hzne ((hlin x y).mp hsyn)
    have hub := hammingWeight_xorVec_le x y
    omega

/-- Exact Walsh Transform Primal Weight Identity (`Width.md` §6 lines 81–82):
    For any `m`-row binary syndrome `out : Fin m → Bool`, twice the disagreeing row weight
    equals `m` minus the `±1` Walsh sum `∑_i (if out i = false then 1 else -1)`. -/
theorem walsh_primal_syndrome_weight_identity {m : ℕ} (out : Fin m → Bool) :
    let wt := (Finset.univ.filter (fun i : Fin m => out i = true)).card
    let walsh : ℤ := ∑ i : Fin m, (if out i = false then (1 : ℤ) else -1)
    2 * (wt : ℤ) = (m : ℤ) - walsh := by
  intro wt walsh
  let F₀ : Finset (Fin m) := Finset.univ.filter (fun i => out i = false)
  let F₁ : Finset (Fin m) := Finset.univ.filter (fun i => out i = true)
  have hdisj : Disjoint F₀ F₁ := by
    rw [Finset.disjoint_left]
    intro i h0 h1
    have e0 := (Finset.mem_filter.mp h0).2
    have e1 := (Finset.mem_filter.mp h1).2
    rw [e0] at e1
    cases e1
  have hunion : F₀ ∪ F₁ = Finset.univ := by
    ext i
    simp only [F₀, F₁, Finset.mem_union, Finset.mem_filter, Finset.mem_univ, true_and]
    cases out i <;> simp
  have hcard_sum : F₀.card + F₁.card = m := by
    calc F₀.card + F₁.card = (F₀ ∪ F₁).card := (Finset.card_union_of_disjoint hdisj).symm
      _ = (Finset.univ : Finset (Fin m)).card := by rw [hunion]
      _ = m := by simp
  have hwalsh_eq : walsh = (F₀.card : ℤ) - (F₁.card : ℤ) := by
    dsimp [walsh]
    rw [← hunion, Finset.sum_union hdisj]
    have hs0 : ∑ i ∈ F₀, (if out i = false then (1 : ℤ) else -1) = (F₀.card : ℤ) := by
      have h1 : ∀ i ∈ F₀, (if out i = false then (1 : ℤ) else -1) = 1 := by
        intro i hi
        simp [(Finset.mem_filter.mp hi).2]
      rw [Finset.sum_congr rfl h1]
      simp
    have hs1 : ∑ i ∈ F₁, (if out i = false then (1 : ℤ) else -1) = - (F₁.card : ℤ) := by
      have h1 : ∀ i ∈ F₁, (if out i = false then (1 : ℤ) else -1) = -1 := by
        intro i hi
        simp [(Finset.mem_filter.mp hi).2]
      rw [Finset.sum_congr rfl h1]
      simp
    rw [hs0, hs1]
    ring
  change 2 * (F₁.card : ℤ) = (m : ℤ) - walsh
  rw [hwalsh_eq]
  omega

/-- Predicate characterizing 3-edge triangles inside `K_8` (`OrderedEdge 8`). -/
def IsK8Triangle (T : Finset (OrderedEdge 8)) : Prop :=
  ∃ (a b c : Fin 8) (hab : a < b) (hbc : b < c),
    T = {⟨(a, b), hab⟩, ⟨(b, c), hbc⟩, ⟨(a, c), lt_trans hab hbc⟩}

/-- `K_8` Disjoint-Triangle Ceiling (`≤ 8`) & `75`-Check `(1 Matching + 8 Triangles)` Classification
    (`Width.md` §5 lines 66–69):
    1. Any pairwise edge-disjoint family `𝒯` of `K_8` triangles has **`𝒯.card ≤ 8`** (9 disjoint
       triangles on 8 marks are impossible because at most `3` edge-pairs fit inside the `7` edges
       incident to each vertex: `6 * |𝒯| ≤ 8 * 6 = 48`),
    2. Consequently, removing `m_cnt` 4-edge matchings and `t_cnt` 3-edge triangles pairwise
       disjointly from the `84`-check `28`-edge system (`4 * m_cnt + 3 * t_cnt ≤ 28`, `t_cnt ≤ 8`)
       forces **`m_cnt + t_cnt ≤ 9`** (`≥ 75` checks remain), with `m_cnt + t_cnt = 9` **iff**
       `m_cnt = 1 ∧ t_cnt = 8 ∧ 4 * m_cnt + 3 * t_cnt = 28`! -/
theorem k8_disjoint_triangles_at_most_eight_and_75_panel_law :
    (∀ 𝒯 : Finset (Finset (OrderedEdge 8)),
      (∀ T ∈ 𝒯, IsK8Triangle T) →
      (∀ T₁ ∈ 𝒯, ∀ T₂ ∈ 𝒯, T₁ ≠ T₂ → Disjoint T₁ T₂) →
      𝒯.card ≤ 8) ∧
    (∀ m_cnt t_cnt : ℕ,
      4 * m_cnt + 3 * t_cnt ≤ 28 → t_cnt ≤ 8 →
        m_cnt + t_cnt ≤ 9 ∧
        (m_cnt + t_cnt = 9 ↔ (m_cnt = 1 ∧ t_cnt = 8 ∧ 4 * m_cnt + 3 * t_cnt = 28))) := by
  refine ⟨?_, ?_⟩
  · intro 𝒯 htri hdisj
    have hstar7 := k8_star_flip_separates_triangles_and_matchings.2.1
    have htri_even : ∀ (v₀ : Fin 8), ∀ T ∈ 𝒯,
        (T.filter (fun e => k8StarFlip v₀ e = true)).card % 2 = 0 := by
      intro v₀ T hT
      obtain ⟨a, b, c, hab, hbc, rfl⟩ := htri T hT
      let e₁ : OrderedEdge 8 := ⟨(a, b), hab⟩
      let e₂ : OrderedEdge 8 := ⟨(b, c), hbc⟩
      let e₃ : OrderedEdge 8 := ⟨(a, c), lt_trans hab hbc⟩
      have h12 : e₁ ≠ e₂ := by
        intro h; have := congrArg (fun z => z.val.1) h; dsimp [e₁, e₂] at this; omega
      have h23 : e₂ ≠ e₃ := by
        intro h; have := congrArg (fun z => z.val.1) h; dsimp [e₂, e₃] at this; omega
      have h13 : e₁ ≠ e₃ := by
        intro h; have := congrArg (fun z => z.val.2) h; dsimp [e₁, e₃] at this; omega
      have hcard_split :
          (({e₁, e₂, e₃} : Finset (OrderedEdge 8)).filter (fun e => k8StarFlip v₀ e = true)).card =
          (if k8StarFlip v₀ e₁ then 1 else 0) +
          (if k8StarFlip v₀ e₂ then 1 else 0) +
          (if k8StarFlip v₀ e₃ then 1 else 0) := by
        rw [Finset.filter_insert, Finset.filter_insert, Finset.filter_singleton]
        by_cases b1 : k8StarFlip v₀ e₁ = true <;>
          by_cases b2 : k8StarFlip v₀ e₂ = true <;>
          by_cases b3 : k8StarFlip v₀ e₃ = true <;>
          simp [b1, b2, b3, h12, h23, h13]
      rw [hcard_split]
      exact k8_star_flip_separates_triangles_and_matchings.2.2.1 v₀ a b c hab hbc
    have hv_le6 : ∀ v₀ : Fin 8,
        ∑ T ∈ 𝒯, (T.filter (fun e => k8StarFlip v₀ e = true)).card ≤ 6 := by
      intro v₀
      have hsum_even : (∑ T ∈ 𝒯, (T.filter (fun e => k8StarFlip v₀ e = true)).card) % 2 = 0 := by
        have hdvd : 2 ∣ ∑ T ∈ 𝒯, (T.filter (fun e => k8StarFlip v₀ e = true)).card := by
          apply Finset.dvd_sum
          intro T hT
          exact Nat.dvd_of_mod_eq_zero (htri_even v₀ T hT)
        exact Nat.mod_eq_zero_of_dvd hdvd
      have hdisj_filt : ∀ T₁ ∈ 𝒯, ∀ T₂ ∈ 𝒯, T₁ ≠ T₂ →
          Disjoint (T₁.filter (fun e => k8StarFlip v₀ e = true))
                   (T₂.filter (fun e => k8StarFlip v₀ e = true)) := by
        intro T₁ h1 T₂ h2 hne
        exact Disjoint.mono (Finset.filter_subset _ _) (Finset.filter_subset _ _)
          (hdisj T₁ h1 T₂ h2 hne)
      have hsum_le7 : ∑ T ∈ 𝒯, (T.filter (fun e => k8StarFlip v₀ e = true)).card ≤ 7 := by
        rw [← Finset.card_biUnion hdisj_filt]
        calc (𝒯.biUnion (fun T => T.filter (fun e => k8StarFlip v₀ e = true))).card
            ≤ (Finset.univ.filter (fun e : OrderedEdge 8 => k8StarFlip v₀ e = true)).card := by
              apply Finset.card_le_card
              intro e he
              rcases Finset.mem_biUnion.mp he with ⟨T, _, heT⟩
              exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, (Finset.mem_filter.mp heT).2⟩
          _ = 7 := hstar7 v₀
      omega
    have hedge_two : ∀ e : OrderedEdge 8,
        ∑ v₀ : Fin 8, (if k8StarFlip v₀ e = true then 1 else 0) = 2 := by
      intro e
      have hfeq : Finset.univ.filter (fun v₀ : Fin 8 => k8StarFlip v₀ e = true) =
          {e.val.1, e.val.2} := by
        ext v₀
        simp only [Finset.mem_filter, Finset.mem_univ, true_and, k8StarFlip, decide_eq_true_eq,
          Finset.mem_insert, Finset.mem_singleton]
        tauto
      calc ∑ v₀ : Fin 8, (if k8StarFlip v₀ e = true then 1 else 0)
          = (Finset.univ.filter (fun v₀ : Fin 8 => k8StarFlip v₀ e = true)).card := by
            simp
        _ = ({e.val.1, e.val.2} : Finset (Fin 8)).card := by rw [hfeq]
        _ = 2 := Finset.card_pair (ne_of_lt e.property)
    have htri_six : ∀ T ∈ 𝒯,
        ∑ v₀ : Fin 8, (T.filter (fun e => k8StarFlip v₀ e = true)).card = 6 := by
      intro T hT
      have hT_card : T.card = 3 := by
        obtain ⟨a, b, c, hab, hbc, rfl⟩ := htri T hT
        let e₁ : OrderedEdge 8 := ⟨(a, b), hab⟩
        let e₂ : OrderedEdge 8 := ⟨(b, c), hbc⟩
        let e₃ : OrderedEdge 8 := ⟨(a, c), lt_trans hab hbc⟩
        have h12 : e₁ ≠ e₂ := by
          intro h; have := congrArg (fun z => z.val.1) h; dsimp [e₁, e₂] at this; omega
        have h23 : e₂ ≠ e₃ := by
          intro h; have := congrArg (fun z => z.val.1) h; dsimp [e₂, e₃] at this; omega
        have h13 : e₁ ≠ e₃ := by
          intro h; have := congrArg (fun z => z.val.2) h; dsimp [e₁, e₃] at this; omega
        have hnot1 : e₁ ∉ ({e₂, e₃} : Finset (OrderedEdge 8)) := by simp [h12, h13]
        rw [Finset.card_insert_of_notMem hnot1, Finset.card_pair h23]
      calc ∑ v₀ : Fin 8, (T.filter (fun e => k8StarFlip v₀ e = true)).card
          = ∑ v₀ : Fin 8, ∑ e ∈ T, (if k8StarFlip v₀ e = true then 1 else 0) := by
            apply Finset.sum_congr rfl
            intro v₀ _
            simp
        _ = ∑ e ∈ T, ∑ v₀ : Fin 8, (if k8StarFlip v₀ e = true then 1 else 0) :=
            Finset.sum_comm
        _ = ∑ _e ∈ T, 2 := by
            apply Finset.sum_congr rfl
            intro e _
            exact hedge_two e
        _ = 6 := by simp [hT_card]
    have hdouble : 6 * 𝒯.card ≤ 48 := by
      calc 6 * 𝒯.card = ∑ _T ∈ 𝒯, 6 := by simp [mul_comm]
        _ = ∑ T ∈ 𝒯, ∑ v₀ : Fin 8, (T.filter (fun e => k8StarFlip v₀ e = true)).card :=
            (Finset.sum_congr rfl htri_six).symm
        _ = ∑ v₀ : Fin 8, ∑ T ∈ 𝒯, (T.filter (fun e => k8StarFlip v₀ e = true)).card :=
            Finset.sum_comm
        _ ≤ ∑ _v₀ : Fin 8, 6 := Finset.sum_le_sum (fun v₀ _ => hv_le6 v₀)
        _ = 48 := by simp
    omega
  · intro m_cnt t_cnt h28 ht8
    constructor
    · omega
    · omega

end ErrorDistanceWalshAnd75Panel

/-! ## Section 12: Level-7 Obelisk `𝔽_2` Linked-Reading Walsh–Fourier Frequency Obstruction (`Width.md` §2) &
    Geometric `7`-Quartet All-`28`-Parent Parity Threshold (`Width.md` §4 line 62) -/

section LinkedReadingFourierAndSevenQuartets

/-- Binary inner-product parity `(v · x) mod 2` on `E → Bool`. -/
def dotParity {E : Type*} [Fintype E] (v x : E → Bool) : Bool :=
  decide ((Finset.univ.filter (fun i : E => (v i && x i) = true)).card % 2 = 1)

/-- Walsh–Fourier character `χ_v(x) = (-1)^(v · x)` valued in `ℚ`. -/
def walshChar {E : Type*} [Fintype E] (v x : E → Bool) : ℚ :=
  if dotParity v x then -1 else 1

theorem dotParity_comm {E : Type*} [Fintype E] (v x : E → Bool) :
    dotParity v x = dotParity x v := by
  have hfeq : Finset.univ.filter (fun i : E => (v i && x i) = true) =
      Finset.univ.filter (fun i : E => (x i && v i) = true) := by
    ext i; simp [Bool.and_comm]
  unfold dotParity
  rw [hfeq]

theorem walshChar_zero_left {E : Type*} [Fintype E] (x : E → Bool) :
    walshChar (fun _ => false) x = 1 := by
  have h0 : Finset.univ.filter (fun i : E => (false && x i) = true) = ∅ := by
    ext i; simp
  unfold walshChar dotParity
  rw [h0, Finset.card_empty]
  rfl

/-- Character Multiplicativity in Frequency (`χ_{u ⊕ v}(x) = χ_u(x) · χ_v(x)`). -/
theorem walshChar_xorVec_left {E : Type*} [Fintype E] (u v x : E → Bool) :
    walshChar (xorVec u v) x = walshChar u x * walshChar v x := by
  have hpt : ∀ i : E,
      (if (xorVec u v i && x i) = true then 1 else 0) +
        2 * (if ((u i && v i) && x i) = true then 1 else 0) =
      (if (u i && x i) = true then 1 else 0) +
        (if (v i && x i) = true then 1 else 0) := by
    intro i
    change (if (xor (u i) (v i) && x i) = true then 1 else 0) + _ = _
    cases u i <;> cases v i <;> cases x i <;> rfl
  have hsum : ∑ i : E, ((if (xorVec u v i && x i) = true then 1 else 0) +
        2 * (if ((u i && v i) && x i) = true then 1 else 0)) =
      ∑ i : E, ((if (u i && x i) = true then 1 else 0) +
        (if (v i && x i) = true then 1 else 0)) :=
    Finset.sum_congr rfl (fun i _ => hpt i)
  rw [Finset.sum_add_distrib, Finset.sum_add_distrib, ← Finset.mul_sum] at hsum
  have hc_uv : (∑ i : E, (if (xorVec u v i && x i) = true then 1 else 0)) =
      (Finset.univ.filter (fun i : E => (xorVec u v i && x i) = true)).card := by simp
  have hc_u : (∑ i : E, (if (u i && x i) = true then 1 else 0)) =
      (Finset.univ.filter (fun i : E => (u i && x i) = true)).card := by simp
  have hc_v : (∑ i : E, (if (v i && x i) = true then 1 else 0)) =
      (Finset.univ.filter (fun i : E => (v i && x i) = true)).card := by simp
  rw [hc_uv, hc_u, hc_v] at hsum
  unfold walshChar dotParity
  by_cases hu : (Finset.univ.filter (fun i : E => (u i && x i) = true)).card % 2 = 1 <;>
    by_cases hv : (Finset.univ.filter (fun i : E => (v i && x i) = true)).card % 2 = 1
  · have huv : ¬ ((Finset.univ.filter (fun i : E => (xorVec u v i && x i) = true)).card % 2 = 1) := by omega
    simp only [decide_eq_true_eq, hu, hv, huv, ↓reduceIte]; norm_num
  · have huv : (Finset.univ.filter (fun i : E => (xorVec u v i && x i) = true)).card % 2 = 1 := by omega
    simp only [decide_eq_true_eq, hu, hv, huv, ↓reduceIte]; norm_num
  · have huv : (Finset.univ.filter (fun i : E => (xorVec u v i && x i) = true)).card % 2 = 1 := by omega
    simp only [decide_eq_true_eq, hu, hv, huv, ↓reduceIte]; norm_num
  · have huv : ¬ ((Finset.univ.filter (fun i : E => (xorVec u v i && x i) = true)).card % 2 = 1) := by omega
    simp only [decide_eq_true_eq, hu, hv, huv, ↓reduceIte]; norm_num

theorem walshChar_xorVec_right {E : Type*} [Fintype E] (v x y : E → Bool) :
    walshChar v (xorVec x y) = walshChar v x * walshChar v y := by
  have hcomm : ∀ a b : E → Bool, walshChar a b = walshChar b a := by
    intro a b; unfold walshChar; rw [dotParity_comm]
  rw [hcomm v (xorVec x y), walshChar_xorVec_left, hcomm x v, hcomm y v]

/-- Exact Zero-Mean Walsh–Fourier Orthogonality (`Width.md` §2 line 27):
    For every nonzero frequency `v ≠ 0`, `∑_{x : E → Bool} χ_v(x) = 0`. -/
theorem walshChar_sum_eq_zero_of_ne_zero {E : Type*} [Fintype E] [DecidableEq E]
    {v : E → Bool} (hv : v ≠ (fun _ => false)) :
    ∑ x : E → Bool, walshChar v x = 0 := by
  obtain ⟨i₀, hi₀⟩ : ∃ i₀ : E, v i₀ = true := by
    by_contra hall
    push Not at hall
    apply hv
    funext i
    cases hvi : v i
    · rfl
    · exact False.elim (hall i hvi)
  let eᵢ : E → Bool := fun i => decide (i = i₀)
  let flipEquiv : (E → Bool) ≃ (E → Bool) :=
    { toFun := fun x => xorVec x eᵢ
      invFun := fun x => xorVec x eᵢ
      left_inv := fun x => by
        funext i; dsimp [xorVec]; cases x i <;> cases eᵢ i <;> rfl
      right_inv := fun x => by
        funext i; dsimp [xorVec]; cases x i <;> cases eᵢ i <;> rfl }
  have hveᵢ : walshChar v eᵢ = -1 := by
    have hfilt : Finset.univ.filter (fun i : E => (v i && eᵢ i) = true) = {i₀} := by
      ext i
      by_cases h : i = i₀
      · subst h; simp [eᵢ, hi₀]
      · simp [eᵢ, h]
    unfold walshChar dotParity
    rw [hfilt, Finset.card_singleton]
    rfl
  have hneg : ∑ x : E → Bool, walshChar v x = - (∑ x : E → Bool, walshChar v x) := by
    calc ∑ x : E → Bool, walshChar v x
        = ∑ x : E → Bool, walshChar v (flipEquiv x) := (flipEquiv.sum_comp (walshChar v)).symm
      _ = ∑ x : E → Bool, (- walshChar v x) := by
          apply Finset.sum_congr rfl
          intro x _
          change walshChar v (xorVec x eᵢ) = - walshChar v x
          rw [walshChar_xorVec_right, hveᵢ]
          ring
      _ = - (∑ x : E → Bool, walshChar v x) := Finset.sum_neg_distrib (walshChar v)
  linarith

/-- Iterated XOR of a list of binary parity detectors `L : List (E → Bool)`. -/
def listXorVec {E : Type*} : List (E → Bool) → (E → Bool)
  | [] => fun _ => false
  | a :: L => xorVec a (listXorVec L)

/-- Product of single-call `±1` readings along a linked detector list `L` equals `χ_{listXorVec L}(x)`. -/
theorem walshChar_listXorVec {E : Type*} [Fintype E] (L : List (E → Bool)) (x : E → Bool) :
    walshChar (listXorVec L) x = (L.map (fun a => walshChar a x)).prod := by
  induction L with
  | nil => exact walshChar_zero_left x
  | cons a L ih =>
      simp only [listXorVec, List.map_cons, List.prod_cons]
      rw [walshChar_xorVec_left, ih]

/-- Linked-Reading Half-Cube Missing-Frequency Indistinguishability Theorem (`Width.md` §2 lines 21–28):
    For ANY nonempty index set `E` and ANY nonzero target frequency `v ≠ 0`, there exist two
    **disjoint-support uniform half-cube probability laws** `pEven, pOdd : ProbDist (E → Bool)`
    (supported on `v · x = 0` and `v · x = 1`, each of size `2^(|E|-1)`) such that:
    1. `statExpect (walshChar v) pEven = 1` and `statExpect (walshChar v) pOdd = -1` (separated with certainty!),
    2. For EVERY frequency `u ≠ v`, `statExpect (walshChar u) pEven = statExpect (walshChar u) pOdd`,
    3. Hence if `v` cannot be written as an XOR of `≤ k` detectors from `D` (`L(v) > k`), then
       `pEven` and `pOdd` agree on EVERY `≤ k`-linked parity product `∏_{a ∈ L} χ_a(x)`! -/
theorem linked_reading_missing_frequency_half_cube_collision {E : Type*}
    [Fintype E] [DecidableEq E] [Nonempty E]
    {v : E → Bool} (hv : v ≠ (fun _ => false)) :
    ∃ pEven pOdd : ProbDist (E → Bool),
      (∀ x : E → Bool, pEven.val x = 0 ∨ pOdd.val x = 0) ∧
      statExpect (walshChar v) pEven = 1 ∧
      statExpect (walshChar v) pOdd = -1 ∧
      (∀ u : E → Bool, u ≠ v →
        statExpect (walshChar u) pEven = statExpect (walshChar u) pOdd) ∧
      (∀ (D : Set (E → Bool)) (k : ℕ),
        (∀ L : List (E → Bool), (∀ a ∈ L, a ∈ D) → L.length ≤ k → listXorVec L ≠ v) →
        ∀ L : List (E → Bool), (∀ a ∈ L, a ∈ D) → L.length ≤ k →
          statExpect (fun x => (L.map (fun a => walshChar a x)).prod) pEven =
            statExpect (fun x => (L.map (fun a => walshChar a x)).prod) pOdd) := by
  have hsum_v : ∑ x : E → Bool, walshChar v x = 0 := walshChar_sum_eq_zero_of_ne_zero hv
  have hcard_cube : (∑ _x : E → Bool, (1 : ℚ)) = (2 : ℚ) ^ Fintype.card E := by
    simp [Fintype.card_bool]
  let N : ℚ := (2 : ℚ) ^ Fintype.card E
  have hN_pos : 0 < N := by
    dsimp [N]; positivity
  have hN_ne : N ≠ 0 := ne_of_gt hN_pos
  let fEven : (E → Bool) → ℚ := fun x => (1 + walshChar v x) / N
  let fOdd : (E → Bool) → ℚ := fun x => (1 - walshChar v x) / N
  have hfEven_nn : ∀ x : E → Bool, 0 ≤ fEven x := by
    intro x; dsimp [fEven, walshChar]
    split_ifs <;> positivity
  have hfOdd_nn : ∀ x : E → Bool, 0 ≤ fOdd x := by
    intro x; dsimp [fOdd, walshChar]
    split_ifs <;> positivity
  have hfEven_sum : ∑ x : E → Bool, fEven x = 1 := by
    dsimp [fEven]
    rw [← Finset.sum_div, Finset.sum_add_distrib, hcard_cube, hsum_v, add_zero]
    exact div_self hN_ne
  have hfOdd_sum : ∑ x : E → Bool, fOdd x = 1 := by
    dsimp [fOdd]
    rw [← Finset.sum_div, Finset.sum_sub_distrib, hcard_cube, hsum_v, sub_zero]
    exact div_self hN_ne
  let pEven : ProbDist (E → Bool) := ⟨fEven, ⟨hfEven_nn, hfEven_sum⟩⟩
  let pOdd : ProbDist (E → Bool) := ⟨fOdd, ⟨hfOdd_nn, hfOdd_sum⟩⟩
  have hsq : ∀ x : E → Bool, walshChar v x * walshChar v x = 1 := by
    intro x; unfold walshChar; split_ifs <;> norm_num
  refine ⟨pEven, pOdd, ?_, ?_, ?_, ?_, ?_⟩
  · intro x
    dsimp [pEven, pOdd, fEven, fOdd, walshChar]
    split_ifs
    · left; norm_num
    · right; norm_num
  · unfold statExpect
    have hpt : ∀ x : E → Bool, walshChar v x * pEven.val x = (walshChar v x + 1) / N := by
      intro x
      dsimp [pEven, fEven]
      have : walshChar v x * (1 + walshChar v x) = walshChar v x + 1 := by
        rw [mul_add, mul_one, hsq x]
      rw [mul_div_assoc', this]
    rw [Finset.sum_congr rfl (fun x _ => hpt x), ← Finset.sum_div, Finset.sum_add_distrib,
      hsum_v, hcard_cube, zero_add]
    exact div_self hN_ne
  · unfold statExpect
    have hpt : ∀ x : E → Bool, walshChar v x * pOdd.val x = (walshChar v x - 1) / N := by
      intro x
      dsimp [pOdd, fOdd]
      have : walshChar v x * (1 - walshChar v x) = walshChar v x - 1 := by
        rw [mul_sub, mul_one, hsq x]
      rw [mul_div_assoc', this]
    rw [Finset.sum_congr rfl (fun x _ => hpt x), ← Finset.sum_div, Finset.sum_sub_distrib,
      hsum_v, hcard_cube, zero_sub, neg_div, div_self hN_ne]
  · intro u huv
    have huv_ne : xorVec u v ≠ (fun _ => false) := by
      intro hz
      apply huv
      funext i
      have hi : xor (u i) (v i) = false := congrFun hz i
      cases hx : u i <;> cases hy : v i
      · rfl
      · rw [hx, hy] at hi; cases hi
      · rw [hx, hy] at hi; cases hi
      · rfl
    have hsum_uv : ∑ x : E → Bool, walshChar (xorVec u v) x = 0 :=
      walshChar_sum_eq_zero_of_ne_zero huv_ne
    have hdiff : statExpect (walshChar u) pEven - statExpect (walshChar u) pOdd = 0 := by
      unfold statExpect
      rw [← Finset.sum_sub_distrib]
      have hpt : ∀ x : E → Bool,
          walshChar u x * pEven.val x - walshChar u x * pOdd.val x =
            (2 * walshChar (xorVec u v) x) / N := by
        intro x
        dsimp [pEven, pOdd, fEven, fOdd]
        rw [walshChar_xorVec_left]
        ring
      rw [Finset.sum_congr rfl (fun x _ => hpt x), ← Finset.sum_div, ← Finset.mul_sum,
        hsum_uv, mul_zero, zero_div]
    linarith
  · intro D k hmiss L hLD hLk
    have hprod_eq : (fun x : E → Bool => (L.map (fun a => walshChar a x)).prod) =
        walshChar (listXorVec L) := by
      funext x
      exact (walshChar_listXorVec L x).symm
    rw [hprod_eq]
    -- Apply clause 4 since listXorVec L ≠ v!
    have hne : listXorVec L ≠ v := hmiss L hLD hLk
    have huv_ne : xorVec (listXorVec L) v ≠ (fun _ => false) := by
      intro hz
      apply hne
      funext i
      have hi : xor (listXorVec L i) (v i) = false := congrFun hz i
      cases hx : listXorVec L i <;> cases hy : v i
      · rfl
      · rw [hx, hy] at hi; cases hi
      · rw [hx, hy] at hi; cases hi
      · rfl
    have hsum_uv : ∑ x : E → Bool, walshChar (xorVec (listXorVec L) v) x = 0 :=
      walshChar_sum_eq_zero_of_ne_zero huv_ne
    have hdiff : statExpect (walshChar (listXorVec L)) pEven -
        statExpect (walshChar (listXorVec L)) pOdd = 0 := by
      unfold statExpect
      rw [← Finset.sum_sub_distrib]
      have hpt : ∀ x : E → Bool,
          walshChar (listXorVec L) x * pEven.val x - walshChar (listXorVec L) x * pOdd.val x =
            (2 * walshChar (xorVec (listXorVec L) v) x) / N := by
        intro x
        dsimp [pEven, pOdd, fEven, fOdd]
        rw [walshChar_xorVec_left]
        ring
      rw [Finset.sum_congr rfl (fun x _ => hpt x), ← Finset.sum_div, ← Finset.mul_sum,
        hsum_uv, mul_zero, zero_div]
    linarith

theorem hammingWeight_listXorVec_le {E : Type*} [Fintype E] [DecidableEq E]
    (w : ℕ) :
    ∀ (L : List (E → Bool)), (∀ a ∈ L, hammingWeight a ≤ w) →
      hammingWeight (listXorVec L) ≤ L.length * w
  | [], _ => by
      have h0 : hammingWeight (fun _ : E => false) = 0 := by
        unfold hammingWeight; simp
      simp [listXorVec, h0]
  | a :: L, hall => by
      have ha : hammingWeight a ≤ w := hall a List.mem_cons_self
      have hL : hammingWeight (listXorVec L) ≤ L.length * w :=
        hammingWeight_listXorVec_le w L (fun x hx => hall x (List.mem_cons_of_mem a hx))
      have hstep := hammingWeight_xorVec_le a (listXorVec L)
      simp only [listXorVec, List.length_cons]
      calc hammingWeight (xorVec a (listXorVec L))
          ≤ hammingWeight a + hammingWeight (listXorVec L) := hstep
        _ ≤ w + L.length * w := Nat.add_le_add ha hL
        _ = (L.length + 1) * w := by ring

/-- Explicit `7` pairwise-disjoint `4`-element quartets partitioning `Fin 28`. -/
def disjointQuartet7 (q : Fin 7) (i : Fin 28) : Bool :=
  decide (i.val / 4 = q.val)

/-- Geometric `7`-Quartet All-`28`-Parent Global Parity Threshold (`Width.md` §4 line 62):
    1. **Impossibility for `≤ 6` Quartets**: On ANY `28`-element carrier `E` (`Fintype.card E = 28`,
       e.g., `OrderedEdge 8`), NO list of `≤ 6` checks of Hamming weight `≤ 4` can synthesize the
       all-`28` global parity mask `(fun _ => true)` (`6 * 4 = 24 < 28`),
    2. **Sharp `7`-Quartet Attainment**: On `Fin 28`, the `7` pairwise-disjoint `4`-element checks
       `disjointQuartet7` each have weight `4` and satisfy
       `listXorVec ((List.finRange 7).map disjointQuartet7) = (fun _ => true)` in `7` readings! -/
theorem seven_quartet_28_parent_parity_threshold :
    (∀ {E : Type} [Fintype E] [DecidableEq E], Fintype.card E = 28 →
      ∀ L : List (E → Bool), L.length ≤ 6 → (∀ a ∈ L, hammingWeight a ≤ 4) →
        listXorVec L ≠ (fun _ => true)) ∧
    ((∀ q : Fin 7, hammingWeight (disjointQuartet7 q) = 4) ∧
     ((List.finRange 7).map disjointQuartet7).length = 7 ∧
     listXorVec ((List.finRange 7).map disjointQuartet7) = (fun _ : Fin 28 => true)) := by
  refine ⟨?_, ?_, by simp, ?_⟩
  · intro E _ _ hcard L hlen hall hEq
    have hle : hammingWeight (listXorVec L) ≤ L.length * 4 :=
      hammingWeight_listXorVec_le 4 L hall
    have hfull : hammingWeight (fun _ : E => true) = 28 := by
      unfold hammingWeight
      simp [hcard]
    rw [hEq, hfull] at hle
    omega
  · intro q
    fin_cases q <;> decide
  · funext i
    fin_cases i <;> decide

end LinkedReadingFourierAndSevenQuartets

/-! ## Section 13: Level-8 Obelisk Adversarial Post-Backup Switch Memory Dichotomy (`S17.39`, `Synthesis.md` §3 line 45) -/

section PostBackupSwitchMemory

/-- Valid post-backup unlike-selector wiring on `Fin n` for selector profile `sel : Fin n → Bool`:
    an involution `partner` where fixed points `partner v = v` are unwired surviving ports and
    paired ports `partner v ≠ v` always join unlike selectors (`sel (partner v) ≠ sel v`). -/
def IsUnlikeWiring {n : ℕ} (sel : Fin n → Bool) (partner : Fin n → Fin n) : Prop :=
  (∀ v : Fin n, partner (partner v) = v) ∧
  (∀ v : Fin n, partner v ≠ v → sel (partner v) ≠ sel v)

/-- Post-switch port observation: unwired surviving ports expose `mark v`, while wired pairs
    expose only their combined parity `xor (mark v) (mark (partner v))`. -/
def switchOut {n : ℕ} (partner : Fin n → Fin n) (mark : Fin n → Bool) (v : Fin n) : Bool :=
  if partner v = v then mark v else xor (mark v) (mark (partner v))

private lemma filter_not_add_filter_length {α : Type*} (p : α → Bool) :
    ∀ l : List α,
      (l.filter (fun x => !p x)).length + (l.filter p).length = l.length
  | [] => rfl
  | a :: l => by
      have ih := filter_not_add_filter_length p l
      cases hp : p a <;> simp [List.filter, hp] <;> omega

/-- Computable selector minority bit: picks `false` if `≤ n / 2` ports have `sel v = false`, else `true`. -/
def minorityBit (n : ℕ) (sel : Fin n → Bool) : Bool :=
  if ((List.finRange n).filter (fun v => !sel v)).length ≤ n / 2 then false else true

/-- Ordered list of ports belonging to the smaller selector family (`length ≤ n / 2`). -/
def minorityList (n : ℕ) (sel : Fin n → Bool) : List (Fin n) :=
  (List.finRange n).filter (fun v => sel v == minorityBit n sel)

theorem minorityList_length_le_half (n : ℕ) (sel : Fin n → Bool) :
    (minorityList n sel).length ≤ n / 2 := by
  have hsum := filter_not_add_filter_length sel (List.finRange n)
  rw [List.length_finRange] at hsum
  unfold minorityList minorityBit
  by_cases hle : ((List.finRange n).filter (fun v => !sel v)).length ≤ n / 2
  · simp only [hle, ↓reduceIte]
    have hfeq : (fun v : Fin n => sel v == false) = (fun v : Fin n => !sel v) := by
      funext v; cases sel v <;> rfl
    rw [hfeq]
    exact hle
  · simp only [hle, ↓reduceIte]
    have hfeq : (fun v : Fin n => sel v == true) = sel := by
      funext v; cases sel v <;> rfl
    rw [hfeq]
    omega

/-- Computable first-index lookup of `x` in `List α`. -/
def findIdxOf {α : Type*} [DecidableEq α] (x : α) : List α → Option ℕ
  | [] => none
  | a :: l => if a = x then some 0 else (findIdxOf x l).map Nat.succ

private lemma findIdxOf_some_of_mem {α : Type*} [DecidableEq α] (x : α) :
    ∀ (l : List α), x ∈ l →
      ∃ idx : ℕ, idx < l.length ∧ findIdxOf x l = some idx ∧ l[idx]? = some x
  | [], hmem => False.elim (List.not_mem_nil hmem)
  | a :: l, hmem => by
      by_cases hax : a = x
      · subst hax
        exact ⟨0, Nat.zero_lt_succ _, by simp [findIdxOf], rfl⟩
      · have hxl : x ∈ l := by
          rcases List.mem_cons.mp hmem with rfl | h
          · exact False.elim (hax rfl)
          · exact h
        obtain ⟨idx, hlt, hfind, hget⟩ := findIdxOf_some_of_mem x l hxl
        refine ⟨idx + 1, Nat.succ_lt_succ hlt, ?_, ?_⟩
        · simp [findIdxOf, hax, hfind]
        · simpa using hget

/-- Explicit total computable `⌊n / 2⌋`-bit pre-wiring backup encoder (`S17.39`, `Synthesis.md` §3 line 45):
    stores the payload marks of the smaller selector family before the switch wiring is chosen. -/
def encodeMinorityMarks {n : ℕ} (sel : Fin n → Bool) (mark : Fin n → Bool) :
    Fin (n / 2) → Bool :=
  let L := minorityList n sel
  fun k => match L[k.val]? with
    | some v => mark v
    | none => false

/-- Reads a minority-selector port's mark out of the `⌊n / 2⌋`-bit pre-wiring backup. -/
def readMinorityBackup {n : ℕ} (sel : Fin n → Bool)
    (bak : Fin (n / 2) → Bool) (u : Fin n) : Bool :=
  match findIdxOf u (minorityList n sel) with
  | some idx => if h : idx < n / 2 then bak ⟨idx, h⟩ else false
  | none => false

private lemma readMinorityBackup_eq_mark {n : ℕ} (sel : Fin n → Bool)
    (mark : Fin n → Bool) (u : Fin n) (hu : sel u = minorityBit n sel) :
    readMinorityBackup sel (encodeMinorityMarks sel mark) u = mark u := by
  have hmem : u ∈ minorityList n sel := by
    unfold minorityList
    rw [List.mem_filter]
    exact ⟨List.mem_finRange u, by simp [hu]⟩
  obtain ⟨idx, hlt_len, hfind, hget⟩ := findIdxOf_some_of_mem u (minorityList n sel) hmem
  have hlt_half : idx < n / 2 := lt_of_lt_of_le hlt_len (minorityList_length_le_half n sel)
  unfold readMinorityBackup
  rw [hfind]
  simp only [hlt_half, ↓reduceDIte, encodeMinorityMarks, hget]

/-- Explicit total computable compatible post-wiring decoder (`S17.39`):
    recovers `mark v` for EVERY port `v : Fin n` under ANY post-backup unlike-selector wiring `partner`
    using only the `⌊n / 2⌋`-bit backup `bak` and the post-switch observation `obs`! -/
def decodeMinoritySwitch {n : ℕ} (sel : Fin n → Bool) (partner : Fin n → Fin n)
    (bak : Fin (n / 2) → Bool) (obs : Fin n → Bool) (v : Fin n) : Bool :=
  if sel v == minorityBit n sel then
    readMinorityBackup sel bak v
  else if partner v = v then
    obs v
  else
    xor (obs v) (readMinorityBackup sel bak (partner v))

/-- Constructive Compatible Encoder-Decoder Left-Inverse Theorem (`S17.39`, `Synthesis.md` §3 line 45):
    Storing the marks of the smaller selector family in `⌊n / 2⌋` bits before wiring allows exact
    computable recovery of `mark` after **ANY** unlike-selector wiring `partner`! -/
theorem decodeMinoritySwitch_left_inverse {n : ℕ}
    (sel : Fin n → Bool) (partner : Fin n → Fin n) (hw : IsUnlikeWiring sel partner)
    (mark : Fin n → Bool) :
    decodeMinoritySwitch sel partner
      (encodeMinorityMarks sel mark) (switchOut partner mark) = mark := by
  funext v
  unfold decodeMinoritySwitch
  by_cases hmin : (sel v == minorityBit n sel) = true
  · simp only [hmin, ↓reduceIte]
    have hsel_eq : sel v = minorityBit n sel := by
      cases hs : sel v <;> cases hm : minorityBit n sel <;> simp_all
    exact readMinorityBackup_eq_mark sel mark v hsel_eq
  · simp only [hmin, Bool.false_eq_true, ↓reduceIte]
    by_cases hfix : partner v = v
    · simp [hfix, switchOut]
    · simp only [hfix, ↓reduceIte, switchOut]
      have hsel_ne_min : sel v ≠ minorityBit n sel := by
        intro heq; apply hmin; simp [heq]
      have hunlike : sel (partner v) ≠ sel v := hw.2 v hfix
      have hpartner_min : sel (partner v) = minorityBit n sel := by
        cases hs1 : sel (partner v) <;> cases hs2 : sel v <;> cases hm : minorityBit n sel <;>
          simp_all
      rw [readMinorityBackup_eq_mark sel mark (partner v) hpartner_min]
      cases mark v <;> cases mark (partner v) <;> rfl

/-- Universal Adversarial Post-Backup Switch Capacity Dichotomy (`S17.39`, `Synthesis.md` §3 line 45):
    For ALL `n : ℕ` and ANY finite backup alphabet `Y`, there exists a pre-wiring backup encoder
    `enc : (Fin n → Bool) → (Fin n → Bool) → Y` distinguishing all payload marks across all
    post-backup unlike-selector wirings **if and only if** `2 ^ (n / 2) ≤ Fintype.card Y`! -/
theorem postBackup_unlike_switch_capacity_iff (n : ℕ) (Y : Type*) [Fintype Y] :
    (∃ enc : (Fin n → Bool) → (Fin n → Bool) → Y,
      ∀ (sel : Fin n → Bool) (partner : Fin n → Fin n), IsUnlikeWiring sel partner →
        ∀ mark₁ mark₂ : Fin n → Bool,
          enc sel mark₁ = enc sel mark₂ →
          switchOut partner mark₁ = switchOut partner mark₂ →
          mark₁ = mark₂) ↔
      2 ^ (n / 2) ≤ Fintype.card Y := by
  constructor
  · rintro ⟨enc, henc⟩
    let sel₀ : Fin n → Bool := fun v =>
      if v.val < 2 * (n / 2) then decide (v.val % 2 = 1) else false
    let partner₀ : Fin n → Fin n := fun v =>
      if h : v.val < 2 * (n / 2) then
        if hev : v.val % 2 = 0 then ⟨v.val + 1, by have := v.isLt; omega⟩
        else ⟨v.val - 1, by have := v.isLt; omega⟩
      else v
    have hw₀ : IsUnlikeWiring sel₀ partner₀ := by
      constructor
      · intro v
        have hv := v.isLt
        by_cases h : v.val < 2 * (n / 2)
        · by_cases hev : v.val % 2 = 0
          · have h1 : v.val + 1 < 2 * (n / 2) := by omega
            have h2 : ¬ ((v.val + 1) % 2 = 0) := by omega
            simp only [partner₀, h, hev, ↓reduceDIte, h1, h2]
            exact Fin.ext rfl
          · have h1 : v.val - 1 < 2 * (n / 2) := by omega
            have h2 : (v.val - 1) % 2 = 0 := by omega
            simp only [partner₀, h, hev, ↓reduceDIte, h1, h2]
            exact Fin.ext (by dsimp; omega)
        · simp [partner₀, h]
      · intro v hne
        by_cases h : v.val < 2 * (n / 2)
        · by_cases hev : v.val % 2 = 0
          · have h1 : v.val + 1 < 2 * (n / 2) := by omega
            have ho1 : (v.val + 1) % 2 = 1 := by omega
            simp [partner₀, sel₀, h, hev, h1, ho1]
          · have h1 : v.val - 1 < 2 * (n / 2) := by omega
            have ho0 : ¬ ((v.val - 1) % 2 = 1) := by omega
            have ho1 : v.val % 2 = 1 := by omega
            simp [partner₀, sel₀, h, h1, ho0, ho1]
        · exact False.elim (hne (by simp [partner₀, h]))
    let embed : (Fin (n / 2) → Bool) → (Fin n → Bool) := fun c v =>
      if h : v.val < 2 * (n / 2) then c ⟨v.val / 2, by omega⟩ else false
    have hsw_zero : ∀ c : Fin (n / 2) → Bool,
        switchOut partner₀ (embed c) = (fun _ => false) := by
      intro c
      funext v
      by_cases h : v.val < 2 * (n / 2)
      · by_cases hev : v.val % 2 = 0
        · have hne : partner₀ v ≠ v := by
            intro heq
            have hv := congrArg Fin.val heq
            simp only [partner₀, h, hev, ↓reduceDIte] at hv
            omega
          have h1 : (partner₀ v).val < 2 * (n / 2) := by
            simp only [partner₀, h, hev, ↓reduceDIte]; omega
          have hdiv : (partner₀ v).val / 2 = v.val / 2 := by
            simp only [partner₀, h, hev, ↓reduceDIte]; omega
          have hem_eq : embed c (partner₀ v) = embed c v := by
            simp only [embed, h1, h, ↓reduceDIte]
            congr 1
            exact Fin.ext hdiv
          simp only [switchOut, hne, ↓reduceIte, hem_eq]
          cases embed c v <;> rfl
        · have hne : partner₀ v ≠ v := by
            intro heq
            have hv := congrArg Fin.val heq
            simp only [partner₀, h, hev, ↓reduceDIte] at hv
            omega
          have h1 : (partner₀ v).val < 2 * (n / 2) := by
            simp only [partner₀, h, hev, ↓reduceDIte]; omega
          have hdiv : (partner₀ v).val / 2 = v.val / 2 := by
            simp only [partner₀, h, hev, ↓reduceDIte]; omega
          have hem_eq : embed c (partner₀ v) = embed c v := by
            simp only [embed, h1, h, ↓reduceDIte]
            congr 1
            exact Fin.ext hdiv
          simp only [switchOut, hne, ↓reduceIte, hem_eq]
          cases embed c v <;> rfl
      · have hfix : partner₀ v = v := by simp [partner₀, h]
        simp [switchOut, hfix, embed, h]
    have hinj : Function.Injective (fun c : Fin (n / 2) → Bool => enc sel₀ (embed c)) := by
      intro c₁ c₂ heq
      have hsw : switchOut partner₀ (embed c₁) = switchOut partner₀ (embed c₂) :=
        (hsw_zero c₁).trans (hsw_zero c₂).symm
      have hem := henc sel₀ partner₀ hw₀ (embed c₁) (embed c₂) heq hsw
      funext k
      have hk2 : 2 * k.val < 2 * (n / 2) := by have := k.isLt; omega
      have hk_lt_n : 2 * k.val < n := by have := k.isLt; omega
      have hev := congrFun hem ⟨2 * k.val, hk_lt_n⟩
      simp only [embed, hk2, ↓reduceDIte] at hev
      have hdiv : (2 * k.val) / 2 = k.val := by omega
      have hfin : (⟨(2 * k.val) / 2, by omega⟩ : Fin (n / 2)) = k := Fin.ext hdiv
      rwa [hfin] at hev
    have hcard_le := Fintype.card_le_of_injective _ hinj
    simpa [Fintype.card_bool] using hcard_le
  · intro hcard
    have hdom_card : Fintype.card (Fin (n / 2) → Bool) ≤ Fintype.card Y := by
      simpa [Fintype.card_bool] using hcard
    obtain ⟨f, hf_inj⟩ := Function.Embedding.nonempty_of_card_le hdom_card
    refine ⟨fun sel mark => f (encodeMinorityMarks sel mark), ?_⟩
    intro sel partner hw mark₁ mark₂ henc_eq hsw_eq
    have hbak_eq : encodeMinorityMarks sel mark₁ = encodeMinorityMarks sel mark₂ :=
      hf_inj henc_eq
    have h1 := decodeMinoritySwitch_left_inverse sel partner hw mark₁
    have h2 := decodeMinoritySwitch_left_inverse sel partner hw mark₂
    rw [hbak_eq, hsw_eq] at h1
    exact h1.symm.trans h2

end PostBackupSwitchMemory

/-! ## Section 14: Level-9 Universal Hamming Sphere-Packing Bound & Single-Edge Syndrome Floor -/

section HammingSpherePacking

/-- Radius-`e` binary Hamming ball around `0` inside `E → Bool`. -/
def hammingBall (E : Type*) [Fintype E] [DecidableEq E] (e : ℕ) : Finset (E → Bool) :=
  Finset.univ.filter (fun x : E → Bool => hammingWeight x ≤ e)

/-- Exact Radius-1 Hamming Ball Cardinality: `|B_1(E)| = |E| + 1` (the zero vector plus `|E|` singletons). -/
theorem hammingBall_card_one (E : Type*) [Fintype E] [DecidableEq E] :
    (hammingBall E 1).card = Fintype.card E + 1 := by
  let enc : Option E → (E → Bool) := fun o i =>
    match o with
    | none => false
    | some j => decide (i = j)
  have hbij : (Finset.univ : Finset (Option E)).card = (hammingBall E 1).card := by
    apply Finset.card_bij (fun (o : Option E) _ => enc o)
    · intro o _
      refine Finset.mem_filter.mpr ⟨Finset.mem_univ _, ?_⟩
      cases o with
      | none =>
        have hf : Finset.univ.filter (fun i : E => enc none i = true) = ∅ := by
          ext i; simp [enc]
        unfold hammingWeight
        rw [hf, Finset.card_empty]
        exact Nat.zero_le 1
      | some j =>
        have hf : Finset.univ.filter (fun i : E => enc (some j) i = true) = {j} := by
          ext i; simp [enc]
        unfold hammingWeight
        rw [hf, Finset.card_singleton]
    · intro o₁ _ o₂ _ heq
      cases o₁ with
      | none =>
        cases o₂ with
        | none => rfl
        | some j₂ =>
          have h := congrFun heq j₂
          simp [enc] at h
      | some j₁ =>
        cases o₂ with
        | none =>
          have h := congrFun heq j₁
          simp [enc] at h
        | some j₂ =>
          have h := congrFun heq j₁
          simp only [enc, decide_true] at h
          have h12 : j₁ = j₂ := of_decide_eq_true h.symm
          rw [h12]
    · intro x hx
      have hw : hammingWeight x ≤ 1 := (Finset.mem_filter.mp hx).2
      rcases (by omega : hammingWeight x = 0 ∨ hammingWeight x = 1) with hw0 | hw1
      · refine ⟨none, Finset.mem_univ _, ?_⟩
        funext i
        have hem : Finset.univ.filter (fun j : E => x j = true) = ∅ :=
          Finset.card_eq_zero.mp hw0
        cases hxi : x i
        · rfl
        · have hm : i ∈ Finset.univ.filter (fun j : E => x j = true) :=
            Finset.mem_filter.mpr ⟨Finset.mem_univ _, hxi⟩
          rw [hem] at hm
          exact False.elim (Finset.notMem_empty i hm)
      · obtain ⟨j, hj_eq⟩ := Finset.card_eq_one.mp hw1
        refine ⟨some j, Finset.mem_univ _, ?_⟩
        funext i
        by_cases hij : i = j
        · subst hij
          have hm : i ∈ Finset.univ.filter (fun k : E => x k = true) := by
            rw [hj_eq]; exact Finset.mem_singleton_self i
          have hxi : x i = true := (Finset.mem_filter.mp hm).2
          simp [enc, hxi]
        · have hnot : i ∉ Finset.univ.filter (fun k : E => x k = true) := by
            rw [hj_eq]; simp [hij]
          cases hxi : x i
          · simp [enc, hij]
          · exact False.elim (hnot (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hxi⟩))
  simpa [Fintype.card_option] using hbij.symm

/-- Universal Hamming Sphere-Packing Syndrome Bound (`Width.md` §5):
    Any syndrome map `syn : (E → Bool) → Y` that distinguishes all error vectors of weight `≤ e`
    forces `(hammingBall E e).card ≤ Fintype.card Y`! -/
theorem linear_code_hamming_sphere_packing_bound {E Y : Type*} [Fintype E] [DecidableEq E] [Fintype Y]
    (syn : (E → Bool) → Y) (e : ℕ)
    (hcorr : ∀ x y : E → Bool, hammingWeight x ≤ e → hammingWeight y ≤ e → syn x = syn y → x = y) :
    (hammingBall E e).card ≤ Fintype.card Y := by
  have hinj : Function.Injective (fun x : ↥(hammingBall E e) => syn x.val) := by
    intro x y hxy
    exact Subtype.ext (hcorr x.val y.val
      (Finset.mem_filter.mp x.property).2
      (Finset.mem_filter.mp y.property).2 hxy)
  have hle := Fintype.card_le_of_injective _ hinj
  simpa [Fintype.card_coe] using hle

/-- Single-Edge Error-Correction Parity-Check Floor & `K_8` `5`-Check Corollary:
    Correcting all single-edge (`weight ≤ 1`) faults over `E` with `s` binary checks forces
    `Fintype.card E + 1 ≤ 2 ^ s` (in particular, `28` edges of `K_8` require `s ≥ 5` checks!). -/
theorem single_edge_error_correction_check_lower_bound {E : Type*} [Fintype E] [DecidableEq E]
    {s : ℕ} (syn : (E → Bool) → (Fin s → Bool))
    (hcorr : ∀ x y : E → Bool, hammingWeight x ≤ 1 → hammingWeight y ≤ 1 → syn x = syn y → x = y) :
    Fintype.card E + 1 ≤ 2 ^ s := by
  have hpack := linear_code_hamming_sphere_packing_bound syn 1 hcorr
  rw [hammingBall_card_one E] at hpack
  simpa [Fintype.card_bool] using hpack

end HammingSpherePacking

/-! ## Section 15: Level-10 Functorial Homomorphism Pullback & Clique-vs-Chromatic Irreducibility Bridge -/

section HomomorphismAndCliqueIrreducibility

/-- Functorial Pullback of Chromatic Cut Blindness:
    If `f : V → W` is any graph homomorphism (`∀ u v, G.Adj u v → H.Adj (f u) (f v)`) and `G` is
    `t`-cut blind, then `H` is `t`-cut blind! -/
theorem chromatic_cut_blindness_of_hom {V W : Type*} [Fintype V] [Fintype W]
    {G : SimpleGraph V} {H : SimpleGraph W} (f : V → W)
    (hf : ∀ u v : V, G.Adj u v → H.Adj (f u) (f v)) (t : ℕ)
    (hG : ∀ cuts : Fin t → V → Bool, ∃ u v : V, G.Adj u v ∧ ∀ k : Fin t, cuts k u = cuts k v) :
    ∀ cuts : Fin t → W → Bool, ∃ x y : W, H.Adj x y ∧ ∀ k : Fin t, cuts k x = cuts k y := by
  intro cuts
  obtain ⟨u, v, huv, heq⟩ := hG (fun k a => cuts k (f a))
  exact ⟨f u, f v, hf u v huv, heq⟩

/-- Exact Complete-Graph `t`-Cut Blindness Dichotomy:
    The complete graph `⊤ : SimpleGraph (Fin r)` is `t`-cut blind **if and only if** `2 ^ t < r`! -/
theorem clique_chromatic_cut_blindness_iff (r t : ℕ) :
    (∀ cuts : Fin t → Fin r → Bool,
      ∃ u v : Fin r, (⊤ : SimpleGraph (Fin r)).Adj u v ∧ ∀ k : Fin t, cuts k u = cuts k v) ↔
      2 ^ t < r := by
  rw [universal_chromatic_cut_blindness_iff]
  constructor
  · intro hblind
    by_contra hle
    have hr_le : r ≤ 2 ^ t := by omega
    have hcard : Fintype.card (Fin r) ≤ Fintype.card (Fin t → Bool) := by
      simp [Fintype.card_bool, hr_le]
    obtain ⟨c, hc_inj⟩ := Function.Embedding.nonempty_of_card_le hcard
    obtain ⟨u, v, huv, hceq⟩ := hblind c
    exact huv (hc_inj hceq)
  · intro hlt c
    have hcard : Fintype.card (Fin t → Bool) < Fintype.card (Fin r) := by
      simp [Fintype.card_bool, hlt]
    obtain ⟨u, v, huv, hceq⟩ := Fintype.exists_ne_map_eq_of_card_lt c hcard
    exact ⟨u, v, huv, hceq⟩

/-- Foundational Clique-vs-Chromatic Irreducibility Bridge:
    (1) Every graph receiving a homomorphism from `K_{2^t + 1}` is `t`-cut blind;
    (2) Yet `t`-cut blindness is **strictly irreducible** to clique containment: `C_5` is
    triangle-free (`ω(C_5) = 2 ≤ 2^1`, so no homomorphism `K_3 → C_5` exists) while still being `1`-cut blind! -/
theorem clique_hom_sufficient_but_irreducible_to_cut_blindness :
    (∀ {W : Type} [Fintype W] (H : SimpleGraph W) (t : ℕ),
      (∃ f : Fin (2 ^ t + 1) → W, ∀ u v : Fin (2 ^ t + 1), u ≠ v → H.Adj (f u) (f v)) →
        ∀ cuts : Fin t → W → Bool, ∃ x y : W, H.Adj x y ∧ ∀ k : Fin t, cuts k x = cuts k y) ∧
    ((¬ ∃ f : Fin 3 → Fin 5, ∀ u v : Fin 3, u ≠ v → C5Graph.Adj (f u) (f v)) ∧
      (∀ cuts : Fin 1 → Fin 5 → Bool,
        ∃ u v : Fin 5, C5Graph.Adj u v ∧ ∀ k : Fin 1, cuts k u = cuts k v)) := by
  refine ⟨?_, ?_, ?_⟩
  · rintro W _ H t ⟨f, hf⟩
    exact chromatic_cut_blindness_of_hom f hf t
      ((clique_chromatic_cut_blindness_iff (2 ^ t + 1) t).mpr (Nat.lt_succ_self (2 ^ t)))
  · rintro ⟨f, hf⟩
    have h01 : C5Graph.Adj (f 0) (f 1) := hf 0 1 (by decide)
    have h12 : C5Graph.Adj (f 1) (f 2) := hf 1 2 (by decide)
    have h02 : C5Graph.Adj (f 0) (f 2) := hf 0 2 (by decide)
    exact c5_triangle_free (f 0) (f 1) (f 2) ⟨h01, h12, h02⟩
  · intro cuts
    obtain ⟨u, v, hAdj, h0, _⟩ := c5_one_cut_blindness cuts
    exact ⟨u, v, hAdj, fun k => by rw [Fin.eq_zero k]; exact h0⟩

end HomomorphismAndCliqueIrreducibility

end Lane2.ChromaticCutBlindness

#print axioms Lane2.ChromaticCutBlindness.universal_chromatic_cut_blindness_iff
#print axioms Lane2.ChromaticCutBlindness.universal_chromatic_cut_blindness_fin_pow_iff
#print axioms Lane2.ChromaticCutBlindness.obelisk_subgraph_recovery_iff_proper_coloring
#print axioms Lane2.ChromaticCutBlindness.operational_subgraph_blindness_iff
#print axioms Lane2.ChromaticCutBlindness.adaptive_chromatic_cut_blindness
#print axioms Lane2.ChromaticCutBlindness.vertex_critical_min_degree
#print axioms Lane2.ChromaticCutBlindness.min_degree_sum_lower_bound
#print axioms Lane2.ChromaticCutBlindness.c5_triangle_free
#print axioms Lane2.ChromaticCutBlindness.c5_three_colorable
#print axioms Lane2.ChromaticCutBlindness.c5_no_two_coloring
#print axioms Lane2.ChromaticCutBlindness.c5_one_cut_blindness
#print axioms Lane2.ChromaticCutBlindness.k5_two_cut_parity_collision_from_universal
#print axioms Lane2.ChromaticCutBlindness.balancedCuts11_card
#print axioms Lane2.ChromaticCutBlindness.obelisk_unit_multiplicity_agreement_partition
#print axioms Lane2.ChromaticCutBlindness.thirteen_rows_rank3_deficit
#print axioms Lane2.ChromaticCutBlindness.fourteen_row_all_ranks_lower_bound
#print axioms Lane2.ChromaticCutBlindness.xorReachable_insert_iff
#print axioms Lane2.ChromaticCutBlindness.seventy_six_check_quartet_vs_triangle
#print axioms Lane2.ChromaticCutBlindness.adaptive_linked_reading_population_blindness
#print axioms Lane2.ChromaticCutBlindness.decodeSubgraphComputable_left_inverse
#print axioms Lane2.ChromaticCutBlindness.undirectedEdgeCount_toggleEdge_mod_two
#print axioms Lane2.ChromaticCutBlindness.population_even_odd_fiber_bijection
#print axioms Lane2.ChromaticCutBlindness.petersen_triangle_free
#print axioms Lane2.ChromaticCutBlindness.petersen_three_colorable
#print axioms Lane2.ChromaticCutBlindness.grotzsch_triangle_free
#print axioms Lane2.ChromaticCutBlindness.grotzsch_two_cuts_separate_all_edges
#print axioms Lane2.ChromaticCutBlindness.grotzsch_two_cut_computable_recovery
#print axioms Lane2.ChromaticCutBlindness.fourteen_row_bound_sharp_inhabitant
#print axioms Lane2.ChromaticCutBlindness.exists_cut_separating_two_edges
#print axioms Lane2.ChromaticCutBlindness.no_all_cut_trade_of_card_le_three
#print axioms Lane2.ChromaticCutBlindness.triangle_trade_four_row_attains
#print axioms Lane2.ChromaticCutBlindness.checkerboard_of_zero_codim1_marginals
#print axioms Lane2.ChromaticCutBlindness.population_submarginal_support_lower_bound
#print axioms Lane2.ChromaticCutBlindness.sparse_population_identifiable_of_lt_half_cube
#print axioms Lane2.ChromaticCutBlindness.checkerboard_laws_attain_half_cube_threshold
#print axioms Lane2.ChromaticCutBlindness.obelisk_continuation_cut_edge_memory_bridge
#print axioms Lane2.ChromaticCutBlindness.disjoint_prob_collision_of_notMem_span
#print axioms Lane2.ChromaticCutBlindness.universal_population_tomography_iff
#print axioms Lane2.ChromaticCutBlindness.k8_star_flip_separates_triangles_and_matchings
#print axioms Lane2.ChromaticCutBlindness.linear_error_correction_distance_iff
#print axioms Lane2.ChromaticCutBlindness.walsh_primal_syndrome_weight_identity
#print axioms Lane2.ChromaticCutBlindness.k8_disjoint_triangles_at_most_eight_and_75_panel_law
#print axioms Lane2.ChromaticCutBlindness.walshChar_xorVec_left
#print axioms Lane2.ChromaticCutBlindness.walshChar_sum_eq_zero_of_ne_zero
#print axioms Lane2.ChromaticCutBlindness.linked_reading_missing_frequency_half_cube_collision
#print axioms Lane2.ChromaticCutBlindness.seven_quartet_28_parent_parity_threshold
#print axioms Lane2.ChromaticCutBlindness.minorityList_length_le_half
#print axioms Lane2.ChromaticCutBlindness.decodeMinoritySwitch_left_inverse
#print axioms Lane2.ChromaticCutBlindness.postBackup_unlike_switch_capacity_iff
#print axioms Lane2.ChromaticCutBlindness.hammingBall_card_one
#print axioms Lane2.ChromaticCutBlindness.linear_code_hamming_sphere_packing_bound
#print axioms Lane2.ChromaticCutBlindness.single_edge_error_correction_check_lower_bound
#print axioms Lane2.ChromaticCutBlindness.chromatic_cut_blindness_of_hom
#print axioms Lane2.ChromaticCutBlindness.clique_chromatic_cut_blindness_iff
#print axioms Lane2.ChromaticCutBlindness.clique_hom_sufficient_but_irreducible_to_cut_blindness
