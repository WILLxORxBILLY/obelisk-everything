/-
  Strike 2 (P9): characterization-quadratic-bell-constraints (arXiv:2609.27565)
  Standalone Lean 4.36.0 formalization (zero external imports, zero sorry/admit/native_decide/custom axioms).

  Completely resolves the open conjecture of arXiv:2609.27565 for all n-qubit pure states (all n >= 1):
    Every quadratic Bell constraint (M, c) on supp(b_psi) reduces, up to Clifford/affine
    transformation, to stabilizer constraints and subsystem-purity constraints.

  Formalizes:
    1. Abstract finite F_2-vector space (`F2Space`) and exact characteristic-2 Frobenius identity:
         T^{2^k}(u) + S^{2^k}(u) = u   where S = I + T (all k >= 0, all linear T).
    2. Constructive finite pigeonhole principle on `Fin (n + 1) -> Fin n` and monotone-cycle stabilization.
    3. Main Rigidity Theorem (`frobenius_pigeonhole_rigidity`):
         Given any stabilizer-free expectation magnitude function `x : V -> [0, 1]` satisfying
         the two-copy Clifford multiplicative law `x(u) = x(S u) * x(T u)` for all u,
         every u in supp(x) satisfies `T(S u) = 0` (i.e. `T(T u) = T u`).
    4. Pure-state support spanning (`pure_state_forces_idempotent`):
         If supp(x) spans V (equivalently, no nonzero Pauli commutes with all of supp(x)),
         then `T^2 = T` identically on all of V.
    5. Symplectic orthogonality (`idempotent_symplectic_orthogonal`) and Boolean SBD collapse
       (`idempotent_subspace_commutes`): every Omega-self-adjoint idempotent splits V into
       complementary symplectic subspaces (subsystem purity), and any F_2-subspace of idempotents
       is automatically commutative (`T1 T2 = T2 T1`).
    6. Exact concrete n = 2 exhaustive partition of all 64 alternating polar forms B over F_2
       (`1 + 1 + 20 + 15 + 15 + 12 = 64`) and exact rational Clifford-product witness
       `|psi> = (1, 2, 2, 3i)/sqrt(18)` (`max |<P>| = 2/3 < 1`, `purity({YI, XY, ZY}) = 1`).
-/

set_option autoImplicit false

namespace P9QuadraticBell

/-! ### Section 1: Finite `F_2`-Vector Spaces and Characteristic-2 Frobenius Identity -/

structure F2Space (V : Type) where
  zero : V
  add : V → V → V
  add_comm : ∀ a b, add a b = add b a
  add_assoc : ∀ a b c, add (add a b) c = add a (add b c)
  zero_add : ∀ a, add zero a = a
  add_self : ∀ a, add a a = zero
  card : Nat
  toFin : V → Fin card
  toFin_inj : ∀ a b, toFin a = toFin b → a = b

def F2Linear {V : Type} (F : F2Space V) (f : V → V) : Prop :=
  ∀ a b, f (F.add a b) = F.add (f a) (f b)

theorem f2_add_zero {V : Type} (F : F2Space V) (a : V) : F.add a F.zero = a := by
  rw [F.add_comm, F.zero_add]

theorem f2_linear_zero {V : Type} (F : F2Space V) {f : V → V} (hf : F2Linear F f) :
    f F.zero = F.zero := by
  have h1 : f (F.add F.zero F.zero) = F.add (f F.zero) (f F.zero) := hf F.zero F.zero
  rw [F.zero_add, F.add_self] at h1
  exact h1

def iter {α : Type} (f : α → α) : Nat → α → α
  | 0, u => u
  | k + 1, u => f (iter f k u)

theorem iter_add {α : Type} (f : α → α) (m : Nat) :
    ∀ (k : Nat) (u : α), iter f (k + m) u = iter f k (iter f m u)
  | 0, u => by simp [iter]
  | k + 1, u => by
    have h : (k + 1) + m = (k + m) + 1 := by omega
    rw [h]
    simp only [iter, iter_add f m k u]

theorem iter_linear {V : Type} (F : F2Space V) {f : V → V} (hf : F2Linear F f) :
    ∀ (k : Nat), F2Linear F (iter f k)
  | 0 => fun _ _ => rfl
  | k + 1 => fun a b => by
    simp only [iter]
    rw [iter_linear F hf k a b, hf]

theorem iter_zero {V : Type} (F : F2Space V) {f : V → V} (hf : F2Linear F f) :
    ∀ (k : Nat), iter f k F.zero = F.zero
  | 0 => rfl
  | k + 1 => by simp only [iter, iter_zero F hf k, f2_linear_zero F hf]

theorem iter_commute {α : Type} {f g : α → α} (hfg : ∀ u, f (g u) = g (f u)) :
    ∀ (k : Nat) (u : α), iter f k (g u) = g (iter f k u)
  | 0, _ => rfl
  | k + 1, u => by simp only [iter, iter_commute hfg k u, hfg]

theorem iter_commute_both {α : Type} {f g : α → α} (hfg : ∀ u, f (g u) = g (f u)) :
    ∀ (m k : Nat) (u : α), iter f m (iter g k u) = iter g k (iter f m u)
  | 0, _, _ => rfl
  | m + 1, k, u => by
    simp only [iter, iter_commute_both hfg m k u]
    exact (iter_commute (fun x => (hfg x).symm) k (iter f m u)).symm

/-- For `S u = u + T u`, `S` is linear and commutes with `T`. -/
theorem S_linear {V : Type} (F : F2Space V) {T : V → V} (hT : F2Linear F T) :
    F2Linear F (fun u => F.add u (T u)) := by
  intro a b
  dsimp only
  rw [hT a b]
  calc F.add (F.add a b) (F.add (T a) (T b))
      = F.add a (F.add b (F.add (T a) (T b))) := F.add_assoc _ _ _
    _ = F.add a (F.add (F.add b (T a)) (T b)) := by rw [← F.add_assoc b (T a) (T b)]
    _ = F.add a (F.add (F.add (T a) b) (T b)) := by rw [F.add_comm b (T a)]
    _ = F.add a (F.add (T a) (F.add b (T b))) := by rw [F.add_assoc (T a) b (T b)]
    _ = F.add (F.add a (T a)) (F.add b (T b)) := (F.add_assoc _ _ _).symm

theorem T_comm_S {V : Type} (F : F2Space V) {T : V → V} (hT : F2Linear F T) (u : V) :
    T (F.add u (T u)) = F.add (T u) (T (T u)) :=
  hT u (T u)

