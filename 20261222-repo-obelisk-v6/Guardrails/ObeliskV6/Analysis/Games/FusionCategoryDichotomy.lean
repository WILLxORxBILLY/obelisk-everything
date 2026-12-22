import ObeliskV6.Analysis.Games.FusionCategoryDichotomy

/-! # Guard entries for `ObeliskV6.Analysis.Games.FusionCategoryDichotomy`. See `Guardrails.lean` for the rules. -/

set_option pp.funBinderTypes true
set_option pp.coercions.types true

/-! ## ObeliskV6.Analysis.Games.FusionCategoryDichotomy — `ObeliskV6/Analysis/Games/FusionCategoryDichotomy.lean` -/

/--
info: structure ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData : Type 1
number of parameters: 0
fields:
  ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData.Obj : Type
  ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData.fintypeObj : Fintype self.Obj
  ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData.decEqObj : DecidableEq self.Obj
  ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData.one : self.Obj
  ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData.dual : self.Obj → self.Obj
  ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData.N : self.Obj → self.Obj → self.Obj → ℕ
  ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData.dual_dual : ∀ (a : self.Obj),
      self.dual (self.dual a) = a
  ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData.N_one_left : ∀ (a c : self.Obj),
      self.N self.one a c = if c = a then 1 else 0
  ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData.N_one_right : ∀ (a c : self.Obj),
      self.N a self.one c = if c = a then 1 else 0
  ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData.N_dual_one : ∀ (a b : self.Obj),
      self.N a b self.one = if b = self.dual a then 1 else 0
  ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData.N_assoc : ∀ (a b c e : self.Obj),
      ∑ d : self.Obj, self.N a b d * self.N d c e = ∑ d : self.Obj, self.N a d e * self.N b c d
  ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData.N_frobenius : ∀ (a b c : self.Obj),
      self.N a b c = self.N (self.dual a) c b
constructor:
  ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData.mk (Obj : Type) [fintypeObj : Fintype Obj]
    [decEqObj : DecidableEq Obj] (one : Obj) (dual : Obj → Obj) (N : Obj → Obj → Obj → ℕ)
    (dual_dual : ∀ (a : Obj), dual (dual a) = a) (N_one_left : ∀ (a c : Obj), N one a c = if c = a then 1 else 0)
    (N_one_right : ∀ (a c : Obj), N a one c = if c = a then 1 else 0)
    (N_dual_one : ∀ (a b : Obj), N a b one = if b = dual a then 1 else 0)
    (N_assoc : ∀ (a b c e : Obj), ∑ d : Obj, N a b d * N d c e = ∑ d : Obj, N a d e * N b c d)
    (N_frobenius : ∀ (a b c : Obj), N a b c = N (dual a) c b) :
    ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData
-/
#guard_msgs in
#print ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData

/--
info: def ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData.mult : (F :
    ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData) →
  List F.Obj → F.Obj → ℕ :=
fun (F : ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData) (x : List F.Obj) (x_1 : F.Obj) =>
  List.brecOn (motive := fun (x : List F.Obj) => F.Obj → ℕ) x
    (ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData.mult._f F) x_1
-/
#guard_msgs in
#print ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData.mult

/--
info: 'ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData.mult_nil' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData.mult_nil

/--
info: ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData.mult_nil
  (F : ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData) (c : F.Obj) :
  F.mult [] c = if c = F.one then 1 else 0
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData.mult_nil

/--
info: 'ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData.mult_cons' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData.mult_cons

/--
info: ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData.mult_cons
  (F : ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData) (a : F.Obj) (xs : List F.Obj) (c : F.Obj) :
  F.mult (a :: xs) c = ∑ d : F.Obj, F.N a d c * F.mult xs d
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData.mult_cons

/--
info: 'ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData.mult_singleton' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData.mult_singleton

/--
info: ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData.mult_singleton
  (F : ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData) (a c : F.Obj) :
  F.mult [a] c = if c = a then 1 else 0
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData.mult_singleton

/--
info: 'ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData.mult_append' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData.mult_append

/--
info: ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData.mult_append
  (F : ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData) (xs ys : List F.Obj) (c : F.Obj) :
  F.mult (xs ++ ys) c = ∑ a : F.Obj, ∑ b : F.Obj, F.mult xs a * F.mult ys b * F.N a b c
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData.mult_append

/--
info: def ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData.IsPointed : ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData →
  Prop :=
fun (F : ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData) =>
  ∀ (a : F.Obj), ∑ c : F.Obj, F.N a (F.dual a) c = 1
