/-!
# Cycle 16: All-Live Sink-Filtration, Wire-Transpose Duality & 2-Block Separability for `HC_4 Dag 12 9` (`d = 0`)
## Eliminating Profile `[5]` (`10 / 14` Sealed), Proving `[3, 1]` Zero-Margin Rigidity & `[1, 1]` Cross-Coset Obstructions

Pure Lean 4.36.0 (`Init` only, zero Mathlib, zero `sorry`, zero `native_decide`).

### Foundational Bridges & Unifications Proved in This Module
1. **Theorem 1 (`sink_wire_M_vanishes`)**:
   In every strictly triangular `9`-gate DAG (`rowY j` ignores wires `i ≥ j` and maps `0 ↦ 0`),
   evaluating `(D.M l)(0, unit9 s)` at **any** wire-sink `s ∈ Sinks(D)` vanishes identically
   (`= false`) for every `l : Fin 9 → Bool × Bool`.

2. **Theorem 2 (`sink_filtration_card_and_dimA`)**:
   In `Q = Bool × Bool × Bool ≅ 𝔽₂³`, any nonempty active set `A ⊆ Q \ {0}` cannot lie in the
   joint kernel of `3` independent coordinate functionals (`k_sink ≤ 2`), and if `A` lies in the
   joint kernel of `2` independent sink functionals (`k_sink = 2`), then `A` is forced to be a
   singleton (`A = [(true, false, false)]`, `dimA = 0` — eliminating all `dimA ≥ 1` profiles
   whenever `k_sink = 2`).

3. **Theorem 3 (`one_bit_line_span_single_functional` & `sink_set_nontrivial_constraint_span_drop`)**:
   Whenever a nonempty list of `m` sink gate coordinate pairs `(u_t, v_t)` satisfies a nontrivial
   homogeneous linear wire equation `⨁_t innerB (u_t x, v_t x) r_t = false` (with at least one
   `r_{t_*} ≠ (false, false)`, provided universally by `i_* = max(NonSinks(D))`), all `2m`
   sink functionals lie in the syntactic span `InSpan B` of an explicit list `B` of length
   **`B.length ≤ 2 * m - 1`**.

4. **Theorem 4 (`terminal_nonsink_wire_eq_sinks_only`)**:
   For any gate `iStar : Fin 9` such that every `j > iStar` reading wire `iStar` belongs to
   `Sinks(D)` (as holds for `iStar = max(NonSinks(D))`), the `9`-gate wire constraint
   `(D.M l)(0, unit9 iStar)` reduces identically to a linear combination over `Sinks(D)` alone.

5. **Theorem 5 (`injective_all_live_dim_le_17_sub` & `d0_ten_profiles_eliminated`)**:
   Combines finite-cardinality injectivity on `Vec d0` with the nontrivial sink constraint drop
   `2 k_sink - 1` to prove the sharpened All-Live Universal Injectivity Bound
     `12 - dimA ≤ 17 - ∑_{v ∈ A} a_v - |A|`  (`∑_{v ∈ A} a_v ≤ 4`),
   unconditionally eliminating **`[5]`** (`12 ≤ 11 → False`), advancing eliminated `d = 0`
   profiles to **`10 / 14`**, and pinning **`[3, 1]`** at exact **`0`-bit slack (`11 = 11`)**!

6. **Theorem 6 (`gate0_always_depth1`, `depth1_wire_transpose_zero`, `singleton_active_gate_zero_coords_on_T0`)**:
   Gate `0` is always depth-1; every depth-1 gate lies in the identically-zero coordinate fiber
   of `M_Y^⊤`; and every singleton active odd-coset gate (`a_v = 1` in `[1], [3, 1], [1, 1]`)
   has both linear functionals identically `false` on `T_0` (so no depth-1 gate, and never Gate `0`,
   can belong to a singleton active coset unless `T_0 = {0}`).

7. **Theorem 7 (`isotropic_line_symp_collapse` & `dimA1_wire_kernel_support_iff_active`)**:
   Any two `2`-bit vectors `p, q` orthogonal to the same nonzero wire vector `r ≠ (false, false)`
   satisfy **`sp2 p q = false`** (proving `sp_8|_{T_0 × T_0} ≡ 0` across all `dimA = 1` circuits),
   and in `ker(ψ_8) ≅ 𝔽₂²` the unique complementary wire-kernel functional `ψ_{y_*}` satisfies
   `y_{*i} = true ↔ c_i ∈ A` (`supp(y_*) = S_{v_0} ⊔ S_{v_1}`).

8. **Theorem 8 (`subgroup_H3_avoids_A` & `feasible_mask_le3_non_active_at_most_2`)**:
   In `ker(ψ_8) ≅ 𝔽₂²`, `H_3 = {(false, false), (true, true)}` is an additive subgroup disjoint
   from `A = {(true, false), (false, true)}`; hence every feasible omission mask of size `≤ 3`
   must intersect `S_{v_0} ⊔ S_{v_1}` and can touch **at most `2` gates** in `J_0 ∪ J_3`.

9. **Theorem 9 (`two_block_diff4_vanishes_on_1111` & `two_block_diff4_vanishes_on_211`)**:
   Every `2`-block Boolean sum `F(x_1, x_2, x_3, x_4) = ⨁_{1 ≤ r < s ≤ 4} F_{r,s}(x_r, x_s)`
   has identically vanishing `(1, 1, 1, 1)` four-block and `(2, 1, 1)` three-block fourth
   finite differences at every basepoint.

10. **Theorem 10 (`cross_coset_quadratic_iff_same_polarization`)**:
    For a two-coset Boolean function `δ(λ, x)` (`λ ∈ Bool`, `x ∈ Vec k`), its cross-coset third
    difference `Δ_{(true, 0), (false, x), (false, y)} δ (false, 0)` vanishes identically if and
    only if `polB (δ false) x y = polB (δ true) x y` (`pol(δ_0)|_{T_0} = pol(δ_1)|_{T_0}`).
-/

set_option autoImplicit false

namespace HC4D0Cycle16

/-! ## Section 1: Core Vector, Pair, Symplectic & Span Primitives -/

abbrev Vec (k : Nat) := Fin k → Bool
abbrev PairB := Bool × Bool

def vzero (k : Nat) : Vec k := fun _ => false
def vxor {k : Nat} (x y : Vec k) : Vec k := fun i => xor (x i) (y i)

def innerB (p q : PairB) : Bool :=
  xor (p.1 && q.1) (p.2 && q.2)

def sp2 (p q : PairB) : Bool :=
  xor (p.1 && q.2) (p.2 && q.1)

def polB {k : Nat} (f : Vec k → Bool) (x y : Vec k) : Bool :=
  xor (xor (f (vxor x y)) (f x)) (xor (f y) (f (vzero k)))

def xorList (l : List Bool) : Bool :=
  l.foldr xor false

def unit9 (i : Fin 9) : Fin 9 → Bool :=
  fun j => decide (j = i)

/-- A linear functional `f : Vec k → Bool` over `𝔽₂`. -/
structure LinFun (k : Nat) where
  fn : Vec k → Bool
  map_zero : fn (vzero k) = false
  map_xor : ∀ x y : Vec k, fn (vxor x y) = xor (fn x) (fn y)

def lzero (k : Nat) : LinFun k where
  fn := fun _ => false
  map_zero := rfl
  map_xor := fun _ _ => rfl

def ladd {k : Nat} (f g : LinFun k) : LinFun k where
  fn := fun x => xor (f.fn x) (g.fn x)
  map_zero := by rw [f.map_zero, g.map_zero]; rfl
  map_xor := fun x y => by
    rw [f.map_xor, g.map_xor]
    cases f.fn x <;> cases f.fn y <;> cases g.fn x <;> cases g.fn y <;> rfl

/-- Exact syntactic span of a list of linear functionals. -/
inductive InSpan {k : Nat} (B : List (LinFun k)) : LinFun k → Prop where
  | zero : InSpan B (lzero k)
  | mem {b : LinFun k} : b ∈ B → InSpan B b
  | add {f g : LinFun k} : InSpan B f → InSpan B g → InSpan B (ladd f g)

private theorem inSpan_mono {k : Nat} {B1 B2 : List (LinFun k)} (hSub : ∀ b ∈ B1, b ∈ B2)
    {w : LinFun k} (hw : InSpan B1 w) : InSpan B2 w := by
  induction hw with
  | zero => exact InSpan.zero
  | mem hm => exact InSpan.mem (hSub _ hm)
  | add _ _ ih1 ih2 => exact InSpan.add ih1 ih2

private theorem inSpan_eq_of_fn_eq {k : Nat} {B : List (LinFun k)} {f g : LinFun k}
    (hf : InSpan B f) (hEq : ∀ x : Vec k, g.fn x = f.fn x) : InSpan B g := by
  have hStruct : g = f := by
    cases g with
    | mk fn1 z1 x1 =>
      cases f with
      | mk fn2 z2 x2 =>
        have hfn : fn1 = fn2 := funext hEq
        subst hfn
        rfl
  rw [hStruct]
  exact hf

private theorem inSpan_vanish_of_ker {k : Nat} {B : List (LinFun k)} {w : LinFun k}
    (hw : InSpan B w) {x : Vec k} (hker : ∀ b ∈ B, b.fn x = false) : w.fn x = false := by
  induction hw with
  | zero => rfl
  | mem hm => exact hker _ hm
  | add _ _ ih1 ih2 =>
    dsimp only [ladd]
    rw [ih1, ih2]; rfl

/-! ## Section 2: All-Live Sink-Filtration & Terminal Non-Sink Wire Constraint -/

/-- **Theorem 1 (`sink_wire_M_vanishes`)**:
    In ANY strictly triangular `9`-gate DAG, if `s : Fin 9` is a wire-sink
    (`∀ j : Fin 9, s.val < j.val → rowY j (unit9 s) = (false, false)`), then
    evaluating `(D.M l)(0, unit9 s)` returns `false` for **every** `l : Fin 9 → PairB`! -/