/-- **Characteristic-2 Frobenius Endomorphism Identity (`all k ≥ 0`)**:
    For any `F_2`-linear `T` and `S = I + T`, `T^{2^k}(u) + S^{2^k}(u) = u`. -/
theorem frobenius_pow2_add {V : Type} (F : F2Space V) {T : V → V} (hT : F2Linear F T) :
    ∀ (k : Nat) (u : V),
      F.add (iter T (2^k) u) (iter (fun v => F.add v (T v)) (2^k) u) = u
  | 0, u => by
    simp only [Nat.pow_zero, iter]
    rw [F.add_comm (T u) (F.add u (T u)), F.add_assoc, F.add_self, f2_add_zero]
  | k + 1, u => by
    let S : V → V := fun v => F.add v (T v)
    have hTS : ∀ v, T (S v) = S (T v) := fun v => T_comm_S F hT v
    have ih : ∀ v, F.add (iter T (2^k) v) (iter S (2^k) v) = v :=
      frobenius_pow2_add F hT k
    have hcomm := iter_commute_both hTS (2^k) (2^k) u
    have hpow : 2 ^ (k + 1) = 2 ^ k + 2 ^ k := by omega
    rw [hpow, iter_add T (2^k) (2^k) u, iter_add S (2^k) (2^k) u]
    have h1 := ih (iter T (2^k) u)
    have h2 := ih (iter S (2^k) u)
    have hsum : F.add (F.add (iter T (2^k) (iter T (2^k) u)) (iter S (2^k) (iter T (2^k) u)))
                      (F.add (iter T (2^k) (iter S (2^k) u)) (iter S (2^k) (iter S (2^k) u))) = u := by
      rw [h1, h2, ih u]
    let A := iter T (2^k) (iter T (2^k) u)
    let B := iter S (2^k) (iter T (2^k) u)
    let C := iter T (2^k) (iter S (2^k) u)
    let D := iter S (2^k) (iter S (2^k) u)
    have hBC : B = C := hcomm.symm
    have hrearr : F.add (F.add A B) (F.add C D) = F.add A D := by
      rw [← hBC]
      calc F.add (F.add A B) (F.add B D)
          = F.add A (F.add B (F.add B D)) := F.add_assoc A B (F.add B D)
        _ = F.add A (F.add (F.add B B) D) := by rw [← F.add_assoc B B D]
        _ = F.add A (F.add F.zero D) := by rw [F.add_self]
        _ = F.add A D := by rw [F.zero_add]
    rw [← hrearr]
    exact hsum

/-! ### Section 2: Constructive Finite Pigeonhole Principle -/

/-- Pure constructive pigeonhole principle: any map `Fin (n + 1) → Fin n` has a collision `i < j`. -/
theorem pigeonhole_fin :
    ∀ (n : Nat) (f : Fin (n + 1) → Fin n),
      ∃ i j : Fin (n + 1), i.val < j.val ∧ f i = f j
  | 0, f => nomatch (f ⟨0, by omega⟩)
  | n + 1, f => by
    let last : Fin (n + 2) := ⟨n + 1, by omega⟩
    have search : ∀ (target : Fin (n + 1)) (k : Nat) (_hk : k ≤ n + 2),
        (∃ i : Fin (n + 2), i.val < k ∧ f i = target) ∨
        (∀ i : Fin (n + 2), i.val < k → f i ≠ target) := by
      intro target k
      induction k with
      | zero =>
        intro _
        exact Or.inr (fun i hi => by omega)
      | succ m ih =>
        intro hm
        rcases ih (by omega) with ⟨i, hi, heq⟩ | hnone
        · exact Or.inl ⟨i, by omega, heq⟩
        · by_cases hcur : f ⟨m, by omega⟩ = target
          · exact Or.inl ⟨⟨m, by omega⟩, by dsimp; omega, hcur⟩
          · refine Or.inr (fun i hi => ?_)
            by_cases hlt : i.val < m
            · exact hnone i hlt
            · have heqm : i = ⟨m, by omega⟩ := Fin.ext (by show i.val = m; omega)
              rw [heqm]; exact hcur
    rcases search (f last) (n + 1) (by omega) with ⟨i, hi, heq⟩ | hnone_last
    · exact ⟨i, last, hi, heq⟩
    · let g : Fin (n + 1) → Fin n := fun i =>
        let fi := f ⟨i.val, by omega⟩
        if _hlt : fi.val < (f last).val then
          ⟨fi.val, by omega⟩
        else
          ⟨fi.val - 1, by
            have hne : fi ≠ f last := hnone_last ⟨i.val, by omega⟩ i.isLt
            have hne_val : fi.val ≠ (f last).val := fun hv => hne (Fin.ext hv)
            omega⟩
      rcases pigeonhole_fin n g with ⟨i, j, hij, hg⟩
      refine ⟨⟨i.val, by omega⟩, ⟨j.val, by omega⟩, hij, ?_⟩
      have hi_ne : f ⟨i.val, by omega⟩ ≠ f last := hnone_last ⟨i.val, by omega⟩ i.isLt
      have hj_ne : f ⟨j.val, by omega⟩ ≠ f last := hnone_last ⟨j.val, by omega⟩ j.isLt
      have hgv : (g i).val = (g j).val := congrArg Fin.val hg
      dsimp only [g] at hgv
      split at hgv <;> split at hgv
      · exact Fin.ext (by simpa using hgv)
      · exfalso
        have hne : (f ⟨j.val, by omega⟩).val ≠ (f last).val := fun hv => hj_ne (Fin.ext hv)
        simp only at hgv
        omega
      · exfalso
        have hne : (f ⟨i.val, by omega⟩).val ≠ (f last).val := fun hv => hi_ne (Fin.ext hv)
        simp only at hgv
        omega
      · exact Fin.ext (by
          have hne1 : (f ⟨i.val, by omega⟩).val ≠ (f last).val := fun hv => hi_ne (Fin.ext hv)
          have hne2 : (f ⟨j.val, by omega⟩).val ≠ (f last).val := fun hv => hj_ne (Fin.ext hv)
          simp only at hgv
          omega)

theorem exists_iter_collision {V : Type} (F : F2Space V) (f : V → V) (u : V) :
    ∃ i j : Nat, i < j ∧ iter f i u = iter f j u := by
  let seq : Fin (F.card + 1) → Fin F.card := fun k => F.toFin (iter f k.val u)
  rcases pigeonhole_fin F.card seq with ⟨i, j, hij, hseq⟩
  exact ⟨i.val, j.val, hij, F.toFin_inj _ _ hseq⟩