-/
#guard_msgs in
#print ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData.IsPointed

/--
info: 'ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData.N_dual_sum_ge_one' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData.N_dual_sum_ge_one

/--
info: ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData.N_dual_sum_ge_one
  (F : ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData) (a : F.Obj) :
  1 ≤ ∑ c : F.Obj, F.N a (F.dual a) c
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData.N_dual_sum_ge_one

/--
info: 'ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData.mult_two_eq' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData.mult_two_eq

/--
info: ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData.mult_two_eq
  (F : ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData) (a b c : F.Obj) : F.mult [a, b] c = F.N a b c
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData.mult_two_eq

/--
info: 'ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData.pointed_N_unique' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData.pointed_N_unique

/--
info: ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData.pointed_N_unique
  (F : ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData) (hP : F.IsPointed) (a b : F.Obj) :
  ∃! c₀ : F.Obj, F.N a b c₀ = 1 ∧ ∀ (c : F.Obj), c ≠ c₀ → F.N a b c = 0
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData.pointed_N_unique

/--
info: 'ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData.pointed_mult_unique' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData.pointed_mult_unique

/--
info: ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData.pointed_mult_unique
  (F : ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData) (hP : F.IsPointed) (xs : List F.Obj) :
  ∃! c₀ : F.Obj, F.mult xs c₀ = 1 ∧ ∀ (c : F.Obj), c ≠ c₀ → F.mult xs c = 0
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData.pointed_mult_unique

/--
info: 'ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData.nonpointed_vacuum_mult_ge_two' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData.nonpointed_vacuum_mult_ge_two

/--
info: ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData.nonpointed_vacuum_mult_ge_two
  (F : ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData) (hNP : ¬F.IsPointed) :
  ∃ (a : F.Obj), 2 ≤ F.mult [a, F.dual a, a, F.dual a] F.one
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData.nonpointed_vacuum_mult_ge_two

/--
info: 'ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData.nonpointed_vacuum_mult_ge_four' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData.nonpointed_vacuum_mult_ge_four

/--
info: ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData.nonpointed_vacuum_mult_ge_four
  (F : ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData) (hNP : ¬F.IsPointed) :
  ∃ (a : F.Obj), 4 ≤ F.mult ([a, F.dual a, a, F.dual a] ++ [a, F.dual a, a, F.dual a]) F.one
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData.nonpointed_vacuum_mult_ge_four

/--
info: def ObeliskV6.Analysis.Games.FusionCategoryDichotomy.BlockEnd : (F :
    ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData) →
  List F.Obj → Type :=
fun (F : ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData) (xs : List F.Obj) =>
  (c : F.Obj) → Matrix (Fin (F.mult xs c)) (Fin (F.mult xs c)) ℂ
-/
#guard_msgs in
#print ObeliskV6.Analysis.Games.FusionCategoryDichotomy.BlockEnd

/--
info: 'ObeliskV6.Analysis.Games.FusionCategoryDichotomy.pointed_blockEnd_scalar' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.FusionCategoryDichotomy.pointed_blockEnd_scalar

/--
info: ObeliskV6.Analysis.Games.FusionCategoryDichotomy.pointed_blockEnd_scalar
  (F : ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData) (hP : F.IsPointed) (xs : List F.Obj)
  (M : ObeliskV6.Analysis.Games.FusionCategoryDichotomy.BlockEnd F xs) :
  ∃ (c₀ : F.Obj) (μ : ℂ),
    F.mult xs c₀ = 1 ∧
      (∀ (c : F.Obj), c ≠ c₀ → IsEmpty (Fin (F.mult xs c))) ∧
        ∀ (i j : Fin (F.mult xs c₀)), M c₀ i j = μ * if i = j then 1 else 0
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.FusionCategoryDichotomy.pointed_blockEnd_scalar

/--
info: 'ObeliskV6.Analysis.Games.FusionCategoryDichotomy.classical_convex_bound' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.FusionCategoryDichotomy.classical_convex_bound

/--
info: ObeliskV6.Analysis.Games.FusionCategoryDichotomy.classical_convex_bound (w : Fin 64 → Fin 64 → ℝ)
  (hw_nonneg : ∀ (s t : Fin 64), 0 ≤ w s t) (hw_sum : ∑ s : Fin 64, ∑ t : Fin 64, w s t = 1) :
  ∑ s : Fin 64, ∑ t : Fin 64, w s t * ((↑(ObeliskV6.Bridges.Games.MagicSquare.winsCount (↑s : ℕ) (↑t : ℕ)) : ℝ) / 9) ≤
    8 / 9
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.FusionCategoryDichotomy.classical_convex_bound