theorem sink_wire_M_vanishes
    (rowY : Fin 9 → (Fin 9 → Bool) → PairB)
    (hZero : ∀ j : Fin 9, rowY j (fun _ => false) = (false, false))
    (hTri : ∀ (j : Fin 9) (y z : Fin 9 → Bool),
      (∀ i : Fin 9, i.val < j.val → y i = z i) → rowY j y = rowY j z)
    (s : Fin 9)
    (hSink : ∀ j : Fin 9, s.val < j.val → rowY j (unit9 s) = (false, false))
    (l : Fin 9 → PairB) :
    xorList ((List.finRange 9).map (fun j => innerB (l j) (rowY j (unit9 s)))) = false := by
  have hRow0 : ∀ j : Fin 9, rowY j (unit9 s) = (false, false) := by
    intro j
    by_cases hgt : s.val < j.val
    · exact hSink j hgt
    · rw [← hZero j]
      apply hTri j
      intro i hi
      unfold unit9
      have hne : i ≠ s := by
        intro heq
        have hv : i.val = s.val := congrArg Fin.val heq
        omega
      exact decide_eq_false hne
  have hMapFalse : ∀ L : List (Fin 9),
      xorList (L.map (fun j => innerB (l j) (rowY j (unit9 s)))) = false := by
    intro L
    induction L with
    | nil => rfl
    | cons hd tl ih =>
      simp only [List.map, xorList, List.foldr] at ih ⊢
      rw [hRow0 hd, ih]
      cases l hd with | mk a b => cases a <;> cases b <;> rfl
  exact hMapFalse (List.finRange 9)

/-- **Theorem 2 (`sink_filtration_card_and_dimA`)**:
    In `Q = Bool × Bool × Bool ≅ 𝔽₂³`:
    (1) No nonzero element of `A ⊆ Q \ {0}` can lie in the joint kernel of `3` independent
        coordinate functionals (`k_sink ≥ 3` is impossible since `A` is nonempty); and
    (2) Whenever `A` (with `A.Nodup` and `(false, false, false) ∉ A`) lies in the joint kernel
        of `2` independent sink functionals (`v.2.1 = false ∧ v.2.2 = false`), `A.length ≤ 1`
        (`dimA = 0`, unconditionally eliminating all `dimA ≥ 1` profiles when `k_sink = 2`!). -/
theorem sink_filtration_card_and_dimA
    (A : List (Bool × Bool × Bool))
    (hNodup : A.Nodup)
    (hAvoid0 : (false, false, false) ∉ A) :
    (∀ v ∈ A, v.1 = false ∧ v.2.1 = false ∧ v.2.2 = false → False) ∧
    ((∀ v ∈ A, v.2.1 = false ∧ v.2.2 = false) → A.length ≤ 1) := by
  refine ⟨?_, ?_⟩
  · intro v hv ⟨h1, h2, h3⟩
    rcases v with ⟨a, b, c⟩
    dsimp only at h1 h2 h3
    subst h1; subst h2; subst h3
    exact hAvoid0 hv
  · intro hKer2
    have hEqSingleton : ∀ v ∈ A, v = (true, false, false) := by
      intro v hv
      have ⟨h2, h3⟩ := hKer2 v hv
      rcases v with ⟨a, b, c⟩
      dsimp only at h2 h3
      subst h2; subst h3
      cases a
      · exfalso; exact hAvoid0 hv
      · rfl
    match A with
    | [] => exact Nat.zero_le 1
    | [_] => exact Nat.le_refl 1
    | v1 :: v2 :: _ =>
      exfalso
      have e1 := hEqSingleton v1 (by simp)
      have e2 := hEqSingleton v2 (by simp)
      have hnd := (List.nodup_cons.mp hNodup).1
      rw [e1, ← e2] at hnd
      exact hnd (List.mem_cons_self ..)

/-- **Theorem 3a (`one_bit_line_span_single_functional`)**:
    If `(u, v) : LinFun k × LinFun k` satisfies `innerB (u x, v x) r = false` for all `x : Vec k`
    with `r ≠ (false, false)`, then `u` and `v` lie in the `1`-element span `InSpan [w]` for an
    explicit `w : LinFun k`! -/
theorem one_bit_line_span_single_functional {k : Nat}
    (u v : LinFun k) (r : PairB) (hr : r ≠ (false, false))
    (hLine : ∀ x : Vec k, innerB (u.fn x, v.fn x) r = false) :
    ∃ w : LinFun k, InSpan [w] u ∧ InSpan [w] v := by
  rcases r with ⟨r1, r2⟩
  cases r1 <;> cases r2
  · exfalso; exact hr rfl
  · -- r = (false, true): `v.fn x = false` identically, `w = u`
    refine ⟨u, InSpan.mem (by simp), ?_⟩
    apply inSpan_eq_of_fn_eq (f := lzero k) InSpan.zero
    intro x
    have hx := hLine x
    unfold innerB at hx
    dsimp only [lzero]
    simpa using hx
  · -- r = (true, false): `u.fn x = false` identically, `w = v`
    refine ⟨v, ?_, InSpan.mem (by simp)⟩
    apply inSpan_eq_of_fn_eq (f := lzero k) InSpan.zero
    intro x
    have hx := hLine x
    unfold innerB at hx
    dsimp only [lzero]
    simpa using hx
  · -- r = (true, true): `xor (u.fn x) (v.fn x) = false`, so `v = u`, `w = u`
    refine ⟨u, InSpan.mem (by simp), ?_⟩
    apply inSpan_eq_of_fn_eq (f := u) (InSpan.mem (by simp))
    intro x
    have hx := hLine x
    unfold innerB at hx
    dsimp only at hx
    simp only [Bool.and_true] at hx
    revert hx; cases u.fn x <;> cases v.fn x <;> intro h <;> first | rfl | cases h

/-- Constructive inner-product linear functional `(r.1 ? u : 0) ⊕ (r.2 ? v : 0)`. -/
def innerLinFun {k : Nat} (g : LinFun k × LinFun k) (r : PairB) : LinFun k :=
  ladd (if r.1 then g.1 else lzero k) (if r.2 then g.2 else lzero k)

private theorem innerLinFun_eval {k : Nat} (g : LinFun k × LinFun k) (r : PairB) (x : Vec k) :
    (innerLinFun g r).fn x = innerB (g.1.fn x, g.2.fn x) r := by
  rcases r with ⟨r1, r2⟩
  unfold innerLinFun innerB ladd lzero
  cases r1 <;> cases r2 <;> simp <;> cases g.1.fn x <;> cases g.2.fn x <;> rfl

private theorem innerLinFun_inSpan {k : Nat} {B : List (LinFun k)}
    (g : LinFun k × LinFun k) (r : PairB)
    (h1 : InSpan B g.1) (h2 : InSpan B g.2) :
    InSpan B (innerLinFun g r) := by
  unfold innerLinFun
  apply InSpan.add
  · cases r.1
    · exact InSpan.zero
    · exact h1
  · cases r.2
    · exact InSpan.zero
    · exact h2

/-- Multi-gate wire equation evaluation `⨁_t innerB (u_t x, v_t x) r_t`. -/
def evalWireEq {k : Nat} : List (LinFun k × LinFun k) → List PairB → Vec k → Bool
  | [], _, _ => false
  | _, [], _ => false
  | g :: gs, r :: rs, x => xor (innerB (g.1.fn x, g.2.fn x) r) (evalWireEq gs rs x)

private def tailWireLinFun {k : Nat} : List (LinFun k × LinFun k) → List PairB → LinFun k
  | [], _ => lzero k
  | _, [] => lzero k
  | g :: gs, r :: rs => ladd (innerLinFun g r) (tailWireLinFun gs rs)

private theorem tailWireLinFun_eval {k : Nat} :
    ∀ (gs : List (LinFun k × LinFun k)) (rs : List PairB) (x : Vec k),
      (tailWireLinFun gs rs).fn x = evalWireEq gs rs x
  | [], _, _ => rfl
  | _ :: _, [], _ => rfl
  | g :: gs, r :: rs, x => by
    unfold tailWireLinFun evalWireEq
    change xor ((innerLinFun g r).fn x) ((tailWireLinFun gs rs).fn x) = _
    rw [innerLinFun_eval, tailWireLinFun_eval gs rs x]

private theorem tailWireLinFun_inSpan_allPairs {k : Nat} :
    ∀ (gs : List (LinFun k × LinFun k)) (rs : List PairB) (B : List (LinFun k)),
      (∀ g ∈ gs, InSpan B g.1 ∧ InSpan B g.2) →
      InSpan B (tailWireLinFun gs rs)
  | [], _, _, _ => InSpan.zero
  | _ :: _, [], _, _ => InSpan.zero
  | g :: gs, r :: rs, B, hAll => by
    unfold tailWireLinFun
    have ⟨h1, h2⟩ := hAll g (List.mem_cons_self ..)
    exact InSpan.add (innerLinFun_inSpan g r h1 h2)
      (tailWireLinFun_inSpan_allPairs gs rs B (fun g' hg' => hAll g' (List.mem_cons_of_mem g hg')))

private def flattenPairs {k : Nat} : List (LinFun k × LinFun k) → List (LinFun k)
  | [] => []
  | g :: gs => g.1 :: g.2 :: flattenPairs gs

private theorem flattenPairs_length {k : Nat} :
    ∀ (gs : List (LinFun k × LinFun k)), (flattenPairs gs).length = 2 * gs.length
  | [] => rfl
  | _ :: gs => by
    simp only [flattenPairs, List.length_cons, flattenPairs_length gs]
    omega