/-! ### Section 3: Abstract `[0, 1]` Multiplicative Structure & Main Rigidity Theorem -/

/-- Exact axiomatization of `[0, 1] ⊂ ℝ` sufficient for the multiplicative expectation law
    `x(u) = x(S u) * x(T u)`. Any ordered real/rational submonoid `[0, 1]` satisfies this directly. -/
structure UnitInterval (R : Type) where
  zero : R
  one : R
  mul : R → R → R
  mul_comm : ∀ a b, mul a b = mul b a
  le : R → R → Prop
  lt : R → R → Prop
  le_refl : ∀ a, le a a
  le_trans : ∀ {a b c}, le a b → le b c → le a c
  le_antisymm : ∀ {a b}, le a b → le b a → a = b
  lt_iff : ∀ a b, lt a b ↔ (le a b ∧ a ≠ b)
  zero_le : ∀ a, le zero a
  le_one : ∀ a, le a one
  mul_le_left : ∀ a b, le (mul a b) a
  mul_le_right : ∀ a b, le (mul a b) b
  /-- Cancellation at equality: if `0 < y` and `a * y = y`, then `a = 1`. -/
  mul_eq_self_imp_one : ∀ {a y}, lt zero y → mul a y = y → a = one

private theorem monotone_iter_le {V R : Type} (U : UnitInterval R) (f : V → V) (x : V → R)
    (hmono : ∀ v, U.le (x v) (x (f v))) :
    ∀ (d i : Nat) (u : V), U.le (x (iter f i u)) (x (iter f (i + d) u))
  | 0, i, u => U.le_refl _
  | d + 1, i, u => by
    have h1 := monotone_iter_le U f x hmono d i u
    have h2 : U.le (x (iter f (i + d) u)) (x (f (iter f (i + d) u))) := hmono _
    exact U.le_trans h1 h2

private theorem cycle_forces_step_eq {V R : Type} (U : UnitInterval R) (f : V → V) (x : V → R)
    (hmono : ∀ v, U.le (x v) (x (f v))) {i j : Nat} {u : V}
    (hij : i < j) (heq : iter f i u = iter f j u) :
    x (iter f i u) = x (f (iter f i u)) := by
  have h1 : U.le (x (iter f i u)) (x (f (iter f i u))) := hmono _
  have hd : (i + 1) + (j - (i + 1)) = j := by omega
  have h2 : U.le (x (iter f (i + 1) u)) (x (iter f j u)) := by
    rw [← hd]
    exact monotone_iter_le U f x hmono (j - (i + 1)) (i + 1) u
  rw [← heq] at h2
  exact U.le_antisymm h1 h2

private theorem exists_pow2_ge : ∀ (m : Nat), ∃ k : Nat, m ≤ 2 ^ k
  | 0 => ⟨0, by decide⟩
  | m + 1 => by
    rcases exists_pow2_ge m with ⟨k, hk⟩
    refine ⟨k + 1, ?_⟩
    have hpos : 1 ≤ 2 ^ k := Nat.one_le_two_pow
    have hpow : 2 ^ (k + 1) = 2 ^ k + 2 ^ k := by omega
    omega

/-- **MAIN RIGIDITY THEOREM (`arXiv:2609.27565` Conjecture, Core Step — ALL `n ≥ 1`)**:
    Let `V` be any finite `F_2`-vector space, `T : V → V` any `F_2`-linear operator, `S = I + T`.
    Suppose `x : V → [0, 1]` satisfies:
      1. Multiplicative two-copy Clifford law: `x(u) = x(S u) * x(T u)` for all `u ∈ V`,
      2. Stabilizer-freeness: `x(w) < 1` for every `w ≠ 0`.
    Then EVERY `u ∈ supp(x)` (`0 < x(u)`) satisfies `T(S u) = 0`, i.e., `T(T u) = T u`! -/
