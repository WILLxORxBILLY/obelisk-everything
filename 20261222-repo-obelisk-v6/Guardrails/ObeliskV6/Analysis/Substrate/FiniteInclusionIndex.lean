import ObeliskV6.Analysis.Substrate.FiniteInclusionIndex

/-! # Guard entries for `ObeliskV6.Analysis.Substrate.FiniteInclusionIndex`. See `Guardrails.lean` for the rules. -/

set_option pp.funBinderTypes true
set_option pp.coercions.types true

/-! ## ObeliskV6.Analysis.Substrate.FiniteInclusionIndex — `ObeliskV6/Analysis/Substrate/FiniteInclusionIndex.lean` -/

/--
info: structure Obelisk.Substrate.FiniteInclusionIndex.InclusionData.{u} (I J : Type u) [Fintype I] [DecidableEq I]
  [Fintype J] [DecidableEq J] : Type u
number of parameters: 6
fields:
  Obelisk.Substrate.FiniteInclusionIndex.InclusionData.m : I → ℕ
  Obelisk.Substrate.FiniteInclusionIndex.InclusionData.m_pos : ∀ (i : I), 0 < self.m i
  Obelisk.Substrate.FiniteInclusionIndex.InclusionData.a : I → J → ℕ
  Obelisk.Substrate.FiniteInclusionIndex.InclusionData.col_nonempty : ∀ (j : J), ∃ (i : I), 0 < self.a i j
  Obelisk.Substrate.FiniteInclusionIndex.InclusionData.row_nonempty : ∀ (i : I), ∃ (j : J), 0 < self.a i j
  Obelisk.Substrate.FiniteInclusionIndex.InclusionData.t : J → ℝ
  Obelisk.Substrate.FiniteInclusionIndex.InclusionData.t_pos : ∀ (j : J), 0 < self.t j
constructor:
  Obelisk.Substrate.FiniteInclusionIndex.InclusionData.mk.{u} {I J : Type u} [Fintype I] [DecidableEq I] [Fintype J]
    [DecidableEq J] (m : I → ℕ) (m_pos : ∀ (i : I), 0 < m i) (a : I → J → ℕ)
    (col_nonempty : ∀ (j : J), ∃ (i : I), 0 < a i j) (row_nonempty : ∀ (i : I), ∃ (j : J), 0 < a i j) (t : J → ℝ)
    (t_pos : ∀ (j : J), 0 < t j) : Obelisk.Substrate.FiniteInclusionIndex.InclusionData I J
-/
#guard_msgs in
#print Obelisk.Substrate.FiniteInclusionIndex.InclusionData

/--
info: def Obelisk.Substrate.FiniteInclusionIndex.s.{u} : {I J : Type u} →
  [inst : Fintype I] →
    [inst_1 : DecidableEq I] →
      [inst_2 : Fintype J] →
        [inst_3 : DecidableEq J] → Obelisk.Substrate.FiniteInclusionIndex.InclusionData I J → I → ℝ :=
fun {I J : Type u} [Fintype I] [DecidableEq I] [Fintype J] [DecidableEq J]
    (D : Obelisk.Substrate.FiniteInclusionIndex.InclusionData I J) (i : I) =>
  ∑ j : J, (↑(D.a i j) : ℝ) * D.t j
-/
#guard_msgs in
#print Obelisk.Substrate.FiniteInclusionIndex.s

/--
info: 'Obelisk.Substrate.FiniteInclusionIndex.s_pos' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.FiniteInclusionIndex.s_pos

/--
info: Obelisk.Substrate.FiniteInclusionIndex.s_pos.{u} {I J : Type u} [Fintype I] [DecidableEq I] [Fintype J] [DecidableEq J]
  (D : Obelisk.Substrate.FiniteInclusionIndex.InclusionData I J) (i : I) :
  0 < Obelisk.Substrate.FiniteInclusionIndex.s D i
