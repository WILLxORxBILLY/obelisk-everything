import Mathlib.Tactic
import Mathlib.Data.ZMod.Basic
import DynamicPortMediatedWitnessing
import NoisyUseSynthesisAndImpurityBounds
import StatefulApprovalAutomaton
import ObeliskAlgorithmForcedSynthesis

set_option autoImplicit false

namespace Lane3.ObeliskFrontier

/-!
# Breakthrough 8 (Wave 4): Obelisk `#SAT` Probe Duality, Symplectic Transvection Recovery, Rational Kramers-Wannier Shadow Blindness, Polarized Ring Winding, & Mixed-Rectangle Obstructions

Kernelizes five deep Wave-4 cross-engine discoveries uncovered by forcibly driving `obelisk-local`'s
`probe_sat` (`duality.py:as_relation`), `charges` (`charges.py`), `finite_model` (`model.py`),
`quantum_ising` (`stochastic_kw.py`), `quantum_polarity` (`topological_polarity.py`), and
`witness_observation` (`observe.py`) alongside `obelisk-core` Steps 30–34:

1. **Exact `#SAT` ↔ Obelisk Minimum-Probe Repair Duality (`obelisk_probe_sat_cnf_minimum_repair_duality`):**
   Formalizes Obelisk's `as_relation` reduction from any `n`-variable CNF `Φ` (`m` clauses) to a
   `2(n + m)`-row Use-Synthesis recovery instance over `2n` literal probes. Proves for **all** `n` and `Φ`:
   - Every resolving probe mask has cost `≥ n`,
   - Cost-`n` resolving probe masks stand in **exact bijection** with satisfying truth assignments of `Φ`
     (`Fintype.card` of cost-`n` resolving masks equals exact `#SAT(Φ)`),
   - Hence Obelisk minimum repair cost equals `n` iff `Φ` is satisfiable (and is strictly `> n` iff `Φ`
     is unsatisfiable), verified concretely on `[[1,2,3],[-1,-2,3]]` (`#SAT = 6`) and UNSAT 2-CNF (`3 > 2`).
2. **Symplectic `𝔽₂` Transvection Dynamics & All-Horizon Charge Recovery
   (`symplectic_f2_transvection_all_horizon_charge_recovery`):**
   For **any** dimension `m : ℕ` and **any** symmetric zero-diagonal comparison matrix `B` over `ZMod 2`,
   proves that every transvection `T_v(x) = x + ⟨v, x⟩_B v` is an `𝔽₂`-linear symplectic involution
   preserving `⟨·, ·⟩_B` and fixing `Rad(B)` pointwise; hence **any** multi-step transvection word `ws`
   of arbitrary length has exact inverse `ws.reverse` and admits lossless initial charge recovery from
   transported post-evolution boundary probes (contrasted against the 2-bit silent subspace `span{1010, 0101}`
   under restricted 2-port probes on the 4-port symplectic frame).
3. **Exact Rational 2-Site Kramers-Wannier Defect vs Rank-1 Stochastic Shadow
   (`rational_two_site_kramers_wannier_defect_vs_rank_one_shadow`):**
   Kernelizes `stochastic_kw.kramers_wannier(2)` over exact `ℚ`: every entry of `kwDefect2` has
   `(kwDefect2 i j)^2 = 1/4` (rank-1 uniform doubly-stochastic shadow), yet `kwDefect2` itself has
   exact rank `2`, annihilates iff `v` lies in the `ℤ₂`-odd sector (`v (flipIdx j) = -v j`), satisfies
   `Dᵀ D = I₄ + η₂` and `D² = (I₄ + η₂) T₂`, intertwines `X₀ + X₁` with `2(Z₀ Z₁)`, and commutes
   identically with the periodic critical Ising Hamiltonian `[H_crit, D] = 0`.
4. **Universal `(m + 1)`-Sector Ring Overlap-Gram Blindness & 3-Sector Flux Winding Separation
   (`polarized_ring_gram_blindness_and_flux_winding`):**
   Proves over **any** commutative ring `R` and **any** sector count `m + 1` that the three polarized ring
   bridges `B_0 = v I + u U`, `B_+ = u I + v U`, and `B_- = u I + v Uᵀ` share the **exact same overlap
   Gram matrix** `Bᵀ B = (u² + v²) I + u v (U + Uᵀ)`, while on the 3-sector triangle ring for all
   `0 < u < v` in `ℚ`, flux threading across `(2, 0)` yields Laurent determinants `v³ + u³ z`,
   `u³ + v³ z`, and `u³ + v³ z⁻¹`, opposite half-flux (`z = -1`) signs, and companion-root inside-unit-disk
   winding counts `(0, +1, -1)`.
5. **Obelisk Mixed-Rectangle Detector Characterization & `Approval` Double Impossibility
   (`obelisk_mixed_rectangle_characterization_and_approval_obstruction`):**
   Proves the exact 3-way equivalence between XOR-affine separability `F(x, y) = f(x) ⊕ g(y)`, vanishing
   of all `2 × 2` mixed-rectangle parities, and `observe.obstruction`'s anchored basepoint scan; then
   certifies explicit mixed-rectangle obstructions on `Comp10.Approval` single-step authorization ruling
   out **both** XOR-affine factorization and any 1D additive rational threshold scoring `θ ≤ s(st) + e(ev)`.
-/

/-! ## Section 1: Exact `#SAT` ↔ Obelisk Minimum-Probe Repair Duality (`duality.py:as_relation`) -/

/-- A signed literal `(varIdx, polarity)` over `n` Boolean variables (`true` = positive, `false` = negated). -/
abbrev Literal (n : ℕ) := Fin n × Bool

/-- A clause is a list of signed literals; a CNF formula is a list of clauses. -/
abbrev Clause (n : ℕ) := List (Literal n)
abbrev CNF (n : ℕ) := List (Clause n)

/-- Truth value of literal `(i, pol)` under assignment `σ : Fin n → Bool`. -/
def evalLit {n : ℕ} (σ : Fin n → Bool) (lit : Literal n) : Bool :=
  σ lit.1 == lit.2

/-- Truth value of a clause under `σ`. -/
def evalClause {n : ℕ} (σ : Fin n → Bool) (cl : Clause n) : Bool :=
  cl.any (evalLit σ)

/-- Truth value of a CNF formula `Φ` under `σ`. -/
def evalCNF {n : ℕ} (σ : Fin n → Bool) (Φ : CNF n) : Bool :=
  Φ.all (evalClause σ)

/-- Canonical bijection `(Fin n × Bool) → Fin (2 * n)` (`(i, false) ↦ 2i`, `(i, true) ↦ 2i + 1`),
    matching `duality.py:clause_masks`. -/
def litToProbeIdx {n : ℕ} (i : Fin n) (pol : Bool) : Fin (2 * n) :=
  ⟨2 * i.val + pol.toNat, by
    have hi : i.val < n := i.isLt
    cases pol <;> dsimp <;> omega⟩

/-- Inverse `(Fin (2 * n)) → (Fin n × Bool)`. -/
def probeIdxToLit {n : ℕ} (k : Fin (2 * n)) : Fin n × Bool :=
  (⟨k.val / 2, by omega⟩, k.val % 2 == 1)

private lemma probeIdxToLit_litToProbeIdx {n : ℕ} (p : Fin n × Bool) :
    probeIdxToLit (litToProbeIdx p.1 p.2) = p := by
  rcases p with ⟨⟨i, hi⟩, b⟩
  cases b
  · apply Prod.ext
    · apply Fin.ext; dsimp [litToProbeIdx, probeIdxToLit]; omega
    · dsimp [litToProbeIdx, probeIdxToLit]; apply decide_eq_false; omega
  · apply Prod.ext
    · apply Fin.ext; dsimp [litToProbeIdx, probeIdxToLit]; omega
    · dsimp [litToProbeIdx, probeIdxToLit]; apply decide_eq_true; omega

private lemma litToProbeIdx_probeIdxToLit {n : ℕ} (k : Fin (2 * n)) :
    litToProbeIdx (probeIdxToLit k).1 (probeIdxToLit k).2 = k := by
  rcases k with ⟨k, hk⟩
  apply Fin.ext
  dsimp [probeIdxToLit, litToProbeIdx]
  by_cases hodd : k % 2 = 1
  · have hb : (k % 2 == 1) = true := decide_eq_true hodd
    rw [hb]
    dsimp
    omega
  · have hb : (k % 2 == 1) = false := decide_eq_false hodd
    rw [hb]
    dsimp
    omega

/-- Equivalence `(Fin n × Bool) ≃ Fin (2 * n)` partitioning the `2n` literal probes into `n` pairs. -/
def litProbeEquiv (n : ℕ) : (Fin n × Bool) ≃ Fin (2 * n) where
  toFun p := litToProbeIdx p.1 p.2
  invFun := probeIdxToLit
  left_inv := probeIdxToLit_litToProbeIdx
  right_inv := litToProbeIdx_probeIdxToLit

private lemma maskCost_eq_sum {M : ℕ} (mask : Fin M → Bool) :
    ObeliskAlgorithm.maskCost M mask = ∑ k : Fin M, (mask k).toNat := by
  induction M with
  | zero =>
    simp [ObeliskAlgorithm.maskCost]
  | succ M ih =>
    rw [ObeliskAlgorithm.maskCost, Fin.sum_univ_succ]
    congr 1
    exact ih (fun i => mask i.succ)