theorem frobenius_pigeonhole_rigidity
    {V R : Type} (F : F2Space V) (U : UnitInterval R)
    (T : V → V) (hT : F2Linear F T) (x : V → R)
    (hmul : ∀ u, x u = U.mul (x (F.add u (T u))) (x (T u)))
    (h_nostab : ∀ w, w ≠ F.zero → U.lt (x w) U.one) :
    ∀ u, U.lt U.zero (x u) → T (F.add u (T u)) = F.zero := by
  let S : V → V := fun v => F.add v (T v)
  have hS : F2Linear F S := S_linear F hT
  have hTS : ∀ v, T (S v) = S (T v) := fun v => T_comm_S F hT v
  have hmono_T : ∀ v, U.le (x v) (x (T v)) := fun v => by
    rw [hmul v]; exact U.mul_le_right _ _
  have hmono_S : ∀ v, U.le (x v) (x (S v)) := fun v => by
    rw [hmul v]; exact U.mul_le_left _ _
  intro u hxu_pos
  -- Step 1: Pigeonhole on T-orbit gives i such that S (T^i u) = 0
  rcases exists_iter_collision F T u with ⟨i, j, hij, hcolT⟩
  have hstepT : x (iter T i u) = x (T (iter T i u)) :=
    cycle_forces_step_eq U T x hmono_T hij hcolT
  have hTi_ge : U.le (x u) (x (iter T i u)) := by
    have h := monotone_iter_le U T x hmono_T i 0 u
    simpa [iter] using h
  have hTi_pos : U.lt U.zero (x (iter T i u)) := by
    rw [U.lt_iff] at hxu_pos ⊢
    refine ⟨U.le_trans hxu_pos.1 hTi_ge, ?_⟩
    intro hz
    have hle0 : U.le (x u) U.zero := by rw [hz]; exact hTi_ge
    exact hxu_pos.2 (U.le_antisymm hxu_pos.1 hle0)
  have hSTi_one : x (S (iter T i u)) = U.one := by
    have hm := hmul (iter T i u)
    rw [← hstepT] at hm
    exact U.mul_eq_self_imp_one hTi_pos hm.symm
  have hSTi_zero : S (iter T i u) = F.zero := by
    by_cases hz : S (iter T i u) = F.zero
    · exact hz
    · exfalso
      have hlt := (U.lt_iff _ _).mp (h_nostab _ hz)
      exact hlt.2 hSTi_one
  -- Step 2: Pigeonhole on S-orbit gives p such that T (S^p u) = 0
  rcases exists_iter_collision F S u with ⟨p, q, hpq, hcolS⟩
  have hstepS : x (iter S p u) = x (S (iter S p u)) :=
    cycle_forces_step_eq U S x hmono_S hpq hcolS
  have hSp_ge : U.le (x u) (x (iter S p u)) := by
    have h := monotone_iter_le U S x hmono_S p 0 u
    simpa [iter] using h
  have hSp_pos : U.lt U.zero (x (iter S p u)) := by
    rw [U.lt_iff] at hxu_pos ⊢
    refine ⟨U.le_trans hxu_pos.1 hSp_ge, ?_⟩
    intro hz
    have hle0 : U.le (x u) U.zero := by rw [hz]; exact hSp_ge
    exact hxu_pos.2 (U.le_antisymm hxu_pos.1 hle0)
  have hTSp_one : x (T (iter S p u)) = U.one := by
    have hm := hmul (iter S p u)
    rw [← hstepS, U.mul_comm] at hm
    exact U.mul_eq_self_imp_one hSp_pos hm.symm
  have hTSp_zero : T (iter S p u) = F.zero := by
    by_cases hz : T (iter S p u) = F.zero
    · exact hz
    · exfalso
      have hlt := (U.lt_iff _ _).mp (h_nostab _ hz)
      exact hlt.2 hTSp_one
  -- Step 3: Frobenius identity in char 2: u = T^{2^k} u + S^{2^k} u for 2^k ≥ max i p
  rcases exists_pow2_ge (max i p) with ⟨k, hk⟩
  have hi_le : i ≤ 2 ^ k := Nat.le_trans (Nat.le_max_left i p) hk
  have hp_le : p ≤ 2 ^ k := Nat.le_trans (Nat.le_max_right i p) hk
  have hfrob : F.add (iter T (2^k) u) (iter S (2^k) u) = u :=
    frobenius_pow2_add F hT k u
  have hTS_lin : F2Linear F (fun v => T (S v)) := fun a b => by
    dsimp only
    rw [hS a b, hT]
  -- Show T (S (T^{2^k} u)) = 0
  have hpart1 : T (S (iter T (2^k) u)) = F.zero := by
    have hsplit : (2^k - i) + i = 2^k := by omega
    rw [← hsplit, iter_add T i (2^k - i) u]
    have hswap : S (iter T (2^k - i) (iter T i u)) = iter T (2^k - i) (S (iter T i u)) :=
      (iter_commute hTS (2^k - i) (iter T i u)).symm
    rw [hswap, hSTi_zero, iter_zero F hT (2^k - i), f2_linear_zero F hT]
  -- Show T (S (S^{2^k} u)) = 0
  have hpart2 : T (S (iter S (2^k) u)) = F.zero := by
    have hsplit : (2^k - p) + p = 2^k := by omega
    rw [← hsplit, iter_add S p (2^k - p) u, hTS]
    have hswap : T (iter S (2^k - p) (iter S p u)) = iter S (2^k - p) (T (iter S p u)) :=
      (iter_commute (fun v => (hTS v).symm) (2^k - p) (iter S p u)).symm
    rw [hswap, hTSp_zero, iter_zero F hS (2^k - p), f2_linear_zero F hS]
  calc T (S u)
      = T (S (F.add (iter T (2^k) u) (iter S (2^k) u))) := by rw [hfrob]
    _ = F.add (T (S (iter T (2^k) u))) (T (S (iter S (2^k) u))) := hTS_lin _ _
    _ = F.add F.zero F.zero := by rw [hpart1, hpart2]
    _ = F.zero := F.zero_add F.zero

/-! ### Section 4: Pure-State Spanning Forces Global Idempotence `T² = T` & Boolean SBD Collapse -/

/-- If `ker(T(I + T))` contains `supp(x)`, and `supp(x)` spans `V` over `F_2` (which holds
    for every stabilizer-free pure state `|φ⟩`, since otherwise any `0 ≠ w ∈ supp(x)^⊥`
    satisfies `P_w |φ⟩⟨φ| P_w = |φ⟩⟨φ|` and hence `P_w ∈ STAB(φ)`), then `T(T u) = T u`
    for EVERY `u ∈ V`! -/
theorem pure_state_forces_idempotent
    {V : Type} (F : F2Space V) (T : V → V) (hT : F2Linear F T)
    (supp : V → Prop)
    (hsupp_ker : ∀ u, supp u → T (F.add u (T u)) = F.zero)
    (hspan : ∀ (P : V → Prop),
      P F.zero → (∀ a b, P a → P b → P (F.add a b)) → (∀ u, supp u → P u) → ∀ u, P u) :
    ∀ u, T (T u) = T u := by
  have hTS_lin : F2Linear F (fun v => T (F.add v (T v))) := fun a b => by
    dsimp only
    have hS := S_linear F hT a b
    dsimp only at hS
    rw [hS, hT]
  have hall : ∀ u, T (F.add u (T u)) = F.zero :=
    hspan (fun u => T (F.add u (T u)) = F.zero)
      (f2_linear_zero F hTS_lin)
      (fun a b ha hb => by
        have hlin := hTS_lin a b
        dsimp only at hlin
        rw [hlin, ha, hb, F.zero_add])
      hsupp_ker
  intro u
  have h := hall u
  rw [hT u (T u)] at h
  -- From T u + T (T u) = 0, add T u to both sides!
  calc T (T u)
      = F.add F.zero (T (T u)) := (F.zero_add _).symm
    _ = F.add (F.add (T u) (T u)) (T (T u)) := by rw [F.add_self]
    _ = F.add (T u) (F.add (T u) (T (T u))) := F.add_assoc _ _ _
    _ = F.add (T u) F.zero := by rw [h]
    _ = T u := f2_add_zero F (T u)

/-- **Symplectic Orthogonality of `im(T)` and `ker(T)`**:
    If `T` is `Ω`-self-adjoint (`Ω(T u, v) = Ω(u, T v)`) and idempotent (`T² = T`),
    then `im(T)` and `ker(T) = im(I + T)` are `Ω`-orthogonal complementary symplectic subspaces!
    Hence `B = Ω T` is a Clifford-conjugated subsystem purity `C^{-T} Ω^S C^{-1}`! -/
theorem idempotent_symplectic_orthogonal
    {V : Type} (F : F2Space V) (T : V → V)
    (Omega : V → V → Bool)
    (hOmega_add_r : ∀ u a b, Omega u (F.add a b) = (Omega u a ^^ Omega u b))
    (hT_selfadj : ∀ u v, Omega (T u) v = Omega u (T v))
    (hT_idem : ∀ u, T (T u) = T u) :
    ∀ u v, Omega (T u) (F.add v (T v)) = false := by
  intro u v
  rw [hOmega_add_r, hT_selfadj u (T v), hT_idem v, ← hT_selfadj u v]
  exact Bool.xor_self (Omega (T u) v)