-/
#guard_msgs in
#check Obelisk.Substrate.FiniteInclusionIndex.s_pos

/--
info: @[reducible] def Obelisk.Substrate.FiniteInclusionIndex.BlockIdx.{u} : {I J : Type u} →
  [inst : Fintype I] →
    [inst_1 : DecidableEq I] →
      [inst_2 : Fintype J] →
        [inst_3 : DecidableEq J] → Obelisk.Substrate.FiniteInclusionIndex.InclusionData I J → J → Type (max u 0) :=
fun {I J : Type u} [Fintype I] [DecidableEq I] [Fintype J] [DecidableEq J]
    (D : Obelisk.Substrate.FiniteInclusionIndex.InclusionData I J) (j : J) =>
  (i : I) × Fin (D.m i) × Fin (D.a i j)
-/
#guard_msgs in
#print Obelisk.Substrate.FiniteInclusionIndex.BlockIdx

/--
info: @[reducible] def Obelisk.Substrate.FiniteInclusionIndex.BlockAlg.{u} : {I J : Type u} →
  [inst : Fintype I] →
    [inst_1 : DecidableEq I] →
      [inst_2 : Fintype J] →
        [inst_3 : DecidableEq J] → Obelisk.Substrate.FiniteInclusionIndex.InclusionData I J → Type u :=
fun {I J : Type u} [Fintype I] [DecidableEq I] [Fintype J] [DecidableEq J]
    (D : Obelisk.Substrate.FiniteInclusionIndex.InclusionData I J) =>
  (j : J) → Obelisk.Substrate.CliffordCarrier.Mat (Obelisk.Substrate.FiniteInclusionIndex.BlockIdx D j)
-/
#guard_msgs in
#print Obelisk.Substrate.FiniteInclusionIndex.BlockAlg

/--
info: def Obelisk.Substrate.FiniteInclusionIndex.tau.{u} : {I J : Type u} →
  [inst : Fintype I] →
    [inst_1 : DecidableEq I] →
      [inst_2 : Fintype J] →
        [inst_3 : DecidableEq J] →
          (D : Obelisk.Substrate.FiniteInclusionIndex.InclusionData I J) →
            Obelisk.Substrate.FiniteInclusionIndex.BlockAlg D → ℝ :=
fun {I J : Type u} [Fintype I] [DecidableEq I] [Fintype J] [DecidableEq J]
    (D : Obelisk.Substrate.FiniteInclusionIndex.InclusionData I J)
    (X : Obelisk.Substrate.FiniteInclusionIndex.BlockAlg D) =>
  ∑ j : J, D.t j * (Matrix.trace (X j)).re
-/
#guard_msgs in
#print Obelisk.Substrate.FiniteInclusionIndex.tau

/--
info: def Obelisk.Substrate.FiniteInclusionIndex.condExpBlock.{u} : {I J : Type u} →
  [inst : Fintype I] →
    [inst_1 : DecidableEq I] →
      [inst_2 : Fintype J] →
        [inst_3 : DecidableEq J] →
          (D : Obelisk.Substrate.FiniteInclusionIndex.InclusionData I J) →
            (j k : J) →
              Obelisk.Substrate.CliffordCarrier.Mat (Obelisk.Substrate.FiniteInclusionIndex.BlockIdx D k) →ₗ[ℂ]
                Obelisk.Substrate.CliffordCarrier.Mat (Obelisk.Substrate.FiniteInclusionIndex.BlockIdx D j) :=