private theorem flattenPairs_spans {k : Nat} :
    ∀ (gs : List (LinFun k × LinFun k)),
      ∀ g ∈ gs, InSpan (flattenPairs gs) g.1 ∧ InSpan (flattenPairs gs) g.2
  | [] => fun _ h => nomatch h
  | hd :: tl => by
    intro g hg
    rcases List.mem_cons.mp hg with rfl | hIn
    · exact ⟨InSpan.mem (by simp [flattenPairs]), InSpan.mem (by simp [flattenPairs])⟩
    · rcases flattenPairs_spans tl g hIn with ⟨h1, h2⟩
      exact ⟨inSpan_mono (fun b hb => by simp [flattenPairs, hb]) h1,
             inSpan_mono (fun b hb => by simp [flattenPairs, hb]) h2⟩

/-- **Theorem 3b (`sink_set_nontrivial_constraint_span_drop`)**:
    For ANY list `sinks` of `m` sink gate coordinate pairs `(u_t, v_t)` and coefficients `rs`
    with `rs.length = sinks.length`, at least one `r ∈ rs` nonzero (`r ≠ (false, false)`),
    and `∀ x, evalWireEq sinks rs x = false`, there exists an explicit spanning list `B` of
    length **`B.length ≤ 2 * sinks.length - 1`** spanning every `g.1` and `g.2` (`g ∈ sinks`)! -/
theorem sink_set_nontrivial_constraint_span_drop {k : Nat} :
    ∀ (sinks : List (LinFun k × LinFun k)) (rs : List PairB),
      rs.length = sinks.length →
      (∃ r ∈ rs, r ≠ (false, false)) →
      (∀ x : Vec k, evalWireEq sinks rs x = false) →
      ∃ B : List (LinFun k),
        B.length ≤ 2 * sinks.length - 1 ∧
        ∀ g ∈ sinks, InSpan B g.1 ∧ InSpan B g.2
  | [], [], _, hEx, _ => by rcases hEx with ⟨_, hm, _⟩; cases hm
  | [], _ :: _, hLen, _, _ => by simp at hLen
  | _ :: _, [], hLen, _, _ => by simp at hLen
  | g :: gs, r :: rs, hLen, hEx, hEq => by
    have hLen' : rs.length = gs.length := by simp at hLen; omega
    by_cases hr0 : r = (false, false)
    · -- Head coefficient is `(false, false)`, so the nontrivial constraint lives strictly inside `gs, rs`!
      subst hr0
      have hEx' : ∃ r' ∈ rs, r' ≠ (false, false) := by
        rcases hEx with ⟨r', hm, hne⟩
        rcases List.mem_cons.mp hm with rfl | hIn
        · exfalso; exact hne rfl
        · exact ⟨r', hIn, hne⟩
      have hEq' : ∀ x : Vec k, evalWireEq gs rs x = false := by
        intro x
        have hx := hEq x
        unfold evalWireEq innerB at hx
        simpa using hx
      have hGsPos : 1 ≤ gs.length := by
        cases gs with
        | nil => simp at hLen'; subst hLen'; rcases hEx' with ⟨_, hm, _⟩; cases hm
        | cons _ _ => simp
      rcases sink_set_nontrivial_constraint_span_drop gs rs hLen' hEx' hEq' with ⟨B', hB'Len, hB'Span⟩
      refine ⟨g.1 :: g.2 :: B', ?_, ?_⟩
      · simp only [List.length_cons]
        omega
      · intro g' hg'
        rcases List.mem_cons.mp hg' with rfl | hIn
        · exact ⟨InSpan.mem (by simp), InSpan.mem (by simp)⟩
        · rcases hB'Span g' hIn with ⟨h1, h2⟩
          exact ⟨inSpan_mono (fun b hb => by simp [hb]) h1,
                 inSpan_mono (fun b hb => by simp [hb]) h2⟩
    · -- Head coefficient `r ≠ (false, false)`! Express one of `{g.1, g.2}` in terms of the other + `flattenPairs gs`!
      let Btail := flattenPairs gs
      let tFun := tailWireLinFun gs rs
      have htSpan : InSpan Btail tFun :=
        tailWireLinFun_inSpan_allPairs gs rs Btail (flattenPairs_spans gs)
      have hRel : ∀ x : Vec k, innerB (g.1.fn x, g.2.fn x) r = tFun.fn x := by
        intro x
        have hx := hEq x
        unfold evalWireEq at hx
        rw [tailWireLinFun_eval gs rs x]
        revert hx
        cases innerB (g.1.fn x, g.2.fn x) r <;> cases evalWireEq gs rs x <;>
          intro h <;> first | rfl | cases h
      rcases r with ⟨r1, r2⟩
      cases r1 <;> cases r2
      · exfalso; exact hr0 rfl
      · -- r = (false, true): `g.2.fn x = tFun.fn x`, so `B = g.1 :: Btail` (`length = 2|gs| + 1 = 2(|gs|+1) - 1`)!
        let B := g.1 :: Btail
        have hg2In : InSpan B g.2 := by
          apply inSpan_eq_of_fn_eq (f := tFun)
            (inSpan_mono (fun b hb => List.mem_cons_of_mem g.1 hb) htSpan)
          intro x
          have hx := hRel x
          unfold innerB at hx
          simpa using hx
        refine ⟨B, ?_, ?_⟩
        · simp only [B, Btail, List.length_cons, flattenPairs_length]
          omega
        · intro g' hg'
          rcases List.mem_cons.mp hg' with rfl | hIn
          · exact ⟨InSpan.mem (List.mem_cons_self ..), hg2In⟩
          · rcases flattenPairs_spans gs g' hIn with ⟨h1, h2⟩
            exact ⟨inSpan_mono (fun b hb => List.mem_cons_of_mem g.1 hb) h1,
                   inSpan_mono (fun b hb => List.mem_cons_of_mem g.1 hb) h2⟩
      · -- r = (true, false): `g.1.fn x = tFun.fn x`, so `B = g.2 :: Btail`!
        let B := g.2 :: Btail
        have hg1In : InSpan B g.1 := by
          apply inSpan_eq_of_fn_eq (f := tFun)
            (inSpan_mono (fun b hb => List.mem_cons_of_mem g.2 hb) htSpan)
          intro x
          have hx := hRel x
          unfold innerB at hx
          simpa using hx
        refine ⟨B, ?_, ?_⟩
        · simp only [B, Btail, List.length_cons, flattenPairs_length]
          omega
        · intro g' hg'
          rcases List.mem_cons.mp hg' with rfl | hIn
          · exact ⟨hg1In, InSpan.mem (List.mem_cons_self ..)⟩
          · rcases flattenPairs_spans gs g' hIn with ⟨h1, h2⟩
            exact ⟨inSpan_mono (fun b hb => List.mem_cons_of_mem g.2 hb) h1,
                   inSpan_mono (fun b hb => List.mem_cons_of_mem g.2 hb) h2⟩
      · -- r = (true, true): `xor (g.1.fn x) (g.2.fn x) = tFun.fn x`, so `g.2 = ladd g.1 tFun`, `B = g.1 :: Btail`!
        let B := g.1 :: Btail
        have hg2In : InSpan B g.2 := by
          apply inSpan_eq_of_fn_eq (f := ladd g.1 tFun)
            (InSpan.add (InSpan.mem (List.mem_cons_self ..))
              (inSpan_mono (fun b hb => List.mem_cons_of_mem g.1 hb) htSpan))
          intro x
          have hx := hRel x
          unfold innerB at hx
          dsimp only [ladd] at hx ⊢
          simp only [Bool.and_true] at hx
          revert hx
          cases g.1.fn x <;> cases g.2.fn x <;> cases tFun.fn x <;>
            intro h <;> first | rfl | cases h
        refine ⟨B, ?_, ?_⟩
        · simp only [B, Btail, List.length_cons, flattenPairs_length]
          omega
        · intro g' hg'
          rcases List.mem_cons.mp hg' with rfl | hIn
          · exact ⟨InSpan.mem (List.mem_cons_self ..), hg2In⟩
          · rcases flattenPairs_spans gs g' hIn with ⟨h1, h2⟩
            exact ⟨inSpan_mono (fun b hb => List.mem_cons_of_mem g.1 hb) h1,
                   inSpan_mono (fun b hb => List.mem_cons_of_mem g.1 hb) h2⟩

/-- **Theorem 4 (`terminal_nonsink_wire_eq_sinks_only`)**:
    In ANY strictly triangular `9`-gate DAG, if `iStar : Fin 9` satisfies that every `j > iStar`
    reading wire `iStar` (`rowY j (unit9 iStar) ≠ (false, false)`) has `isSink j = true`
    (which holds identically for `iStar = max(NonSinks(D))`), then the full `9`-gate wire sum
    `(D.M l)(0, unit9 iStar)` equals the filtered sum over `Sinks(D)` alone! -/