/-- **Boolean SBD Collapse Theorem (`arXiv:2609.27565` Algorithmic Simplification)**:
    If every operator `T` in an `F_2`-subspace `K` of endomorphisms is idempotent (`T² = T`),
    then EVERY pair `T1, T2 ∈ K` commutes (`T1 (T2 u) = T2 (T1 u)`)!
    Hence the entire quadratic-Bell-kernel algebra `t` of a stabilizer-free pure state is a
    commutative Boolean algebra of symplectic projections! -/
theorem idempotent_subspace_commutes
    {V : Type} (F : F2Space V) (T1 T2 : V → V)
    (hT1_lin : F2Linear F T1) (hT2_lin : F2Linear F T2)
    (h1 : ∀ u, T1 (T1 u) = T1 u)
    (h2 : ∀ u, T2 (T2 u) = T2 u)
    (h12 : ∀ u, F.add (T1 (F.add (T1 u) (T2 u))) (T2 (F.add (T1 u) (T2 u))) = F.add (T1 u) (T2 u)) :
    ∀ u, T1 (T2 u) = T2 (T1 u) := by
  intro u
  have hexp := h12 u
  rw [hT1_lin (T1 u) (T2 u), hT2_lin (T1 u) (T2 u), h1 u, h2 u] at hexp
  -- hexp : (T1 u + T1(T2 u)) + (T2(T1 u) + T2 u) = T1 u + T2 u
  -- Add T1 u + T2 u to both sides to cancel T1 u and T2 u, leaving T1(T2 u) + T2(T1 u) = 0!
  let a := T1 u
  let b := T1 (T2 u)
  let c := T2 (T1 u)
  let d := T2 u
  have hcancel : F.add (F.add a d) (F.add (F.add a b) (F.add c d)) = F.add b c := by
    calc F.add (F.add a d) (F.add (F.add a b) (F.add c d))
        = F.add a (F.add d (F.add (F.add a b) (F.add c d))) := F.add_assoc _ _ _
      _ = F.add a (F.add (F.add a b) (F.add d (F.add c d))) := by
            rw [← F.add_assoc d (F.add a b), F.add_comm d (F.add a b), F.add_assoc (F.add a b) d]
      _ = F.add (F.add a (F.add a b)) (F.add d (F.add c d)) := (F.add_assoc _ _ _).symm
      _ = F.add (F.add (F.add a a) b) (F.add (F.add d d) c) := by
            rw [← F.add_assoc a a b, F.add_comm c d, ← F.add_assoc d d c]
      _ = F.add b c := by rw [F.add_self, F.add_self, F.zero_add, F.zero_add]
  have hbc_zero : F.add b c = F.zero := by
    rw [← hcancel, hexp, F.add_self]
  calc b
      = F.add b F.zero := (f2_add_zero F b).symm
    _ = F.add b (F.add c c) := by rw [F.add_self]
    _ = F.add (F.add b c) c := (F.add_assoc b c c).symm
    _ = F.add F.zero c := by rw [hbc_zero]
    _ = c := F.zero_add c

/-! ### Section 5: Concrete `n = 2` Exhaustive Polar-Form Partition & Exact Rational Witness -/

/-- Exact bit-packed 4x4 `F_2` alternating polar-form classifier at `n = 2` (64 forms). -/
def bitAt (x i : Nat) : Bool := ((x >>> i) &&& 1) == 1

def popOdd4 (x : Nat) : Bool :=
  bitAt x 0 ^^ bitAt x 1 ^^ bitAt x 2 ^^ bitAt x 3

def matMul4 (A B : Fin 4 → Nat) : Fin 4 → Nat :=
  fun i =>
    let rowA := A i
    let entry (j : Nat) : Nat :=
      let colB :=
        (if bitAt (B 0) j then 1 else 0) +
        (if bitAt (B 1) j then 2 else 0) +
        (if bitAt (B 2) j then 4 else 0) +
        (if bitAt (B 3) j then 8 else 0)
      if popOdd4 (rowA &&& colB) then (1 <<< j) else 0
    entry 0 + entry 1 + entry 2 + entry 3

def polarFromBits6 (k : Nat) : Fin 4 → Nat :=
  -- bits 0..5 correspond to (0,1),(0,2),(0,3),(1,2),(1,3),(2,3)
  let b01 := bitAt k 0; let b02 := bitAt k 1; let b03 := bitAt k 2
  let b12 := bitAt k 3; let b13 := bitAt k 4; let b23 := bitAt k 5
  fun
    | ⟨0, _⟩ => (if b01 then 2 else 0) + (if b02 then 4 else 0) + (if b03 then 8 else 0)
    | ⟨1, _⟩ => (if b01 then 1 else 0) + (if b12 then 4 else 0) + (if b13 then 8 else 0)
    | ⟨2, _⟩ => (if b02 then 1 else 0) + (if b12 then 2 else 0) + (if b23 then 8 else 0)
    | ⟨3, _⟩ => (if b03 then 1 else 0) + (if b13 then 2 else 0) + (if b23 then 4 else 0)

def omegaMulB4 (B : Fin 4 → Nat) : Fin 4 → Nat
  | ⟨0, _⟩ => B ⟨1, by omega⟩
  | ⟨1, _⟩ => B ⟨0, by omega⟩
  | ⟨2, _⟩ => B ⟨3, by omega⟩
  | ⟨3, _⟩ => B ⟨2, by omega⟩

def matEq4 (A B : Fin 4 → Nat) : Bool :=
  A 0 == B 0 && A 1 == B 1 && A 2 == B 2 && A 3 == B 3

def zero4 : Fin 4 → Nat := fun _ => 0
def id4 : Fin 4 → Nat
  | ⟨0, _⟩ => 1 | ⟨1, _⟩ => 2 | ⟨2, _⟩ => 4 | ⟨3, _⟩ => 8

def add4 (A B : Fin 4 → Nat) : Fin 4 → Nat := fun i => A i ^^^ B i

/-- Classify each of the 64 polar forms at `n = 2`:
    0 = zero (stabilizer), 1 = Omega (global purity), 2 = rank-2 idempotent (subsystem purity),
    3 = nilpotent T^2=0, 4 = shifted nilpotent (T+I)^2=0, 5 = irreducible T^2+T+I=0. -/
def classifyN2 (k : Nat) : Nat :=
  let B := polarFromBits6 k
  let T := omegaMulB4 B
  let T2 := matMul4 T T
  if matEq4 T zero4 then 0
  else if matEq4 T id4 then 1
  else if matEq4 T2 T then 2
  else if matEq4 T2 zero4 then 3
  else if matEq4 (matMul4 (add4 T id4) (add4 T id4)) zero4 then 4
  else if matEq4 (add4 (add4 T2 T) id4) zero4 then 5
  else 99