fun {I J : Type u} [Fintype I] [DecidableEq I] [Fintype J] [DecidableEq J]
    (D : Obelisk.Substrate.FiniteInclusionIndex.InclusionData I J) (j k : J) =>
  {
    toFun := fun (A : Obelisk.Substrate.CliffordCarrier.Mat (Obelisk.Substrate.FiniteInclusionIndex.BlockIdx D k)) =>
      (Matrix.of :
          (Obelisk.Substrate.FiniteInclusionIndex.BlockIdx D j →
              Obelisk.Substrate.FiniteInclusionIndex.BlockIdx D j → ℂ) →
            Matrix (Obelisk.Substrate.FiniteInclusionIndex.BlockIdx D j)
              (Obelisk.Substrate.FiniteInclusionIndex.BlockIdx D j) ℂ)
        fun (u v : Obelisk.Substrate.FiniteInclusionIndex.BlockIdx D j) =>
        if h : u.fst = v.fst then
          if x : (↑u.snd.2 : ℕ) = (↑v.snd.2 : ℕ) then
            (↑(D.t k / Obelisk.Substrate.FiniteInclusionIndex.s D u.fst) : ℂ) *
              ∑ c : Fin (D.a u.fst k), A ⟨u.fst, (u.snd.1, c)⟩ ⟨v.fst, (v.snd.1, h ▸ c)⟩
          else 0
        else 0,
    map_add' := ⋯, map_smul' := ⋯ }
-/
#guard_msgs in
#print Obelisk.Substrate.FiniteInclusionIndex.condExpBlock

/--
info: def Obelisk.Substrate.FiniteInclusionIndex.condExpFull.{u} : {I J : Type u} →
  [inst : Fintype I] →
    [inst_1 : DecidableEq I] →
      [inst_2 : Fintype J] →
        [inst_3 : DecidableEq J] →
          (D : Obelisk.Substrate.FiniteInclusionIndex.InclusionData I J) →
            Obelisk.Substrate.FiniteInclusionIndex.BlockAlg D → Obelisk.Substrate.FiniteInclusionIndex.BlockAlg D :=
fun {I J : Type u} [Fintype I] [DecidableEq I] [Fintype J] [DecidableEq J]
    (D : Obelisk.Substrate.FiniteInclusionIndex.InclusionData I J)
    (X : Obelisk.Substrate.FiniteInclusionIndex.BlockAlg D) (j : J) =>
  ∑ k : J,
    (Obelisk.Substrate.FiniteInclusionIndex.condExpBlock D j k :
        Obelisk.Substrate.CliffordCarrier.Mat (Obelisk.Substrate.FiniteInclusionIndex.BlockIdx D k) →
          Obelisk.Substrate.CliffordCarrier.Mat (Obelisk.Substrate.FiniteInclusionIndex.BlockIdx D j))
      (X k)
-/
#guard_msgs in
#print Obelisk.Substrate.FiniteInclusionIndex.condExpFull

/--
info: 'Obelisk.Substrate.FiniteInclusionIndex.condExpFull_trace' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.FiniteInclusionIndex.condExpFull_trace

/--
info: Obelisk.Substrate.FiniteInclusionIndex.condExpFull_trace.{u} {I J : Type u} [Fintype I] [DecidableEq I] [Fintype J]
  [DecidableEq J] (D : Obelisk.Substrate.FiniteInclusionIndex.InclusionData I J)
  (X : Obelisk.Substrate.FiniteInclusionIndex.BlockAlg D) :
  Obelisk.Substrate.FiniteInclusionIndex.tau D (Obelisk.Substrate.FiniteInclusionIndex.condExpFull D X) =
    Obelisk.Substrate.FiniteInclusionIndex.tau D X
-/
#guard_msgs in
#check Obelisk.Substrate.FiniteInclusionIndex.condExpFull_trace

/--
info: def Obelisk.Substrate.FiniteInclusionIndex.amplifyHet.{u} : {α β κ : Type u} →
  [Fintype α] →
    [Fintype β] →
      (Obelisk.Substrate.CliffordCarrier.Mat α →ₗ[ℂ] Obelisk.Substrate.CliffordCarrier.Mat β) →
        Obelisk.Substrate.CliffordCarrier.Mat (κ × α) → Obelisk.Substrate.CliffordCarrier.Mat (κ × β) :=