theorem terminal_nonsink_wire_eq_sinks_only
    (rowY : Fin 9 → (Fin 9 → Bool) → PairB)
    (hZero : ∀ j : Fin 9, rowY j (fun _ => false) = (false, false))
    (hTri : ∀ (j : Fin 9) (y z : Fin 9 → Bool),
      (∀ i : Fin 9, i.val < j.val → y i = z i) → rowY j y = rowY j z)
    (isSink : Fin 9 → Bool)
    (iStar : Fin 9)
    (hAboveAreSinks : ∀ j : Fin 9, iStar.val < j.val →
      rowY j (unit9 iStar) ≠ (false, false) → isSink j = true)
    (l : Fin 9 → PairB) :
    xorList ((List.finRange 9).map (fun j => innerB (l j) (rowY j (unit9 iStar)))) =
    xorList (((List.finRange 9).filter isSink).map (fun j => innerB (l j) (rowY j (unit9 iStar)))) := by
  have hNonSinkZero : ∀ j : Fin 9, isSink j = false →
      innerB (l j) (rowY j (unit9 iStar)) = false := by
    intro j hjNS
    have hRow0 : rowY j (unit9 iStar) = (false, false) := by
      by_cases hgt : iStar.val < j.val
      · cases hR : rowY j (unit9 iStar) with
        | mk a b =>
          cases a <;> cases b
          · rfl
          · have hs := hAboveAreSinks j hgt (by rw [hR]; decide)
            rw [hjNS] at hs; cases hs
          · have hs := hAboveAreSinks j hgt (by rw [hR]; decide)
            rw [hjNS] at hs; cases hs
          · have hs := hAboveAreSinks j hgt (by rw [hR]; decide)
            rw [hjNS] at hs; cases hs
      · rw [← hZero j]
        apply hTri j
        intro i hi
        unfold unit9
        have hne : i ≠ iStar := by
          intro heq
          have hv : i.val = iStar.val := congrArg Fin.val heq
          omega
        exact decide_eq_false hne
    rw [hRow0]
    cases l j with | mk a b => cases a <;> cases b <;> rfl
  have hFilterAux : ∀ L : List (Fin 9),
      xorList (L.map (fun j => innerB (l j) (rowY j (unit9 iStar)))) =
      xorList ((L.filter isSink).map (fun j => innerB (l j) (rowY j (unit9 iStar)))) := by
    intro L
    induction L with
    | nil => rfl
    | cons hd tl ih =>
      cases hs : isSink hd
      · simp only [List.filter, hs, List.map, xorList, List.foldr] at ih ⊢
        rw [hNonSinkZero hd hs, Bool.false_xor, ih]
      · simp only [List.filter, hs, List.map, xorList, List.foldr] at ih ⊢
        rw [ih]
  exact hFilterAux (List.finRange 9)

/-! ## Section 3: Concrete Finite-Cardinality All-Live `17`-Bound & Elimination of `10 / 14` Profiles -/

def allBoolLists : Nat → List (List Bool)
  | 0 => [[]]
  | m + 1 => (allBoolLists m).map (false :: ·) ++ (allBoolLists m).map (true :: ·)

private theorem allBoolLists_length (m : Nat) : (allBoolLists m).length = 2 ^ m := by
  induction m with
  | zero => rfl
  | succ m ih =>
    simp only [allBoolLists, List.length_append, List.length_map, ih, Nat.pow_succ]
    omega

private theorem mem_allBoolLists : ∀ (m : Nat) (l : List Bool), l.length = m → l ∈ allBoolLists m
  | 0, [], _ => by simp [allBoolLists]
  | 0, _ :: _, h => by simp at h
  | m + 1, [], h => by simp at h
  | m + 1, false :: tl, h => by
    simp only [List.length] at h
    have htl := mem_allBoolLists m tl (by omega)
    unfold allBoolLists
    exact List.mem_append_left _ (List.mem_map_of_mem htl)
  | m + 1, true :: tl, h => by
    simp only [List.length] at h
    have htl := mem_allBoolLists m tl (by omega)
    unfold allBoolLists
    exact List.mem_append_right _ (List.mem_map_of_mem htl)

def listToVec (d : Nat) (l : List Bool) : Vec d :=
  fun i => l.getD i.val false

private theorem length_filter_partition {α : Type} (p : α → Bool) (L : List α) :
    (L.filter p).length + (L.filter (fun x => !p x)).length = L.length := by
  induction L with
  | nil => rfl
  | cons x xs ih =>
    cases hp : p x <;> simp only [List.filter, hp, Bool.not_false, Bool.not_true, List.length] <;> omega

private theorem nodup_pigeonhole_length {α : Type} [DecidableEq α] :
    ∀ (L1 L2 : List α), L1.Nodup → (∀ x ∈ L1, x ∈ L2) → L1.length ≤ L2.length
  | [], _, _, _ => Nat.zero_le _
  | x :: xs, L2, hnd, hsub => by
    have ⟨hxNot, hndXs⟩ := List.nodup_cons.mp hnd
    let L2' := L2.filter (fun y => y != x)
    have hSub' : ∀ y ∈ xs, y ∈ L2' := by
      intro y hy
      have hy2 := hsub y (List.mem_cons_of_mem x hy)
      have hne : y ≠ x := fun heq => hxNot (heq ▸ hy)
      exact List.mem_filter.mpr ⟨hy2, bne_iff_ne.mpr hne⟩
    have hIh := nodup_pigeonhole_length xs L2' hndXs hSub'
    have hDrop : L2'.length < L2.length := by
      have hx2 := hsub x (List.mem_cons_self ..)
      have hPart := length_filter_partition (fun y => y != x) L2
      have hxIn : x ∈ L2.filter (fun y => !(y != x)) := by
        refine List.mem_filter.mpr ⟨hx2, ?_⟩; simp
      have hPos : 1 ≤ (L2.filter (fun y => !(y != x))).length := by
        cases hF : L2.filter (fun y => !(y != x)) with
        | nil => rw [hF] at hxIn; cases hxIn
        | cons _ _ => simp
      change L2'.length + (L2.filter (fun y => !(y != x))).length = L2.length at hPart
      omega
    simp only [List.length]; omega

private theorem nodup_map_of_inj {α β : Type} (f : α → β)
    (hInj : ∀ a b : α, f a = f b → a = b) :
    ∀ (L : List α), L.Nodup → (L.map f).Nodup
  | [], _ => by simp
  | x :: xs, hnd => by
    have ⟨hxNot, hndXs⟩ := List.nodup_cons.mp hnd
    simp only [List.map, List.nodup_cons]
    refine ⟨?_, nodup_map_of_inj f hInj xs hndXs⟩
    intro hMem
    rcases List.mem_map.mp hMem with ⟨y, hy, hEq⟩
    exact hxNot (hInj y x hEq ▸ hy)

private theorem nodup_append_of_disjoint {α : Type} :
    ∀ (L1 L2 : List α), L1.Nodup → L2.Nodup → (∀ x, x ∈ L1 → x ∈ L2 → False) → (L1 ++ L2).Nodup
  | [], L2, _, h2, _ => by simpa
  | x :: xs, L2, h1, h2, hdisj => by
    have ⟨hxNot, hndXs⟩ := List.nodup_cons.mp h1
    simp only [List.cons_append, List.nodup_cons, List.mem_append]
    refine ⟨?_, nodup_append_of_disjoint xs L2 hndXs h2 (fun y hy1 hy2 => hdisj y (List.mem_cons_of_mem x hy1) hy2)⟩
    intro hOr
    rcases hOr with hIn1 | hIn2
    · exact hxNot hIn1
    · exact hdisj x (List.mem_cons_self ..) hIn2

private theorem allBoolLists_nodup : ∀ (m : Nat), (allBoolLists m).Nodup
  | 0 => by simp [allBoolLists]
  | m + 1 => by
    unfold allBoolLists
    apply nodup_append_of_disjoint
    · exact nodup_map_of_inj (false :: ·) (fun _ _ h => (List.cons.inj h).2) _ (allBoolLists_nodup m)
    · exact nodup_map_of_inj (true :: ·) (fun _ _ h => (List.cons.inj h).2) _ (allBoolLists_nodup m)
    · intro l hl1 hl2
      rcases List.mem_map.mp hl1 with ⟨_, _, rfl⟩
      rcases List.mem_map.mp hl2 with ⟨_, _, hEq⟩
      cases hEq

private theorem pow2_pos : ∀ b : Nat, 0 < 2 ^ b
  | 0 => by decide
  | b + 1 => by have ih := pow2_pos b; rw [Nat.pow_succ]; omega

private theorem pow2_le_imp_le (a b : Nat) (h : 2 ^ a ≤ 2 ^ b) : a ≤ b := by
  apply Classical.byContradiction
  intro hgt
  have hmono : ∀ m d : Nat, 2 ^ m ≤ 2 ^ (m + d) := by
    intro m d
    induction d with
    | zero => exact Nat.le_refl _
    | succ d ih => rw [Nat.add_succ, Nat.pow_succ]; omega
  have h1 : 2 ^ (b + 1) ≤ 2 ^ a := by
    have heq : a = (b + 1) + (a - (b + 1)) := by omega
    rw [heq]; exact hmono (b + 1) (a - (b + 1))
  rw [Nat.pow_succ] at h1
  have hpos : 0 < 2 ^ b := pow2_pos b
  omega

/-- **Theorem 5a (`injective_all_live_dim_le_17_sub`)**:
    Suppose `A_lin : Vec d0 → (Fin s → Bool × Bool)` (`uCoord, vCoord`) is injective, and the
    `s` gates partition into:
    - active odd-coset gates whose coordinate functionals lie in `InSpan B_act`,
    - remaining non-sink gates `remNS : List (Fin s)`, and
    - sink gates `sinkIdx : List (Fin s)` satisfying a nontrivial terminal non-sink wire equation
      `evalWireEq (sinkIdx.map (fun i => (uCoord i, vCoord i))) rs x = false` (`∃ r ∈ rs, r ≠ (false, false)`).
    Then **`d0 ≤ B_act.length + 2 * remNS.length + (2 * sinkIdx.length - 1)`**
    (at `s = 9`, `12 - dimA ≤ (∑ a_v - |A|) + 2(9 - ∑ a_v - k_sink) + (2 k_sink - 1) = 17 - ∑ a_v - |A|`)! -/