private lemma maskCost_two_mul {n : ℕ} (mask : Fin (2 * n) → Bool) :
    ObeliskAlgorithm.maskCost (2 * n) mask =
      ∑ i : Fin n, ((mask (litToProbeIdx i false)).toNat + (mask (litToProbeIdx i true)).toNat) := by
  rw [maskCost_eq_sum]
  rw [← Equiv.sum_comp (litProbeEquiv n) (fun k => (mask k).toNat)]
  rw [Fintype.sum_prod_type]
  refine Finset.sum_congr rfl ?_
  intro i _
  rw [Fintype.sum_bool]
  dsimp [litProbeEquiv]
  omega

/-- Whether probe `k : Fin (2 * n)` belongs to the `r`-th hyperedge of `duality.py:clause_masks`:
    - for `r < n`: the `r`-th variable-totality pair `{2r, 2r + 1}`,
    - for `r = n + c`: the `c`-th clause's literal set. -/
def cnfEdgeHas {n : ℕ} (Φ : CNF n) (r : Fin (n + Φ.length)) (k : Fin (2 * n)) : Bool :=
  if h : r.val < n then
    decide ((probeIdxToLit k).1 = ⟨r.val, h⟩)
  else
    let cl := Φ.get ⟨r.val - n, by omega⟩
    cl.any (fun lit => decide (litToProbeIdx lit.1 lit.2 = k))

/-- Obelisk `duality.py:as_relation` baseline record on `2 * (n + Φ.length)` rows:
    rows `2r` and `2r + 1` share baseline record `r`. -/
def cnfRelRecord {n : ℕ} (Φ : CNF n) (row : Fin (2 * (n + Φ.length))) : Fin (n + Φ.length) :=
  ⟨row.val / 2, by omega⟩

/-- Obelisk `duality.py:as_relation` target bit: row `2r` has target `false`, row `2r + 1` has `true`. -/
def cnfRelTarget {n : ℕ} (Φ : CNF n) (row : Fin (2 * (n + Φ.length))) : Bool :=
  row.val % 2 == 1

/-- Obelisk `duality.py:as_relation` candidate probe `k : Fin (2 * n)`:
    fires `true` on odd row `2r + 1` iff literal `k` belongs to hyperedge `r`. -/
def cnfRelProbes {n : ℕ} (Φ : CNF n) (k : Fin (2 * n)) (row : Fin (2 * (n + Φ.length))) : Bool :=
  cnfRelTarget Φ row && cnfEdgeHas Φ (cnfRelRecord Φ row) k

/-- Probe mask `Fin (2 * n) → Bool` encoding a truth assignment `σ : Fin n → Bool`
    by selecting exact one literal `(i, σ i)` per variable `i`. -/
def assignToMask {n : ℕ} (σ : Fin n → Bool) : Fin (2 * n) → Bool :=
  fun k => (probeIdxToLit k).2 == σ (probeIdxToLit k).1

private lemma assignToMask_lit {n : ℕ} (σ : Fin n → Bool) (i : Fin n) (pol : Bool) :
    assignToMask σ (litToProbeIdx i pol) = (pol == σ i) := by
  unfold assignToMask
  have h := probeIdxToLit_litToProbeIdx (i, pol)
  rw [h]

private lemma assignToMask_cost {n : ℕ} (σ : Fin n → Bool) :
    ObeliskAlgorithm.maskCost (2 * n) (assignToMask σ) = n := by
  rw [maskCost_two_mul]
  have hterm : ∀ i : Fin n,
      ((assignToMask σ (litToProbeIdx i false)).toNat +
       (assignToMask σ (litToProbeIdx i true)).toNat) = 1 := by
    intro i
    rw [assignToMask_lit, assignToMask_lit]
    cases σ i <;> rfl
  simp [hterm]

/-- Exact characterization of resolving masks for `duality.py:as_relation`:
    `mask` resolves `(cnfRelRecord Φ, cnfRelTarget Φ)` iff `mask` selects at least one literal
    from every hyperedge `r : Fin (n + Φ.length)` (every variable pair and every clause). -/
lemma cnfRel_maskResolves_iff {n : ℕ} (Φ : CNF n) (mask : Fin (2 * n) → Bool) :
    ObeliskAlgorithm.maskResolves (cnfRelRecord Φ) (cnfRelTarget Φ) (cnfRelProbes Φ) mask = true ↔
      ∀ r : Fin (n + Φ.length), ∃ k : Fin (2 * n), mask k = true ∧ cnfEdgeHas Φ r k = true := by
  unfold ObeliskAlgorithm.maskResolves
  simp only [ObeliskAlgorithm.allFin_iff]
  constructor
  · intro hall r
    let row0 : Fin (2 * (n + Φ.length)) := ⟨2 * r.val, by omega⟩
    let row1 : Fin (2 * (n + Φ.length)) := ⟨2 * r.val + 1, by omega⟩
    have hpair := hall row0 row1
    have hrec : cnfRelRecord Φ row0 = cnfRelRecord Φ row1 := by
      apply Fin.ext; dsimp [cnfRelRecord, row0, row1]; omega
    have hr0 : cnfRelRecord Φ row0 = r := by
      apply Fin.ext; dsimp [cnfRelRecord, row0]; omega
    have ht0 : cnfRelTarget Φ row0 = false := by
      unfold cnfRelTarget; apply decide_eq_false; dsimp [row0]; omega
    have ht1 : cnfRelTarget Φ row1 = true := by
      unfold cnfRelTarget; apply decide_eq_true; dsimp [row1]; omega
    have hne : decide (cnfRelTarget Φ row0 = cnfRelTarget Φ row1) = false := by
      rw [ht0, ht1]; rfl
    have heq : decide (cnfRelRecord Φ row0 = cnfRelRecord Φ row1) = true := decide_eq_true hrec
    rw [heq, hne] at hpair
    simp only [Bool.not_true, Bool.false_or, Bool.or_false, Bool.not_eq_true'] at hpair
    unfold ObeliskAlgorithm.maskAgrees at hpair
    by_contra hnone
    have hagr : ObeliskAlgorithm.allFin (2 * n) (fun k =>
        !(mask k) || decide (cnfRelProbes Φ k row0 = cnfRelProbes Φ k row1)) = true := by
      rw [ObeliskAlgorithm.allFin_iff]
      intro k
      cases hmk : mask k
      · simp
      · have hedge : cnfEdgeHas Φ r k = false := by
          cases hh : cnfEdgeHas Φ r k
          · rfl
          · exact False.elim (hnone ⟨k, hmk, hh⟩)
        simp only [Bool.not_true, Bool.false_or, decide_eq_true_eq]
        unfold cnfRelProbes
        rw [ht0, ht1, ← hrec, hr0, hedge]
        rfl
    rw [hagr] at hpair
    exact Bool.noConfusion hpair
  · intro hhit x y
    by_cases hrec : cnfRelRecord Φ x = cnfRelRecord Φ y
    · by_cases htar : cnfRelTarget Φ x = cnfRelTarget Φ y
      · simp [htar]
      · rcases hhit (cnfRelRecord Φ x) with ⟨k, hmk, hedge⟩
        have hdis : ObeliskAlgorithm.maskAgrees (cnfRelProbes Φ) mask x y = false := by
          unfold ObeliskAlgorithm.maskAgrees
          cases hagr : ObeliskAlgorithm.allFin (2 * n) (fun j =>
              !(mask j) || decide (cnfRelProbes Φ j x = cnfRelProbes Φ j y))
          · rfl
          · rw [ObeliskAlgorithm.allFin_iff] at hagr
            have hk := hagr k
            rw [hmk] at hk
            simp only [Bool.not_true, Bool.false_or, decide_eq_true_eq] at hk
            unfold cnfRelProbes at hk
            rw [← hrec, hedge, Bool.and_true, Bool.and_true] at hk
            exact False.elim (htar hk)
        simp [hdis]
    · have hne : decide (cnfRelRecord Φ x = cnfRelRecord Φ y) = false := decide_eq_false hrec
      simp [hne]

private lemma list_any_iff_exists {α : Type*} (l : List α) (p : α → Bool) :
    l.any p = true ↔ ∃ a ∈ l, p a = true := by
  induction l with
  | nil => simp
  | cons hd tl ih =>
    simp only [List.any_cons, Bool.or_eq_true, ih, List.mem_cons]
    constructor
    · rintro (h | ⟨a, ha, hpa⟩)
      · exact ⟨hd, Or.inl rfl, h⟩
      · exact ⟨a, Or.inr ha, hpa⟩
    · rintro ⟨a, rfl | ha, hpa⟩
      · exact Or.inl hpa
      · exact Or.inr ⟨a, ha, hpa⟩

private lemma list_all_iff_forall_fin {α : Type*} (l : List α) (p : α → Bool) :
    l.all p = true ↔ ∀ c : Fin l.length, p (l.get c) = true := by
  induction l with
  | nil =>
    exact ⟨fun _ c => Fin.elim0 c, fun _ => rfl⟩
  | cons hd tl ih =>
    simp only [List.all_cons, Bool.and_eq_true, ih]
    constructor
    · rintro ⟨h0, htl⟩ ⟨k, hk⟩
      cases k with
      | zero => exact h0
      | succ m => exact htl ⟨m, Nat.lt_of_succ_lt_succ hk⟩
    · intro hall
      exact ⟨hall ⟨0, Nat.zero_lt_succ _⟩, fun c => hall ⟨c.1 + 1, Nat.succ_lt_succ c.2⟩⟩

private lemma mask_resolves_cost_ge {n : ℕ} (Φ : CNF n) (mask : Fin (2 * n) → Bool)
    (hres : ObeliskAlgorithm.maskResolves (cnfRelRecord Φ) (cnfRelTarget Φ) (cnfRelProbes Φ) mask = true) :
    n ≤ ObeliskAlgorithm.maskCost (2 * n) mask ∧
    ∀ i : Fin n, 1 ≤ (mask (litToProbeIdx i false)).toNat + (mask (litToProbeIdx i true)).toNat := by
  rw [cnfRel_maskResolves_iff] at hres
  have hpair : ∀ i : Fin n,
      1 ≤ (mask (litToProbeIdx i false)).toNat + (mask (litToProbeIdx i true)).toNat := by
    intro i
    rcases hres ⟨i.val, by omega⟩ with ⟨k, hmk, hedge⟩
    unfold cnfEdgeHas at hedge
    split at hedge
    · next hlt =>
      rw [decide_eq_true_eq] at hedge
      have hk : k = litToProbeIdx i (probeIdxToLit k).2 := by
        have h1 := litToProbeIdx_probeIdxToLit k
        have hi : (probeIdxToLit k).1 = i := hedge
        rw [hi] at h1
        exact h1.symm
      rw [hk] at hmk
      cases hb : (probeIdxToLit k).2
      · rw [hb] at hmk; simp [hmk]
      · rw [hb] at hmk; simp [hmk]
    · next hnlt =>
      exact False.elim (hnlt i.isLt)
  refine ⟨?_, hpair⟩
  rw [maskCost_two_mul]
  calc n = ∑ _i : Fin n, 1 := by simp
    _ ≤ ∑ i : Fin n, ((mask (litToProbeIdx i false)).toNat + (mask (litToProbeIdx i true)).toNat) :=
      Finset.sum_le_sum (fun i _ => hpair i)

private lemma cost_n_resolves_iff_assign {n : ℕ} (Φ : CNF n) (mask : Fin (2 * n) → Bool) :
    (ObeliskAlgorithm.maskCost (2 * n) mask = n ∧
     ObeliskAlgorithm.maskResolves (cnfRelRecord Φ) (cnfRelTarget Φ) (cnfRelProbes Φ) mask = true) ↔
      (∃ σ : Fin n → Bool, mask = assignToMask σ ∧ evalCNF σ Φ = true) := by
  constructor
  · rintro ⟨hcost, hres⟩
    have ⟨_, hpair⟩ := mask_resolves_cost_ge Φ mask hres
    have hexact : ∀ i : Fin n,
        (mask (litToProbeIdx i false)).toNat + (mask (litToProbeIdx i true)).toNat = 1 := by
      have hsum : ∑ i : Fin n, ((mask (litToProbeIdx i false)).toNat + (mask (litToProbeIdx i true)).toNat) =
          ∑ _i : Fin n, 1 := by
        rw [← maskCost_two_mul, hcost]
        simp
      have hall := (Finset.sum_eq_sum_iff_of_le (by intro i _; exact hpair i)).mp hsum.symm
      intro i
      exact (hall i (Finset.mem_univ i)).symm
    let σ : Fin n → Bool := fun i => mask (litToProbeIdx i true)
    have hmask : mask = assignToMask σ := by
      funext k
      have hk := (litToProbeIdx_probeIdxToLit k).symm
      rw [hk, assignToMask_lit]
      let i := (probeIdxToLit k).1
      have hi := hexact i
      cases hb : (probeIdxToLit k).2
      · dsimp [σ]
        revert hi
        generalize mask (litToProbeIdx i false) = b0, mask (litToProbeIdx i true) = b1
        cases b0 <;> cases b1 <;> decide
      · dsimp [σ]
        generalize mask (litToProbeIdx i true) = b1
        cases b1 <;> rfl
    refine ⟨σ, hmask, ?_⟩
    rw [cnfRel_maskResolves_iff] at hres
    unfold evalCNF
    rw [list_all_iff_forall_fin]
    intro c
    rcases hres ⟨n + c.val, by omega⟩ with ⟨k, hmk, hedge⟩
    unfold cnfEdgeHas at hedge
    split at hedge
    · next hlt => dsimp at hlt; omega
    · next _ =>
      have hc : (⟨n + c.val - n, by omega⟩ : Fin Φ.length) = c := by
        apply Fin.ext; dsimp; omega
      rw [hc] at hedge
      rw [list_any_iff_exists] at hedge
      rcases hedge with ⟨lit, hmem, hlitk⟩
      rw [decide_eq_true_eq] at hlitk
      rw [← hlitk, hmask, assignToMask_lit] at hmk
      unfold evalClause
      rw [list_any_iff_exists]
      refine ⟨lit, hmem, ?_⟩
      unfold evalLit
      exact beq_iff_eq.mpr (beq_iff_eq.mp hmk).symm
  · rintro ⟨σ, rfl, hsat⟩
    refine ⟨assignToMask_cost σ, ?_⟩
    rw [cnfRel_maskResolves_iff]
    intro r
    by_cases hlt : r.val < n
    · let i : Fin n := ⟨r.val, hlt⟩
      refine ⟨litToProbeIdx i (σ i), ?_, ?_⟩
      · rw [assignToMask_lit]; simp
      · unfold cnfEdgeHas
        split
        · next _ =>
          rw [decide_eq_true_eq]
          have hp := probeIdxToLit_litToProbeIdx (i, σ i)
          rw [hp]
        · next hnlt => exact False.elim (hnlt hlt)
    · let c : Fin Φ.length := ⟨r.val - n, by omega⟩
      unfold evalCNF at hsat
      rw [list_all_iff_forall_fin] at hsat
      have hcl := hsat c
      unfold evalClause at hcl
      rw [list_any_iff_exists] at hcl
      rcases hcl with ⟨lit, hmem, hlit⟩
      refine ⟨litToProbeIdx lit.1 lit.2, ?_, ?_⟩
      · rw [assignToMask_lit]
        unfold evalLit at hlit
        exact beq_iff_eq.mpr (beq_iff_eq.mp hlit).symm
      · unfold cnfEdgeHas
        split
        · next hlt' => exact False.elim (hlt hlt')
        · next _ =>
          rw [list_any_iff_exists]
          exact ⟨lit, hmem, decide_eq_true rfl⟩