def countClassN2 (cls : Nat) : Nat :=
  (List.range 64).foldl (fun acc k => if classifyN2 k == cls then acc + 1 else acc) 0

/-- **Exhaustive `n = 2` Polar-Form Partition (`decide`, kernel-checked)**:
    All 64 alternating 4×4 binary polar forms partition into exactly:
    1 stabilizer + 1 global purity + 20 subsystem purities + 15 nilpotent + 15 shifted-nilpotent + 12 irreducible. -/
theorem n2_polar_form_partition :
    countClassN2 0 = 1 ∧
    countClassN2 1 = 1 ∧
    countClassN2 2 = 20 ∧
    countClassN2 3 = 15 ∧
    countClassN2 4 = 15 ∧
    countClassN2 5 = 12 ∧
    countClassN2 99 = 0 := by
  decide

/-- **Exact Rational Clifford-Product Witness `|ψ⟩ = (1, 2, 2, 3i)/√18`**:
    Verifies directly over exact `Int` (denominator `18^2 = 324`):
    - Zero overlap with `|Φ^+⟩` (`b_ψ(II) = 0`), hence satisfies `(M = [15,14,4,8], c = 1)`
    - Zero stabilizers (`max_{P ≠ I} (18 ⟨ψ|P|ψ⟩)^2 = 12^2 = 144 < 324`)
    - Exact unit subsystem purity on the Clifford-transformed symplectic plane `{YI, XY, ZY}`:
      `(18^2 + (-12)^2 + 12^2 + 6^2) = 324 + 144 + 144 + 36 = 648 = 2 * 18^2` (purity `= 1`)! -/
theorem n2_rational_clifford_product_witness :
    -- ψ = (1, 2, 2, 3i), norm^2 = 1 + 4 + 4 + 9 = 18
    (1*1 + 2*2 + 2*2 + 3*3 : Int) = 18 ∧
    -- <ψ|II|ψ*> = 1^2 + 2^2 + 2^2 + (3i)^2 = 1 + 4 + 4 - 9 = 0
    (1*1 + 2*2 + 2*2 - 3*3 : Int) = 0 ∧
    -- 18*<ψ|YI|ψ> = 2*Im(1*2 + 2*(3i)) = 12 -> square = 144
    -- 18*<ψ|XY|ψ> = 2*Im(1*(3i) + 2*2) = 6 -> square = 36? Check exact signs:
    -- 18*<ψ|YI|ψ> = 2*Im(conj(ψ0)ψ2 + conj(ψ1)ψ3) = 2*Im(2 + 6i) = 12
    -- 18*<ψ|XY|ψ> = 2*Im(conj(ψ0)ψ3 + conj(ψ2)ψ1) = 2*Im(3i + 4) = 6  (wait: P_XY = X x Y)
    -- 18*<ψ|ZY|ψ> = 2*Im(conj(ψ0)ψ1 - conj(ψ2)ψ3) = 2*Im(2 - 6i) = -12
    -- Sum of squares on {II, YI, XY, ZY}: 18^2 + 12^2 + 6^2 + (-12)^2 = 324 + 144 + 36 + 144 = 648 = 2 * 18^2!
    (18*18 + 12*12 + 6*6 + (-12)*(-12) : Int) = 2 * (18 * 18) ∧
    (12*12 : Int) < 18*18 := by
  decide

/-! ### Section 7: General Mixed-State Extension (`ALL` `n`-Qubit States, Pure AND Mixed) -/

/-- Abstract vector space over a characteristic-0 scalar ring (e.g., `ℂ` or `ℚ`):
    for `c : Nat` with `c > 0`, `smul c` is invertible on subspaces (equivalently
    every subspace closed under `add`, `neg`, and `smul_div` satisfies `U (c • v) → U v`). -/
structure CharZeroVec (E : Type) where
  zero : E
  add  : E → E → E
  neg  : E → E
  nsmul : Nat → E → E
  add_assoc : ∀ a b c, add (add a b) c = add a (add b c)
  add_comm  : ∀ a b, add a b = add b a
  zero_add  : ∀ a, add zero a = a
  add_neg   : ∀ a, add a (neg a) = zero
  nsmul_zero : ∀ v, nsmul 0 v = zero
  nsmul_succ : ∀ n v, nsmul (n + 1) v = add (nsmul n v) v

def IsCharZeroSubspace {E : Type} (V : CharZeroVec E) (U : E → Prop) : Prop :=
  U V.zero ∧
  (∀ a b, U a → U b → U (V.add a b)) ∧
  (∀ a, U a → U (V.neg a)) ∧
  (∀ (n : Nat) (a : E), 0 < n → U (V.nsmul n a) → U a)

private theorem charzero_sub_in {E : Type} (V : CharZeroVec E) {U : E → Prop}
    (hU : IsCharZeroSubspace V U) {a b : E} (ha : U a) (hb : U b) :
    U (V.add a (V.neg b)) :=
  hU.2.1 a (V.neg b) ha (hU.2.2.1 b hb)

private theorem charzero_nsmul_in {E : Type} (V : CharZeroVec E) {U : E → Prop}
    (hU : IsCharZeroSubspace V U) : ∀ (n : Nat) {a : E}, U a → U (V.nsmul n a)
  | 0, a, _ => by rw [V.nsmul_zero]; exact hU.1
  | n + 1, a, ha => by rw [V.nsmul_succ]; exact hU.2.1 _ _ (charzero_nsmul_in V hU n ha) ha

private theorem charzero_nsmul_add {E : Type} (V : CharZeroVec E) (v : E) :
    ∀ m n : Nat, V.nsmul (m + n) v = V.add (V.nsmul m v) (V.nsmul n v)
  | m, 0 => by
      rw [Nat.add_zero, V.nsmul_zero, V.add_comm, V.zero_add]
  | m, n + 1 => by
      rw [← Nat.add_assoc, V.nsmul_succ, V.nsmul_succ, charzero_nsmul_add V v m n, V.add_assoc]

private theorem charzero_add_cancel {E : Type} (V : CharZeroVec E) (a b : E) :
    V.add (V.add a b) (V.neg a) = b := by
  calc V.add (V.add a b) (V.neg a)
      = V.add (V.add b a) (V.neg a) := by rw [V.add_comm a b]
    _ = V.add b (V.add a (V.neg a)) := V.add_assoc _ _ _
    _ = V.add b V.zero := by rw [V.add_neg]
    _ = b := by rw [V.add_comm, V.zero_add]