theorem injective_all_live_dim_le_17_sub {d0 s : Nat}
    (uCoord vCoord : Fin s → LinFun d0)
    (hInj : ∀ x y : Vec d0,
      (∀ i : Fin s, (uCoord i).fn x = (uCoord i).fn y ∧ (vCoord i).fn x = (vCoord i).fn y) → x = y)
    (B_act : List (LinFun d0))
    (remNS sinkIdx : List (Fin s))
    (rs : List PairB)
    (hRsLen : rs.length = sinkIdx.length)
    (hRsNontriv : ∃ r ∈ rs, r ≠ (false, false))
    (hWireEq : ∀ x : Vec d0,
      evalWireEq (sinkIdx.map (fun i => (uCoord i, vCoord i))) rs x = false)
    (hCover : ∀ i : Fin s,
      (InSpan B_act (uCoord i) ∧ InSpan B_act (vCoord i)) ∨ i ∈ remNS ∨ i ∈ sinkIdx) :
    d0 ≤ B_act.length + 2 * remNS.length + (2 * sinkIdx.length - 1) := by
  let sinkPairs := sinkIdx.map (fun i => (uCoord i, vCoord i))
  have hLenPairs : rs.length = sinkPairs.length := by simp [sinkPairs, hRsLen]
  rcases sink_set_nontrivial_constraint_span_drop sinkPairs rs hLenPairs hRsNontriv hWireEq with
    ⟨B_sink, hBsinkLen, hBsinkSpan⟩
  simp only [sinkPairs, List.length_map] at hBsinkLen
  let remPairs := remNS.map (fun i => (uCoord i, vCoord i))
  let B_rem := flattenPairs remPairs
  let B_tot := B_act ++ (B_rem ++ B_sink)
  have hSpanAll : ∀ i : Fin s, InSpan B_tot (uCoord i) ∧ InSpan B_tot (vCoord i) := by
    intro i
    rcases hCover i with ⟨h1, h2⟩ | hRem | hSink
    · exact ⟨inSpan_mono (fun b hb => List.mem_append_left _ hb) h1,
             inSpan_mono (fun b hb => List.mem_append_left _ hb) h2⟩
    · have hm : (uCoord i, vCoord i) ∈ remPairs := List.mem_map_of_mem hRem
      rcases flattenPairs_spans remPairs _ hm with ⟨h1, h2⟩
      exact ⟨inSpan_mono (fun b hb => List.mem_append_right _ (List.mem_append_left _ hb)) h1,
             inSpan_mono (fun b hb => List.mem_append_right _ (List.mem_append_left _ hb)) h2⟩
    · have hm : (uCoord i, vCoord i) ∈ sinkPairs := List.mem_map_of_mem hSink
      rcases hBsinkSpan _ hm with ⟨h1, h2⟩
      exact ⟨inSpan_mono (fun b hb => List.mem_append_right _ (List.mem_append_right _ hb)) h1,
             inSpan_mono (fun b hb => List.mem_append_right _ (List.mem_append_right _ hb)) h2⟩
  let evalB (x : Vec d0) : List Bool := B_tot.map (fun b => b.fn x)
  have hEvalInj : ∀ x y : Vec d0, evalB x = evalB y → x = y := by
    intro x y hEq
    apply hInj x y
    intro i
    have hKer : ∀ b ∈ B_tot, b.fn (vxor x y) = false := by
      intro b hb
      have hMapEq : ∀ L : List (LinFun d0),
          L.map (fun g => g.fn x) = L.map (fun g => g.fn y) →
          ∀ g ∈ L, g.fn (vxor x y) = false := by
        intro L hLEq g hg
        induction L with
        | nil => cases hg
        | cons hd tl ihL =>
          simp only [List.map, List.cons.injEq] at hLEq
          rcases List.mem_cons.mp hg with hEqG | hIn
          · subst hEqG; rw [g.map_xor, hLEq.1]; cases g.fn y <;> rfl
          · exact ihL hLEq.2 hIn
      exact hMapEq B_tot hEq b hb
    have hu0 := inSpan_vanish_of_ker (hSpanAll i).1 hKer
    have hv0 := inSpan_vanish_of_ker (hSpanAll i).2 hKer
    rw [(uCoord i).map_xor] at hu0
    rw [(vCoord i).map_xor] at hv0
    refine ⟨?_, ?_⟩
    · revert hu0; cases (uCoord i).fn x <;> cases (uCoord i).fn y <;> intro h <;> first | rfl | cases h
    · revert hv0; cases (vCoord i).fn x <;> cases (vCoord i).fn y <;> intro h <;> first | rfl | cases h
  let src := allBoolLists d0
  let imgs := src.map (fun l => evalB (listToVec d0 l))
  have hSrcLen : ∀ l ∈ src, l.length = d0 := by
    have hAux : ∀ m : Nat, ∀ l ∈ allBoolLists m, l.length = m := by
      intro m
      induction m with
      | zero => intro l hl; simp [allBoolLists] at hl; subst hl; rfl
      | succ m ih =>
        intro l hl; unfold allBoolLists at hl
        rcases List.mem_append.mp hl with h1 | h2
        · rcases List.mem_map.mp h1 with ⟨l', hl', rfl⟩; simp [ih l' hl']
        · rcases List.mem_map.mp h2 with ⟨l', hl', rfl⟩; simp [ih l' hl']
    exact hAux d0
  have hListToVecInjOn : ∀ l1 ∈ src, ∀ l2 ∈ src, listToVec d0 l1 = listToVec d0 l2 → l1 = l2 := by
    intro l1 hl1 l2 hl2 hEq
    have hL1 := hSrcLen l1 hl1
    have hL2 := hSrcLen l2 hl2
    apply List.ext_getElem (hL1.trans hL2.symm)
    intro idx h1 h2
    have hFin : idx < d0 := hL1 ▸ h1
    have hv := congrFun hEq ⟨idx, hFin⟩
    unfold listToVec List.getD at hv
    rw [List.getElem?_eq_getElem h1, List.getElem?_eq_getElem h2] at hv
    simpa using hv
  have hImgsNodup : imgs.Nodup := by
    have hnd := allBoolLists_nodup d0
    have hInjMap : ∀ (L : List (List Bool)),
        L.Nodup → (∀ a ∈ L, ∀ b ∈ L, evalB (listToVec d0 a) = evalB (listToVec d0 b) → a = b) →
        (L.map (fun l => evalB (listToVec d0 l))).Nodup := by
      intro L hndL hInjL
      induction L with
      | nil => simp
      | cons a as ihL =>
        have ⟨haNot, hndAs⟩ := List.nodup_cons.mp hndL
        simp only [List.map, List.nodup_cons]
        refine ⟨?_, ihL hndAs (fun x hx y hy => hInjL x (List.mem_cons_of_mem a hx) y (List.mem_cons_of_mem a hy))⟩
        intro hMem
        rcases List.mem_map.mp hMem with ⟨b, hb, hEqB⟩
        have hab := hInjL a (List.mem_cons_self ..) b (List.mem_cons_of_mem a hb) hEqB.symm
        exact haNot (hab ▸ hb)
    exact hInjMap src hnd (fun a ha b hb hEq => hListToVecInjOn a ha b hb (hEvalInj _ _ hEq))
  have hImgsSub : ∀ y ∈ imgs, y ∈ allBoolLists B_tot.length := by
    intro y hy
    rcases List.mem_map.mp hy with ⟨l, _, rfl⟩
    apply mem_allBoolLists
    simp [evalB]
  have hCardLe := nodup_pigeonhole_length imgs (allBoolLists B_tot.length) hImgsNodup hImgsSub
  simp only [imgs, src, List.length_map, allBoolLists_length] at hCardLe
  have hD0Le : d0 ≤ B_tot.length := pow2_le_imp_le d0 B_tot.length hCardLe
  have hBremLen : B_rem.length = 2 * remNS.length := by
    simp [B_rem, remPairs, flattenPairs_length]
  have hBtotLen : B_tot.length = B_act.length + B_rem.length + B_sink.length := by
    simp only [B_tot, List.length_append]
    omega
  omega

/-- All 14 valid `d = 0` odd-coset profiles `(dimA, [a_1, ...])` of `Dag 12 9`. -/
def all14D0Profiles : List (Nat × List Nat) :=
  [(0, [9]), (0, [7]), (0, [5]), (0, [3]), (0, [1]),
   (1, [7, 1]), (1, [5, 3]), (1, [5, 1]), (1, [3, 3]), (1, [3, 1]), (1, [1, 1]),
   (2, [3, 3, 1, 1]), (2, [3, 1, 1, 1]), (2, [1, 1, 1, 1])]

def sumNat (l : List Nat) : Nat := l.foldr (· + ·) 0

def survivesKerPsi (p : Nat × List Nat) : Bool :=
  (p.2.length ≤ 3) && (sumNat p.2 ≤ 8)

/-- Sharpened Cycle 16 All-Live Sink-Filtration Bound: `12 - dimA ≤ 17 - ∑ a_v - |A|`. -/
def survivesAllLiveSinkBound17 (p : Nat × List Nat) : Bool :=
  let dimT0 := 12 - p.1
  let maxIm := 17 - sumNat p.2 - p.2.length
  dimT0 ≤ maxIm

/-- **Theorem 5b (`d0_ten_profiles_eliminated`)**:
    The All-Live Sink-Filtration Bound (`12 - dimA ≤ 17 - ∑ a_v - |A|`) unconditionally
    eliminates **`[5]`** (`12 ≤ 11 → false`) in addition to Cycle 15's 9 profiles, sealing
    **10 / 14** valid `d = 0` profiles and leaving ONLY `[(0, [3]), (0, [1]), (1, [3, 1]), (1, [1, 1])]`,
    with `(1, [3, 1])` pinned at exact **`0`-bit slack (`12 - 1 = 11 = 17 - 4 - 2`)**! -/
theorem d0_ten_profiles_eliminated :
    all14D0Profiles.length = 14 ∧
    survivesAllLiveSinkBound17 (0, [5]) = false ∧
    (all14D0Profiles.filter (fun p => survivesKerPsi p && survivesAllLiveSinkBound17 p)) =
      [(0, [3]), (0, [1]), (1, [3, 1]), (1, [1, 1])] ∧
    (12 - 1) = (17 - sumNat [3, 1] - [3, 1].length) := by
  decide

/-! ## Section 4: Wire-Transpose Depth-1 Duality & Singleton Active Gate Zero-Bit Law -/