/-- Concrete 3-CNF `[[1, 2, 3], [-1, -2, 3]]` from `obelisk-core` Steps 29–30 and `probe_sat` (`#SAT = 6`). -/
def wave4Sat3CNF : CNF 3 :=
  [[(0, true), (1, true), (2, true)], [(0, false), (1, false), (2, true)]]

/-- Concrete complete UNSAT 2-CNF `[[1, 2], [1, -2], [-1, 2], [-1, -2]]` (`#SAT = 0`, min probes `= 3 > 2`). -/
def wave4Unsat2CNF : CNF 2 :=
  [[(0, true), (1, true)], [(0, true), (1, false)], [(0, false), (1, true)], [(0, false), (1, false)]]

/-- **Wave-4 Theorem 1 — Exact `#SAT` ↔ Obelisk Minimum-Probe Repair Duality (`duality.py` & `probe_sat`)**:
    For **every** `n : ℕ` and **every** `n`-variable CNF formula `Φ : CNF n`:
    1. **Universal `n`-Probe Lower Bound:** Every probe mask resolving `(cnfRelRecord Φ, cnfRelTarget Φ)`
       uses at least `n` literal probes (`n ≤ maskCost (2 * n) mask`).
    2. **Exact `#SAT` Counting Bijection:** The map `σ ↦ assignToMask σ` is a bijection from satisfying
       assignments `{σ : Fin n → Bool // evalCNF σ Φ = true}` onto cost-`n` resolving Obelisk probe masks,
       so their cardinalities coincide identically (`#opt_n(Φ) = #SAT(Φ)`).
    3. **Satisfiability ↔ Threshold `n`:** A resolving mask of cost `n` exists iff `Φ` is satisfiable;
       when `Φ` is unsatisfiable, **every** resolving probe mask has strictly greater cost `n + 1 ≤ cost`.
    4. **Concrete Receipts Match:** `wave4Sat3CNF` has exact `#SAT = 6` cost-3 resolving masks, whereas
       `wave4Unsat2CNF` has `#SAT = 0` and admits a cost-3 (`3 > 2`) resolving mask while every mask
       of cost `≤ 2` fails. -/