fun {α β κ : Type u} [Fintype α] [Fintype β]
    (L : Obelisk.Substrate.CliffordCarrier.Mat α →ₗ[ℂ] Obelisk.Substrate.CliffordCarrier.Mat β)
    (X : Obelisk.Substrate.CliffordCarrier.Mat (κ × α)) =>
  (Matrix.of : (κ × β → κ × β → ℂ) → Matrix (κ × β) (κ × β) ℂ) fun (p q : κ × β) =>
    (L : Obelisk.Substrate.CliffordCarrier.Mat α → Obelisk.Substrate.CliffordCarrier.Mat β)
      ((Matrix.of : (α → α → ℂ) → Matrix α α ℂ) fun (a b : α) => X (p.1, a) (q.1, b)) p.2 q.2
-/
#guard_msgs in
#print Obelisk.Substrate.FiniteInclusionIndex.amplifyHet

/--
info: 'Obelisk.Substrate.FiniteInclusionIndex.amplifyHet_add' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.FiniteInclusionIndex.amplifyHet_add

/--
info: Obelisk.Substrate.FiniteInclusionIndex.amplifyHet_add.{u} {α β κ : Type u} [Fintype α] [Fintype β]
  (L M : Obelisk.Substrate.CliffordCarrier.Mat α →ₗ[ℂ] Obelisk.Substrate.CliffordCarrier.Mat β)
  (X : Obelisk.Substrate.CliffordCarrier.Mat (κ × α)) :
  Obelisk.Substrate.FiniteInclusionIndex.amplifyHet (L + M) X =
    Obelisk.Substrate.FiniteInclusionIndex.amplifyHet L X + Obelisk.Substrate.FiniteInclusionIndex.amplifyHet M X
-/
#guard_msgs in
#check Obelisk.Substrate.FiniteInclusionIndex.amplifyHet_add

/--
info: 'Obelisk.Substrate.FiniteInclusionIndex.amplifyHet_rsmul' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.FiniteInclusionIndex.amplifyHet_rsmul

/--
info: Obelisk.Substrate.FiniteInclusionIndex.amplifyHet_rsmul.{u} {α β κ : Type u} [Fintype α] [Fintype β] (r : ℝ)
  (L : Obelisk.Substrate.CliffordCarrier.Mat α →ₗ[ℂ] Obelisk.Substrate.CliffordCarrier.Mat β)
  (X : Obelisk.Substrate.CliffordCarrier.Mat (κ × α)) :
  Obelisk.Substrate.FiniteInclusionIndex.amplifyHet ((↑r : ℂ) • L) X =
    r • Obelisk.Substrate.FiniteInclusionIndex.amplifyHet L X
-/
#guard_msgs in
#check Obelisk.Substrate.FiniteInclusionIndex.amplifyHet_rsmul

/--
info: 'Obelisk.Substrate.FiniteInclusionIndex.amplifyHet_id' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.FiniteInclusionIndex.amplifyHet_id

/--
info: Obelisk.Substrate.FiniteInclusionIndex.amplifyHet_id.{u} {α κ : Type u} [Fintype α]
  (X : Obelisk.Substrate.CliffordCarrier.Mat (κ × α)) :
  Obelisk.Substrate.FiniteInclusionIndex.amplifyHet LinearMap.id X = X
-/
#guard_msgs in
#check Obelisk.Substrate.FiniteInclusionIndex.amplifyHet_id

/--
info: 'Obelisk.Substrate.FiniteInclusionIndex.amplifyHet_eq_amplify' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.FiniteInclusionIndex.amplifyHet_eq_amplify

/--
info: Obelisk.Substrate.FiniteInclusionIndex.amplifyHet_eq_amplify.{u} {α κ : Type u} [Fintype α]
  (L : Obelisk.Substrate.CliffordCarrier.Mat α →ₗ[ℂ] Obelisk.Substrate.CliffordCarrier.Mat α)
  (X : Obelisk.Substrate.CliffordCarrier.Mat (κ × α)) :
  Obelisk.Substrate.FiniteInclusionIndex.amplifyHet L X = Obelisk.Substrate.CliffordSign.amplify L X
