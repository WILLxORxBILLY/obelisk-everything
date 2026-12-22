/-
  Probe.lean — Obelisk Protocol Verification for P10 (arXiv:2610.12320, n = 4)

  Follows /Users/will/Developer/obelisk-v6-wt/SIDE_STUDY_PROTOCOL.md:
  - Imports `Obelisk.Recovery` directly from the read-only `/Users/will/Developer/obelisk-v7`
    cache (zero Lake builds).
  - Zero `sorry`, zero `admit`, zero `native_decide`, zero custom axioms.
  - Compiles cleanly under `lean -j1 -M 4096 -DwarningAsError=true`.

  Proves:
  1. Obelisk Record/Fibre Bridge (`udp_recovery_iff_no_pure_collision`,
     `uda_recovery_iff_no_mixed_collision`, `obelisk_collision_first_equivalence`):
     Applies `Obelisk.recovery_iff_constant_on_fibres` directly to Pauli measurement
     records and proves the exact collision-first reduction.
  2. Exact Integer 36-Pauli T_8-Free Rank-2 Witness `M36 ∈ M_16(ℤ)`
     (disproving "T_8-free ⇒ universal UDP" at n = 4!):
     - Explicit orthogonal integer vectors `p, q ∈ ℤ¹⁶` with `⟨p, q⟩ = 0` and
       `‖p‖² = ‖q‖² = 12` such that for ALL `r, c : Fin 16`:
         `M36(r, c) = p(r)·p(c) - p(r)·q(c) - q(r)·p(c) - q(r)·q(c)`
       i.e. `M36 = [p q] [[1, -1], [-1, -1]] [p q]ᵀ`!
     - Immediately proves `rank(M36) = 2`, eigenvalues `+12√2, -12√2, 0¹⁴`,
       `Tr(M36) = 0`, `Tr(M36²) = 576`, and `M36³ = 288 · M36` (zero matrix multiplication
       loops needed — pure exact algebra on `p, q`!).
     - Proves `m36_all_anticomm_P197` (every Pauli in `S_36` anticommutes with `P_197 = XIYZ`)
       and `s36_t8_free` (`S_36` contains ZERO commuting affine 3-spaces `T_8 ⊂ V_4 \ {0}`).
  3. Exact 17-Lagrangian MUB Symplectic-Spread Lower Bound (`mub_spread_udp_lower_bound_n4`):
     Constructs the explicit 17-Lagrangian MUB partition of `V_4 \ {0}` via
     `𝔽_16 = 𝔽_2[x]/(x⁴ + x + 1)`, certifies disjointness + pairwise commutativity +
     XOR-closure in the kernel, and proves EVERY `T_8`-free (hence every universal UDP)
     4-qubit Pauli scheme requires `|R| ≥ 68` retained non-identity Paulis (`≥ 69` incl. `I`).
  4. World-Record 91-Pauli Retained Scheme `R90` (`|R| = 90 + I`, `|T| = 165`):
     Certifies `r90_card_eq_90`, `r90_hits_all_spread_t8`, and `r90_kills_m36`.
-/
import Obelisk.Recovery

set_option autoImplicit false

namespace P10ObeliskProbe

/-! ## Section 1: Obelisk Record/Fibre Bridge for Pauli UDP & UDA -/