/--
info: 'ObeliskV6.Analysis.Games.FusionCategoryDichotomy.nonpointed_embeds_magic_square' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.FusionCategoryDichotomy.nonpointed_embeds_magic_square

/--
info: ObeliskV6.Analysis.Games.FusionCategoryDichotomy.nonpointed_embeds_magic_square
  (F : ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData) (hNP : ¬F.IsPointed) :
  ∃ (X : List F.Obj) (_ : 4 ≤ F.mult X F.one),
    let m := F.mult X F.one;
    have embed := fun (A : ObeliskV6.Bridges.ManyCells.Mat) =>
      (Matrix.of : (Fin m → Fin m → ℝ) → Matrix (Fin m) (Fin m) ℝ) fun (i j : Fin m) =>
        if (↑i : ℕ) < 4 then if (↑j : ℕ) < 4 then (↑((List.getD A (↑i : ℕ) []).getD (↑j : ℕ) 0) : ℝ) else 0 else 0;
    have psi := fun (p : Fin m × Fin m) => if p.1 = p.2 ∧ (↑p.1 : ℕ) < 4 then 1 / 2 else 0;
    ∑ p : Fin m × Fin m, psi p * psi p = 1 ∧
      ∀ v ∈ [1, 2, 3, 8, 4, 12, 9, 6, 15],
        ∀ (p : Fin m × Fin m),
          ∑ q : Fin m × Fin m,
              embed (ObeliskV6.Bridges.ManyCells.W v) p.1 q.1 * embed (ObeliskV6.Bridges.ManyCells.W v) p.2 q.2 *
                psi q =
            psi p
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.FusionCategoryDichotomy.nonpointed_embeds_magic_square

/--
info: 'ObeliskV6.Analysis.Games.FusionCategoryDichotomy.fusion_category_levelA_dichotomy' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.FusionCategoryDichotomy.fusion_category_levelA_dichotomy

/--
info: ObeliskV6.Analysis.Games.FusionCategoryDichotomy.fusion_category_levelA_dichotomy
  (F : ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData) :
  (F.IsPointed →
      (∀ (xs : List F.Obj) (M : ObeliskV6.Analysis.Games.FusionCategoryDichotomy.BlockEnd F xs),
          ∃ (c₀ : F.Obj) (μ : ℂ),
            F.mult xs c₀ = 1 ∧
              (∀ (c : F.Obj), c ≠ c₀ → IsEmpty (Fin (F.mult xs c))) ∧
                ∀ (i j : Fin (F.mult xs c₀)), M c₀ i j = μ * if i = j then 1 else 0) ∧
        ∀ (w : Fin 64 → Fin 64 → ℝ),
          (∀ (s t : Fin 64), 0 ≤ w s t) →
            ∑ s : Fin 64, ∑ t : Fin 64, w s t = 1 →
              ∑ s : Fin 64,
                  ∑ t : Fin 64, w s t * ((↑(ObeliskV6.Bridges.Games.MagicSquare.winsCount (↑s : ℕ) (↑t : ℕ)) : ℝ) / 9) ≤
                8 / 9) ∧
    (¬F.IsPointed →
      ∃ (X : List F.Obj) (_ : 4 ≤ F.mult X F.one),
        let m := F.mult X F.one;
        have embed := fun (A : ObeliskV6.Bridges.ManyCells.Mat) =>
          (Matrix.of : (Fin m → Fin m → ℝ) → Matrix (Fin m) (Fin m) ℝ) fun (i j : Fin m) =>
            if (↑i : ℕ) < 4 then if (↑j : ℕ) < 4 then (↑((List.getD A (↑i : ℕ) []).getD (↑j : ℕ) 0) : ℝ) else 0 else 0;
        have psi := fun (p : Fin m × Fin m) => if p.1 = p.2 ∧ (↑p.1 : ℕ) < 4 then 1 / 2 else 0;
        ∑ p : Fin m × Fin m, psi p * psi p = 1 ∧
          ∀ v ∈ [1, 2, 3, 8, 4, 12, 9, 6, 15],
            ∀ (p : Fin m × Fin m),
              ∑ q : Fin m × Fin m,
                  embed (ObeliskV6.Bridges.ManyCells.W v) p.1 q.1 * embed (ObeliskV6.Bridges.ManyCells.W v) p.2 q.2 *
                    psi q =
                psi p)
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.FusionCategoryDichotomy.fusion_category_levelA_dichotomy