-/
#guard_msgs in
#check Obelisk.Substrate.FiniteInclusionIndex.amplifyHet_eq_amplify

/--
info: 'Obelisk.Substrate.FiniteInclusionIndex.condExpBlock_cp' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.FiniteInclusionIndex.condExpBlock_cp

/--
info: Obelisk.Substrate.FiniteInclusionIndex.condExpBlock_cp.{u} {I J : Type u} [Fintype I] [DecidableEq I] [Fintype J]
  [DecidableEq J] (D : Obelisk.Substrate.FiniteInclusionIndex.InclusionData I J) (j k : J) (κ : Type u) [Fintype κ]
  [DecidableEq κ]
  (X : Obelisk.Substrate.CliffordCarrier.Mat (κ × Obelisk.Substrate.FiniteInclusionIndex.BlockIdx D k)) :
  Matrix.PosSemidef X →
    Matrix.PosSemidef
      (Obelisk.Substrate.FiniteInclusionIndex.amplifyHet (Obelisk.Substrate.FiniteInclusionIndex.condExpBlock D j k) X)
-/
#guard_msgs in
#check Obelisk.Substrate.FiniteInclusionIndex.condExpBlock_cp

/--
info: def Obelisk.Substrate.FiniteInclusionIndex.blockIndex.{u} : {I J : Type u} →
  [inst : Fintype I] →
    [inst_1 : DecidableEq I] →
      [inst_2 : Fintype J] →
        [inst_3 : DecidableEq J] → Obelisk.Substrate.FiniteInclusionIndex.InclusionData I J → J → ℝ :=
fun {I J : Type u} [Fintype I] [DecidableEq I] [Fintype J] [DecidableEq J]
    (D : Obelisk.Substrate.FiniteInclusionIndex.InclusionData I J) (j : J) =>
  ∑ i : I, (↑(D.a i j) : ℝ) * (Obelisk.Substrate.FiniteInclusionIndex.s D i / D.t j)
-/
#guard_msgs in
#print Obelisk.Substrate.FiniteInclusionIndex.blockIndex

/--
info: 'Obelisk.Substrate.FiniteInclusionIndex.blockIndex_pos' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.FiniteInclusionIndex.blockIndex_pos

/--
info: Obelisk.Substrate.FiniteInclusionIndex.blockIndex_pos.{u} {I J : Type u} [Fintype I] [DecidableEq I] [Fintype J]
  [DecidableEq J] (D : Obelisk.Substrate.FiniteInclusionIndex.InclusionData I J) (j : J) :
  0 < Obelisk.Substrate.FiniteInclusionIndex.blockIndex D j
-/
#guard_msgs in
#check Obelisk.Substrate.FiniteInclusionIndex.blockIndex_pos

/--
info: def Obelisk.Substrate.FiniteInclusionIndex.inclusionIndex.{u} : {I J : Type u} →
  [inst : Fintype I] →
    [inst_1 : DecidableEq I] →
      [inst_2 : Fintype J] →
        [inst_3 : DecidableEq J] → Obelisk.Substrate.FiniteInclusionIndex.InclusionData I J → [Nonempty J] → ℝ :=
fun {I J : Type u} [Fintype I] [DecidableEq I] [Fintype J] [DecidableEq J]
    (D : Obelisk.Substrate.FiniteInclusionIndex.InclusionData I J) [Nonempty J] =>
  Finset.univ.sup' ⋯ (Obelisk.Substrate.FiniteInclusionIndex.blockIndex D)
-/
#guard_msgs in
#print Obelisk.Substrate.FiniteInclusionIndex.inclusionIndex

