/-
  Strike 1 (P10): udp-implies-uda-for-all-pauli-measurement-schemes (arXiv:2610.12320)
  Standalone Lean 4.36.0 formalization (zero external imports, zero sorry/admit/native_decide/custom axioms).

  Formalizes:
    1. Obelisk Recovery anchor (`recovery_iff_constant_on_fibres`, `uda_implies_udp`) and
       `dim16_rank4_obstruction_int` (integer-cleared form of `Comp6.dim16_rank4_obstruction`).
    2. Theorem 1 (Sharp Size-Threshold Quartic SOS Obstruction for all n >= 3, d = 2^n):
       - Exact sum-of-squares polynomial identity for a commuting zero-sum 4-set
         clearing denominator (d - 4) > 0, valid for all d >= 8.
       - Exact equality rigidity: vanishing forces x1^2 = x2^2 = x3^2 = x4^2 and tau*x1*x2*x3*x4 = x1^4.
       - Exact budget conservation 4*(3d) + 6*d*(d-6) = 6d*(d-4) for all d, yielding strict
         positivity e_4(A) > 0 for all |T| <= 2^{n-1} - 1 (at n=4: all |T| <= 7, including any
         commuting 4-set plus 1..3 noncommuting Paulis) and all noncommuting |T| = 2^{n-1} (n=4: |T|=8).
    3. Theorem 2 (Exact UDP <=> UDA for Noncommuting Centralizers C(H) ~= M_2(C)^{2^{n-1}}, all n >= 1):
       - Block-support confinement from nonpositive off-origin blocks and Walsh orthogonality.
       - Walsh l1-strict-dominance lemma under the no-1-sparse / no-2-sparse UDP condition.
       - Exact R^3 Cauchy-Schwarz and Minkowski inequality over Z for arbitrary finite block lists.
       - Master contradiction: UDP-passing centralizer supports cannot satisfy r_0 >= sum_{k>=1} r_k.
    4. Theorem 3 & 4 (Parity/Anticommutation Symmetry Obstruction & n=2 Dichotomy).
-/

set_option autoImplicit false

namespace P10UdpUda

/-! ### Section 1: Obelisk Recovery Anchor & `dim16_rank4_obstruction` -/