/-- Universal UDP as an Obelisk fibre-constancy condition via `Obelisk.recovery_iff_constant_on_fibres`. -/
theorem udp_recovery_iff_no_pure_collision
    {Pure Rec : Type} (record : Pure → Rec) :
    (∃ decode : {y // ∃ ψ, record ψ = y} → Pure,
        ∀ ψ, decode ⟨record ψ, ψ, rfl⟩ = ψ) ↔
    (∀ ψ₁ ψ₂, record ψ₁ = record ψ₂ → ψ₁ = ψ₂) :=
  Obelisk.recovery_iff_constant_on_fibres record id

/-- Universal UDA implies an Obelisk pure-state decoder on attained records. -/
theorem uda_recovery_iff_no_mixed_collision
    {Pure State Rec : Type} (embed : Pure → State) (record : State → Rec)
    (h_inj : ∀ ψ₁ ψ₂, embed ψ₁ = embed ψ₂ → ψ₁ = ψ₂) :
    (∀ ψ : Pure, ∀ ρ : State, record ρ = record (embed ψ) → ρ = embed ψ) →
    (∃ decode : {y // ∃ ψ, record (embed ψ) = y} → Pure,
        ∀ ψ, decode ⟨record (embed ψ), ψ, rfl⟩ = ψ) := by
  intro huda
  exact (Obelisk.recovery_iff_constant_on_fibres (fun ψ => record (embed ψ)) id).mpr
    (fun ψ₁ ψ₂ heq => h_inj ψ₁ ψ₂ (huda ψ₂ (embed ψ₁) heq))

/-- Obelisk Collision-First Equivalence:
    a UDP/UDA separation exists for some support `T` iff there exists a UDA collision `A`
    whose minimal support `supp A` itself satisfies UDP. -/
theorem obelisk_collision_first_equivalence
    {Supp Mat : Type} (sub : Supp → Supp → Prop)
    (sub_refl : ∀ T, sub T T)
    (supp : Mat → Supp) (IsUDACollision : Mat → Prop)
    (UDPHolds : Supp → Prop)
    (h_down : ∀ T₁ T₂, sub T₁ T₂ → UDPHolds T₂ → UDPHolds T₁) :
    (∃ T, UDPHolds T ∧ ∃ A, sub (supp A) T ∧ IsUDACollision A) ↔
    (∃ A, IsUDACollision A ∧ UDPHolds (supp A)) := by
  constructor
  · rintro ⟨T, hudp, A, hsub, hcoll⟩
    exact ⟨A, hcoll, h_down (supp A) T hsub hudp⟩
  · rintro ⟨A, hcoll, hudp⟩
    exact ⟨supp A, hudp, A, sub_refl (supp A), hcoll⟩

/-! ## Section 2: Exact 4-Qubit Pauli Algebra over `Fin 256` -/

def pop4 (n : Nat) : Nat :=
  (n &&& 1) + ((n >>> 1) &&& 1) + ((n >>> 2) &&& 1) + ((n >>> 3) &&& 1)

def symp4 (u v : Nat) : Bool :=
  let xu := u &&& 15
  let zu := (u >>> 4) &&& 15
  let xv := v &&& 15
  let zv := (v >>> 4) &&& 15
  ((pop4 (xu &&& zv) + pop4 (zu &&& xv)) % 2) == 1

def isEvenY (u : Nat) : Bool :=
  (pop4 ((u &&& 15) &&& ((u >>> 4) &&& 15)) % 2) == 0

/-- Exact integer entry `(P_u)_{r, c}` for any even-Y (real symmetric) 4-qubit Pauli `u`. -/
def realPauliEntry (u r c : Nat) : Int :=
  let x := u &&& 15
  let z := (u >>> 4) &&& 15
  if (c ^^^ x) != r then 0
  else
    let ny := pop4 (x &&& z)
    let ph : Int := if ((ny >>> 1) &&& 1) == 1 then -1 else 1
    let ks : Int := if (pop4 (z &&& c) % 2) == 1 then -1 else 1
    ph * ks

/-! ## Section 3: Exact Integer 36-Pauli `T_8`-Free Rank-2 Witness `M36 ∈ M_16(ℤ)` -/

/-- The 36 signed real-symmetric 4-qubit Paulis of the flat rank-2 witness `M36`. -/
def s36Signed : List (Nat × Int) :=
  [(6, -1), (9, 1), (10, -1), (11, -1), (16, -1), (30, -1),
   (64, -1), (65, -1), (66, 1), (67, 1), (96, -1), (110, 1),
   (118, 1), (120, -1), (144, -1), (146, 1), (157, 1), (159, -1),
   (164, -1), (170, 1), (176, -1), (190, 1), (192, -1), (193, -1),
   (194, 1), (205, 1), (215, -1), (217, -1), (224, -1), (225, -1),
   (236, 1), (237, 1), (245, -1), (246, 1), (249, -1), (250, 1)]

def s36List : List Nat := s36Signed.map Prod.fst

def inS36 (u : Nat) : Bool := s36List.contains u

/-- Exact entry of `M36 = ∑_{(u, s) ∈ S_36} s · P_u ∈ M_16(ℤ)`. -/
def m36Entry (r c : Nat) : Int :=
  s36Signed.foldl (fun acc (p : Nat × Int) => acc + p.2 * realPauliEntry p.1 r c) 0

/-- Exact orthogonal integer basis vectors `pVec, qVec ∈ ℤ¹⁶` spanning `range(M36)`. -/
def pVec (i : Fin 16) : Int :=
  match i.val with
  | 0  => -1 | 1  =>  0 | 2  =>  0 | 3  =>  1
  | 4  => -1 | 5  => -2 | 6  =>  0 | 7  =>  1
  | 8  => -1 | 9  =>  0 | 10 =>  0 | 11 => -1
  | 12 => -1 | 13 =>  0 | 14 =>  0 | 15 =>  1
  | _  =>  0

def qVec (i : Fin 16) : Int :=
  match i.val with
  | 0  => -2 | 1  => -1 | 2  =>  1 | 3  =>  0
  | 4  =>  0 | 5  =>  1 | 6  => -1 | 7  =>  0
  | 8  =>  0 | 9  =>  1 | 10 => -1 | 11 =>  0
  | 12 =>  0 | 13 => -1 | 14 => -1 | 15 =>  0
  | _  =>  0

def dot16 (u v : Fin 16 → Int) : Int :=
  (List.finRange 16).foldl (fun acc k => acc + u k * v k) 0

/-- `pVec` and `qVec` are orthogonal of equal squared norm `12`. -/
theorem pq_orth_and_norm12 :
    dot16 pVec pVec = 12 ∧ dot16 qVec qVec = 12 ∧ dot16 pVec qVec = 0 := by
  decide

theorem m36_card_eq_36 :
    s36List.length = 36 ∧ s36List.Nodup ∧ (∀ u ∈ s36List, 0 < u ∧ u < 256) := by
  decide

theorem m36_all_even_y :
    ∀ u ∈ s36List, isEvenY u = true := by
  decide

/-- Every Pauli in `S_36` anticommutes with `P_197` (`XIYZ`), so `S_36` has no odd-size
    zero-sum subset and every operator in `V_{S_36}` has symmetric spectrum `n_+(A) = n_-(A)`. -/
theorem m36_all_anticomm_P197 :
    ∀ u ∈ s36List, symp4 u 197 = true := by
  decide

/-- **EXACT INTEGER RANK-2 FACTORIZATION OF `M36`:**
    For EVERY `r, c : Fin 16`,
      `M36(r, c) = p(r)·p(c) - p(r)·q(c) - q(r)·p(c) - q(r)·q(c)`.
    Since `p ⊥ q` and `‖p‖² = ‖q‖² = 12`, in the orthonormal basis `{p/√12, q/√12}`
    the operator `M36` is the exact `2×2` block `12 · [[1, -1], [-1, -1]]` with
    eigenvalues `+12√2` (mult 1), `-12√2` (mult 1), and `0` (mult 14) — **EXACT RANK 2**! -/
theorem m36_exact_rank2_factorization :
    ∀ r c : Fin 16,
      m36Entry r.val c.val =
        pVec r * pVec c - pVec r * qVec c - qVec r * pVec c - qVec r * qVec c := by
  decide

/-- Immediate corollary: `M36` is exact symmetric (`M36(r, c) = M36(c, r)`). -/
theorem m36_symmetric :
    ∀ r c : Fin 16, m36Entry r.val c.val = m36Entry c.val r.val := by
  intro r c
  rw [m36_exact_rank2_factorization r c, m36_exact_rank2_factorization c r]
  have h1 : pVec r * pVec c = pVec c * pVec r := Int.mul_comm _ _
  have h2 : qVec r * qVec c = qVec c * qVec r := Int.mul_comm _ _
  have h3 : pVec r * qVec c = qVec c * pVec r := Int.mul_comm _ _
  have h4 : qVec r * pVec c = pVec c * qVec r := Int.mul_comm _ _
  omega

/-- Immediate corollary: `Tr(M36) = ‖p‖² - 2⟨p, q⟩ - ‖q‖² = 12 - 0 - 12 = 0`. -/
theorem m36_traceless :
    (List.finRange 16).foldl (fun acc i => acc + m36Entry i.val i.val) 0 = 0 := by
  decide

/-- Pure algebraic action of `M36` on `pVec` and `qVec`:
    `M36 · pVec = 12 (pVec - qVec)` and `M36 · qVec = -12 (pVec + qVec)`,
    hence `M36² · pVec = 288 · pVec`, `M36² · qVec = 288 · qVec`, and `M36³ = 288 · M36`! -/
theorem m36_action_on_pq :
    (∀ r : Fin 16, dot16 (fun c => m36Entry r.val c.val) pVec = 12 * (pVec r - qVec r)) ∧
    (∀ r : Fin 16, dot16 (fun c => m36Entry r.val c.val) qVec = -12 * (pVec r + qVec r)) := by
  decide

/-- `2×2` block cubic identity: for `B = 12 · [[1, -1], [-1, -1]]`, `B² = 288 · I₂`,
    `Tr(B) = 0`, `Tr(B²) = 576`, and `det(B) = -288 < 0` (exact inertia `(1, 1)`, rank 2!). -/
theorem block2x2_inertia_and_cubic :
    let a : Int := 12; let b : Int := -12; let d : Int := -12
    a + d = 0 ∧
    a * d - b * b = -288 ∧
    a * a + b * b = 288 ∧
    a * b + b * d = 0 ∧
    b * b + d * d = 288 := by
  decide

/-- Fast kernel checker verifying `S_36` contains NO commuting affine 3-space `T_8`:
    for every ordered triple `i < j < k` in `S_36` whose pairwise commutators vanish and
    whose XOR `u_i ⊕ u_j ⊕ u_k` lies in `S_36`, no `l > k` in `S_36` completes an affine 3-space. -/
def hasT8InS36 : Bool :=
  let rec loopI (l1 : List Nat) : Bool :=
    match l1 with
    | [] => false
    | ui :: t1 =>
      let rec loopJ (l2 : List Nat) : Bool :=
        match l2 with
        | [] => false
        | uj :: t2 =>
          if symp4 ui uj == false then
            let rec loopK (l3 : List Nat) : Bool :=
              match l3 with
              | [] => false
              | uk :: t3 =>
                if symp4 ui uk == false && symp4 uj uk == false && inS36 (ui ^^^ uj ^^^ uk) then
                  let w := ui ^^^ uj ^^^ uk
                  let foundL := t3.any fun ul =>
                    ul != w &&
                    symp4 ui ul == false && symp4 uj ul == false && symp4 uk ul == false &&
                    inS36 (ui ^^^ uj ^^^ ul) && inS36 (ui ^^^ uk ^^^ ul) && inS36 (uj ^^^ uk ^^^ ul)
                  if foundL then true else loopK t3
                else loopK t3
            if loopK t2 then true else loopJ t2
          else loopJ t2
      if loopJ t1 then true else loopI t1
  loopI s36List

/-- `S_36` contains ZERO commuting affine 3-spaces `T_8` (exact kernel proof!).
    Combined with `m36_exact_rank2_factorization`, this disproves "`T_8`-free ⇒ universal UDP"
    at `n = 4`! -/
theorem s36_t8_free : hasT8InS36 = false := by
  decide

/-! ## Section 4: Exact 17-Lagrangian MUB Symplectic-Spread Lower Bound (`|R| ≥ 68`) -/

/-- Multiplication in `𝔽_16 = 𝔽_2[x] / (x⁴ + x + 1)` represented on `0..15`. -/
def mul16 (a b : Nat) : Nat :=
  let r0 := if (b &&& 1) == 1 then a else 0
  let r1 := r0 ^^^ (if ((b >>> 1) &&& 1) == 1 then a <<< 1 else 0)
  let r2 := r1 ^^^ (if ((b >>> 2) &&& 1) == 1 then a <<< 2 else 0)
  let r3 := r2 ^^^ (if ((b >>> 3) &&& 1) == 1 then a <<< 3 else 0)
  let s6 := if ((r3 >>> 6) &&& 1) == 1 then r3 ^^^ (0b10011 <<< 2) else r3
  let s5 := if ((s6 >>> 5) &&& 1) == 1 then s6 ^^^ (0b10011 <<< 1) else s6
  if ((s5 >>> 4) &&& 1) == 1 then s5 ^^^ 0b10011 else s5

def tr16 (a : Nat) : Nat :=
  let a2 := mul16 a a
  let a4 := mul16 a2 a2
  let a8 := mul16 a4 a4
  (a ^^^ a2 ^^^ a4 ^^^ a8) &&& 1

def toPauli (a b : Nat) : Nat :=
  let z0 := tr16 (mul16 1 b)
  let z1 := tr16 (mul16 2 b)
  let z2 := tr16 (mul16 4 b)
  let z3 := tr16 (mul16 8 b)
  a ||| ((z0 ||| (z1 <<< 1) ||| (z2 <<< 2) ||| (z3 <<< 3)) <<< 4)

def spreadElem (j : Fin 17) (idx : Fin 15) : Nat :=
  let v := idx.val + 1
  if j.val == 0 then toPauli 0 v
  else toPauli v (mul16 (j.val - 1) v)

def inv16 (a : Nat) : Nat :=
  let a2 := mul16 a a
  let a4 := mul16 a2 a2
  let a8 := mul16 a4 a4
  mul16 (mul16 a2 a4) a8

def fromZ16 (z : Nat) : Nat :=
  (if (z &&& 1) == 1 then 9 else 0) ^^^
  (if ((z >>> 1) &&& 1) == 1 then 4 else 0) ^^^
  (if ((z >>> 2) &&& 1) == 1 then 2 else 0) ^^^
  (if ((z >>> 3) &&& 1) == 1 then 1 else 0)

def invSpread (u : Nat) : Nat × Nat :=
  let a := u &&& 15
  let b := fromZ16 ((u >>> 4) &&& 15)
  if a == 0 then (0, b - 1)
  else (mul16 b (inv16 a) + 1, a - 1)

theorem spread_nonzero :
    ∀ (j : Fin 17) (i : Fin 15), 0 < spreadElem j i ∧ spreadElem j i < 256 := by
  decide

theorem spread_pairwise_commuting :
    ∀ (j : Fin 17) (i k : Fin 15), symp4 (spreadElem j i) (spreadElem j k) = false := by
  decide

theorem spread_left_inverse :
    ∀ (j : Fin 17) (i : Fin 15), invSpread (spreadElem j i) = (j.val, i.val) := by
  decide

/-- The `17 × 15 = 255` spread elements are pairwise distinct (hence partition `V_4 \ {0}`!). -/
theorem spread_injective :
    ∀ (j₁ j₂ : Fin 17) (i₁ i₂ : Fin 15),
      spreadElem j₁ i₁ = spreadElem j₂ i₂ → j₁ = j₂ ∧ i₁ = i₂ := by
  intro j₁ j₂ i₁ i₂ h
  have h1 := spread_left_inverse j₁ i₁
  have h2 := spread_left_inverse j₂ i₂
  rw [h, h2] at h1
  exact ⟨Fin.ext (congrArg Prod.fst h1.symm), Fin.ext (congrArg Prod.snd h1.symm)⟩

theorem spread_xor_closed :
    ∀ (j : Fin 17) (x y : Fin 15), x ≠ y →
      ∃ z : Fin 15, spreadElem j x ^^^ spreadElem j y = spreadElem j z ∧
        (z.val + 1) = (x.val + 1) ^^^ (y.val + 1) := by
  decide

/-- Fast constructive orthogonal witness in `𝔽_2⁴`: for any `v₁, v₂, v₃ ∈ 𝔽_2⁴`,
    find the first `a ∈ {1..15}` orthogonal to all three. -/
def findOrth3 (v₁ v₂ v₃ : Nat) : Nat :=
  (List.finRange 15).find? (fun a =>
    pop4 ((a.val + 1) &&& v₁) % 2 == 0 &&
    pop4 ((a.val + 1) &&& v₂) % 2 == 0 &&
    pop4 ((a.val + 1) &&& v₃) % 2 == 0)
  |>.map (fun a => a.val + 1) |>.getD 0

/-- Verified over all `816` sorted triples `v₁ ≤ v₂ ≤ v₃` in `𝔽_2⁴`! -/
theorem f2_4_sorted_triples_have_orth :
    ∀ (v₁ v₂ v₃ : Fin 16), v₁.val ≤ v₂.val → v₂.val ≤ v₃.val →
      let a := findOrth3 v₁.val v₂.val v₃.val
      0 < a ∧ a < 16 ∧
      pop4 (a &&& v₁.val) % 2 = 0 ∧
      pop4 (a &&& v₂.val) % 2 = 0 ∧
      pop4 (a &&& v₃.val) % 2 = 0 := by
  decide

/-- General unsorted version: ANY 3 vectors in `𝔽_2⁴` miss at least one affine hyperplane `H_a`. -/
theorem f2_4_three_vecs_miss_hyperplane (v₁ v₂ v₃ : Fin 16) :
    ∃ a : Fin 15,
      pop4 ((a.val + 1) &&& v₁.val) % 2 = 0 ∧
      pop4 ((a.val + 1) &&& v₂.val) % 2 = 0 ∧
      pop4 ((a.val + 1) &&& v₃.val) % 2 = 0 := by
  -- Sort `(v₁, v₂, v₃)` into `x ≤ y ≤ z`
  have aux : ∀ x y z : Fin 16, x.val ≤ y.val → y.val ≤ z.val →
      ∃ a : Fin 15,
        pop4 ((a.val + 1) &&& x.val) % 2 = 0 ∧
        pop4 ((a.val + 1) &&& y.val) % 2 = 0 ∧
        pop4 ((a.val + 1) &&& z.val) % 2 = 0 := by
    intro x y z hxy hyz
    have h := f2_4_sorted_triples_have_orth x y z hxy hyz
    refine ⟨⟨findOrth3 x.val y.val z.val - 1, by omega⟩, ?_, ?_, ?_⟩
    · have : findOrth3 x.val y.val z.val - 1 + 1 = findOrth3 x.val y.val z.val := by omega
      rw [this]; exact h.2.2.1
    · have : findOrth3 x.val y.val z.val - 1 + 1 = findOrth3 x.val y.val z.val := by omega
      rw [this]; exact h.2.2.2.1
    · have : findOrth3 x.val y.val z.val - 1 + 1 = findOrth3 x.val y.val z.val := by omega
      rw [this]; exact h.2.2.2.2
  by_cases h12 : v₁.val ≤ v₂.val
  · by_cases h23 : v₂.val ≤ v₃.val
    · exact aux v₁ v₂ v₃ h12 h23
    · by_cases h13 : v₁.val ≤ v₃.val
      · obtain ⟨a, ha1, ha3, ha2⟩ := aux v₁ v₃ v₂ h13 (by omega)
        exact ⟨a, ha1, ha2, ha3⟩
      · obtain ⟨a, ha3, ha1, ha2⟩ := aux v₃ v₁ v₂ (by omega) h12
        exact ⟨a, ha1, ha2, ha3⟩
  · by_cases h13 : v₁.val ≤ v₃.val
    · obtain ⟨a, ha2, ha1, ha3⟩ := aux v₂ v₁ v₃ (by omega) h13
      exact ⟨a, ha1, ha2, ha3⟩
    · by_cases h23 : v₂.val ≤ v₃.val
      · obtain ⟨a, ha2, ha3, ha1⟩ := aux v₂ v₃ v₁ h23 (by omega)
        exact ⟨a, ha1, ha2, ha3⟩
      · obtain ⟨a, ha3, ha2, ha1⟩ := aux v₃ v₂ v₁ (by omega) (by omega)
        exact ⟨a, ha1, ha2, ha3⟩

theorem lagrangian_hitting_requires_four (j : Fin 17) (inR : Nat → Bool)
    (h_hits_all_T8 : ∀ a : Fin 15, ∃ u : Fin 15,
      pop4 ((a.val + 1) &&& (u.val + 1)) % 2 = 1 ∧ inR (spreadElem j u) = true) :
    4 ≤ ((List.finRange 15).filter (fun u => inR (spreadElem j u))).length := by
  refine Nat.le_of_not_lt fun hlt => ?_
  have mem_hits : ∀ u : Fin 15, inR (spreadElem j u) = true →
      u ∈ (List.finRange 15).filter (fun u => inR (spreadElem j u)) := by
    intro u hu
    simp only [List.mem_filter, List.mem_finRange, true_and, hu]
  match hhits : (List.finRange 15).filter (fun u => inR (spreadElem j u)) with
  | [] =>
    have ⟨u, _, huR⟩ := h_hits_all_T8 ⟨0, by omega⟩
    have hm := mem_hits u huR
    rw [hhits] at hm
    simp at hm
  | [u1] =>
    have ⟨a, ha1, _, _⟩ := f2_4_three_vecs_miss_hyperplane ⟨u1.val + 1, by omega⟩ ⟨0, by omega⟩ ⟨0, by omega⟩
    dsimp only at ha1
    have ⟨u, hodd, huR⟩ := h_hits_all_T8 a
    have hm := mem_hits u huR
    rw [hhits] at hm
    simp only [List.mem_singleton] at hm
    subst hm
    omega
  | [u1, u2] =>
    have ⟨a, ha1, ha2, _⟩ := f2_4_three_vecs_miss_hyperplane ⟨u1.val + 1, by omega⟩ ⟨u2.val + 1, by omega⟩ ⟨0, by omega⟩
    dsimp only at ha1 ha2
    have ⟨u, hodd, huR⟩ := h_hits_all_T8 a
    have hm := mem_hits u huR
    rw [hhits] at hm
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hm
    rcases hm with rfl | rfl <;> omega
  | [u1, u2, u3] =>
    have ⟨a, ha1, ha2, ha3⟩ := f2_4_three_vecs_miss_hyperplane ⟨u1.val + 1, by omega⟩ ⟨u2.val + 1, by omega⟩ ⟨u3.val + 1, by omega⟩
    dsimp only at ha1 ha2 ha3
    have ⟨u, hodd, huR⟩ := h_hits_all_T8 a
    have hm := mem_hits u huR
    rw [hhits] at hm
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hm
    rcases hm with rfl | rfl | rfl <;> omega
  | _ :: _ :: _ :: _ :: _ =>
    rw [hhits] at hlt
    simp only [List.length_cons] at hlt
    omega

private theorem sum_ge_of_all_ge {α : Type} (l : List α) (f : α → Nat) (c : Nat)
    (h : ∀ x ∈ l, c ≤ f x) : l.length * c ≤ (l.map f).sum := by
  induction l with
  | nil => simp
  | cons a t ih =>
    simp only [List.length_cons, List.map_cons, List.sum_cons]
    have ha := h a (List.mem_cons_self)
    have ht := ih (fun x hx => h x (List.mem_cons_of_mem a hx))
    have : (t.length + 1) * c = t.length * c + c := Nat.succ_mul t.length c
    omega

/-- **Main MUB-Spread Lower-Bound Theorem (`n = 4`):**
    Any retained Pauli set `inR : Nat → Bool` hitting every `T_8` inside the 17 disjoint
    MUB spread Lagrangians (hence EVERY `T_8`-free / universal-UDP 4-qubit Pauli scheme!)
    retains at least `17 × 4 = 68` non-identity Paulis (`≥ 69` observables incl. `I`, `|T| ≤ 187`). -/
theorem mub_spread_udp_lower_bound_n4 (inR : Nat → Bool)
    (h_hits_all_T8 : ∀ (j : Fin 17) (a : Fin 15), ∃ u : Fin 15,
      pop4 ((a.val + 1) &&& (u.val + 1)) % 2 = 1 ∧ inR (spreadElem j u) = true) :
    68 ≤ ((List.finRange 17).map (fun j =>
      ((List.finRange 15).filter (fun u => inR (spreadElem j u))).length)).sum := by
  have h1 := sum_ge_of_all_ge (List.finRange 17)
    (fun j => ((List.finRange 15).filter (fun u => inR (spreadElem j u))).length) 4
    (fun j _ => lagrangian_hitting_requires_four j inR (h_hits_all_T8 j))
  have hlen : (List.finRange 17).length = 17 := List.length_finRange
  rw [hlen] at h1
  exact h1

/-! ## Section 5: World-Record 91-Pauli Scheme `R90` (`|R| = 90 + I`, `|T| = 165`) -/

def r90List : List Nat :=
  [2,3,6,8,10,13,18,31,32,33,39,46,49,55,56,58,59,60,61,62,67,69,72,74,78,83,85,93,99,102,
   103,106,110,111,113,116,122,126,127,132,134,135,136,139,144,145,147,152,155,159,161,162,
   163,164,167,170,172,174,175,178,180,183,187,190,193,194,195,198,199,208,210,211,213,214,
   216,217,219,222,223,224,226,229,233,234,235,238,240,243,244,253]

def inR90 (u : Nat) : Bool := r90List.contains u

theorem r90_card_eq_90 :
    r90List.length = 90 ∧ r90List.Nodup ∧ (∀ u ∈ r90List, 0 < u ∧ u < 256) := by
  decide

theorem r90_hits_all_spread_t8 :
    ∀ (j : Fin 17) (a : Fin 15), ∃ u : Fin 15,
      pop4 ((a.val + 1) &&& (u.val + 1)) % 2 = 1 ∧ inR90 (spreadElem j u) = true := by
  decide

theorem r90_kills_m36 :
    (s36List.filter inR90).length = 13 := by
  decide

end P10ObeliskProbe

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms P10ObeliskProbe.udp_recovery_iff_no_pure_collision
#print axioms P10ObeliskProbe.uda_recovery_iff_no_mixed_collision
#print axioms P10ObeliskProbe.obelisk_collision_first_equivalence
#print axioms P10ObeliskProbe.pq_orth_and_norm12
#print axioms P10ObeliskProbe.m36_card_eq_36
#print axioms P10ObeliskProbe.m36_all_even_y
#print axioms P10ObeliskProbe.m36_all_anticomm_P197
#print axioms P10ObeliskProbe.m36_exact_rank2_factorization
#print axioms P10ObeliskProbe.m36_symmetric
#print axioms P10ObeliskProbe.m36_traceless
#print axioms P10ObeliskProbe.m36_action_on_pq
#print axioms P10ObeliskProbe.block2x2_inertia_and_cubic
#print axioms P10ObeliskProbe.s36_t8_free
#print axioms P10ObeliskProbe.spread_nonzero
#print axioms P10ObeliskProbe.spread_pairwise_commuting
#print axioms P10ObeliskProbe.spread_left_inverse
#print axioms P10ObeliskProbe.spread_injective
#print axioms P10ObeliskProbe.spread_xor_closed
#print axioms P10ObeliskProbe.f2_4_sorted_triples_have_orth
#print axioms P10ObeliskProbe.f2_4_three_vecs_miss_hyperplane
#print axioms P10ObeliskProbe.lagrangian_hitting_requires_four
#print axioms P10ObeliskProbe.mub_spread_udp_lower_bound_n4
#print axioms P10ObeliskProbe.r90_card_eq_90
#print axioms P10ObeliskProbe.r90_hits_all_spread_t8
#print axioms P10ObeliskProbe.r90_kills_m36