/--
info: def Obelisk.Substrate.FiniteInclusionIndex.IsInclusionIndexBound.{u} : {I J : Type u} →
  [inst : Fintype I] →
    [inst_1 : DecidableEq I] →
      [inst_2 : Fintype J] →
        [inst_3 : DecidableEq J] → Obelisk.Substrate.FiniteInclusionIndex.InclusionData I J → ℝ → Prop :=
fun {I J : Type u} [Fintype I] [DecidableEq I] [Fintype J] [DecidableEq J]
    (D : Obelisk.Substrate.FiniteInclusionIndex.InclusionData I J) (r : ℝ) =>
  0 ≤ r ∧
    ∀ (κ : Type u) [Fintype κ] [DecidableEq κ]
      (X : (j : J) → Obelisk.Substrate.CliffordCarrier.Mat (κ × Obelisk.Substrate.FiniteInclusionIndex.BlockIdx D j)),
      (∀ (j : J), Matrix.PosSemidef (X j)) →
        ∀ (j : J),
          Matrix.PosSemidef
            (r •
                ∑ k : J,
                  Obelisk.Substrate.FiniteInclusionIndex.amplifyHet
                    (Obelisk.Substrate.FiniteInclusionIndex.condExpBlock D j k) (X k) -
              X j)
-/
#guard_msgs in
#print Obelisk.Substrate.FiniteInclusionIndex.IsInclusionIndexBound

/--
info: def Obelisk.Substrate.FiniteInclusionIndex.finiteCompleteIndex.{u} : {I J : Type u} →
  [inst : Fintype I] →
    [inst_1 : DecidableEq I] →
      [inst_2 : Fintype J] → [inst_3 : DecidableEq J] → Obelisk.Substrate.FiniteInclusionIndex.InclusionData I J → ℝ :=
fun {I J : Type u} [Fintype I] [DecidableEq I] [Fintype J] [DecidableEq J]
    (D : Obelisk.Substrate.FiniteInclusionIndex.InclusionData I J) =>
  sInf {r : ℝ | Obelisk.Substrate.FiniteInclusionIndex.IsInclusionIndexBound D r}
-/
#guard_msgs in
#print Obelisk.Substrate.FiniteInclusionIndex.finiteCompleteIndex

/--
info: 'Obelisk.Substrate.FiniteInclusionIndex.diag_block_cp_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.FiniteInclusionIndex.diag_block_cp_iff

/--
info: Obelisk.Substrate.FiniteInclusionIndex.diag_block_cp_iff.{u} {I J : Type u} [Fintype I] [DecidableEq I] [Fintype J]
  [DecidableEq J] (D : Obelisk.Substrate.FiniteInclusionIndex.InclusionData I J) (j : J) (r : ℝ) :
  (0 ≤ r ∧
      ∀ (κ : Type u) [Fintype κ] [DecidableEq κ]
        (X : Obelisk.Substrate.CliffordCarrier.Mat (κ × Obelisk.Substrate.FiniteInclusionIndex.BlockIdx D j)),
        Matrix.PosSemidef X →
          Matrix.PosSemidef
            (r •
                Obelisk.Substrate.FiniteInclusionIndex.amplifyHet
                  (Obelisk.Substrate.FiniteInclusionIndex.condExpBlock D j j) X -
              X)) ↔
    Obelisk.Substrate.FiniteInclusionIndex.blockIndex D j ≤ r
-/
#guard_msgs in
#check Obelisk.Substrate.FiniteInclusionIndex.diag_block_cp_iff

/--
info: 'Obelisk.Substrate.FiniteInclusionIndex.finiteCompleteIndex_bound_iff' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.FiniteInclusionIndex.finiteCompleteIndex_bound_iff

/--
info: Obelisk.Substrate.FiniteInclusionIndex.finiteCompleteIndex_bound_iff.{u} {I J : Type u} [Fintype I] [DecidableEq I]
  [Fintype J] [DecidableEq J] (D : Obelisk.Substrate.FiniteInclusionIndex.InclusionData I J) [Nonempty J] (r : ℝ) :
  Obelisk.Substrate.FiniteInclusionIndex.IsInclusionIndexBound D r ↔
    Obelisk.Substrate.FiniteInclusionIndex.inclusionIndex D ≤ r