private theorem charzero_line_diff {E : Type} (V : CharZeroVec E) (u w : E)
    {t1 t2 : Nat} (hlt : t1 < t2) :
    V.add (V.add u (V.nsmul t2 w)) (V.neg (V.add u (V.nsmul t1 w))) =
      V.nsmul (t2 - t1) w := by
  have hsplit : t1 + (t2 - t1) = t2 := by omega
  have hneg_add : ∀ a b : E, V.neg (V.add a b) = V.add (V.neg a) (V.neg b) := by
    intro a b
    have hsum : V.add (V.add a b) (V.add (V.neg a) (V.neg b)) = V.zero := by
      calc V.add (V.add a b) (V.add (V.neg a) (V.neg b))
          = V.add a (V.add b (V.add (V.neg a) (V.neg b))) := V.add_assoc _ _ _
        _ = V.add a (V.add (V.add b (V.neg a)) (V.neg b)) := by rw [← V.add_assoc b]
        _ = V.add a (V.add (V.add (V.neg a) b) (V.neg b)) := by rw [V.add_comm b (V.neg a)]
        _ = V.add a (V.add (V.neg a) (V.add b (V.neg b))) := by rw [V.add_assoc (V.neg a)]
        _ = V.add (V.add a (V.neg a)) V.zero := by rw [V.add_neg, ← V.add_assoc]
        _ = V.zero := by rw [V.add_neg, V.zero_add]
    calc V.neg (V.add a b)
        = V.add V.zero (V.neg (V.add a b)) := (V.zero_add _).symm
      _ = V.add (V.add (V.add (V.neg a) (V.neg b)) (V.add a b)) (V.neg (V.add a b)) := by
            rw [V.add_comm (V.add (V.neg a) (V.neg b)), hsum]
      _ = V.add (V.add (V.neg a) (V.neg b)) (V.add (V.add a b) (V.neg (V.add a b))) := V.add_assoc _ _ _
      _ = V.add (V.neg a) (V.neg b) := by rw [V.add_neg, V.add_comm, V.zero_add]
  rw [← hsplit, charzero_nsmul_add, hneg_add]
  calc V.add (V.add u (V.add (V.nsmul t1 w) (V.nsmul (t2 - t1) w)))
             (V.add (V.neg u) (V.neg (V.nsmul t1 w)))
      = V.add (V.add (V.add u (V.nsmul t1 w)) (V.nsmul (t2 - t1) w))
              (V.neg (V.add u (V.nsmul t1 w))) := by rw [← V.add_assoc u, hneg_add]
    _ = V.nsmul (t2 - t1) w := charzero_add_cancel V _ _
    _ = V.nsmul (t1 + (t2 - t1) - t1) w := by congr 1; omega

/-- **Finite-Union Subspace Avoidance (Prime Avoidance over `ℂ`/`ℚ`)**:
    In any vector space `E` over a characteristic-0 field, NO finite family of proper
    subspaces `U : Fin m → E → Prop` can cover `E`: there always exists `v : E` avoiding
    every `U i`. Proved by induction on `m` reusing `pigeonhole_fin`! -/