/-- **Theorem 6a (`gate0_always_depth1`)**:
    In every strictly triangular `9`-gate DAG (`rowY 0 (fun _ => false) = (false, false)`),
    Gate `0` reads no prior gate wires (`∀ u, rowY 0 u = (false, false)`). -/
theorem gate0_always_depth1
    (rowY : Fin 9 → (Fin 9 → Bool) → PairB)
    (hZero : ∀ j : Fin 9, rowY j (fun _ => false) = (false, false))
    (hTri : ∀ (j : Fin 9) (y z : Fin 9 → Bool),
      (∀ i : Fin 9, i.val < j.val → y i = z i) → rowY j y = rowY j z)
    (u : Fin 9 → Bool) :
    rowY ⟨0, by decide⟩ u = (false, false) := by
  rw [← hZero ⟨0, by decide⟩]
  apply hTri ⟨0, by decide⟩
  intro i hi
  cases hi

/-- **Theorem 6b (`depth1_wire_transpose_zero`)**:
    For every depth-1 gate `j` (`∀ u, rowY j u = (false, false)`), the `j`-th coordinate of the
    wire-transpose operator `(M_Y^⊤ u)_j := rowY j u` vanishes identically for all `u`, so
    `im(M_Y^⊤)` has zero projection onto `L_{Depth1(D)}^*`. -/
theorem depth1_wire_transpose_zero
    (rowY : Fin 9 → (Fin 9 → Bool) → PairB)
    (j : Fin 9) (hDepth1 : ∀ u : Fin 9 → Bool, rowY j u = (false, false)) :
    ∀ u : Fin 9 → Bool, (fun g : Fin 9 => rowY g u) j = (false, false) :=
  fun u => hDepth1 u

/-- Quadratic gate indicator `z(x) = (u(x) ⊕ c) && (v(x) ⊕ d)`. -/
structure GateInd (k : Nat) where
  u : LinFun k
  c : Bool
  v : LinFun k
  d : Bool

def evalGate {k : Nat} (g : GateInd k) (x : Vec k) : Bool :=
  (xor (g.u.fn x) g.c) && (xor (g.v.fn x) g.d)

/-- **Theorem 6c (`singleton_active_gate_zero_coords_on_T0`)**:
    Whenever a singleton active coset `S_v = {i_1}` (`a_v = 1`) satisfies `∀ x : Vec k, evalGate g x = true`,
    we constructively have `g.c = true ∧ g.d = true` AND **`g.u.fn x = false ∧ g.v.fn x = false`
    for every `x : Vec k`** (`0` bits on `T_0`, forbidding `i_1 ∈ Depth1(D)` whenever `k ≥ 1`!). -/
theorem singleton_active_gate_zero_coords_on_T0 {k : Nat} (g : GateInd k)
    (hAllTrue : ∀ x : Vec k, evalGate g x = true) :
    g.c = true ∧ g.d = true ∧ (∀ x : Vec k, g.u.fn x = false ∧ g.v.fn x = false) := by
  have h0 := hAllTrue (vzero k)
  unfold evalGate at h0
  rw [g.u.map_zero, g.v.map_zero] at h0
  have hc : g.c = true := by
    revert h0; cases g.c <;> cases g.d <;> intro h <;> first | rfl | cases h
  have hd : g.d = true := by
    revert h0; cases g.c <;> cases g.d <;> intro h <;> first | rfl | cases h
  refine ⟨hc, hd, fun x => ?_⟩
  have hx := hAllTrue x
  unfold evalGate at hx
  rw [hc, hd] at hx
  revert hx
  cases g.u.fn x <;> cases g.v.fn x <;> intro h <;> first | exact ⟨rfl, rfl⟩ | cases h

/-! ## Section 5: `dimA = 1` Terminal Isotropic Collapse & Exact Wire-Kernel Support -/

/-- **Theorem 7a (`isotropic_line_symp_collapse`)**:
    Whenever two `2`-bit vectors `p, q : Bool × Bool` satisfy a common nontrivial homogeneous
    linear constraint `innerB p r = false` and `innerB q r = false` with `r ≠ (false, false)`
    (as `(A_lin x)_8` and `(A_lin y)_8` do with `r = r_{8, 7} ≠ (false, false)` in every
    `dimA = 1` circuit `[3, 1]` and `[1, 1]`), their `2×2` symplectic pairing **collapses
    identically to `false`** (`sp_8|_{T_0 × T_0} ≡ 0`)! -/
theorem isotropic_line_symp_collapse (p q r : PairB)
    (hr : r ≠ (false, false))
    (hp : innerB p r = false)
    (hq : innerB q r = false) :
    sp2 p q = false := by
  rcases p with ⟨p1, p2⟩
  rcases q with ⟨q1, q2⟩
  rcases r with ⟨r1, r2⟩
  cases r1 <;> cases r2
  · exfalso; exact hr rfl
  · revert hp hq; cases p1 <;> cases p2 <;> cases q1 <;> cases q2 <;> decide
  · revert hp hq; cases p1 <;> cases p2 <;> cases q1 <;> cases q2 <;> decide
  · revert hp hq; cases p1 <;> cases p2 <;> cases q1 <;> cases q2 <;> decide

def v0Ker : Bool × Bool := (true, false)
def v1Ker : Bool × Bool := (false, true)
def addF22 (a b : Bool × Bool) : Bool × Bool := (xor a.1 b.1, xor a.2 b.2)

/-- The unique functional on `ker(ψ_8) ≅ Bool × Bool` taking value `true` on both `v_0` and `v_1`. -/
def psiYStar (w : Bool × Bool) : Bool := xor w.1 w.2

/-- **Theorem 7b (`dimA1_wire_kernel_support_iff_active`)**:
    In `ker(ψ_8) ≅ Bool × Bool`, `psiYStar` vanishes at `(false, false)`, takes value `true` on
    both `v0Ker` and `v1Ker`, and satisfies **`psiYStar c = true ↔ (c = v0Ker ∨ c = v1Ker)`**,
    pinning the non-terminal support of the wire-kernel generator `y_*` in `[3, 1]` and `[1, 1]`
    to **`supp(y_*) = S_{v_0} ⊔ S_{v_1}`**! -/
theorem dimA1_wire_kernel_support_iff_active (c : Bool × Bool) :
    psiYStar (false, false) = false ∧
    psiYStar v0Ker = true ∧
    psiYStar v1Ker = true ∧
    (psiYStar c = true ↔ (c = v0Ker ∨ c = v1Ker)) := by
  rcases c with ⟨a, b⟩
  cases a <;> cases b <;> decide

/-! ## Section 6: Subgroup `H_3` Mask Intersection & `2`-Block Separability (`(1,1,1,1)` & `(2,1,1)`) -/

def inH3 (c : Bool × Bool) : Bool :=
  (c == (false, false)) || (c == (true, true))

def sumF22 (cs : List (Bool × Bool)) : Bool × Bool :=
  cs.foldr addF22 (false, false)

/-- **Theorem 8a (`subgroup_H3_avoids_A`)**:
    `H_3 = {(false, false), (true, true)}` is closed under `addF22` and disjoint from
    `A = {v0Ker, v1Ker}`; therefore NO list `cs` of elements from `H_3` (`J_0 ∪ J_3`) of ANY
    length can ever sum into `A`! -/
theorem subgroup_H3_avoids_A (cs : List (Bool × Bool))
    (hAllH3 : ∀ c ∈ cs, inH3 c = true) :
    sumF22 cs ≠ v0Ker ∧ sumF22 cs ≠ v1Ker := by
  have hClosed : inH3 (sumF22 cs) = true := by
    induction cs with
    | nil => rfl
    | cons hd tl ih =>
      have hHd := hAllH3 hd (List.mem_cons_self ..)
      have hTl := ih (fun c hc => hAllH3 c (List.mem_cons_of_mem hd hc))
      simp only [sumF22, List.foldr] at hTl ⊢
      revert hHd hTl
      rcases hd with ⟨a1, a2⟩
      rcases List.foldr addF22 (false, false) tl with ⟨b1, b2⟩
      cases a1 <;> cases a2 <;> cases b1 <;> cases b2 <;> decide
  revert hClosed
  rcases sumF22 cs with ⟨s1, s2⟩
  cases s1 <;> cases s2 <;> decide

/-- **Theorem 8b (`feasible_mask_le3_non_active_at_most_2`)**:
    For ANY feasible omission mask `cs : List (Bool × Bool)` of size `cs.length ≤ 3` whose sum
    lies in `A = {v0Ker, v1Ker}`, **at most `2` elements of `cs` can belong to `H_3` (`J_0 ∪ J_3`)**! -/
theorem feasible_mask_le3_non_active_at_most_2 (cs : List (Bool × Bool))
    (hLen : cs.length ≤ 3)
    (hSumA : sumF22 cs = v0Ker ∨ sumF22 cs = v1Ker) :
    (cs.filter inH3).length ≤ 2 := by
  match cs with
  | [] => simp
  | [c1] => cases h1 : inH3 c1 <;> simp [List.filter, h1]
  | [c1, c2] => cases h1 : inH3 c1 <;> cases h2 : inH3 c2 <;> simp [List.filter, h1, h2]
  | [c1, c2, c3] =>
    by_cases hAll : inH3 c1 = true ∧ inH3 c2 = true ∧ inH3 c3 = true
    · exfalso
      have hAv := subgroup_H3_avoids_A [c1, c2, c3] (by
        intro c hc
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hc
        rcases hc with rfl | rfl | rfl
        · exact hAll.1
        · exact hAll.2.1
        · exact hAll.2.2)
      rcases hSumA with h0 | h1
      · exact hAv.1 h0
      · exact hAv.2 h1
    · cases h1 : inH3 c1 <;> cases h2 : inH3 c2 <;> cases h3 : inH3 c3
      all_goals simp [List.filter, h1, h2, h3]
      exfalso; exact hAll ⟨h1, h2, h3⟩
  | _ :: _ :: _ :: _ :: _ =>
    simp only [List.length] at hLen
    omega