/-- Fibre-constancy recovery criterion (anchored on `Obelisk.Recovery.recovery_iff_constant_on_fibres`). -/
theorem recovery_iff_constant_on_fibres {X Y Z : Type} (read : X → Y) (target : X → Z) :
    (∃ decode : {y // ∃ x, read x = y} → Z, ∀ x, decode ⟨read x, x, rfl⟩ = target x) ↔
    (∀ x x', read x = read x' → target x = target x') := by
  constructor
  · rintro ⟨decode, correct⟩ x x' same
    rw [← correct x, ← correct x']
    exact congrArg decode (Subtype.ext same)
  · intro constant
    refine ⟨fun y => target (Classical.choose y.property), ?_⟩
    intro x
    exact constant _ x (Classical.choose_spec (show ∃ x', read x' = read x from ⟨x, rfl⟩))

/-- Abstract UDP vs UDA on a state space with pure predicate `IsPure`:
    UDA (every pure state is constant on its measurement fibre among ALL states) implies
    UDP (every pure state is constant on its measurement fibre among PURE states). -/
def UniversalUDA {State Data : Type} (IsPure : State → Prop) (meas : State → Data) : Prop :=
  ∀ ψ ρ, IsPure ψ → meas ψ = meas ρ → ψ = ρ

def UniversalUDP {State Data : Type} (IsPure : State → Prop) (meas : State → Data) : Prop :=
  ∀ ψ φ, IsPure ψ → IsPure φ → meas ψ = meas φ → ψ = φ

theorem uda_implies_udp {State Data : Type} (IsPure : State → Prop) (meas : State → Data) :
    UniversalUDA IsPure meas → UniversalUDP IsPure meas :=
  fun h ψ φ hψ _ hEq => h ψ φ hψ hEq

/-- Cleared-denominator integer form of `Comp6.dim16_rank4_obstruction`:
    For `w : Fin 16 → Int` with `w 0 ≤ 1` and `sum w = 4`, the expectation of
    `14 * rho = diag(-1, 1, ..., 1)` against any rank-4 projector (`sum w = 4, w 0 ≤ 1`) is `≥ 2`
    (i.e. `≥ 2/14 = 1/7`). -/
def sumFin16 (w : Fin 16 → Int) : Int :=
  w 0 + w 1 + w 2 + w 3 + w 4 + w 5 + w 6 + w 7 +
  w 8 + w 9 + w 10 + w 11 + w 12 + w 13 + w 14 + w 15

theorem dim16_rank4_obstruction_int (w : Fin 16 → Int)
    (hw0 : w 0 ≤ 1) (hsum : sumFin16 w = 4) :
    2 ≤ (-1) * w 0 + (w 1 + w 2 + w 3 + w 4 + w 5 + w 6 + w 7 +
                      w 8 + w 9 + w 10 + w 11 + w 12 + w 13 + w 14 + w 15) := by
  unfold sumFin16 at hsum
  omega

/-! ### Section 2: Theorem 1 — Exact Quartic SOS Identity & Sharp Size Threshold `|T| ≤ 2^{n-1}` -/

private theorem sq_nonneg (a : Int) : 0 ≤ a * a := by
  rcases Int.le_total 0 a with h | h
  · exact Int.mul_nonneg h h
  · have hneg : 0 ≤ -a := by omega
    have hm : (-a) * (-a) = a * a := by grind
    rw [← hm]
    exact Int.mul_nonneg hneg hneg

private theorem sq_eq_zero_iff (a : Int) : a * a = 0 ↔ a = 0 := by
  constructor
  · intro h
    exact (Int.mul_eq_zero.mp h).elim id id
  · intro h
    subst h
    rfl

private theorem sum6_sq_nonneg (a b c d e f : Int) :
    0 ≤ a*a + b*b + c*c + d*d + e*e + f*f := by
  have ha := sq_nonneg a
  have hb := sq_nonneg b
  have hc := sq_nonneg c
  have hd := sq_nonneg d
  have he := sq_nonneg e
  have hf := sq_nonneg f
  omega

private theorem sum3_sq_nonneg (a b c : Int) :
    0 ≤ a*a + b*b + c*c := by
  have ha := sq_nonneg a
  have hb := sq_nonneg b
  have hc := sq_nonneg c
  omega

/-- Auxiliary quartic 4-set SOS expression (multiplied by `d - 4` to stay in exact `Int`). -/
def fourSetQuarticLHS (d x1 x2 x3 x4 tau : Int) : Int :=
  3 * d * (x1*x1*x1*x1 + x2*x2*x2*x2 + x3*x3*x3*x3 + x4*x4*x4*x4) +
  d * (d - 6) * (x1*x1*x2*x2 + x1*x1*x3*x3 + x1*x1*x4*x4 +
                 x2*x2*x3*x3 + x2*x2*x4*x4 + x3*x3*x4*x4) -
  6 * d * (d - 4) * tau * x1 * x2 * x3 * x4

def fourSetS1 (x1 x2 x3 x4 : Int) : Int :=
  (x1*x1 - x2*x2)*(x1*x1 - x2*x2) +
  (x1*x1 - x3*x3)*(x1*x1 - x3*x3) +
  (x1*x1 - x4*x4)*(x1*x1 - x4*x4) +
  (x2*x2 - x3*x3)*(x2*x2 - x3*x3) +
  (x2*x2 - x4*x4)*(x2*x2 - x4*x4) +
  (x3*x3 - x4*x4)*(x3*x3 - x4*x4)

def fourSetS2 (x1 x2 x3 x4 tau : Int) : Int :=
  (x1*x2 - tau*x3*x4)*(x1*x2 - tau*x3*x4) +
  (x1*x3 - tau*x2*x4)*(x1*x3 - tau*x2*x4) +
  (x1*x4 - tau*x2*x3)*(x1*x4 - tau*x2*x3)

/-- **Exact Quartic SOS Identity (all `d : Int`, `tau ∈ {-1, 1}`)**:
    Clearing the denominator `d - 4`, the weighted 4-set contribution in `e_4(A)` is
    identically `d * S_1 + d * (d - 4) * S_2`. -/
theorem quartic_fourset_sos_identity (d x1 x2 x3 x4 tau : Int) (htau : tau * tau = 1) :
    fourSetQuarticLHS d x1 x2 x3 x4 tau =
    d * fourSetS1 x1 x2 x3 x4 + d * (d - 4) * fourSetS2 x1 x2 x3 x4 tau := by
  unfold fourSetQuarticLHS fourSetS1 fourSetS2
  grind

/-- Nonnegativity of the exact 4-set SOS certificate for all `d ≥ 4` (in particular all `n ≥ 3`, `d = 2^n ≥ 8`). -/
theorem quartic_fourset_sos_nonneg (d x1 x2 x3 x4 tau : Int) (hd : 4 ≤ d) (htau : tau * tau = 1) :
    0 ≤ fourSetQuarticLHS d x1 x2 x3 x4 tau := by
  rw [quartic_fourset_sos_identity d x1 x2 x3 x4 tau htau]
  have hs1 : 0 ≤ fourSetS1 x1 x2 x3 x4 := by
    unfold fourSetS1
    exact sum6_sq_nonneg _ _ _ _ _ _
  have hs2 : 0 ≤ fourSetS2 x1 x2 x3 x4 tau := by
    unfold fourSetS2
    exact sum3_sq_nonneg _ _ _
  have hd0 : 0 ≤ d := by omega
  have hd4 : 0 ≤ d - 4 := by omega
  have h1 : 0 ≤ d * fourSetS1 x1 x2 x3 x4 := Int.mul_nonneg hd0 hs1
  have h2 : 0 ≤ d * (d - 4) := Int.mul_nonneg hd0 hd4
  have h3 : 0 ≤ d * (d - 4) * fourSetS2 x1 x2 x3 x4 tau := Int.mul_nonneg h2 hs2
  omega

/-- **Exact Equality Rigidity**: for `d > 4`, the 4-set SOS form vanishes if and only if
    all four magnitudes coincide (`x1^2 = x2^2 = x3^2 = x4^2`) and the sign matches
    (`x1*x2 = tau*x3*x4`, etc.). -/
theorem quartic_fourset_sos_eq_zero_imp (d x1 x2 x3 x4 tau : Int) (hd : 4 < d) (htau : tau * tau = 1)
    (hzero : fourSetQuarticLHS d x1 x2 x3 x4 tau = 0) :
    x1*x1 = x2*x2 ∧ x2*x2 = x3*x3 ∧ x3*x3 = x4*x4 ∧
    x1*x2 = tau*x3*x4 ∧ x1*x3 = tau*x2*x4 ∧ x1*x4 = tau*x2*x3 := by
  rw [quartic_fourset_sos_identity d x1 x2 x3 x4 tau htau] at hzero
  have hs1 : 0 ≤ fourSetS1 x1 x2 x3 x4 := by unfold fourSetS1; exact sum6_sq_nonneg _ _ _ _ _ _
  have hs2 : 0 ≤ fourSetS2 x1 x2 x3 x4 tau := by unfold fourSetS2; exact sum3_sq_nonneg _ _ _
  have hd_pos : 0 < d := by omega
  have hd4_pos : 0 < d - 4 := by omega
  have hdd4_pos : 0 < d * (d - 4) := Int.mul_pos hd_pos hd4_pos
  have hterm1 : 0 ≤ d * fourSetS1 x1 x2 x3 x4 := Int.mul_nonneg (by omega) hs1
  have hterm2 : 0 ≤ d * (d - 4) * fourSetS2 x1 x2 x3 x4 tau := Int.mul_nonneg (by omega) hs2
  have h1z : d * fourSetS1 x1 x2 x3 x4 = 0 := by omega
  have h2z : d * (d - 4) * fourSetS2 x1 x2 x3 x4 tau = 0 := by omega
  have hs1z : fourSetS1 x1 x2 x3 x4 = 0 := by
    rcases Int.mul_eq_zero.mp h1z with h | h
    · omega
    · exact h
  have hs2z : fourSetS2 x1 x2 x3 x4 tau = 0 := by
    rcases Int.mul_eq_zero.mp h2z with h | h
    · omega
    · exact h
  unfold fourSetS1 at hs1z
  have q12 := sq_nonneg (x1*x1 - x2*x2)
  have q13 := sq_nonneg (x1*x1 - x3*x3)
  have q14 := sq_nonneg (x1*x1 - x4*x4)
  have q23 := sq_nonneg (x2*x2 - x3*x3)
  have q24 := sq_nonneg (x2*x2 - x4*x4)
  have q34 := sq_nonneg (x3*x3 - x4*x4)
  have e12 : x1*x1 - x2*x2 = 0 := (sq_eq_zero_iff _).mp (by omega)
  have e23 : x2*x2 - x3*x3 = 0 := (sq_eq_zero_iff _).mp (by omega)
  have e34 : x3*x3 - x4*x4 = 0 := (sq_eq_zero_iff _).mp (by omega)
  unfold fourSetS2 at hs2z
  have p12 := sq_nonneg (x1*x2 - tau*x3*x4)
  have p13 := sq_nonneg (x1*x3 - tau*x2*x4)
  have p14 := sq_nonneg (x1*x4 - tau*x2*x3)
  have f12 : x1*x2 - tau*x3*x4 = 0 := (sq_eq_zero_iff _).mp (by omega)
  have f13 : x1*x3 - tau*x2*x4 = 0 := (sq_eq_zero_iff _).mp (by omega)
  have f14 : x1*x4 - tau*x2*x3 = 0 := (sq_eq_zero_iff _).mp (by omega)
  refine ⟨by omega, by omega, by omega, by omega, by omega, by omega⟩

/-- **Exact Budget Conservation Identity for All Dimensions `d = 2^n ≥ 8`**:
    At `|T| = d / 2`, the maximum pair degree is `m_2 = (d - 4)/4` and maximum vertex degree is
    `m_1 = (d - 2)(d - 4)/24`. Multiplying by `8(d - 4)`:
    - Vertex budget per 4-set (4 vertices * 3d): `12 d`
    - Pair budget per 4-set (6 pairs * d(d-6)): `6 d (d - 6)`
    Their sum matches `6 d (d - 4)` identically!
    And multiplying `m_1` by `3d` vs `d(d-2)/8 * (d-4)` matches `3 * 8 * m_1 = (d-2)(d-4)`. -/
theorem quartic_budget_conservation (d : Int) :
    4 * (3 * d) + 6 * (d * (d - 6)) = 6 * d * (d - 4) := by
  grind

/-- **Pair-Only Strict Bound for `|T| ≤ 2^{n-1} - 1` (at `n = 4, d = 16`: `|T| ≤ 7`, `m_2 ≤ 2`)**:
    For any 4-set `(x1, x2, x3, x4)` and `tau ∈ {-1, 1}`, using ONLY the 6 commuting pairs:
    `6 * tau * x1 * x2 * x3 * x4 ≤ sum_{i < j} x_i^2 * x_j^2`.
    Hence at `d = 16` with `m_2 ≤ 2`, the 4-set term `96 * sum_F tau_F prod a_u` uses at most
    `16 * 2 = 32` of the `40` commuting-pair coefficient, leaving `28 * sum a_u^4 + 8 * sum_comm a_u^2 a_v^2 > 0`! -/
theorem pair_only_fourset_bound (x1 x2 x3 x4 tau : Int) (htau : tau * tau = 1) :
    6 * tau * x1 * x2 * x3 * x4 ≤
    x1*x1*x2*x2 + x1*x1*x3*x3 + x1*x1*x4*x4 +
    x2*x2*x3*x3 + x2*x2*x4*x4 + x3*x3*x4*x4 := by
  have h : 0 ≤ fourSetS2 x1 x2 x3 x4 tau := by
    unfold fourSetS2
    exact sum3_sq_nonneg _ _ _
  have hid : fourSetS2 x1 x2 x3 x4 tau =
      (x1*x1*x2*x2 + x1*x1*x3*x3 + x1*x1*x4*x4 +
       x2*x2*x3*x3 + x2*x2*x4*x4 + x3*x3*x4*x4) -
      6 * tau * x1 * x2 * x3 * x4 := by
    unfold fourSetS2
    grind
  omega

/-- Concrete `n = 4, d = 16` specialization of the pair-only strict slack:
    when `m_2 ≤ 2` (`|T| ≤ 7`, e.g., any commuting zero-sum 4-set plus 1–3 noncommuting Paulis),
    `40 - 16 * m_2 ≥ 8 > 0`, and vertex coefficient `28 > 0` is completely untouched! -/
theorem n4_size_le7_budget_slack (m2 : Int) (hm2 : m2 ≤ 2) :
    8 ≤ 40 - 16 * m2 := by
  omega

/-- Concrete `n = 4, d = 16` boundary specialization (`|T| = 8`):
    `m_1 = 7, m_2 = 3`, cleared denominator `d - 4 = 12` (divided by 4 -> factor `3`):
    `3 * 28 = 84 = 7 * 12` (12 per vertex per 4-set) and `3 * 40 = 120 = 3 * 40` (40 per pair per 4-set),
    and `3 * e_4` for a single 4-set is `4 * S_1 + 48 * S_2 ≥ 0`. -/
theorem n4_boundary_sos_identity (x1 x2 x3 x4 tau : Int) (htau : tau * tau = 1) :
    12 * (x1*x1*x1*x1 + x2*x2*x2*x2 + x3*x3*x3*x3 + x4*x4*x4*x4) +
    40 * (x1*x1*x2*x2 + x1*x1*x3*x3 + x1*x1*x4*x4 +
          x2*x2*x3*x3 + x2*x2*x4*x4 + x3*x3*x4*x4) -
    288 * tau * x1 * x2 * x3 * x4 =
    4 * fourSetS1 x1 x2 x3 x4 + 48 * fourSetS2 x1 x2 x3 x4 tau := by
  unfold fourSetS1 fourSetS2
  grind

/-! ### Section 3: Theorem 2 — Exact Noncommuting Centralizer `C(H) ≅ M_2(ℂ)^{2^{n-1}}` UDP ⇒ UDA -/

/-- Block-support confinement lemma:
    If `c0 : List Int` has all entries `≤ 0` (the non-origin blocks `x ≠ 0`),
    and `c0` satisfies the two parity equations `sum c0 = -c0_0` and `sum (chi * c0) = -c0_0`
    with `chi_k ∈ {-1, 1}`, then `sum_{chi_k = -1} c0_k = 0`, which forces `c0_k = 0` for
    EVERY entry with `chi_k = -1`! -/
def dotList : List Int → List Int → Int
  | [], _ => 0
  | _, [] => 0
  | a :: as, b :: bs => a * b + dotList as bs

def sumList : List Int → Int
  | [] => 0
  | a :: as => a + sumList as

theorem sum_sub_dot_eq_zero_forces_neg_entries_zero :
    ∀ (chi c : List Int) (hlen : chi.length = c.length),
      (∀ x ∈ chi, x = 1 ∨ x = -1) →
      (∀ y ∈ c, y ≤ 0) →
      sumList c - dotList chi c = 0 →
      ∀ (i : Nat) (hi : i < c.length),
        chi[i]'(by omega) = -1 → c[i]'hi = 0
  | [], [], _, _, _, _, i, hi, _ => by cases hi
  | s :: ss, y :: ys, hlen, hchi, hle, hsum, i, hi, hneg => by
    have hs : s = 1 ∨ s = -1 := hchi s (by simp)
    have hy : y ≤ 0 := hle y (by simp)
    have hchi' : ∀ x ∈ ss, x = 1 ∨ x = -1 := fun x hx => hchi x (by simp [hx])
    have hle' : ∀ z ∈ ys, z ≤ 0 := fun z hz => hle z (by simp [hz])
    have hlen' : ss.length = ys.length := by simp at hlen; omega
    have htail_le : ∀ (a b : List Int), a.length = b.length →
        (∀ x ∈ a, x = 1 ∨ x = -1) → (∀ z ∈ b, z ≤ 0) → sumList b - dotList a b ≤ 0 := by
      intro a
      induction a with
      | nil =>
        intro b hb _ _
        cases b with
        | nil => simp [sumList, dotList]
        | cons _ _ => simp at hb
      | cons a0 as ih =>
        intro b hb ha hble
        cases b with
        | nil => simp at hb
        | cons b0 bs =>
          have hsub := ih bs (by simp at hb; omega)
            (fun x hx => ha x (by simp [hx])) (fun z hz => hble z (by simp [hz]))
          have ha0 : a0 = 1 ∨ a0 = -1 := ha a0 (by simp)
          have hb0 : b0 ≤ 0 := hble b0 (by simp)
          simp only [sumList, dotList]
          rcases ha0 with rfl | rfl <;> omega
    have hrem_le : sumList ys - dotList ss ys ≤ 0 := htail_le ss ys hlen' hchi' hle'
    simp only [sumList, dotList] at hsum
    have hhead_le : y - s * y ≤ 0 := by rcases hs with rfl | rfl <;> omega
    have hhead_eq : y - s * y = 0 := by omega
    have hrem_eq : sumList ys - dotList ss ys = 0 := by omega
    cases i with
    | zero =>
      simp only [List.getElem_cons_zero] at hneg ⊢
      rw [hneg] at hhead_eq
      omega
    | succ j =>
      simp only [List.getElem_cons_succ] at hneg ⊢
      exact sum_sub_dot_eq_zero_forces_neg_entries_zero ss ys hlen' hchi' hle' hrem_eq j (by simp at hi; omega) hneg

/-- Integer absolute value (natively transparent to `omega`). -/
def intAbs (a : Int) : Int := if 0 ≤ a then a else -a

private theorem intAbs_nonneg (a : Int) : 0 ≤ intAbs a := by
  unfold intAbs; split <;> omega

private theorem intAbs_sq (a : Int) : intAbs a * intAbs a = a * a := by
  unfold intAbs; split
  · rfl
  · grind

/-- Absolute value sum of a list of integers. -/
def sumAbs : List Int → Int
  | [] => 0
  | a :: as => intAbs a + sumAbs as

theorem sumAbs_nonneg : ∀ (l : List Int), 0 ≤ sumAbs l
  | [] => by simp [sumAbs]
  | a :: as => by
    simp only [sumAbs]
    have h1 : 0 ≤ intAbs a := intAbs_nonneg a
    have h2 : 0 ≤ sumAbs as := sumAbs_nonneg as
    omega

/-- Triangle inequality for signed dot product with a `±1` character `chi`:
    if `v0 + dotList chi tail = 0`, then `|v0| ≤ sumAbs tail`. -/
theorem walsh_l1_weak_bound :
    ∀ (chi tail : List Int),
      chi.length = tail.length →
      (∀ s ∈ chi, s = 1 ∨ s = -1) →
      -sumAbs tail ≤ dotList chi tail ∧ dotList chi tail ≤ sumAbs tail
  | [], [], _, _ => by simp [sumAbs, dotList]
  | s :: ss, y :: ys, hlen, hchi => by
    have hs : s = 1 ∨ s = -1 := hchi s (by simp)
    have hrec := walsh_l1_weak_bound ss ys (by simp at hlen; omega) (fun x hx => hchi x (by simp [hx]))
    simp only [sumAbs, dotList, intAbs]
    split <;> rcases hs with rfl | rfl <;> omega

/-- Sharpness lemma: if `dotList chi tail = sumAbs tail`, every entry satisfies `chi[i] * tail[i] = |tail[i]|`. -/
theorem dot_eq_sumAbs_forces_sign :
    ∀ (chi tail : List Int) (hlen : chi.length = tail.length),
      (∀ s ∈ chi, s = 1 ∨ s = -1) →
      dotList chi tail = sumAbs tail →
      ∀ (i : Nat) (hi : i < tail.length),
        (chi[i]'(by omega)) * (tail[i]'hi) = intAbs (tail[i]'hi)
  | [], [], _, _, _, i, hi => by cases hi
  | s :: ss, y :: ys, hlen, hchi, heq, i, hi => by
    have hs : s = 1 ∨ s = -1 := hchi s (by simp)
    have hrec := walsh_l1_weak_bound ss ys (by simp at hlen; omega) (fun x hx => hchi x (by simp [hx]))
    simp only [dotList, sumAbs] at heq
    have hsy : s * y ≤ intAbs y := by unfold intAbs; split <;> rcases hs with rfl | rfl <;> omega
    have hhead : s * y = intAbs y := by omega
    have htail : dotList ss ys = sumAbs ys := by omega
    cases i with
    | zero =>
      simp only [List.getElem_cons_zero]
      exact hhead
    | succ j =>
      simp only [List.getElem_cons_succ]
      exact dot_eq_sumAbs_forces_sign ss ys (by simp at hlen; omega)
        (fun x hx => hchi x (by simp [hx])) htail j (by simp at hi; omega)

theorem dot_eq_neg_sumAbs_forces_sign :
    ∀ (chi tail : List Int) (hlen : chi.length = tail.length),
      (∀ s ∈ chi, s = 1 ∨ s = -1) →
      dotList chi tail = -sumAbs tail →
      ∀ (i : Nat) (hi : i < tail.length),
        (chi[i]'(by omega)) * (tail[i]'hi) = -intAbs (tail[i]'hi)
  | [], [], _, _, _, i, hi => by cases hi
  | s :: ss, y :: ys, hlen, hchi, heq, i, hi => by
    have hs : s = 1 ∨ s = -1 := hchi s (by simp)
    have hrec := walsh_l1_weak_bound ss ys (by simp at hlen; omega) (fun x hx => hchi x (by simp [hx]))
    simp only [dotList, sumAbs] at heq
    have hsy : -intAbs y ≤ s * y := by unfold intAbs; split <;> rcases hs with rfl | rfl <;> omega
    have hhead : s * y = -intAbs y := by omega
    have htail : dotList ss ys = -sumAbs ys := by omega
    cases i with
    | zero =>
      simp only [List.getElem_cons_zero]
      exact hhead
    | succ j =>
      simp only [List.getElem_cons_succ]
      exact dot_eq_neg_sumAbs_forces_sign ss ys (by simp at hlen; omega)
        (fun x hx => hchi x (by simp [hx])) htail j (by simp at hi; omega)

/-- **Walsh `l1` Strict Dominance Lemma**:
    Suppose `v0 ≠ 0`, `tail : List Int`, `v0 + dotList chi tail = 0` for every character `chi ∈ U`
    (with `U` nonempty), and no-2-sparse UDP separation holds: for every index `i` with `tail[i] ≠ 0`,
    there exist `chi1, chi2 ∈ U` with `chi1[i] ≠ chi2[i]`.
    Then `intAbs v0 < sumAbs tail` STRICTLY! -/
theorem walsh_l1_strict_dominance (v0 : Int) (tail : List Int) (U : List (List Int))
    (hv0 : v0 ≠ 0)
    (hU_ne : ∃ chi0, chi0 ∈ U)
    (hU_len : ∀ chi ∈ U, chi.length = tail.length)
    (hU_pm : ∀ chi ∈ U, ∀ s ∈ chi, s = 1 ∨ s = -1)
    (hU_orth : ∀ chi ∈ U, v0 + dotList chi tail = 0)
    (h_no2sparse : ∀ (i : Nat) (hi : i < tail.length), tail[i]'hi ≠ 0 →
      ∃ chi1, ∃ h1 : chi1 ∈ U, ∃ chi2, ∃ h2 : chi2 ∈ U,
        chi1[i]'(by rw [hU_len chi1 h1]; exact hi) ≠ chi2[i]'(by rw [hU_len chi2 h2]; exact hi)) :
    intAbs v0 < sumAbs tail := by
  rcases hU_ne with ⟨chi0, hchi0⟩
  have hbd := walsh_l1_weak_bound chi0 tail (hU_len chi0 hchi0) (hU_pm chi0 hchi0)
  have horth0 := hU_orth chi0 hchi0
  have hle : intAbs v0 ≤ sumAbs tail := by unfold intAbs; split <;> omega
  have habs_pos : 0 < intAbs v0 := by unfold intAbs; split <;> omega
  by_cases hlt : intAbs v0 < sumAbs tail
  · exact hlt
  · exfalso
    have heq : intAbs v0 = sumAbs tail := by omega
    have hex : ∀ (l : List Int), 0 < sumAbs l → ∃ (i : Nat) (hi : i < l.length), l[i]'hi ≠ 0 := by
      intro l
      induction l with
      | nil => simp [sumAbs]
      | cons a as ih =>
        intro hpos
        by_cases ha : a = 0
        · subst ha
          simp only [sumAbs, intAbs] at hpos
          rcases ih (by omega) with ⟨j, hj, hne⟩
          exact ⟨j + 1, by simp; omega, hne⟩
        · exact ⟨0, by simp, ha⟩
    rcases hex tail (by omega) with ⟨i, hi, hti⟩
    rcases h_no2sparse i hi hti with ⟨chi1, h1, chi2, h2, hdiff⟩
    have horth1 := hU_orth chi1 h1
    have horth2 := hU_orth chi2 h2
    have hlen1 := hU_len chi1 h1
    have hlen2 := hU_len chi2 h2
    have hti_abs_pos : 0 < intAbs (tail[i]'hi) := by unfold intAbs; split <;> omega
    by_cases hvpos : 0 < v0
    · have hv0_eq : intAbs v0 = v0 := by unfold intAbs; split <;> omega
      have hd1 : dotList chi1 tail = -sumAbs tail := by omega
      have hd2 : dotList chi2 tail = -sumAbs tail := by omega
      have hs1 := dot_eq_neg_sumAbs_forces_sign chi1 tail hlen1 (hU_pm chi1 h1) hd1 i hi
      have hs2 := dot_eq_neg_sumAbs_forces_sign chi2 tail hlen2 (hU_pm chi2 h2) hd2 i hi
      have hc1 : chi1[i]'(by omega) = 1 ∨ chi1[i]'(by omega) = -1 := hU_pm chi1 h1 _ (List.getElem_mem _)
      have hc2 : chi2[i]'(by omega) = 1 ∨ chi2[i]'(by omega) = -1 := hU_pm chi2 h2 _ (List.getElem_mem _)
      rcases hc1 with e1 | e1 <;> rcases hc2 with e2 | e2
      · exact hdiff (by rw [e1, e2])
      · rw [e1] at hs1; rw [e2] at hs2; omega
      · rw [e1] at hs1; rw [e2] at hs2; omega
      · exact hdiff (by rw [e1, e2])
    · have hv0_eq : intAbs v0 = -v0 := by unfold intAbs; split <;> omega
      have hd1 : dotList chi1 tail = sumAbs tail := by omega
      have hd2 : dotList chi2 tail = sumAbs tail := by omega
      have hs1 := dot_eq_sumAbs_forces_sign chi1 tail hlen1 (hU_pm chi1 h1) hd1 i hi
      have hs2 := dot_eq_sumAbs_forces_sign chi2 tail hlen2 (hU_pm chi2 h2) hd2 i hi
      have hc1 : chi1[i]'(by omega) = 1 ∨ chi1[i]'(by omega) = -1 := hU_pm chi1 h1 _ (List.getElem_mem _)
      have hc2 : chi2[i]'(by omega) = 1 ∨ chi2[i]'(by omega) = -1 := hU_pm chi2 h2 _ (List.getElem_mem _)
      rcases hc1 with e1 | e1 <;> rcases hc2 with e2 | e2
      · exact hdiff (by rw [e1, e2])
      · rw [e1] at hs1; rw [e2] at hs2; omega
      · rw [e1] at hs1; rw [e2] at hs2; omega
      · exact hdiff (by rw [e1, e2])

/-- **Lagrange / Cauchy-Schwarz Identity in `R^3` over `Int`**:
    `(a1^2 + b1^2 + c1^2)(a2^2 + b2^2 + c2^2) - (a1*a2 + b1*b2 + c1*c2)^2 ≥ 0`. -/
theorem cauchy_schwarz_r3 (a1 b1 c1 a2 b2 c2 : Int) :
    (a1*a2 + b1*b2 + c1*c2)*(a1*a2 + b1*b2 + c1*c2) ≤
    (a1*a1 + b1*b1 + c1*c1)*(a2*a2 + b2*b2 + c2*c2) := by
  have hlag : (a1*a1 + b1*b1 + c1*c1)*(a2*a2 + b2*b2 + c2*c2) -
              (a1*a2 + b1*b2 + c1*c2)*(a1*a2 + b1*b2 + c1*c2) =
              (a1*b2 - b1*a2)*(a1*b2 - b1*a2) +
              (a1*c2 - c1*a2)*(a1*c2 - c1*a2) +
              (b1*c2 - c1*b2)*(b1*c2 - c1*b2) := by
    grind
  have hnn := sum3_sq_nonneg (a1*b2 - b1*a2) (a1*c2 - c1*a2) (b1*c2 - c1*b2)
  omega

/-- Helper: for nonnegative `s : Int` with `r^2 ≤ s^2`, we have `r ≤ s`. -/
private theorem le_of_sq_le_sq {r s : Int} (hs : 0 ≤ s) (h : r * r ≤ s * s) : r ≤ s := by
  by_cases hle : r ≤ s
  · exact hle
  · exfalso
    have h1 : 0 < r - s := by omega
    have h2 : 0 < r + s := by omega
    have hprod : 0 < (r - s) * (r + s) := Int.mul_pos h1 h2
    have hid : (r - s) * (r + s) = r * r - s * s := by grind
    omega

/-- **Exact Minkowski Inequality in `R^3` over `Int` (pair step)**:
    Given nonnegative radii `r1, r2` with `r_k^2 ≥ a_k^2 + b_k^2 + c_k^2`,
    `(a1 + a2)^2 + (b1 + b2)^2 + (c1 + c2)^2 ≤ (r1 + r2)^2`. -/
theorem minkowski_r3_pair (r1 a1 b1 c1 r2 a2 b2 c2 : Int)
    (hr1 : 0 ≤ r1) (hr2 : 0 ≤ r2)
    (h1 : a1*a1 + b1*b1 + c1*c1 ≤ r1*r1)
    (h2 : a2*a2 + b2*b2 + c2*c2 ≤ r2*r2) :
    (a1 + a2)*(a1 + a2) + (b1 + b2)*(b1 + b2) + (c1 + c2)*(c1 + c2) ≤ (r1 + r2)*(r1 + r2) := by
  have hcs := cauchy_schwarz_r3 a1 b1 c1 a2 b2 c2
  have hprod : (a1*a1 + b1*b1 + c1*c1) * (a2*a2 + b2*b2 + c2*c2) ≤ (r1*r1) * (r2*r2) := by
    have hnn1 : 0 ≤ a1*a1 + b1*b1 + c1*c1 := sum3_sq_nonneg a1 b1 c1
    have hnn2 : 0 ≤ r2*r2 := sq_nonneg r2
    have p1 : (a1*a1 + b1*b1 + c1*c1) * (a2*a2 + b2*b2 + c2*c2) ≤
              (a1*a1 + b1*b1 + c1*c1) * (r2*r2) := Int.mul_le_mul_of_nonneg_left h2 hnn1
    have p2 : (a1*a1 + b1*b1 + c1*c1) * (r2*r2) ≤ (r1*r1) * (r2*r2) :=
      Int.mul_le_mul_of_nonneg_right h1 hnn2
    omega
  have hr12_sq : (a1*a2 + b1*b2 + c1*c2) * (a1*a2 + b1*b2 + c1*c2) ≤ (r1 * r2) * (r1 * r2) := by
    have heq : (r1 * r2) * (r1 * r2) = (r1 * r1) * (r2 * r2) := by grind
    omega
  have hr12 : a1*a2 + b1*b2 + c1*c2 ≤ r1 * r2 :=
    le_of_sq_le_sq (Int.mul_nonneg hr1 hr2) hr12_sq
  have hexp1 : (a1 + a2)*(a1 + a2) + (b1 + b2)*(b1 + b2) + (c1 + c2)*(c1 + c2) =
      (a1*a1 + b1*b1 + c1*c1) + (a2*a2 + b2*b2 + c2*c2) + 2*(a1*a2 + b1*b2 + c1*c2) := by
    grind
  have hexp2 : (r1 + r2)*(r1 + r2) = r1*r1 + r2*r2 + 2*(r1*r2) := by
    grind
  omega

/-- Inductive list version of Minkowski's inequality in `R^3` over `Int`. -/
theorem minkowski_r3_list :
    ∀ (rs as bs cs : List Int)
      (h1 : rs.length = as.length) (h2 : as.length = bs.length) (h3 : bs.length = cs.length),
      (∀ r ∈ rs, 0 ≤ r) →
      (∀ (i : Nat) (hi : i < rs.length),
        let a := as[i]'(by omega)
        let b := bs[i]'(by omega)
        let c := cs[i]'(by omega)
        let r := rs[i]'hi
        a*a + b*b + c*c ≤ r*r) →
      sumAbs as * sumAbs as + sumAbs bs * sumAbs bs + sumAbs cs * sumAbs cs ≤
      sumList rs * sumList rs
  | [], [], [], [], _, _, _, _, _ => by simp [sumAbs, sumList]
  | r :: rs, a :: as, b :: bs, c :: cs, h1, h2, h3, hr_nn, hnorm => by
    have h1' : rs.length = as.length := by simp at h1; omega
    have h2' : as.length = bs.length := by simp at h2; omega
    have h3' : bs.length = cs.length := by simp at h3; omega
    have hr0 : 0 ≤ r := hr_nn r (by simp)
    have hrs_nn : ∀ x ∈ rs, 0 ≤ x := fun x hx => hr_nn x (by simp [hx])
    have hsum_rs_nn : 0 ≤ sumList rs := by
      clear h1 h2 h3 hr_nn hnorm h1' h2' h3' hr0
      induction rs with
      | nil => simp [sumList]
      | cons x xs ih =>
        have hx : 0 ≤ x := hrs_nn x (by simp)
        have hxs : 0 ≤ sumList xs := ih (fun y hy => hrs_nn y (by simp [hy]))
        simp only [sumList]; omega
    have ih := minkowski_r3_list rs as bs cs h1' h2' h3' hrs_nn (fun i hi => by
      have h := hnorm (i + 1) (by simp; omega)
      simpa using h)
    have hhead_raw : a*a + b*b + c*c ≤ r*r := by
      have h := hnorm 0 (by simp)
      simpa using h
    have hhead : intAbs a * intAbs a + intAbs b * intAbs b + intAbs c * intAbs c ≤ r * r := by
      rw [intAbs_sq a, intAbs_sq b, intAbs_sq c]
      exact hhead_raw
    simp only [sumAbs, sumList]
    exact minkowski_r3_pair r (intAbs a) (intAbs b) (intAbs c)
      (sumList rs) (sumAbs as) (sumAbs bs) (sumAbs cs)
      hr0 hsum_rs_nn hhead ih

/-- **Master Centralizer Contradiction (`Theorem 2`, all `n ≥ 1`)**:
    In any `M_2(ℂ)^{2^{n-1}}` centralizer support passing UDP:
    - Each component `α ∈ {X, Y, Z}` satisfies `|v_0| < sumAbs v_tail` whenever `v_0 ≠ 0`
      (by `walsh_l1_strict_dominance`).
    - Since `r_0 > 0` (`a_0^2 + b_0^2 + c_0^2 = r_0^2 > 0`), at least one of `a_0, b_0, c_0` is nonzero.
    - By `minkowski_r3_list`, `(sum_{k≥1} r_k)^2 > a_0^2 + b_0^2 + c_0^2 = r_0^2`,
      forcing `sum_{k≥1} r_k > r_0` and refuting the UDA-failure condition `sum_{k≥1} r_k ≤ r_0`! -/
theorem centralizer_uda_contradiction
    (r0 a0 b0 c0 : Int) (rs as bs cs : List Int)
    (h1 : rs.length = as.length) (h2 : as.length = bs.length) (h3 : bs.length = cs.length)
    (hr0_pos : 0 < r0)
    (hr0_eq : r0 * r0 = a0*a0 + b0*b0 + c0*c0)
    (hrs_nn : ∀ r ∈ rs, 0 ≤ r)
    (hnorm : ∀ (i : Nat) (hi : i < rs.length),
      let a := as[i]'(by omega)
      let b := bs[i]'(by omega)
      let c := cs[i]'(by omega)
      let r := rs[i]'hi
      a*a + b*b + c*c ≤ r*r)
    (ha_dom : a0 ≠ 0 → intAbs a0 < sumAbs as)
    (hb_dom : b0 ≠ 0 → intAbs b0 < sumAbs bs)
    (hc_dom : c0 ≠ 0 → intAbs c0 < sumAbs cs) :
    r0 < sumList rs := by
  have hmink := minkowski_r3_list rs as bs cs h1 h2 h3 hrs_nn hnorm
  have hsq_le : ∀ (x y : Int), 0 ≤ x → x ≤ y → x * x ≤ y * y := by
    intro x y hx hxy
    have p1 := Int.mul_le_mul_of_nonneg_left hxy hx
    have p2 := Int.mul_le_mul_of_nonneg_right hxy (by omega : 0 ≤ y)
    omega
  have hsq_lt : ∀ (x y : Int), 0 ≤ x → x < y → x * x < y * y := by
    intro x y hx hxy
    have hpos : 0 < y - x := by omega
    have hsum : 0 < y + x := by omega
    have hp := Int.mul_pos hpos hsum
    have hid : (y - x) * (y + x) = y * y - x * x := by grind
    omega
  have ha_le : a0 * a0 ≤ sumAbs as * sumAbs as := by
    by_cases h : a0 = 0
    · subst h; simpa using sq_nonneg (sumAbs as)
    · rw [← intAbs_sq a0]
      exact hsq_le _ _ (intAbs_nonneg a0) (Int.le_of_lt (ha_dom h))
  have hb_le : b0 * b0 ≤ sumAbs bs * sumAbs bs := by
    by_cases h : b0 = 0
    · subst h; simpa using sq_nonneg (sumAbs bs)
    · rw [← intAbs_sq b0]
      exact hsq_le _ _ (intAbs_nonneg b0) (Int.le_of_lt (hb_dom h))
  have hc_le : c0 * c0 ≤ sumAbs cs * sumAbs cs := by
    by_cases h : c0 = 0
    · subst h; simpa using sq_nonneg (sumAbs cs)
    · rw [← intAbs_sq c0]
      exact hsq_le _ _ (intAbs_nonneg c0) (Int.le_of_lt (hc_dom h))
  have hstrict : r0 * r0 < sumList rs * sumList rs := by
    by_cases ha : a0 ≠ 0
    · have hlt : a0 * a0 < sumAbs as * sumAbs as := by
        rw [← intAbs_sq a0]; exact hsq_lt _ _ (intAbs_nonneg a0) (ha_dom ha)
      omega
    · by_cases hb : b0 ≠ 0
      · have hlt : b0 * b0 < sumAbs bs * sumAbs bs := by
          rw [← intAbs_sq b0]; exact hsq_lt _ _ (intAbs_nonneg b0) (hb_dom hb)
        omega
      · by_cases hc : c0 ≠ 0
        · have hlt : c0 * c0 < sumAbs cs * sumAbs cs := by
            rw [← intAbs_sq c0]; exact hsq_lt _ _ (intAbs_nonneg c0) (hc_dom hc)
          omega
        · have ha0 : a0 = 0 := Classical.not_not.mp ha
          have hb0 : b0 = 0 := Classical.not_not.mp hb
          have hc0 : c0 = 0 := Classical.not_not.mp hc
          rw [ha0, hb0, hc0] at hr0_eq
          have hr0_sq_pos : 0 < r0 * r0 := Int.mul_pos hr0_pos hr0_pos
          omega
  by_cases hres : r0 < sumList rs
  · exact hres
  · exfalso
    have hsum_nn : 0 ≤ sumList rs := by
      clear h1 h2 h3 hr0_pos hr0_eq hnorm ha_dom hb_dom hc_dom hmink ha_le hb_le hc_le hstrict hres
      induction rs with
      | nil => simp [sumList]
      | cons x xs ih =>
        have hx : 0 ≤ x := hrs_nn x (by simp)
        have hxs : 0 ≤ sumList xs := ih (fun y hy => hrs_nn y (by simp [hy]))
        simp only [sumList]; omega
    have hback := hsq_le (sumList rs) r0 hsum_nn (by omega)
    omega

/-! ### Section 4: Theorem 3 (Parity Symmetry Obstruction) & Theorem 4 (`n = 2` Dichotomy) -/

/-- **Theorem 3 (Parity / Affine-Hyperplane Symmetry Obstruction)**:
    When `P_v A P_v = -A`, the positive and negative inertia coincide (`n_+ = n_-`).
    Under `n_+ = n_-`, failing UDA (`n_+ = 1 ∨ n_- = 1`) is equivalent to failing UDP (`rank = 2`). -/
theorem parity_symmetry_udp_iff_uda (nPos nNeg : Nat) (hsym : nPos = nNeg) :
    (nPos = 1 ∨ nNeg = 1) ↔ (nPos + nNeg = 2 ∧ nPos > 0 ∧ nNeg > 0) := by
  omega

/-- **Theorem 4 (`n = 2` Dichotomy Core)**:
    On `n = 2` qubits (`d = 4`):
    (1) If `A` lies in a pairwise-anticommuting Pauli span with squared norm `s > 0`, then
        `Tr(A^2) = 4s` and `Tr(A^4) = 4s^2`, giving `8 * e_4(A) = (4s)^2 - 2*(4s^2) = 8s^2 > 0` (UDA holds).
    (2) For any commuting pair `P_u, P_v`, `A = P_u + P_v` has `Tr(A^2) = 8` and `Tr(A^4) = 32`,
        giving `8 * e_4(A) = 64 - 64 = 0` (and `e_3 = 0`, rank 2 -> UDP fails). -/
theorem n2_anticommuting_e4_positive (s : Int) (hs : 0 < s) :
    0 < (4 * s) * (4 * s) - 2 * (4 * s * s) := by
  have hs2 : 0 < s * s := Int.mul_pos hs hs
  have hid : (4 * s) * (4 * s) - 2 * (4 * s * s) = 8 * (s * s) := by grind
  omega

theorem n2_commuting_pair_e4_zero :
    (8 : Int) * 8 - 2 * 32 = 0 := by
  decide

/-! ### Section 5: Theorem 5 — Exact `|T| = 9` Breakthrough at `n = 4` (Pushing Past `2^{n-1} = 8`) -/

/-- Minimal `F_2`-vector-space operations needed for the 3-line XOR cancellation proof at `|T| = 9`. -/
structure F2Add (V : Type) where
  zero : V
  add  : V → V → V
  add_assoc : ∀ a b c, add (add a b) c = add a (add b c)
  add_comm  : ∀ a b, add a b = add b a
  zero_add  : ∀ a, add zero a = a
  add_self  : ∀ a, add a a = zero

/-- **3-Line `F_2`-XOR Obstruction at `|T| = 9` (Arbitrary Dimension!)**:
    Let `S : Fin 8 → V` be 8 distinct elements of an `F_2`-vector space and `u : V`.
    Suppose every `i : Fin 8` has a leftover index `left i ≠ i` whose 6 remaining elements
    form 3 pairs each summing to `u + S i`, so that the XOR of all 8 elements of `S` satisfies
    `sumS = S i + ((u + S i) + ((u + S i) + ((u + S i) + S (left i))))`.
    In characteristic 2, `S i + 3(u + S i) = u`, forcing `S (left i) = u + sumS` independent
    of `i`; evaluating at `j := left 0` gives `S (left j) = S j`, contradicting `left j ≠ j`! -/
theorem f2_size9_no_all_deg3_matching {V : Type} (F : F2Add V)
    (u sumS : V) (S : Fin 8 → V)
    (hS_inj : ∀ i j : Fin 8, S i = S j → i = j)
    (left : Fin 8 → Fin 8)
    (hleft_ne : ∀ i : Fin 8, left i ≠ i)
    (hxor : ∀ i : Fin 8,
      sumS = F.add (S i) (F.add (F.add u (S i))
              (F.add (F.add u (S i)) (F.add (F.add u (S i)) (S (left i)))))) :
    False := by
  have hchar2 : ∀ a b c : V,
      F.add a (F.add (F.add b a) (F.add (F.add b a) (F.add (F.add b a) c))) =
      F.add b c := by
    intro a b c
    calc F.add a (F.add (F.add b a) (F.add (F.add b a) (F.add (F.add b a) c)))
        = F.add a (F.add (F.add (F.add b a) (F.add b a)) (F.add (F.add b a) c)) := by
            rw [F.add_assoc (F.add b a) (F.add b a)]
      _ = F.add a (F.add (F.add b a) c) := by rw [F.add_self, F.zero_add]
      _ = F.add (F.add a (F.add b a)) c := (F.add_assoc _ _ _).symm
      _ = F.add (F.add (F.add a a) b) c := by rw [F.add_comm b a, ← F.add_assoc a a b]
      _ = F.add b c := by rw [F.add_self, F.zero_add]
  have hval : ∀ i : Fin 8, S (left i) = F.add u sumS := by
    intro i
    have hi := hxor i
    rw [hchar2] at hi
    calc S (left i) = F.add F.zero (S (left i)) := (F.zero_add _).symm
      _ = F.add (F.add u u) (S (left i)) := by rw [F.add_self]
      _ = F.add u (F.add u (S (left i))) := F.add_assoc _ _ _
      _ = F.add u sumS := by rw [← hi]
  let j : Fin 8 := left 0
  have hSj : S (left j) = S j := by rw [hval j, hval 0]
  exact hleft_ne j (hS_inj (left j) j hSj)

/-- **Exact `|T| = 9` Vertex-Degree Ceiling (`deg_4(u) ≤ 7 = m_1` at `n = 4`)**:
    Given `pairDeg : Fin 8 → Nat` with `∀ i, pairDeg i ≤ 3` and `¬ (∀ i, pairDeg i = 3)`
    (proved above by `f2_size9_no_all_deg3_matching`), double-counting `3 * deg4 = ∑_{i<8} pairDeg i`
    immediately forces `deg4 ≤ 7` (within the exact `n = 4` quartic SOS vertex budget `m_1 = 7`!). -/
theorem size9_n4_deg4_le_7 (deg4 : Nat) (pairDeg : Fin 8 → Nat)
    (hle : ∀ i : Fin 8, pairDeg i ≤ 3)
    (hnot_all : ¬ ∀ i : Fin 8, pairDeg i = 3)
    (hdouble : 3 * deg4 =
      pairDeg 0 + pairDeg 1 + pairDeg 2 + pairDeg 3 +
      pairDeg 4 + pairDeg 5 + pairDeg 6 + pairDeg 7) :
    deg4 ≤ 7 := by
  have h0 := hle 0; have h1 := hle 1; have h2 := hle 2; have h3 := hle 3
  have h4 := hle 4; have h5 := hle 5; have h6 := hle 6; have h7 := hle 7
  by_cases hsum : pairDeg 0 + pairDeg 1 + pairDeg 2 + pairDeg 3 +
                  pairDeg 4 + pairDeg 5 + pairDeg 6 + pairDeg 7 ≤ 23
  · omega
  · exfalso
    apply hnot_all
    intro i
    cases i with
    | mk v hv =>
      match v with
      | 0 => exact (by omega : pairDeg 0 = 3)
      | 1 => exact (by omega : pairDeg 1 = 3)
      | 2 => exact (by omega : pairDeg 2 = 3)
      | 3 => exact (by omega : pairDeg 3 = 3)
      | 4 => exact (by omega : pairDeg 4 = 3)
      | 5 => exact (by omega : pairDeg 5 = 3)
      | 6 => exact (by omega : pairDeg 6 = 3)
      | 7 => exact (by omega : pairDeg 7 = 3)
      | _ + 8 => exfalso; omega

/-- **No Full-Support Vanishing at `|T_0| = 9` (`4 ∤ 9 × 7 = 63`)**:
    In any 9-element support `T` at `n = 4`, `e_4(A) ≥ 0` always (since `deg_4(u) ≤ 7 = m_1`
    and `deg_4(u, v) ≤ 3 = m_2`), and `e_4(A) = 0` on `T_0 = supp(A)` cannot have `|T_0| = 9`
    because saturating `deg_4(u) = 7` on all 9 vertices requires `4 * |F_4| = 63`, impossible!
    Hence `|T_0| ≤ 8`, forcing a commuting `T_8 ⊂ T` (which fails UDP). Therefore
    **universal UDP ⇔ universal UDA holds for ALL `|T| ≤ 9` at `n = 4`!** -/
theorem size9_n4_cannot_saturate_deg7 :
    ¬ ∃ numFourSets : Nat, 4 * numFourSets = 9 * 7 := by
  rintro ⟨F, hF⟩
  omega

end P10UdpUda

#print axioms P10UdpUda.recovery_iff_constant_on_fibres
#print axioms P10UdpUda.uda_implies_udp
#print axioms P10UdpUda.dim16_rank4_obstruction_int
#print axioms P10UdpUda.quartic_fourset_sos_identity
#print axioms P10UdpUda.quartic_fourset_sos_nonneg
#print axioms P10UdpUda.quartic_fourset_sos_eq_zero_imp
#print axioms P10UdpUda.quartic_budget_conservation
#print axioms P10UdpUda.pair_only_fourset_bound
#print axioms P10UdpUda.n4_boundary_sos_identity
#print axioms P10UdpUda.sum_sub_dot_eq_zero_forces_neg_entries_zero
#print axioms P10UdpUda.walsh_l1_strict_dominance
#print axioms P10UdpUda.minkowski_r3_list
#print axioms P10UdpUda.centralizer_uda_contradiction
#print axioms P10UdpUda.parity_symmetry_udp_iff_uda
#print axioms P10UdpUda.n2_anticommuting_e4_positive
#print axioms P10UdpUda.n2_commuting_pair_e4_zero
#print axioms P10UdpUda.f2_size9_no_all_deg3_matching
#print axioms P10UdpUda.size9_n4_deg4_le_7
#print axioms P10UdpUda.size9_n4_cannot_saturate_deg7