-/
#guard_msgs in
#check Obelisk.Substrate.FiniteInclusionIndex.finiteCompleteIndex_bound_iff

/--
info: 'Obelisk.Substrate.FiniteInclusionIndex.finiteCompleteIndex_eq' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.FiniteInclusionIndex.finiteCompleteIndex_eq

/--
info: Obelisk.Substrate.FiniteInclusionIndex.finiteCompleteIndex_eq.{u} {I J : Type u} [Fintype I] [DecidableEq I] [Fintype J]
  [DecidableEq J] (D : Obelisk.Substrate.FiniteInclusionIndex.InclusionData I J) [Nonempty J] :
  Obelisk.Substrate.FiniteInclusionIndex.finiteCompleteIndex D = Obelisk.Substrate.FiniteInclusionIndex.inclusionIndex D
-/
#guard_msgs in
#check Obelisk.Substrate.FiniteInclusionIndex.finiteCompleteIndex_eq

/--
info: def Obelisk.Substrate.FiniteInclusionIndex.classicalTwoBlockData : (p : ℝ) →
  0 < p → p < 1 → Obelisk.Substrate.FiniteInclusionIndex.InclusionData Unit (Fin 2) :=
fun (p : ℝ) (hp0 : 0 < p) (hp1 : p < 1) =>
  { m := fun (x : Unit) => 1, m_pos := ⋯, a := fun (x : Unit) (x_1 : Fin 2) => 1,
    col_nonempty := Obelisk.Substrate.FiniteInclusionIndex.classicalTwoBlockData._proof_1,
    row_nonempty := Obelisk.Substrate.FiniteInclusionIndex.classicalTwoBlockData._proof_2,
    t := fun (j : Fin 2) => if j = 0 then p else 1 - p, t_pos := ⋯ }
-/
#guard_msgs in
#print Obelisk.Substrate.FiniteInclusionIndex.classicalTwoBlockData

/--
info: 'Obelisk.Substrate.FiniteInclusionIndex.classical_two_block_index' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.FiniteInclusionIndex.classical_two_block_index

/--
info: Obelisk.Substrate.FiniteInclusionIndex.classical_two_block_index (p : ℝ) (hp0 : 0 < p) (hp1 : p < 1) :
  Obelisk.Substrate.FiniteInclusionIndex.finiteCompleteIndex
      (Obelisk.Substrate.FiniteInclusionIndex.classicalTwoBlockData p hp0 hp1) =
    (min p (1 - p))⁻¹
-/
#guard_msgs in
#check Obelisk.Substrate.FiniteInclusionIndex.classical_two_block_index

/--
info: 'Obelisk.Substrate.FiniteInclusionIndex.classical_two_block_index_eq_two_iff' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.FiniteInclusionIndex.classical_two_block_index_eq_two_iff

/--
info: Obelisk.Substrate.FiniteInclusionIndex.classical_two_block_index_eq_two_iff (p : ℝ) (hp0 : 0 < p) (hp1 : p < 1) :
  Obelisk.Substrate.FiniteInclusionIndex.finiteCompleteIndex
        (Obelisk.Substrate.FiniteInclusionIndex.classicalTwoBlockData p hp0 hp1) =
      2 ↔
    p = 1 / 2
-/
#guard_msgs in
#check Obelisk.Substrate.FiniteInclusionIndex.classical_two_block_index_eq_two_iff

/--
info: def Obelisk.Substrate.FiniteInclusionIndex.singleMatrixData : (n : ℕ) →
  0 < n → Obelisk.Substrate.FiniteInclusionIndex.InclusionData Unit Unit :=