theorem obelisk_probe_sat_cnf_minimum_repair_duality :
    (∀ {n : ℕ} (Φ : CNF n) (mask : Fin (2 * n) → Bool),
      ObeliskAlgorithm.maskResolves (cnfRelRecord Φ) (cnfRelTarget Φ) (cnfRelProbes Φ) mask = true →
      n ≤ ObeliskAlgorithm.maskCost (2 * n) mask) ∧
    (∀ {n : ℕ} (Φ : CNF n),
      Fintype.card {σ : Fin n → Bool // evalCNF σ Φ = true} =
      Fintype.card {mask : Fin (2 * n) → Bool //
        ObeliskAlgorithm.maskCost (2 * n) mask = n ∧
        ObeliskAlgorithm.maskResolves (cnfRelRecord Φ) (cnfRelTarget Φ) (cnfRelProbes Φ) mask = true}) ∧
    (∀ {n : ℕ} (Φ : CNF n),
      (¬ ∃ σ : Fin n → Bool, evalCNF σ Φ = true) ↔
        ∀ mask : Fin (2 * n) → Bool,
          ObeliskAlgorithm.maskResolves (cnfRelRecord Φ) (cnfRelTarget Φ) (cnfRelProbes Φ) mask = true →
          n + 1 ≤ ObeliskAlgorithm.maskCost (2 * n) mask) ∧
    (Fintype.card {σ : Fin 3 → Bool // evalCNF σ wave4Sat3CNF = true} = 6 ∧
     Fintype.card {σ : Fin 2 → Bool // evalCNF σ wave4Unsat2CNF = true} = 0 ∧
     ∃ m3 : Fin 4 → Bool,
       ObeliskAlgorithm.maskCost 4 m3 = 3 ∧
       ObeliskAlgorithm.maskResolves (cnfRelRecord wave4Unsat2CNF) (cnfRelTarget wave4Unsat2CNF)
         (cnfRelProbes wave4Unsat2CNF) m3 = true) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro n Φ mask hres
    exact (mask_resolves_cost_ge Φ mask hres).1
  · intro n Φ
    have hinj : ∀ σ₁ σ₂ : Fin n → Bool, assignToMask σ₁ = assignToMask σ₂ → σ₁ = σ₂ := by
      intro σ₁ σ₂ heq
      funext i
      have hi := congrFun heq (litToProbeIdx i true)
      rw [assignToMask_lit, assignToMask_lit] at hi
      cases h1 : σ₁ i <;> cases h2 : σ₂ i <;> simp [h1, h2] at hi ⊢
    refine Fintype.card_of_bijective (f := fun s =>
      ⟨assignToMask s.1, (cost_n_resolves_iff_assign Φ (assignToMask s.1)).mpr ⟨s.1, rfl, s.2⟩⟩) ⟨?_, ?_⟩
    · intro s₁ s₂ h
      apply Subtype.ext
      exact hinj s₁.1 s₂.1 (congrArg Subtype.val h)
    · rintro ⟨mask, hprop⟩
      rcases (cost_n_resolves_iff_assign Φ mask).mp hprop with ⟨σ, rfl, hsat⟩
      exact ⟨⟨σ, hsat⟩, rfl⟩
  · intro n Φ
    constructor
    · intro hunsat mask hres
      have hge := (mask_resolves_cost_ge Φ mask hres).1
      by_cases heq : ObeliskAlgorithm.maskCost (2 * n) mask = n
      · rcases (cost_n_resolves_iff_assign Φ mask).mp ⟨heq, hres⟩ with ⟨σ, _, hsat⟩
        exact False.elim (hunsat ⟨σ, hsat⟩)
      · omega
    · intro hgt ⟨σ, hsat⟩
      have ⟨hcost, hres⟩ := (cost_n_resolves_iff_assign Φ (assignToMask σ)).mpr ⟨σ, rfl, hsat⟩
      have hge := hgt (assignToMask σ) hres
      omega
  · refine ⟨by decide, by decide, ⟨![true, true, true, false], by decide, by decide⟩⟩

/-! ## Section 2: Symplectic `𝔽₂` Transvection Dynamics & All-Horizon Charge Recovery (`charges.py`) -/

/-- Bilinear comparison pairing over `𝔽₂ = ZMod 2` associated with `B : Fin m → Fin m → ZMod 2`. -/
def sympForm {m : ℕ} (B : Fin m → Fin m → ZMod 2) (u v : Fin m → ZMod 2) : ZMod 2 :=
  ∑ i : Fin m, ∑ j : Fin m, u i * B i j * v j

/-- Radical of `B`: vectors orthogonal to all `y` under `sympForm B`. -/
def inRadical {m : ℕ} (B : Fin m → Fin m → ZMod 2) (r : Fin m → ZMod 2) : Prop :=
  ∀ y : Fin m → ZMod 2, sympForm B r y = 0

/-- Single-step symplectic transvection `T_v(x) = x + ⟨v, x⟩_B v` (`charges.py:114`). -/
def transvect {m : ℕ} (B : Fin m → Fin m → ZMod 2) (v x : Fin m → ZMod 2) : Fin m → ZMod 2 :=
  fun i => x i + sympForm B v x * v i

/-- Multi-step transvection word evolution left-to-right (`charges.py:124–129`). -/
def transvectWord {m : ℕ} (B : Fin m → Fin m → ZMod 2) :
    List (Fin m → ZMod 2) → (Fin m → ZMod 2) → (Fin m → ZMod 2)
  | [], x => x
  | v :: ws, x => transvectWord B ws (transvect B v x)

private lemma zmod2_add_self (a : ZMod 2) : a + a = 0 := by
  fin_cases a <;> decide

private lemma sympForm_add_left {m : ℕ} (B : Fin m → Fin m → ZMod 2) (u₁ u₂ v : Fin m → ZMod 2) :
    sympForm B (u₁ + u₂) v = sympForm B u₁ v + sympForm B u₂ v := by
  unfold sympForm
  rw [← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl ?_
  intro i _
  rw [← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl ?_
  intro j _
  dsimp
  ring

private lemma sympForm_add_right {m : ℕ} (B : Fin m → Fin m → ZMod 2) (u v₁ v₂ : Fin m → ZMod 2) :
    sympForm B u (v₁ + v₂) = sympForm B u v₁ + sympForm B u v₂ := by
  unfold sympForm
  rw [← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl ?_
  intro i _
  rw [← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl ?_
  intro j _
  dsimp
  ring

private lemma sympForm_smul_left {m : ℕ} (B : Fin m → Fin m → ZMod 2) (c : ZMod 2) (u v : Fin m → ZMod 2) :
    sympForm B (fun i => c * u i) v = c * sympForm B u v := by
  unfold sympForm
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl ?_
  intro i _
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl ?_
  intro j _
  ring

private lemma sympForm_smul_right {m : ℕ} (B : Fin m → Fin m → ZMod 2) (c : ZMod 2) (u v : Fin m → ZMod 2) :
    sympForm B u (fun i => c * v i) = c * sympForm B u v := by
  unfold sympForm
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl ?_
  intro i _
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl ?_
  intro j _
  ring

private lemma sympForm_symm {m : ℕ} (B : Fin m → Fin m → ZMod 2)
    (hSymm : ∀ i j : Fin m, B i j = B j i) (u v : Fin m → ZMod 2) :
    sympForm B u v = sympForm B v u := by
  unfold sympForm
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl ?_
  intro j _
  refine Finset.sum_congr rfl ?_
  intro i _
  rw [hSymm i j]
  ring

private lemma sympForm_self_zero {m : ℕ} (B : Fin m → Fin m → ZMod 2)
    (hSymm : ∀ i j : Fin m, B i j = B j i) (hZero : ∀ i : Fin m, B i i = 0)
    (v : Fin m → ZMod 2) :
    sympForm B v v = 0 := by
  induction m with
  | zero =>
    simp [sympForm]
  | succ m ih =>
    unfold sympForm
    rw [Fin.sum_univ_succ, Fin.sum_univ_succ]
    have h00 : v 0 * B 0 0 * v 0 = 0 := by rw [hZero 0]; ring
    have hsplit : ∑ x : Fin m, ∑ j : Fin (m + 1), v x.succ * B x.succ j * v j =
        (∑ x : Fin m, v x.succ * B x.succ 0 * v 0) +
        (∑ x : Fin m, ∑ y : Fin m, v x.succ * B x.succ y.succ * v y.succ) := by
      rw [← Finset.sum_add_distrib]
      refine Finset.sum_congr rfl ?_
      intro x _
      exact Fin.sum_univ_succ _
    rw [h00, zero_add, hsplit, ← add_assoc]
    have hcross : (∑ x : Fin m, v 0 * B 0 x.succ * v x.succ) +
        (∑ x : Fin m, v x.succ * B x.succ 0 * v 0) = 0 := by
      have heq : (∑ x : Fin m, v x.succ * B x.succ 0 * v 0) =
          (∑ x : Fin m, v 0 * B 0 x.succ * v x.succ) := by
        refine Finset.sum_congr rfl ?_
        intro x _
        rw [hSymm x.succ 0]
        ring
      rw [heq]
      exact zmod2_add_self _
    rw [hcross, zero_add]
    exact ih (fun i j => B i.succ j.succ)
      (fun i j => hSymm i.succ j.succ)
      (fun i => hZero i.succ)
      (fun i => v i.succ)

private lemma transvect_involutive {m : ℕ} (B : Fin m → Fin m → ZMod 2)
    (hSymm : ∀ i j, B i j = B j i) (hZero : ∀ i, B i i = 0)
    (v x : Fin m → ZMod 2) :
    transvect B v (transvect B v x) = x := by
  have hpair : sympForm B v (transvect B v x) = sympForm B v x := by
    have h1 : transvect B v x = x + (fun i => sympForm B v x * v i) := rfl
    rw [h1, sympForm_add_right, sympForm_smul_right, sympForm_self_zero B hSymm hZero v]
    ring
  funext i
  change (transvect B v x) i + sympForm B v (transvect B v x) * v i = x i
  rw [hpair]
  unfold transvect
  rw [add_assoc, zmod2_add_self (sympForm B v x * v i), add_zero]

private lemma transvect_preserves_form {m : ℕ} (B : Fin m → Fin m → ZMod 2)
    (hSymm : ∀ i j, B i j = B j i) (hZero : ∀ i, B i i = 0)
    (v x y : Fin m → ZMod 2) :
    sympForm B (transvect B v x) (transvect B v y) = sympForm B x y := by
  have hx : transvect B v x = x + (fun i => sympForm B v x * v i) := rfl
  have hy : transvect B v y = y + (fun i => sympForm B v y * v i) := rfl
  rw [hx, hy, sympForm_add_left, sympForm_add_right, sympForm_add_right,
      sympForm_smul_left, sympForm_smul_left, sympForm_smul_right, sympForm_smul_right,
      sympForm_self_zero B hSymm hZero v, sympForm_symm B hSymm x v]
  have hcancel : sympForm B v y * sympForm B v x + sympForm B v x * sympForm B v y = 0 := by
    rw [mul_comm (sympForm B v y) (sympForm B v x)]
    exact zmod2_add_self _
  calc sympForm B x y + sympForm B v y * sympForm B v x +
        (sympForm B v x * sympForm B v y + sympForm B v x * (sympForm B v y * 0))
      = sympForm B x y + (sympForm B v y * sympForm B v x + sympForm B v x * sympForm B v y) := by ring
    _ = sympForm B x y := by rw [hcancel, add_zero]

private lemma transvectWord_append {m : ℕ} (B : Fin m → Fin m → ZMod 2)
    (ws₁ ws₂ : List (Fin m → ZMod 2)) (x : Fin m → ZMod 2) :
    transvectWord B (ws₁ ++ ws₂) x = transvectWord B ws₂ (transvectWord B ws₁ x) := by
  induction ws₁ generalizing x with
  | nil => rfl
  | cons v tl ih => exact ih (transvect B v x)

/-- Concrete 4-port nondegenerate symplectic comparison matrix `["0100","1010","0101","0010"]`
    from our Wave-4 `charges` receipts. -/
def symp4Matrix : Fin 4 → Fin 4 → ZMod 2
  | 0, 1 => 1 | 1, 0 => 1
  | 1, 2 => 1 | 2, 1 => 1
  | 2, 3 => 1 | 3, 2 => 1
  | _, _ => 0

/-- 4-step standard-basis transvection sweep `["1000", "0100", "0010", "0001"]`. -/
def symp4BasisWord : List (Fin 4 → ZMod 2) :=
  [![1, 0, 0, 0], ![0, 1, 0, 0], ![0, 0, 1, 0], ![0, 0, 0, 1]]

/-- **Wave-4 Theorem 2 — Symplectic `𝔽₂` Transvection Dynamics & All-Horizon Charge Recovery (`charges.py`)**:
    For **every** dimension `m : ℕ` and **every** symmetric zero-diagonal comparison form `B`:
    1. Every single-step transvection `transvect B v` is an `𝔽₂`-linear symplectic involution fixing `Rad(B)` pointwise.
    2. Every multi-step transvection word `ws` of arbitrary length is invertible via `ws.reverse` and preserves
       `sympForm B`, so post-evolution boundary probes `q' = transvectWord B ws q` recover initial charge readings
       `sympForm B q x` **losslessly across all horizons** (`sympForm B (transvectWord B ws q) (transvectWord B ws x) = sympForm B q x`).
    3. On the concrete 4-port form `symp4Matrix` under the 4-step sweep `symp4BasisWord`, all 4 basis probes
       recover `x` uniquely, whereas restricting final probes to `{e₀, e₁}` leaves the 2D silent subspace
       `span{![1,0,1,0], ![0,1,0,1]}` colliding with `0` despite nonzero initial charges! -/
theorem symplectic_f2_transvection_all_horizon_charge_recovery :
    (∀ {m : ℕ} (B : Fin m → Fin m → ZMod 2),
      (∀ i j, B i j = B j i) → (∀ i, B i i = 0) →
      ∀ v x y r : Fin m → ZMod 2,
        transvect B v (x + y) = transvect B v x + transvect B v y ∧
        transvect B v (transvect B v x) = x ∧
        sympForm B (transvect B v x) (transvect B v y) = sympForm B x y ∧
        (inRadical B r → transvect B v r = r)) ∧
    (∀ {m : ℕ} (B : Fin m → Fin m → ZMod 2),
      (∀ i j, B i j = B j i) → (∀ i, B i i = 0) →
      ∀ (ws : List (Fin m → ZMod 2)) (q x : Fin m → ZMod 2),
        transvectWord B ws.reverse (transvectWord B ws x) = x ∧
        sympForm B (transvectWord B ws q) (transvectWord B ws x) = sympForm B q x) ∧
    (let s1 : Fin 4 → ZMod 2 := ![1, 0, 1, 0]
     let s2 : Fin 4 → ZMod 2 := ![0, 1, 0, 1]
     let e0 : Fin 4 → ZMod 2 := ![1, 0, 0, 0]
     let e1 : Fin 4 → ZMod 2 := ![0, 1, 0, 0]
     let e3 : Fin 4 → ZMod 2 := ![0, 0, 0, 1]
     sympForm symp4Matrix e0 (transvectWord symp4Matrix symp4BasisWord s1) = 0 ∧
     sympForm symp4Matrix e1 (transvectWord symp4Matrix symp4BasisWord s1) = 0 ∧
     sympForm symp4Matrix e0 (transvectWord symp4Matrix symp4BasisWord s2) = 0 ∧
     sympForm symp4Matrix e1 (transvectWord symp4Matrix symp4BasisWord s2) = 0 ∧
     sympForm symp4Matrix e3 s1 = 1 ∧
     sympForm symp4Matrix e0 s2 = 1) := by
  refine ⟨?_, ?_, ?_⟩
  · intro m B hSymm hZero v x y r
    refine ⟨?_, transvect_involutive B hSymm hZero v x,
            transvect_preserves_form B hSymm hZero v x y, ?_⟩
    · funext i
      unfold transvect
      rw [sympForm_add_right]
      dsimp
      ring
    · intro hrad
      funext i
      unfold transvect
      rw [sympForm_symm B hSymm v r, hrad v, zero_mul, add_zero]
  · intro m B hSymm hZero ws
    induction ws with
    | nil =>
      intro q x
      exact ⟨rfl, rfl⟩
    | cons v tl ih =>
      intro q x
      have ⟨hinv_tl, hform_tl⟩ := ih (transvect B v q) (transvect B v x)
      refine ⟨?_, ?_⟩
      · simp only [List.reverse_cons, transvectWord]
        rw [transvectWord_append, hinv_tl]
        exact transvect_involutive B hSymm hZero v x
      · simp only [transvectWord]
        rw [hform_tl]
        exact transvect_preserves_form B hSymm hZero v q x
  · decide

/-! ## Section 3: Exact Rational 2-Site Kramers-Wannier Defect vs Rank-1 Shadow (`stochastic_kw.py`) -/

abbrev Mat4 := Fin 4 → Fin 4 → ℚ

def mat4Mul (A B : Mat4) : Mat4 :=
  fun i k => ∑ j : Fin 4, A i j * B j k

def mat4Transpose (A : Mat4) : Mat4 :=
  fun i j => A j i

def mat4Id : Mat4 :=
  fun i j => if i = j then 1 else 0

/-- Whether 2-spin basis configuration `a ∈ {0=(0,0), 1=(1,0), 2=(0,1), 3=(1,1)}` carries an odd domain wall (`s₀ ⊕ s₁ = 1`). -/
def isDomainWall (a : Fin 4) : Bool :=
  (a == 1) || (a == 2)

/-- Global `ℤ₂` spin-flip involution `0 ↔ 3, 1 ↔ 2` (`X ⊗ X`). -/
def flipIdx (i : Fin 4) : Fin 4 :=
  ⟨3 - i.val, by omega⟩

/-- 1-site periodic lattice translation `0 ↦ 0, 1 ↔ 2, 3 ↦ 3`. -/
def swapIdx : Fin 4 → Fin 4
  | 0 => 0
  | 1 => 2
  | 2 => 1
  | _ => 3

/-- Exact rational `4 × 4` 2-site Kramers-Wannier duality defect (`stochastic_kw.kramers_wannier(2)`). -/
def kwDefect2 : Mat4 :=
  fun b a => if isDomainWall b && isDomainWall a then (-1 / 2 : ℚ) else (1 / 2 : ℚ)

/-- Global `ℤ₂` spin-flip symmetry matrix `η₂ = X ⊗ X`. -/
def eta2 : Mat4 :=
  fun i j => if i = flipIdx j then 1 else 0

/-- 1-site lattice translation matrix `T₂`. -/
def trans2 : Mat4 :=
  fun i j => if i = swapIdx j then 1 else 0

/-- 2-site periodic Ising bond interaction `Z₀ Z₁ + Z₁ Z₀ = 2 (Z ⊗ Z)`. -/
def isingZZ2 : Mat4 :=
  fun i j => if i = j then (if isDomainWall i then -2 else 2) else 0

/-- 2-site transverse field `X₀ + X₁`. -/
def isingX2 : Mat4 :=
  fun i j => if isDomainWall i != isDomainWall j then 1 else 0

/-- Periodic critical 2-site Ising Hamiltonian `H = -(Z₀ Z₁ + Z₁ Z₀) - (X₀ + X₁)` (`stochastic_kw.critical_ising(2)`). -/
def criticalIsing2 : Mat4 :=
  fun i j => -isingZZ2 i j - isingX2 i j

/-- **Wave-4 Theorem 3 — Rational 2-Site Kramers-Wannier Defect vs Rank-1 Stochastic Shadow (`stochastic_kw.py`)**:
    1. **Phase-Blind Rank-1 Classical Shadow:** Every entry of `kwDefect2` satisfies `(kwDefect2 i j)^2 = 1/4`
       (uniform doubly-stochastic rank-1 outer product `(1/2) · (1/2)`).
    2. **Rank-2 Defect & Exact `ℤ₂`-Odd Kernel:** `kwDefect2` has nonzero `2 × 2` minor `-1/2 ≠ 0` and
       annihilates `v : Fin 4 → ℚ` iff `v` is `ℤ₂`-odd (`∀ j, v (flipIdx j) = -v j`, a 2D subspace).
    3. **Non-Invertible Fusion & Translated Square:** `D₂ᵀ D₂ = I₄ + η₂` and `D₂² = (I₄ + η₂) T₂`.
    4. **Kramers-Wannier Operator Exchange & Critical Ising Symmetry:**
       `(X₀ + X₁) D₂ = D₂ (Z₀ Z₁ + Z₁ Z₀)`, `(Z₀ Z₁ + Z₁ Z₀) D₂ = D₂ (X₀ + X₁)`, and `[H_crit, D₂] = 0`! -/
theorem rational_two_site_kramers_wannier_defect_vs_rank_one_shadow :
    (∀ i j : Fin 4, (kwDefect2 i j) ^ 2 = (1 / 2 : ℚ) * (1 / 2 : ℚ) ∧
      ∑ k : Fin 4, (kwDefect2 k j) ^ 2 = 1) ∧
    (kwDefect2 0 0 * kwDefect2 1 1 - kwDefect2 0 1 * kwDefect2 1 0 = -1 / 2 ∧
      ∀ v : Fin 4 → ℚ,
        (∀ i : Fin 4, ∑ j : Fin 4, kwDefect2 i j * v j = 0) ↔
        (∀ j : Fin 4, v (flipIdx j) = -v j)) ∧
    (mat4Mul (mat4Transpose kwDefect2) kwDefect2 = (fun i j => mat4Id i j + eta2 i j) ∧
     mat4Mul kwDefect2 kwDefect2 = mat4Mul (fun i j => mat4Id i j + eta2 i j) trans2) ∧
    (mat4Mul isingX2 kwDefect2 = mat4Mul kwDefect2 isingZZ2 ∧
     mat4Mul isingZZ2 kwDefect2 = mat4Mul kwDefect2 isingX2 ∧
     mat4Mul criticalIsing2 kwDefect2 = mat4Mul kwDefect2 criticalIsing2) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro i j
    fin_cases i <;> fin_cases j <;>
      simp [kwDefect2, isDomainWall, Fin.sum_univ_four] <;> norm_num
  · refine ⟨by simp [kwDefect2, isDomainWall]; norm_num, ?_⟩
    intro v
    constructor
    · intro hv
      have h0 := hv 0
      have h1 := hv 1
      simp only [Fin.sum_univ_four, kwDefect2, isDomainWall] at h0 h1
      norm_num at h0 h1
      intro j
      fin_cases j
      · change v 3 = -v 0; linarith
      · change v 2 = -v 1; linarith
      · change v 1 = -v 2; linarith
      · change v 0 = -v 3; linarith
    · intro hodd i
      have h0 : v 3 = -v 0 := hodd 0
      have h1 : v 2 = -v 1 := hodd 1
      fin_cases i <;>
        simp only [Fin.sum_univ_four, kwDefect2, isDomainWall] <;>
        norm_num <;> linarith
  · constructor
    · funext i j
      fin_cases i <;> fin_cases j <;>
        simp [mat4Mul, mat4Transpose, kwDefect2, isDomainWall, mat4Id, eta2, flipIdx, Fin.sum_univ_four] <;>
        norm_num
    · funext i j
      fin_cases i <;> fin_cases j <;>
        simp [mat4Mul, kwDefect2, isDomainWall, mat4Id, eta2, flipIdx, trans2, swapIdx, Fin.sum_univ_four] <;>
        norm_num
  · refine ⟨?_, ?_, ?_⟩
    · funext i j
      fin_cases i <;> fin_cases j <;>
        simp [mat4Mul, isingX2, isingZZ2, kwDefect2, isDomainWall, Fin.sum_univ_four] <;>
        norm_num
    · funext i j
      fin_cases i <;> fin_cases j <;>
        simp [mat4Mul, isingX2, isingZZ2, kwDefect2, isDomainWall, Fin.sum_univ_four] <;>
        norm_num
    · funext i j
      fin_cases i <;> fin_cases j <;>
        simp [mat4Mul, criticalIsing2, isingX2, isingZZ2, kwDefect2, isDomainWall, Fin.sum_univ_four] <;>
        norm_num

/-! ## Section 4: Universal `(m + 1)`-Sector Ring Overlap-Gram Blindness & 3-Sector Flux Winding (`topological_polarity.py`) -/

/-- Cyclic successor `(i + 1) mod (m + 1)` on an `(m + 1)`-sector ring. -/
def nextSector {m : ℕ} (i : Fin (m + 1)) : Fin (m + 1) :=
  ⟨(i.val + 1) % (m + 1), Nat.mod_lt _ (Nat.succ_pos m)⟩

/-- Cyclic predecessor `(i + m) mod (m + 1)` on an `(m + 1)`-sector ring. -/
def prevSector {m : ℕ} (i : Fin (m + 1)) : Fin (m + 1) :=
  ⟨(i.val + m) % (m + 1), Nat.mod_lt _ (Nat.succ_pos m)⟩

private lemma nextSector_prevSector {m : ℕ} (i : Fin (m + 1)) :
    nextSector (prevSector i) = i := by
  rcases i with ⟨v, hv⟩
  apply Fin.ext
  dsimp [nextSector, prevSector]
  by_cases h0 : v = 0
  · subst h0
    simp [Nat.mod_self]
  · have h1 : (v + m) % (m + 1) = v - 1 := by
      have heq : v + m = (v - 1) + 1 * (m + 1) := by omega
      rw [heq, Nat.add_mul_mod_self_right]
      exact Nat.mod_eq_of_lt (by omega)
    rw [h1]
    have h2 : v - 1 + 1 = v := by omega
    rw [h2]
    exact Nat.mod_eq_of_lt hv

private lemma prevSector_nextSector {m : ℕ} (i : Fin (m + 1)) :
    prevSector (nextSector i) = i := by
  rcases i with ⟨v, hv⟩
  apply Fin.ext
  dsimp [nextSector, prevSector]
  by_cases hlast : v = m
  · rw [hlast]
    simp [Nat.mod_self, Nat.mod_eq_of_lt (Nat.lt_succ_self m)]
  · have h1 : (v + 1) % (m + 1) = v + 1 := Nat.mod_eq_of_lt (by omega)
    rw [h1]
    have heq : v + 1 + m = v + 1 * (m + 1) := by omega
    rw [heq, Nat.add_mul_mod_self_right]
    exact Nat.mod_eq_of_lt hv

private lemma eq_nextSector_iff {m : ℕ} (i j : Fin (m + 1)) :
    j = nextSector i ↔ i = prevSector j := by
  constructor
  · rintro rfl; exact (prevSector_nextSector i).symm
  · rintro rfl; exact (nextSector_prevSector j).symm

/-- Polarity-`0` (`ν = 0`) `(m + 1)`-sector ring bridge `B_0 = v I + u U` (`topological_polarity.py:48`). -/
def ringBridgeTriv {m : ℕ} {R : Type*} [CommRing R] (u v : R) (i j : Fin (m + 1)) : R :=
  (if i = j then v else 0) + (if j = nextSector i then u else 0)

/-- Polarity-`+1` (`ν = +1`) `(m + 1)`-sector ring bridge `B_+ = u I + v U` (`topological_polarity.py:50`). -/
def ringBridgePlus {m : ℕ} {R : Type*} [CommRing R] (u v : R) (i j : Fin (m + 1)) : R :=
  (if i = j then u else 0) + (if j = nextSector i then v else 0)

/-- Polarity-`-1` (`ν = -1`) `(m + 1)`-sector ring bridge `B_- = u I + v Uᵀ` (`topological_polarity.py:51`). -/
def ringBridgeMinus {m : ℕ} {R : Type*} [CommRing R] (u v : R) (i j : Fin (m + 1)) : R :=
  (if i = j then u else 0) + (if i = nextSector j then v else 0)

/-- Overlap Gram matrix `(Bᵀ B)_{i, j} = ∑ k, B_{k, i} B_{k, j}` (`topological_polarity.py:57`). -/
def ringGram {m : ℕ} {R : Type*} [CommRing R] (B : Fin (m + 1) → Fin (m + 1) → R)
    (i j : Fin (m + 1)) : R :=
  ∑ k : Fin (m + 1), B k i * B k j

/-- Universal common overlap Gram formula `(u² + v²) I + u v (U + Uᵀ)`. -/
def commonRingGram {m : ℕ} {R : Type*} [CommRing R] (u v : R) (i j : Fin (m + 1)) : R :=
  (if i = j then u ^ 2 + v ^ 2 else 0) +
  (if j = nextSector i then u * v else 0) +
  (if i = nextSector j then u * v else 0)

private lemma sum_indicator_pair {m : ℕ} {R : Type*} [CommRing R] (a b : Fin (m + 1)) (c₁ c₂ : R) :
    (∑ k : Fin (m + 1), (if k = a then c₁ else 0) * (if k = b then c₂ else 0)) =
      if a = b then c₁ * c₂ else 0 := by
  have hterm : ∀ k : Fin (m + 1),
      (if k = a then c₁ else 0) * (if k = b then c₂ else 0) =
      if k = a then (if a = b then c₁ * c₂ else 0) else 0 := by
    intro k
    by_cases hka : k = a
    · subst hka
      by_cases hab : k = b <;> simp [hab]
    · simp [hka]
  simp [hterm]

/-- Flux-threaded `3 × 3` determinant on `Fin 3 → Fin 3 → ℚ`. -/
def det3 (M : Fin 3 → Fin 3 → ℚ) : ℚ :=
  M 0 0 * (M 1 1 * M 2 2 - M 1 2 * M 2 1) -
  M 0 1 * (M 1 0 * M 2 2 - M 1 2 * M 2 0) +
  M 0 2 * (M 1 0 * M 2 1 - M 1 1 * M 2 0)

/-- `3`-sector triangle ring bridges with nonzero virtual flux `z` threaded across meridian `(2, 0)`
    (`quantum.py:601–606` & `topological_polarity.py:106`). -/
def bridge3TrivFlux (u v z : ℚ) (i j : Fin 3) : ℚ :=
  if i = 0 then (if j = 0 then v else if j = 1 then u else 0)
  else if i = 1 then (if j = 1 then v else if j = 2 then u else 0)
  else (if j = 0 then z * u else if j = 2 then v else 0)

def bridge3PlusFlux (u v z : ℚ) (i j : Fin 3) : ℚ :=
  if i = 0 then (if j = 0 then u else if j = 1 then v else 0)
  else if i = 1 then (if j = 1 then u else if j = 2 then v else 0)
  else (if j = 0 then z * v else if j = 2 then u else 0)

def bridge3MinusFlux (u v z : ℚ) (i j : Fin 3) : ℚ :=
  if i = 0 then (if j = 0 then u else if j = 2 then z⁻¹ * v else 0)
  else if i = 1 then (if j = 0 then v else if j = 1 then u else 0)
  else (if j = 1 then v else if j = 2 then u else 0)

/-- **Wave-4 Theorem 4 — Universal `(m + 1)`-Sector Ring Overlap-Gram Blindness & 3-Sector Flux Winding**:
    1. **Universal `N`-Sector Gram Blindness:** Over **any** commutative ring `R`, for **every** `m : ℕ`
       (`m + 1` sectors) and **all** `u, v : R`, `ringBridgeTriv u v`, `ringBridgePlus u v`, and
       `ringBridgeMinus u v` have the **exact same** overlap Gram matrix `commonRingGram u v`!
    2. **3-Sector Triangle Ring Laurent Flux Determinants & Winding Separation:** For all `0 < u < v` in `ℚ`:
       - `det3 (bridge3TrivFlux u v z) = v^3 + u^3 * z`, `det3 (bridge3PlusFlux u v z) = u^3 + v^3 * z`,
         and (for `z ≠ 0`) `det3 (bridge3MinusFlux u v z) = u^3 + v^3 * z⁻¹`,
       - At unit flux `z = 1`, all three determinants coincide (`u^3 + v^3`), yet at half-flux `z = -1`
         `B_0` (`v^3 - u^3 > 0`) and `B_+` (`u^3 - v^3 < 0`) have **strictly opposite signs**, and at `z = 2`
         all three determinants are **pairwise distinct**,
       - Their companion-pencil roots `z₀ = -(v/u)^3`, `z₊ = -(u/v)^3`, and `z₋ = -(v/u)^3` satisfy
         `|z₀| > 1` (0 inside roots → winding `0`), `|z₊| < 1` (1 inside root → winding `+1`), and
         `|z₋| > 1` with 1 pole at `0` (0 inside roots minus 1 pole → winding `-1`)! -/
theorem polarized_ring_gram_blindness_and_flux_winding :
    (∀ {m : ℕ} {R : Type*} [CommRing R] (u v : R),
      ringGram (ringBridgeTriv (m := m) u v) = commonRingGram u v ∧
      ringGram (ringBridgePlus (m := m) u v) = commonRingGram u v ∧
      ringGram (ringBridgeMinus (m := m) u v) = commonRingGram u v) ∧
    (∀ (u v z : ℚ),
      det3 (bridge3TrivFlux u v z) = v ^ 3 + u ^ 3 * z ∧
      det3 (bridge3PlusFlux u v z) = u ^ 3 + v ^ 3 * z ∧
      det3 (bridge3MinusFlux u v z) = u ^ 3 + v ^ 3 * z⁻¹) ∧
    (∀ (u v : ℚ), 0 < u → u < v →
      0 < det3 (bridge3TrivFlux u v (-1)) ∧
      det3 (bridge3PlusFlux u v (-1)) < 0 ∧
      det3 (bridge3TrivFlux u v 2) ≠ det3 (bridge3PlusFlux u v 2) ∧
      det3 (bridge3PlusFlux u v 2) ≠ det3 (bridge3MinusFlux u v 2) ∧
      det3 (bridge3TrivFlux u v 2) ≠ det3 (bridge3MinusFlux u v 2) ∧
      |( -(u / v) ^ 3 : ℚ)| < 1 ∧ 1 < |(-(v / u) ^ 3 : ℚ)|) := by
  refine ⟨?_, ?_, ?_⟩
  · intro m R _ u v
    have hprev_eq : ∀ i j : Fin (m + 1), (prevSector i = prevSector j) ↔ (i = j) := by
      intro i j
      constructor
      · intro h
        have h1 := congrArg nextSector h
        rw [nextSector_prevSector, nextSector_prevSector] at h1
        exact h1
      · rintro rfl; rfl
    have hnext_eq : ∀ i j : Fin (m + 1), (nextSector i = nextSector j) ↔ (i = j) := by
      intro i j
      constructor
      · intro h
        have h1 := congrArg prevSector h
        rw [prevSector_nextSector, prevSector_nextSector] at h1
        exact h1
      · rintro rfl; rfl
    have hdiag : ∀ (a b : R) (i j : Fin (m + 1)),
        (if i = j then a * a else 0) + (if i = j then b * b else 0) =
        (if i = j then b ^ 2 + a ^ 2 else 0) := by
      intro a b i j
      by_cases hij : i = j
      · simp [hij]; ring
      · simp [hij]
    have hdiag_same : ∀ (a b : R) (i j : Fin (m + 1)),
        (if i = j then a * a else 0) + (if i = j then b * b else 0) =
        (if i = j then a ^ 2 + b ^ 2 else 0) := by
      intro a b i j
      by_cases hij : i = j
      · simp [hij]; ring
      · simp [hij]
    have hite_comm : ∀ (c : R) (x y : Fin (m + 1)),
        (if x = y then c else 0) = (if y = x then c else 0) := by
      intro c x y
      split
      · next h => subst h; simp
      · next h =>
        split
        · next h' => exact False.elim (h h'.symm)
        · rfl
    refine ⟨?_, ?_, ?_⟩
    · funext i j
      unfold ringGram ringBridgeTriv commonRingGram
      simp only [eq_nextSector_iff]
      have hexp : ∀ k : Fin (m + 1),
          ((if k = i then v else 0) + (if k = prevSector i then u else 0)) *
          ((if k = j then v else 0) + (if k = prevSector j then u else 0)) =
          (if k = i then v else 0) * (if k = j then v else 0) +
          (if k = prevSector i then u else 0) * (if k = prevSector j then u else 0) +
          (if k = i then v else 0) * (if k = prevSector j then u else 0) +
          (if k = prevSector i then u else 0) * (if k = j then v else 0) := by
        intro k; ring
      simp only [hexp, Finset.sum_add_distrib, sum_indicator_pair, hprev_eq]
      rw [hdiag v u i j, mul_comm v u, hite_comm (u * v) (prevSector i) j]
    · funext i j
      unfold ringGram ringBridgePlus commonRingGram
      simp only [eq_nextSector_iff]
      have hexp : ∀ k : Fin (m + 1),
          ((if k = i then u else 0) + (if k = prevSector i then v else 0)) *
          ((if k = j then u else 0) + (if k = prevSector j then v else 0)) =
          (if k = i then u else 0) * (if k = j then u else 0) +
          (if k = prevSector i then v else 0) * (if k = prevSector j then v else 0) +
          (if k = i then u else 0) * (if k = prevSector j then v else 0) +
          (if k = prevSector i then v else 0) * (if k = j then u else 0) := by
        intro k; ring
      simp only [hexp, Finset.sum_add_distrib, sum_indicator_pair, hprev_eq]
      rw [hdiag_same u v i j, mul_comm v u, hite_comm (u * v) (prevSector i) j]
    · funext i j
      unfold ringGram ringBridgeMinus commonRingGram
      have hexp : ∀ k : Fin (m + 1),
          ((if k = i then u else 0) + (if k = nextSector i then v else 0)) *
          ((if k = j then u else 0) + (if k = nextSector j then v else 0)) =
          (if k = i then u else 0) * (if k = j then u else 0) +
          (if k = nextSector i then v else 0) * (if k = nextSector j then v else 0) +
          (if k = i then u else 0) * (if k = nextSector j then v else 0) +
          (if k = nextSector i then v else 0) * (if k = j then u else 0) := by
        intro k; ring
      simp only [hexp, Finset.sum_add_distrib, sum_indicator_pair, hnext_eq]
      rw [hdiag_same u v i j, mul_comm v u, hite_comm (u * v) (nextSector i) j]
      ring
  · intro u v z
    refine ⟨?_, ?_, ?_⟩
    · simp [det3, bridge3TrivFlux]; ring
    · simp [det3, bridge3PlusFlux]; ring
    · simp [det3, bridge3MinusFlux]; ring
  · intro u v hu huv
    have hv : 0 < v := lt_trans hu huv
    have hu3_lt_v3 : u ^ 3 < v ^ 3 := by
      have hfac : v ^ 3 - u ^ 3 = (v - u) * ((v - u) ^ 2 + 3 * u * v) := by ring
      have hpos : 0 < (v - u) * ((v - u) ^ 2 + 3 * u * v) :=
        mul_pos (sub_pos.mpr huv) (add_pos_of_nonneg_of_pos (sq_nonneg _) (by positivity))
      linarith
    have hu3_pos : 0 < u ^ 3 := pow_pos hu 3
    have hv3_pos : 0 < v ^ 3 := pow_pos hv 3
    have hd_triv_m1 : det3 (bridge3TrivFlux u v (-1)) = v ^ 3 - u ^ 3 := by
      simp [det3, bridge3TrivFlux]; ring
    have hd_plus_m1 : det3 (bridge3PlusFlux u v (-1)) = u ^ 3 - v ^ 3 := by
      simp [det3, bridge3PlusFlux]; ring
    have hd_triv_2 : det3 (bridge3TrivFlux u v 2) = v ^ 3 + 2 * u ^ 3 := by
      simp [det3, bridge3TrivFlux]; ring
    have hd_plus_2 : det3 (bridge3PlusFlux u v 2) = u ^ 3 + 2 * v ^ 3 := by
      simp [det3, bridge3PlusFlux]; ring
    have hd_minus_2 : det3 (bridge3MinusFlux u v 2) = u ^ 3 + (1 / 2 : ℚ) * v ^ 3 := by
      simp [det3, bridge3MinusFlux]; norm_num; ring
    rw [hd_triv_m1, hd_plus_m1, hd_triv_2, hd_plus_2, hd_minus_2]
    refine ⟨by linarith, by linarith, by linarith, by linarith, by linarith, ?_, ?_⟩
    · have hrat_pos : 0 < u / v := div_pos hu hv
      have hrat_lt : u / v < 1 := (div_lt_one hv).mpr huv
      have hpow_pos : 0 < (u / v) ^ 3 := pow_pos hrat_pos 3
      have hpow_lt : (u / v) ^ 3 < 1 := by
        have hfac : 1 - (u / v) ^ 3 = (1 - u / v) * ((1 - u / v) ^ 2 + 3 * (u / v)) := by ring
        have hpos : 0 < (1 - u / v) * ((1 - u / v) ^ 2 + 3 * (u / v)) :=
          mul_pos (sub_pos.mpr hrat_lt) (add_pos_of_nonneg_of_pos (sq_nonneg _) (by positivity))
        linarith
      rw [abs_neg, abs_of_pos hpow_pos]
      exact hpow_lt
    · have hrat_gt : 1 < v / u := (one_lt_div hu).mpr huv
      have hpow_gt : 1 < (v / u) ^ 3 := by
        have hfac : (v / u) ^ 3 - 1 = (v / u - 1) * ((v / u - 1) ^ 2 + 3 * (v / u)) := by ring
        have hpos : 0 < (v / u - 1) * ((v / u - 1) ^ 2 + 3 * (v / u)) :=
          mul_pos (sub_pos.mpr hrat_gt) (add_pos_of_nonneg_of_pos (sq_nonneg _) (by positivity))
        linarith
      have hpow_pos : 0 < (v / u) ^ 3 := lt_trans zero_lt_one hpow_gt
      rw [abs_neg, abs_of_pos hpow_pos]
      exact hpow_gt

/-! ## Section 5: Mixed-Rectangle Detector Characterization & `Approval` Double Impossibility (`observe.py`) -/

/-- `2 × 2` mixed-rectangle XOR parity `F(x₀, y₀) ⊕ F(x₁, y₀) ⊕ F(x₀, y₁) ⊕ F(x₁, y₁)`
    (`_native/duality/observe.py:32, 44`). -/
def mixedRect {X Y : Type*} (F : X → Y → Bool) (x₀ x₁ : X) (y₀ y₁ : Y) : Bool :=
  xor (xor (F x₀ y₀) (F x₁ y₀)) (xor (F x₀ y₁) (F x₁ y₁))

/-- Single-step `Comp10.Approval` execution reading on target scope `true`. -/
def approvalExecReading (st : Comp10.Approval) (ev : StatefulApproval.ApprovalEvent Bool) : Bool :=
  (StatefulApproval.approvalStep true st ev).1

/-- **Wave-4 Theorem 5 — Obelisk Mixed-Rectangle Detector Characterization & `Approval` Double Impossibility**:
    1. **Exact 3-Way Mixed-Rectangle Characterization (`observe.py`):** For any nonempty domain `X × Y`
       with basepoint `(x₀, y₀)` and any binary reading `F : X → Y → Bool`,
       - `F` factors as an XOR-affine sum `F x y = xor (f x) (g y)`
       - **iff** every `2 × 2` rectangle has `mixedRect F x₁ x₂ y₁ y₂ = false`
       - **iff** every `(x₀, y₀)`-anchored rectangle has `mixedRect F x₀ x y₀ y = false` (`observe.obstruction`).
    2. **Certified `Approval` Mixed-Rectangle & Anti-Diagonal Identity Obstructions:**
       - `mixedRect approvalExecReading .allow .askAlways (.call true true) (.call true false) = true`
         (matching `witness_observation`'s certified rectangle `[[0,0],[2,0],[0,1],[2,1]]` and sign flip),
       - On `{.askAlways, .scoped} × {.call true false, .call false true}`, `approvalExecReading` realizes
         the exact anti-diagonal `2 × 2` XOR square `[[false, true], [true, false]]`.
    3. **Double Factorization Impossibility:** `approvalExecReading` admits **neither** an XOR-affine
       decomposition `xor (f st) (g ev)` **nor** any 1D additive rational threshold model
       `θ ≤ scoreS st + scoreE ev`! -/
theorem obelisk_mixed_rectangle_characterization_and_approval_obstruction :
    (∀ {X Y : Type*} (x₀ : X) (y₀ : Y) (F : X → Y → Bool),
      ((∃ (f : X → Bool) (g : Y → Bool), ∀ x y, F x y = xor (f x) (g y)) ↔
        (∀ x₁ x₂ y₁ y₂, mixedRect F x₁ x₂ y₁ y₂ = false)) ∧
      ((∀ x₁ x₂ y₁ y₂, mixedRect F x₁ x₂ y₁ y₂ = false) ↔
        (∀ x y, mixedRect F x₀ x y₀ y = false))) ∧
    (mixedRect approvalExecReading .allow .askAlways (.call true true) (.call true false) = true ∧
     approvalExecReading .allow (.call true true) ≠ approvalExecReading .deny (.call true true) ∧
     approvalExecReading .askAlways (.call true false) = false ∧
     approvalExecReading .askAlways (.call false true) = true ∧
     approvalExecReading .scoped (.call true false) = true ∧
     approvalExecReading .scoped (.call false true) = false) ∧
    ((¬ ∃ (f : Comp10.Approval → Bool) (g : StatefulApproval.ApprovalEvent Bool → Bool),
        ∀ st ev, approvalExecReading st ev = xor (f st) (g ev)) ∧
     (¬ ∃ (scoreS : Comp10.Approval → ℚ) (scoreE : StatefulApproval.ApprovalEvent Bool → ℚ) (θ : ℚ),
        ∀ st ev, approvalExecReading st ev = true ↔ θ ≤ scoreS st + scoreE ev)) := by
  refine ⟨?_, ?_, ?_⟩
  · intro X Y x₀ y₀ F
    have h12 : (∃ (f : X → Bool) (g : Y → Bool), ∀ x y, F x y = xor (f x) (g y)) →
        (∀ x₁ x₂ y₁ y₂, mixedRect F x₁ x₂ y₁ y₂ = false) := by
      rintro ⟨f, g, hfg⟩ x₁ x₂ y₁ y₂
      unfold mixedRect
      rw [hfg x₁ y₁, hfg x₂ y₁, hfg x₁ y₂, hfg x₂ y₂]
      cases f x₁ <;> cases f x₂ <;> cases g y₁ <;> cases g y₂ <;> rfl
    have h23 : (∀ x₁ x₂ y₁ y₂, mixedRect F x₁ x₂ y₁ y₂ = false) →
        (∀ x y, mixedRect F x₀ x y₀ y = false) :=
      fun hall x y => hall x₀ x y₀ y
    have h31 : (∀ x y, mixedRect F x₀ x y₀ y = false) →
        (∃ (f : X → Bool) (g : Y → Bool), ∀ x y, F x y = xor (f x) (g y)) := by
      intro hanc
      refine ⟨fun x => F x y₀, fun y => xor (F x₀ y₀) (F x₀ y), ?_⟩
      intro x y
      dsimp only []
      have h := hanc x y
      unfold mixedRect at h
      revert h
      generalize F x₀ y₀ = b00, F x y₀ = b10, F x₀ y = b01, F x y = b11
      cases b00 <;> cases b10 <;> cases b01 <;> cases b11 <;> decide
    exact ⟨⟨h12, fun h2 => h31 (h23 h2)⟩, ⟨h23, fun h3 => h12 (h31 h3)⟩⟩
  · decide
  · constructor
    · rintro ⟨f, g, hfg⟩
      have hmr : mixedRect approvalExecReading .allow .askAlways (.call true true) (.call true false) = false := by
        unfold mixedRect
        rw [hfg, hfg, hfg, hfg]
        cases f .allow <;> cases f .askAlways <;>
          cases g (.call true true) <;> cases g (.call true false) <;> rfl
      have htrue : mixedRect approvalExecReading .allow .askAlways (.call true true) (.call true false) = true := by
        decide
      rw [htrue] at hmr
      exact Bool.noConfusion hmr
    · rintro ⟨scoreS, scoreE, θ, hthr⟩
      have h_aa_ft : θ ≤ scoreS .askAlways + scoreE (.call false true) :=
        (hthr .askAlways (.call false true)).mp rfl
      have h_sc_tf : θ ≤ scoreS .scoped + scoreE (.call true false) :=
        (hthr .scoped (.call true false)).mp rfl
      have h_aa_tf : ¬ (θ ≤ scoreS .askAlways + scoreE (.call true false)) := by
        intro hle
        have hb := (hthr .askAlways (.call true false)).mpr hle
        exact Bool.noConfusion hb
      have h_sc_ft : ¬ (θ ≤ scoreS .scoped + scoreE (.call false true)) := by
        intro hle
        have hb := (hthr .scoped (.call false true)).mpr hle
        exact Bool.noConfusion hb
      linarith

/-! ## Axiom Audit -/

#print axioms obelisk_probe_sat_cnf_minimum_repair_duality
#print axioms symplectic_f2_transvection_all_horizon_charge_recovery
#print axioms rational_two_site_kramers_wannier_defect_vs_rank_one_shadow
#print axioms polarized_ring_gram_blindness_and_flux_winding
#print axioms obelisk_mixed_rectangle_characterization_and_approval_obstruction

end Lane3.ObeliskFrontier