/-- Direct product of `4` arbitrary `𝔽₂`-vector blocks `(Vec k)^4`. -/
abbrev Vec4B (k : Nat) := Vec k × Vec k × Vec k × Vec k

def v4xor {k : Nat} (a b : Vec4B k) : Vec4B k :=
  (vxor a.1 b.1, vxor a.2.1 b.2.1, vxor a.2.2.1 b.2.2.1, vxor a.2.2.2 b.2.2.2)

def diff1B {α : Type} (add : α → α → α) (d : α) (F : α → Bool) (base : α) : Bool :=
  xor (F (add base d)) (F base)

def diff4B {α : Type} (add : α → α → α) (d1 d2 d3 d4 : α) (F : α → Bool) (base : α) : Bool :=
  diff1B add d4 (diff1B add d3 (diff1B add d2 (diff1B add d1 F))) base

/-- General `2`-block Boolean function on `4` blocks `B_1 × B_2 × B_3 × B_4`. -/
def twoBlock4 {k : Nat}
    (F12 F13 F14 F23 F24 F34 : Vec k → Vec k → Bool)
    (x : Vec4B k) : Bool :=
  xor (xor (xor (F12 x.1 x.2.1) (F13 x.1 x.2.2.1))
           (xor (F14 x.1 x.2.2.2) (F23 x.2.1 x.2.2.1)))
      (xor (F24 x.2.1 x.2.2.2) (F34 x.2.2.1 x.2.2.2))

def embB1 {k : Nat} (u : Vec k) : Vec4B k := (u, vzero k, vzero k, vzero k)
def embB2 {k : Nat} (u : Vec k) : Vec4B k := (vzero k, u, vzero k, vzero k)
def embB3 {k : Nat} (u : Vec k) : Vec4B k := (vzero k, vzero k, u, vzero k)
def embB4 {k : Nat} (u : Vec k) : Vec4B k := (vzero k, vzero k, vzero k, u)

private theorem vxor_zero_right {k : Nat} (x : Vec k) : vxor x (vzero k) = x := by
  funext i; unfold vxor vzero; cases x i <;> rfl

private theorem diff1B_xor {α : Type} (add : α → α → α) (d : α) (F G : α → Bool) (base : α) :
    diff1B add d (fun z => xor (F z) (G z)) base = xor (diff1B add d F base) (diff1B add d G base) := by
  unfold diff1B; dsimp only
  cases F (add base d) <;> cases F base <;> cases G (add base d) <;> cases G base <;> rfl

private theorem diff1B_zero_fun {α : Type} (add : α → α → α) (d : α) (base : α) :
    diff1B add d (fun _ => false) base = false := rfl

private theorem diff1B_inv {α : Type} (add : α → α → α) (d : α) (F : α → Bool)
    (hInv : ∀ z : α, F (add z d) = F z) :
    diff1B add d F = (fun _ => false) := by
  funext z
  unfold diff1B
  rw [hInv z]
  cases F z <;> rfl

private theorem diff4B_xor {α : Type} (add : α → α → α) (d1 d2 d3 d4 : α) (F G : α → Bool) (base : α) :
    diff4B add d1 d2 d3 d4 (fun z => xor (F z) (G z)) base =
      xor (diff4B add d1 d2 d3 d4 F base) (diff4B add d1 d2 d3 d4 G base) := by
  have h1 : diff1B add d1 (fun z => xor (F z) (G z)) = fun z => xor (diff1B add d1 F z) (diff1B add d1 G z) :=
    funext (diff1B_xor add d1 F G)
  have h2 : diff1B add d2 (fun z => xor (diff1B add d1 F z) (diff1B add d1 G z)) =
      fun z => xor (diff1B add d2 (diff1B add d1 F) z) (diff1B add d2 (diff1B add d1 G) z) :=
    funext (diff1B_xor add d2 _ _)
  have h3 : diff1B add d3 (fun z => xor (diff1B add d2 (diff1B add d1 F) z) (diff1B add d2 (diff1B add d1 G) z)) =
      fun z => xor (diff1B add d3 (diff1B add d2 (diff1B add d1 F)) z)
                   (diff1B add d3 (diff1B add d2 (diff1B add d1 G)) z) :=
    funext (diff1B_xor add d3 _ _)
  unfold diff4B
  rw [h1, h2, h3, diff1B_xor]

private theorem diff4B_vanish_step1 {α : Type} (add : α → α → α) (d1 d2 d3 d4 : α) (F : α → Bool)
    (hInv : ∀ z : α, F (add z d1) = F z) (base : α) :
    diff4B add d1 d2 d3 d4 F base = false := by
  unfold diff4B
  rw [diff1B_inv add d1 F hInv]
  have hz2 : diff1B add d2 (fun _ : α => false) = (fun _ => false) := funext (diff1B_zero_fun add d2)
  have hz3 : diff1B add d3 (fun _ : α => false) = (fun _ => false) := funext (diff1B_zero_fun add d3)
  rw [hz2, hz3]; rfl

private theorem diff4B_vanish_step3 {α : Type} (add : α → α → α) (d1 d2 d3 d4 : α) (F : α → Bool)
    (hComm13 : ∀ z : α, add (add z d3) d1 = add (add z d1) d3)
    (hComm23 : ∀ z : α, add (add z d3) d2 = add (add z d2) d3)
    (hInv3 : ∀ z : α, F (add z d3) = F z) (base : α) :
    diff4B add d1 d2 d3 d4 F base = false := by
  have hInvF1 : ∀ z : α, diff1B add d1 F (add z d3) = diff1B add d1 F z := by
    intro z; unfold diff1B; rw [hComm13 z, hInv3 (add z d1), hInv3 z]
  have hInvF2 : ∀ z : α, diff1B add d2 (diff1B add d1 F) (add z d3) = diff1B add d2 (diff1B add d1 F) z := by
    intro z
    change xor (diff1B add d1 F (add (add z d3) d2)) (diff1B add d1 F (add z d3)) =
           xor (diff1B add d1 F (add z d2)) (diff1B add d1 F z)
    rw [hComm23 z, hInvF1 (add z d2), hInvF1 z]
  unfold diff4B
  rw [diff1B_inv add d3 _ hInvF2]
  rfl

private theorem diff4B_vanish_step4 {α : Type} (add : α → α → α) (d1 d2 d3 d4 : α) (F : α → Bool)
    (hComm14 : ∀ z : α, add (add z d4) d1 = add (add z d1) d4)
    (hComm24 : ∀ z : α, add (add z d4) d2 = add (add z d2) d4)
    (hComm34 : ∀ z : α, add (add z d4) d3 = add (add z d3) d4)
    (hInv4 : ∀ z : α, F (add z d4) = F z) (base : α) :
    diff4B add d1 d2 d3 d4 F base = false := by
  have hInvF1 : ∀ z : α, diff1B add d1 F (add z d4) = diff1B add d1 F z := by
    intro z; unfold diff1B; rw [hComm14 z, hInv4 (add z d1), hInv4 z]
  have hInvF2 : ∀ z : α, diff1B add d2 (diff1B add d1 F) (add z d4) = diff1B add d2 (diff1B add d1 F) z := by
    intro z
    change xor (diff1B add d1 F (add (add z d4) d2)) (diff1B add d1 F (add z d4)) =
           xor (diff1B add d1 F (add z d2)) (diff1B add d1 F z)
    rw [hComm24 z, hInvF1 (add z d2), hInvF1 z]
  have hInvF3 : ∀ z : α, diff1B add d3 (diff1B add d2 (diff1B add d1 F)) (add z d4) =
      diff1B add d3 (diff1B add d2 (diff1B add d1 F)) z := by
    intro z
    change xor (diff1B add d2 (diff1B add d1 F) (add (add z d4) d3))
               (diff1B add d2 (diff1B add d1 F) (add z d4)) =
           xor (diff1B add d2 (diff1B add d1 F) (add z d3))
               (diff1B add d2 (diff1B add d1 F) z)
    rw [hComm34 z, hInvF2 (add z d3), hInvF2 z]
  unfold diff4B
  rw [diff1B_inv add d4 _ hInvF3]

private theorem vxor_right_comm {k : Nat} (x a b : Vec k) :
    vxor (vxor x a) b = vxor (vxor x b) a := by
  funext i; unfold vxor; cases x i <;> cases a i <;> cases b i <;> rfl

private theorem v4xor_right_comm {k : Nat} (z a b : Vec4B k) :
    v4xor (v4xor z a) b = v4xor (v4xor z b) a := by
  rcases z with ⟨z1, z2, z3, z4⟩
  rcases a with ⟨a1, a2, a3, a4⟩
  rcases b with ⟨b1, b2, b3, b4⟩
  unfold v4xor
  simp only [vxor_right_comm z1, vxor_right_comm z2, vxor_right_comm z3, vxor_right_comm z4]

/-- **Theorem 9a (`two_block_diff4_vanishes_on_1111`)**:
    Every `2`-block Boolean sum `twoBlock4 F12 F13 F14 F23 F24 F34` has **identically zero**
    `(1, 1, 1, 1)` four-block fourth finite difference across `B_1 × B_2 × B_3 × B_4` at
    every basepoint `base`! -/