fun (n : ℕ) (hn : 0 < n) =>
  { m := fun (x : Unit) => 1, m_pos := ⋯, a := fun (x x_1 : Unit) => n, col_nonempty := ⋯, row_nonempty := ⋯,
    t := fun (x : Unit) => 1, t_pos := Obelisk.Substrate.FiniteInclusionIndex.singleMatrixData._proof_2 }
-/
#guard_msgs in
#print Obelisk.Substrate.FiniteInclusionIndex.singleMatrixData

/--
info: 'Obelisk.Substrate.FiniteInclusionIndex.single_matrix_index' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.FiniteInclusionIndex.single_matrix_index

/--
info: Obelisk.Substrate.FiniteInclusionIndex.single_matrix_index (n : ℕ) (hn : 0 < n) :
  Obelisk.Substrate.FiniteInclusionIndex.finiteCompleteIndex
      (Obelisk.Substrate.FiniteInclusionIndex.singleMatrixData n hn) =
    (↑n : ℝ) ^ 2
-/
#guard_msgs in
#check Obelisk.Substrate.FiniteInclusionIndex.single_matrix_index

/--
info: def Obelisk.Substrate.FiniteInclusionIndex.dephasingData : (n : ℕ) →
  0 < n → Obelisk.Substrate.FiniteInclusionIndex.InclusionData (Fin n) Unit :=
fun (n : ℕ) (hn : 0 < n) =>
  { m := fun (x : Fin n) => 1, m_pos := ⋯, a := fun (x : Fin n) (x_1 : Unit) => 1, col_nonempty := ⋯, row_nonempty := ⋯,
    t := fun (x : Unit) => 1, t_pos := Obelisk.Substrate.FiniteInclusionIndex.singleMatrixData._proof_2 }
-/
#guard_msgs in
#print Obelisk.Substrate.FiniteInclusionIndex.dephasingData

/--
info: 'Obelisk.Substrate.FiniteInclusionIndex.dephasing_index' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.FiniteInclusionIndex.dephasing_index

/--
info: Obelisk.Substrate.FiniteInclusionIndex.dephasing_index (n : ℕ) (hn : 0 < n) :
  Obelisk.Substrate.FiniteInclusionIndex.finiteCompleteIndex
      (Obelisk.Substrate.FiniteInclusionIndex.dephasingData n hn) =
    (↑n : ℝ)
-/
#guard_msgs in
#check Obelisk.Substrate.FiniteInclusionIndex.dephasing_index

/--
info: def Obelisk.Substrate.FiniteInclusionIndex.ancillaTraceData : (m a : ℕ) →
  0 < m → 0 < a → Obelisk.Substrate.FiniteInclusionIndex.InclusionData Unit Unit :=
fun (m a : ℕ) (hm : 0 < m) (ha : 0 < a) =>
  { m := fun (x : Unit) => m, m_pos := ⋯, a := fun (x x_1 : Unit) => a, col_nonempty := ⋯, row_nonempty := ⋯,
    t := fun (x : Unit) => 1, t_pos := Obelisk.Substrate.FiniteInclusionIndex.singleMatrixData._proof_2 }
-/
#guard_msgs in
#print Obelisk.Substrate.FiniteInclusionIndex.ancillaTraceData

/--
info: 'Obelisk.Substrate.FiniteInclusionIndex.ancilla_trace_index' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.FiniteInclusionIndex.ancilla_trace_index

/--
info: Obelisk.Substrate.FiniteInclusionIndex.ancilla_trace_index (m a : ℕ) (hm : 0 < m) (ha : 0 < a) :
  Obelisk.Substrate.FiniteInclusionIndex.finiteCompleteIndex
      (Obelisk.Substrate.FiniteInclusionIndex.ancillaTraceData m a hm ha) =
    (↑a : ℝ) ^ 2
-/
#guard_msgs in
#check Obelisk.Substrate.FiniteInclusionIndex.ancilla_trace_index