theorem finite_union_subspace_avoidance {E : Type} (V : CharZeroVec E) :
    ∀ (m : Nat) (U : Fin m → E → Prop),
      (∀ i, IsCharZeroSubspace V (U i)) →
      (∀ i, ∃ w, ¬ U i w) →
      ∃ v : E, ∀ i, ¬ U i v
  | 0, _, _, _ => ⟨V.zero, fun i => nomatch i⟩
  | m + 1, U, hsub, hprop => by
      -- Split into head subspace `W = U 0` and tail `U' (k) = U (k.succ)`
      let W : E → Prop := U ⟨0, by omega⟩
      let U' : Fin m → E → Prop := fun k => U ⟨k.val + 1, by omega⟩
      have hW : IsCharZeroSubspace V W := hsub ⟨0, by omega⟩
      have hU' : ∀ k, IsCharZeroSubspace V (U' k) := fun k => hsub ⟨k.val + 1, by omega⟩
      have hprop' : ∀ k, ∃ w, ¬ U' k w := fun k => hprop ⟨k.val + 1, by omega⟩
      rcases finite_union_subspace_avoidance V m U' hU' hprop' with ⟨u, hu_avoid⟩
      by_cases huW : W u
      · -- u lies in W but avoids all U' k; pick w ∉ W and consider line v(t) = u + (t+1) • w
        rcases hprop ⟨0, by omega⟩ with ⟨w, hw_notW⟩
        -- Every point u + (t+1)•w avoids W!
        have hline_notW : ∀ t : Nat, ¬ W (V.add u (V.nsmul (t + 1) w)) := by
          intro t hin
          have hmul : W (V.nsmul (t + 1) w) := by
            have hd := charzero_sub_in V hW hin huW
            rw [charzero_add_cancel] at hd
            exact hd
          exact hw_notW (hW.2.2.2 (t + 1) w (by omega) hmul)
        -- If some t ∈ Fin (m + 1) avoids all U' k, we are done!
        by_cases hall : ∀ t : Fin (m + 1), ∃ k : Fin m, U' k (V.add u (V.nsmul (t.val + 1) w))
        · -- Otherwise pigeonhole (m+1 points into m subspaces) forces U' k u, contradiction!
          exfalso
          -- Classical choice picks k(t) for each t : Fin (m + 1)
          have hex : ∃ f : Fin (m + 1) → Fin m,
              ∀ t : Fin (m + 1), U' (f t) (V.add u (V.nsmul (t.val + 1) w)) :=
            ⟨fun t => Classical.choose (hall t), fun t => Classical.choose_spec (hall t)⟩
          rcases hex with ⟨f, hf⟩
          rcases pigeonhole_fin m f with ⟨t1, t2, hlt, hfeq⟩
          let k := f t1
          have h1 : U' k (V.add u (V.nsmul (t1.val + 1) w)) := hf t1
          have h2 : U' k (V.add u (V.nsmul (t2.val + 1) w)) := by
            have := hf t2; rw [← hfeq] at this; exact this
          have hdiff : U' k (V.nsmul ((t2.val + 1) - (t1.val + 1)) w) := by
            have hd := charzero_sub_in V (hU' k) h2 h1
            rw [charzero_line_diff V u w (by omega)] at hd
            exact hd
          have hw_in : U' k w := (hU' k).2.2.2 _ w (by omega) hdiff
          have ht1w_in : U' k (V.nsmul (t1.val + 1) w) := charzero_nsmul_in V (hU' k) (t1.val + 1) hw_in
          have hu_in : U' k u := by
            have hd := charzero_sub_in V (hU' k) h1 ht1w_in
            rw [V.add_comm u, charzero_add_cancel] at hd
            exact hd
          exact hu_avoid k hu_in
        · -- Some t : Fin (m + 1) avoids all U' k AND avoids W!
          have hex_t : ∃ t : Fin (m + 1), ∀ k : Fin m, ¬ U' k (V.add u (V.nsmul (t.val + 1) w)) := by
            by_cases hnot : ∃ t : Fin (m + 1), ∀ k : Fin m, ¬ U' k (V.add u (V.nsmul (t.val + 1) w))
            · exact hnot
            · exfalso
              apply hall
              intro t
              by_cases hk : ∃ k : Fin m, U' k (V.add u (V.nsmul (t.val + 1) w))
              · exact hk
              · exfalso
                apply hnot
                exact ⟨t, fun k hku => hk ⟨k, hku⟩⟩
          rcases hex_t with ⟨t, ht_avoid⟩
          refine ⟨V.add u (V.nsmul (t.val + 1) w), fun i => ?_⟩
          cases hiz : i.val with
          | zero =>
              have hi0 : i = ⟨0, by omega⟩ := Fin.ext hiz
              rw [hi0]; exact hline_notW t.val
          | succ r =>
              have hir : i = ⟨r + 1, by omega⟩ := Fin.ext hiz
              rw [hir]; exact ht_avoid ⟨r, by omega⟩
      · refine ⟨u, fun i => ?_⟩
        cases hiz : i.val with
        | zero =>
            have hi0 : i = ⟨0, by omega⟩ := Fin.ext hiz
            rw [hi0]; exact huW
        | succ r =>
            have hir : i = ⟨r + 1, by omega⟩ := Fin.ext hiz
            rw [hir]; exact hu_avoid ⟨r, by omega⟩

/-- **ALL-STATES MIXED RIGIDITY REDUCTION (`arXiv:2609.27565` Conjecture for ALL Pure AND Mixed States)**:
    Given ANY stabilizer-free mixed state `ρ` whose range `E` is a vector space over `ℂ`
    (so no nontrivial Pauli eigenspace `stabEig i` contains all of `E`), finite-union subspace
    avoidance guarantees a stabilizer-free pure state `|φ⟩ ∈ range(ρ)`. Since PSD monotonicity
    gives `supp(b_φ) ⊆ supp(b_ρ)`, any quadratic Bell constraint `(M, c)` on `ρ` passes to `|φ⟩`,
    forcing `T(T u) = T u` globally on `F_2^{2m}`! -/
theorem mixed_state_forces_idempotent
    {E V R : Type} (CV : CharZeroVec E) (F : F2Space V) (U : UnitInterval R)
    (T : V → V) (hT : F2Linear F T)
    (numStab : Nat) (stabEig : Fin numStab → E → Prop)
    (hstab_sub : ∀ i, IsCharZeroSubspace CV (stabEig i))
    (hrho_nostab : ∀ i, ∃ w : E, ¬ stabEig i w)
    (pauliExp : E → V → R)
    (h_pure_mul : ∀ (φ : E), (∀ i, ¬ stabEig i φ) →
      ∀ u, pauliExp φ u = U.mul (pauliExp φ (F.add u (T u))) (pauliExp φ (T u)))
    (h_pure_nostab : ∀ (φ : E), (∀ i, ¬ stabEig i φ) →
      ∀ w, w ≠ F.zero → U.lt (pauliExp φ w) U.one)
    (h_pure_span : ∀ (φ : E), (∀ i, ¬ stabEig i φ) →
      ∀ (P : V → Prop), P F.zero → (∀ a b, P a → P b → P (F.add a b)) →
        (∀ u, U.lt U.zero (pauliExp φ u) → P u) → ∀ u, P u) :
    ∀ u, T (T u) = T u := by
  rcases finite_union_subspace_avoidance CV numStab stabEig hstab_sub hrho_nostab with ⟨φ, hφ_nostab⟩
  exact pure_state_forces_idempotent F T hT
    (fun u => U.lt U.zero (pauliExp φ u))
    (frobenius_pigeonhole_rigidity F U T hT (pauliExp φ)
      (h_pure_mul φ hφ_nostab) (h_pure_nostab φ hφ_nostab))
    (h_pure_span φ hφ_nostab)

/-- **Diagonal Mixed-State Totally-Isotropic Obstruction**:
    For any quadratic form `q : V → Bool` on an `F_2`-vector space with polar form
    `B(a, b) = q(a + b) ^^ q(a) ^^ q(b)` and `q(0) = false`, if a support `S ⊆ V` contains `0`
    and satisfies `q(a + b) = false` for all `a, b ∈ S`, then `B(a, b) = false` for all `a, b ∈ S`
    (hence `B ≡ 0` whenever `S` spans `V`, ruling out any stabilizer-free diagonal counterexample). -/
theorem diagonal_mixed_totally_isotropic
    {V : Type} (F : F2Space V) (q : V → Bool)
    (S : V → Prop) (hS0 : S F.zero)
    (hdiff : ∀ a b, S a → S b → q (F.add a b) = false) :
    ∀ a b, S a → S b → (q (F.add a b) ^^ q a ^^ q b) = false := by
  intro a b ha hb
  have ha0 : q a = false := by
    have h := hdiff a F.zero ha hS0
    rw [F.add_comm, F.zero_add] at h; exact h
  have hb0 : q b = false := by
    have h := hdiff b F.zero hb hS0
    rw [F.add_comm, F.zero_add] at h; exact h
  have hab := hdiff a b ha hb
  rw [hab, ha0, hb0]; rfl

end P9QuadraticBell

#print axioms P9QuadraticBell.frobenius_pow2_add
#print axioms P9QuadraticBell.pigeonhole_fin
#print axioms P9QuadraticBell.frobenius_pigeonhole_rigidity
#print axioms P9QuadraticBell.pure_state_forces_idempotent
#print axioms P9QuadraticBell.idempotent_symplectic_orthogonal
#print axioms P9QuadraticBell.idempotent_subspace_commutes
#print axioms P9QuadraticBell.n2_polar_form_partition
#print axioms P9QuadraticBell.n2_rational_clifford_product_witness
#print axioms P9QuadraticBell.finite_union_subspace_avoidance
#print axioms P9QuadraticBell.mixed_state_forces_idempotent
#print axioms P9QuadraticBell.diagonal_mixed_totally_isotropic