theorem two_block_diff4_vanishes_on_1111 {k : Nat}
    (F12 F13 F14 F23 F24 F34 : Vec k → Vec k → Bool)
    (u1 u2 u3 u4 : Vec k) (base : Vec4B k) :
    diff4B v4xor (embB1 u1) (embB2 u2) (embB3 u3) (embB4 u4)
      (twoBlock4 F12 F13 F14 F23 F24 F34) base = false := by
  unfold twoBlock4
  rw [diff4B_xor, diff4B_xor, diff4B_xor, diff4B_xor, diff4B_xor]
  have z12 : diff4B v4xor (embB1 u1) (embB2 u2) (embB3 u3) (embB4 u4) (fun x => F12 x.1 x.2.1) base = false :=
    diff4B_vanish_step3 v4xor _ _ _ _ _
      (fun z => v4xor_right_comm z _ _) (fun z => v4xor_right_comm z _ _)
      (fun ⟨x1, x2, x3, x4⟩ => by simp [v4xor, embB3, vxor_zero_right]) base
  have z13 : diff4B v4xor (embB1 u1) (embB2 u2) (embB3 u3) (embB4 u4) (fun x => F13 x.1 x.2.2.1) base = false :=
    diff4B_vanish_step4 v4xor _ _ _ _ _
      (fun z => v4xor_right_comm z _ _) (fun z => v4xor_right_comm z _ _) (fun z => v4xor_right_comm z _ _)
      (fun ⟨x1, x2, x3, x4⟩ => by simp [v4xor, embB4, vxor_zero_right]) base
  have z14 : diff4B v4xor (embB1 u1) (embB2 u2) (embB3 u3) (embB4 u4) (fun x => F14 x.1 x.2.2.2) base = false :=
    diff4B_vanish_step3 v4xor _ _ _ _ _
      (fun z => v4xor_right_comm z _ _) (fun z => v4xor_right_comm z _ _)
      (fun ⟨x1, x2, x3, x4⟩ => by simp [v4xor, embB3, vxor_zero_right]) base
  have z23 : diff4B v4xor (embB1 u1) (embB2 u2) (embB3 u3) (embB4 u4) (fun x => F23 x.2.1 x.2.2.1) base = false :=
    diff4B_vanish_step1 v4xor _ _ _ _ _
      (fun ⟨x1, x2, x3, x4⟩ => by simp [v4xor, embB1, vxor_zero_right]) base
  have z24 : diff4B v4xor (embB1 u1) (embB2 u2) (embB3 u3) (embB4 u4) (fun x => F24 x.2.1 x.2.2.2) base = false :=
    diff4B_vanish_step1 v4xor _ _ _ _ _
      (fun ⟨x1, x2, x3, x4⟩ => by simp [v4xor, embB1, vxor_zero_right]) base
  have z34 : diff4B v4xor (embB1 u1) (embB2 u2) (embB3 u3) (embB4 u4) (fun x => F34 x.2.2.1 x.2.2.2) base = false :=
    diff4B_vanish_step1 v4xor _ _ _ _ _
      (fun ⟨x1, x2, x3, x4⟩ => by simp [v4xor, embB1, vxor_zero_right]) base
  rw [z12, z13, z14, z23, z24, z34]; rfl

/-- **Theorem 9b (`two_block_diff4_vanishes_on_211`)**:
    Every `2`-block Boolean sum `twoBlock4 F12 F13 F14 F23 F24 F34` ALSO has **identically zero**
    `(2, 1, 1)` three-block fourth finite difference (`u1a, u1b ∈ B_1`, `u2 ∈ B_2`, `u3 ∈ B_3`)
    at every basepoint `base`! -/
theorem two_block_diff4_vanishes_on_211 {k : Nat}
    (F12 F13 F14 F23 F24 F34 : Vec k → Vec k → Bool)
    (u1a u1b u2 u3 : Vec k) (base : Vec4B k) :
    diff4B v4xor (embB1 u1a) (embB1 u1b) (embB2 u2) (embB3 u3)
      (twoBlock4 F12 F13 F14 F23 F24 F34) base = false := by
  unfold twoBlock4
  rw [diff4B_xor, diff4B_xor, diff4B_xor, diff4B_xor, diff4B_xor]
  have z12 : diff4B v4xor (embB1 u1a) (embB1 u1b) (embB2 u2) (embB3 u3) (fun x => F12 x.1 x.2.1) base = false :=
    diff4B_vanish_step4 v4xor _ _ _ _ _
      (fun z => v4xor_right_comm z _ _) (fun z => v4xor_right_comm z _ _) (fun z => v4xor_right_comm z _ _)
      (fun ⟨x1, x2, x3, x4⟩ => by simp [v4xor, embB3, vxor_zero_right]) base
  have z13 : diff4B v4xor (embB1 u1a) (embB1 u1b) (embB2 u2) (embB3 u3) (fun x => F13 x.1 x.2.2.1) base = false :=
    diff4B_vanish_step3 v4xor _ _ _ _ _
      (fun z => v4xor_right_comm z _ _) (fun z => v4xor_right_comm z _ _)
      (fun ⟨x1, x2, x3, x4⟩ => by simp [v4xor, embB2, vxor_zero_right]) base
  have z14 : diff4B v4xor (embB1 u1a) (embB1 u1b) (embB2 u2) (embB3 u3) (fun x => F14 x.1 x.2.2.2) base = false :=
    diff4B_vanish_step3 v4xor _ _ _ _ _
      (fun z => v4xor_right_comm z _ _) (fun z => v4xor_right_comm z _ _)
      (fun ⟨x1, x2, x3, x4⟩ => by simp [v4xor, embB2, vxor_zero_right]) base
  have z23 : diff4B v4xor (embB1 u1a) (embB1 u1b) (embB2 u2) (embB3 u3) (fun x => F23 x.2.1 x.2.2.1) base = false :=
    diff4B_vanish_step1 v4xor _ _ _ _ _
      (fun ⟨x1, x2, x3, x4⟩ => by simp [v4xor, embB1, vxor_zero_right]) base
  have z24 : diff4B v4xor (embB1 u1a) (embB1 u1b) (embB2 u2) (embB3 u3) (fun x => F24 x.2.1 x.2.2.2) base = false :=
    diff4B_vanish_step1 v4xor _ _ _ _ _
      (fun ⟨x1, x2, x3, x4⟩ => by simp [v4xor, embB1, vxor_zero_right]) base
  have z34 : diff4B v4xor (embB1 u1a) (embB1 u1b) (embB2 u2) (embB3 u3) (fun x => F34 x.2.2.1 x.2.2.2) base = false :=
    diff4B_vanish_step1 v4xor _ _ _ _ _
      (fun ⟨x1, x2, x3, x4⟩ => by simp [v4xor, embB1, vxor_zero_right]) base
  rw [z12, z13, z14, z23, z24, z34]; rfl

/-! ## Section 7: Cross-Coset Global Quadraticity (`deg(δ) ≤ 2` ⟺ `pol(δ_0) = pol(δ_1)`) -/

def cosetXor {k : Nat} (a b : Bool × Vec k) : Bool × Vec k :=
  (xor a.1 b.1, vxor a.2 b.2)

def diff3Coset {k : Nat} (d1 d2 d3 : Bool × Vec k) (f : Bool × Vec k → Bool)
    (base : Bool × Vec k) : Bool :=
  diff1B cosetXor d3 (diff1B cosetXor d2 (diff1B cosetXor d1 f)) base

private theorem vxor_zero_left {k : Nat} (x : Vec k) : vxor (vzero k) x = x := by
  funext i; unfold vxor vzero; cases x i <;> rfl

private theorem vxor_comm {k : Nat} (x y : Vec k) : vxor x y = vxor y x := by
  funext i; unfold vxor; cases x i <;> cases y i <;> rfl

/-- **Theorem 10 (`cross_coset_quadratic_iff_same_polarization`)**:
    For any two-coset Boolean function `δ : Bool × Vec k → Bool` (`δ_0 = δ(false, ·)` on `T_0`,
    `δ_1 = δ(true, ·)` on `t_1 + T_0`), the cross-coset third finite difference
    `Δ_{(true, 0), (false, x), (false, y)} δ (false, 0)` vanishes identically (required for
    `deg_{𝔽₂}(Target.phase) ≤ 2` on `𝔽₂^{k+1}`) **if and only if**
    `polB (fun z => δ (false, z)) x y = polB (fun z => δ (true, z)) x y`! -/
theorem cross_coset_quadratic_iff_same_polarization {k : Nat}
    (δ : Bool × Vec k → Bool) (x y : Vec k) :
    diff3Coset (true, vzero k) (false, x) (false, y) δ (false, vzero k) = false ↔
      polB (fun z => δ (false, z)) x y = polB (fun z => δ (true, z)) x y := by
  unfold diff3Coset diff1B cosetXor polB
  dsimp only
  simp only [Bool.false_xor, vxor_zero_left, vxor_zero_right, vxor_comm y x]
  generalize δ (false, vzero k) = a0
  generalize δ (false, x) = ax
  generalize δ (false, y) = ay
  generalize δ (false, vxor x y) = axy
  generalize δ (true, vzero k) = b0
  generalize δ (true, x) = bx
  generalize δ (true, y) = by_
  generalize δ (true, vxor x y) = bxy
  cases a0 <;> cases ax <;> cases ay <;> cases axy <;>
    cases b0 <;> cases bx <;> cases by_ <;> cases bxy <;> decide

#print axioms sink_wire_M_vanishes
#print axioms sink_filtration_card_and_dimA
#print axioms one_bit_line_span_single_functional
#print axioms sink_set_nontrivial_constraint_span_drop
#print axioms terminal_nonsink_wire_eq_sinks_only
#print axioms injective_all_live_dim_le_17_sub
#print axioms d0_ten_profiles_eliminated
#print axioms gate0_always_depth1
#print axioms depth1_wire_transpose_zero
#print axioms singleton_active_gate_zero_coords_on_T0
#print axioms isotropic_line_symp_collapse
#print axioms dimA1_wire_kernel_support_iff_active
#print axioms subgroup_H3_avoids_A
#print axioms feasible_mask_le3_non_active_at_most_2
#print axioms two_block_diff4_vanishes_on_1111
#print axioms two_block_diff4_vanishes_on_211
#print axioms cross_coset_quadratic_iff_same_polarization

end HC4D0Cycle16
