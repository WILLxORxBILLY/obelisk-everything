import ObeliskV6.Analysis.Substrate.CliffordCompleteIndex

/-! # Guard entries for `ObeliskV6.Analysis.Substrate.CliffordCompleteIndex`. See `Guardrails.lean` for the rules. -/

set_option pp.funBinderTypes true
set_option pp.coercions.types true

/-! ## ObeliskV6.Analysis.Substrate.CliffordCompleteIndex — `ObeliskV6/Analysis/Substrate/CliffordCompleteIndex.lean` -/

/--
info: def Obelisk.Substrate.CliffordWordAlgebra.InAlgebraRef.{u} : {ι : Type u} →
  [inst : Fintype ι] →
    [inst_1 : DecidableEq ι] →
      StarSubalgebra ℂ (Obelisk.Substrate.CliffordCarrier.Mat ι) →
        {κ : Type u} → Obelisk.Substrate.CliffordCarrier.Mat (κ × ι) → Prop :=
fun {ι : Type u} [Fintype ι] [DecidableEq ι] (B : StarSubalgebra ℂ (Obelisk.Substrate.CliffordCarrier.Mat ι))
    {κ : Type u} (X : Obelisk.Substrate.CliffordCarrier.Mat (κ × ι)) =>
  ∀ (p q : κ), ((Matrix.of : (ι → ι → ℂ) → Matrix ι ι ℂ) fun (i j : ι) => X (p, i) (q, j)) ∈ B
-/
#guard_msgs in
#print Obelisk.Substrate.CliffordWordAlgebra.InAlgebraRef

/--
info: def Obelisk.Substrate.CliffordWordAlgebra.IsCompleteIndexBound.{u} : {ι : Type u} →
  [inst : Fintype ι] →
    [inst_1 : DecidableEq ι] →
      StarSubalgebra ℂ (Obelisk.Substrate.CliffordCarrier.Mat ι) →
        Obelisk.Substrate.CliffordSign.ChannelMap ι → ℝ → Prop :=
fun {ι : Type u} [Fintype ι] [DecidableEq ι] (B : StarSubalgebra ℂ (Obelisk.Substrate.CliffordCarrier.Mat ι))
    (E : Obelisk.Substrate.CliffordSign.ChannelMap ι) (r : ℝ) =>
  0 ≤ r ∧
    ∀ (κ : Type u) [Fintype κ] [DecidableEq κ] (X : Obelisk.Substrate.CliffordCarrier.Mat (κ × ι)),
      Obelisk.Substrate.CliffordWordAlgebra.InAlgebraRef B X →
        Matrix.PosSemidef X → Matrix.PosSemidef (r • Obelisk.Substrate.CliffordSign.amplify E X - X)
-/
#guard_msgs in
#print Obelisk.Substrate.CliffordWordAlgebra.IsCompleteIndexBound

/--
info: def Obelisk.Substrate.CliffordWordAlgebra.completeIndex.{u} : {ι : Type u} →
  [inst : Fintype ι] →
    [inst_1 : DecidableEq ι] →
      StarSubalgebra ℂ (Obelisk.Substrate.CliffordCarrier.Mat ι) → Obelisk.Substrate.CliffordSign.ChannelMap ι → ℝ :=
fun {ι : Type u} [Fintype ι] [DecidableEq ι] (B : StarSubalgebra ℂ (Obelisk.Substrate.CliffordCarrier.Mat ι))
    (E : Obelisk.Substrate.CliffordSign.ChannelMap ι) =>
  sInf {r : ℝ | Obelisk.Substrate.CliffordWordAlgebra.IsCompleteIndexBound B E r}
-/
#guard_msgs in
#print Obelisk.Substrate.CliffordWordAlgebra.completeIndex

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.amplify_add' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.amplify_add

/--
info: Obelisk.Substrate.CliffordWordAlgebra.amplify_add.{u} {ι κ : Type u} [Fintype ι] [DecidableEq ι]
  (L M : Obelisk.Substrate.CliffordSign.ChannelMap ι) (X : Obelisk.Substrate.CliffordCarrier.Mat (κ × ι)) :
  Obelisk.Substrate.CliffordSign.amplify (L + M) X =
    Obelisk.Substrate.CliffordSign.amplify L X + Obelisk.Substrate.CliffordSign.amplify M X
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.amplify_add

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.amplify_sub' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.amplify_sub

/--
info: Obelisk.Substrate.CliffordWordAlgebra.amplify_sub.{u} {ι κ : Type u} [Fintype ι] [DecidableEq ι]
  (L M : Obelisk.Substrate.CliffordSign.ChannelMap ι) (X : Obelisk.Substrate.CliffordCarrier.Mat (κ × ι)) :
  Obelisk.Substrate.CliffordSign.amplify (L - M) X =
    Obelisk.Substrate.CliffordSign.amplify L X - Obelisk.Substrate.CliffordSign.amplify M X
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.amplify_sub

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.amplify_rsmul' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.amplify_rsmul

/--
info: Obelisk.Substrate.CliffordWordAlgebra.amplify_rsmul.{u} {ι κ : Type u} [Fintype ι] [DecidableEq ι] (r : ℝ)
  (L : Obelisk.Substrate.CliffordSign.ChannelMap ι) (X : Obelisk.Substrate.CliffordCarrier.Mat (κ × ι)) :
  Obelisk.Substrate.CliffordSign.amplify ((↑r : ℂ) • L) X = r • Obelisk.Substrate.CliffordSign.amplify L X
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.amplify_rsmul

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.amplify_rawChoi' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.amplify_rawChoi

/--
info: Obelisk.Substrate.CliffordWordAlgebra.amplify_rawChoi.{u} {ι : Type u} [Fintype ι] [DecidableEq ι]
  (L M : Obelisk.Substrate.CliffordSign.ChannelMap ι) :
  Obelisk.Substrate.CliffordSign.amplify L (Obelisk.Substrate.CliffordSign.rawChoi M) =
    Obelisk.Substrate.CliffordSign.rawChoi (L ∘ₗ M)
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.amplify_rawChoi

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.rawChoi_condExp_inAlgebraRef' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.rawChoi_condExp_inAlgebraRef

/--
info: Obelisk.Substrate.CliffordWordAlgebra.rawChoi_condExp_inAlgebraRef.{u} {d : ℕ} {ι : Type u} [Fintype ι] [DecidableEq ι]
  [Nonempty ι] (F : Obelisk.Substrate.CliffordCarrier.BalancedData d ι)
  (T : Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d) :
  Obelisk.Substrate.CliffordWordAlgebra.InAlgebraRef (Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra F T)
    (Obelisk.Substrate.CliffordSign.rawChoi (Obelisk.Substrate.CliffordWordAlgebra.condExp F T))
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.rawChoi_condExp_inAlgebraRef

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.amplify_condExp_eq_self' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.amplify_condExp_eq_self

/--
info: Obelisk.Substrate.CliffordWordAlgebra.amplify_condExp_eq_self.{u} {d : ℕ} {ι κ : Type u} [Fintype ι] [DecidableEq ι]
  [Nonempty ι] (F : Obelisk.Substrate.CliffordCarrier.BalancedData d ι)
  (hF : Obelisk.Substrate.CliffordSign.WordTraceless F) (T : Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d)
  {X : Obelisk.Substrate.CliffordCarrier.Mat (κ × ι)}
  (hX : Obelisk.Substrate.CliffordWordAlgebra.InAlgebraRef (Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra F T) X) :
  Obelisk.Substrate.CliffordSign.amplify (Obelisk.Substrate.CliffordWordAlgebra.condExp F T) X = X
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.amplify_condExp_eq_self

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.tableMap_sub' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.tableMap_sub

/--
info: Obelisk.Substrate.CliffordWordAlgebra.tableMap_sub.{u} {d : ℕ} {ι : Type u} [Fintype ι] [DecidableEq ι] [Nonempty ι]
  (D F : Obelisk.Substrate.CliffordCarrier.BalancedData d ι) (c₁ c₂ : Obelisk.Substrate.CliffordSign.Mask d → ℝ) :
  (Obelisk.Substrate.CliffordSign.tableMap D F fun (a : Obelisk.Substrate.CliffordSign.Mask d) => c₁ a - c₂ a) =
    Obelisk.Substrate.CliffordSign.tableMap D F c₁ - Obelisk.Substrate.CliffordSign.tableMap D F c₂
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.tableMap_sub

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.tableMap_rsmul' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.tableMap_rsmul

/--
info: Obelisk.Substrate.CliffordWordAlgebra.tableMap_rsmul.{u} {d : ℕ} {ι : Type u} [Fintype ι] [DecidableEq ι] [Nonempty ι]
  (D F : Obelisk.Substrate.CliffordCarrier.BalancedData d ι) (r : ℝ) (c : Obelisk.Substrate.CliffordSign.Mask d → ℝ) :
  (Obelisk.Substrate.CliffordSign.tableMap D F fun (a : Obelisk.Substrate.CliffordSign.Mask d) => r * c a) =
    (↑r : ℂ) • Obelisk.Substrate.CliffordSign.tableMap D F c
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.tableMap_rsmul

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.tableChoi_sub' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.tableChoi_sub

/--
info: Obelisk.Substrate.CliffordWordAlgebra.tableChoi_sub.{u} {d : ℕ} {ι : Type u} [Fintype ι] [DecidableEq ι] [Nonempty ι]
  (D F : Obelisk.Substrate.CliffordCarrier.BalancedData d ι) (c₁ c₂ : Obelisk.Substrate.CliffordSign.Mask d → ℝ) :
  (Obelisk.Substrate.CliffordSign.tableChoi D F fun (a : Obelisk.Substrate.CliffordSign.Mask d) => c₁ a - c₂ a) =
    Obelisk.Substrate.CliffordSign.tableChoi D F c₁ - Obelisk.Substrate.CliffordSign.tableChoi D F c₂
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.tableChoi_sub

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.tableChoi_rsmul' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.tableChoi_rsmul

/--
info: Obelisk.Substrate.CliffordWordAlgebra.tableChoi_rsmul.{u} {d : ℕ} {ι : Type u} [Fintype ι] [DecidableEq ι] [Nonempty ι]
  (D F : Obelisk.Substrate.CliffordCarrier.BalancedData d ι) (r : ℝ) (c : Obelisk.Substrate.CliffordSign.Mask d → ℝ) :
  (Obelisk.Substrate.CliffordSign.tableChoi D F fun (a : Obelisk.Substrate.CliffordSign.Mask d) => r * c a) =
    r • Obelisk.Substrate.CliffordSign.tableChoi D F c
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.tableChoi_rsmul

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.inverse_sub' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.inverse_sub

/--
info: Obelisk.Substrate.CliffordWordAlgebra.inverse_sub {d : ℕ} (c₁ c₂ : Obelisk.Substrate.CliffordSign.Mask d → ℝ)
  (s : Obelisk.Substrate.CliffordSign.Mask d) :
  Obelisk.Substrate.CliffordSign.inverse (fun (a : Obelisk.Substrate.CliffordSign.Mask d) => c₁ a - c₂ a) s =
    Obelisk.Substrate.CliffordSign.inverse c₁ s - Obelisk.Substrate.CliffordSign.inverse c₂ s
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.inverse_sub

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.inverse_smul' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.inverse_smul

/--
info: Obelisk.Substrate.CliffordWordAlgebra.inverse_smul {d : ℕ} (r : ℝ) (c : Obelisk.Substrate.CliffordSign.Mask d → ℝ)
  (s : Obelisk.Substrate.CliffordSign.Mask d) :
  Obelisk.Substrate.CliffordSign.inverse (fun (a : Obelisk.Substrate.CliffordSign.Mask d) => r * c a) s =
    r * Obelisk.Substrate.CliffordSign.inverse c s
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.inverse_smul

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.wordAnn_antitone' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.wordAnn_antitone

/--
info: Obelisk.Substrate.CliffordWordAlgebra.wordAnn_antitone {d : ℕ}
  {S T : Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d} (hST : S ≤ T) :
  Obelisk.Substrate.CliffordWordAlgebra.wordAnn T ≤ Obelisk.Substrate.CliffordWordAlgebra.wordAnn S
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.wordAnn_antitone

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.inverse_annihilator_diff' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.inverse_annihilator_diff

/--
info: Obelisk.Substrate.CliffordWordAlgebra.inverse_annihilator_diff {d : ℕ}
  (S T : Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d) (r : ℝ) (s : Obelisk.Substrate.CliffordSign.Mask d) :
  Obelisk.Substrate.CliffordSign.inverse
      (fun (a : Obelisk.Substrate.CliffordSign.Mask d) =>
        r * Obelisk.Substrate.CliffordSign.moment (Obelisk.Substrate.CliffordWordAlgebra.annihilatorLaw S).mass a -
          Obelisk.Substrate.CliffordSign.moment (Obelisk.Substrate.CliffordWordAlgebra.annihilatorLaw T).mass a)
      s =
    r * (Obelisk.Substrate.CliffordWordAlgebra.annihilatorLaw S).mass s -
      (Obelisk.Substrate.CliffordWordAlgebra.annihilatorLaw T).mass s
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.inverse_annihilator_diff

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.clifford_completeIndex_bound_iff' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.clifford_completeIndex_bound_iff

/--
info: Obelisk.Substrate.CliffordWordAlgebra.clifford_completeIndex_bound_iff.{u} {d : ℕ} {ι : Type u} [Fintype ι]
  [DecidableEq ι] [Nonempty ι] (F : Obelisk.Substrate.CliffordCarrier.BalancedData d ι)
  (hF : Obelisk.Substrate.CliffordSign.WordTraceless F) {S T : Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d}
  (hST : S ≤ T) (r : ℝ) :
  Obelisk.Substrate.CliffordWordAlgebra.IsCompleteIndexBound (Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra F T)
      (Obelisk.Substrate.CliffordWordAlgebra.condExp F S) r ↔
    2 ^ (Module.finrank (ZMod 2) ↥T - Module.finrank (ZMod 2) ↥S) ≤ r
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.clifford_completeIndex_bound_iff

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.clifford_completeIndex_eq' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.clifford_completeIndex_eq

/--
info: Obelisk.Substrate.CliffordWordAlgebra.clifford_completeIndex_eq.{u} {d : ℕ} {ι : Type u} [Fintype ι] [DecidableEq ι]
  [Nonempty ι] (F : Obelisk.Substrate.CliffordCarrier.BalancedData d ι)
  (hF : Obelisk.Substrate.CliffordSign.WordTraceless F) {S T : Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d}
  (hST : S ≤ T) :
  Obelisk.Substrate.CliffordWordAlgebra.completeIndex (Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra F T)
      (Obelisk.Substrate.CliffordWordAlgebra.condExp F S) =
    2 ^ (Module.finrank (ZMod 2) ↥T - Module.finrank (ZMod 2) ↥S)
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.clifford_completeIndex_eq

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.clifford_completeIndex_eq_one_iff' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.clifford_completeIndex_eq_one_iff

/--
info: Obelisk.Substrate.CliffordWordAlgebra.clifford_completeIndex_eq_one_iff.{u} {d : ℕ} {ι : Type u} [Fintype ι]
  [DecidableEq ι] [Nonempty ι] (F : Obelisk.Substrate.CliffordCarrier.BalancedData d ι)
  (hF : Obelisk.Substrate.CliffordSign.WordTraceless F) {S T : Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d}
  (hST : S ≤ T) :
  Obelisk.Substrate.CliffordWordAlgebra.completeIndex (Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra F T)
        (Obelisk.Substrate.CliffordWordAlgebra.condExp F S) =
      1 ↔
    S = T
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.clifford_completeIndex_eq_one_iff

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.clifford_completeIndex_mul' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.clifford_completeIndex_mul

/--
info: Obelisk.Substrate.CliffordWordAlgebra.clifford_completeIndex_mul.{u} {d : ℕ} {ι : Type u} [Fintype ι] [DecidableEq ι]
  [Nonempty ι] (F : Obelisk.Substrate.CliffordCarrier.BalancedData d ι)
  (hF : Obelisk.Substrate.CliffordSign.WordTraceless F) {R S T : Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d}
  (hRS : R ≤ S) (hST : S ≤ T) :
  Obelisk.Substrate.CliffordWordAlgebra.completeIndex (Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra F T)
      (Obelisk.Substrate.CliffordWordAlgebra.condExp F R) =
    Obelisk.Substrate.CliffordWordAlgebra.completeIndex (Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra F S)
        (Obelisk.Substrate.CliffordWordAlgebra.condExp F R) *
      Obelisk.Substrate.CliffordWordAlgebra.completeIndex (Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra F T)
        (Obelisk.Substrate.CliffordWordAlgebra.condExp F S)
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.clifford_completeIndex_mul

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.clifford_completeIndex_commuting_square' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.clifford_completeIndex_commuting_square

/--
info: Obelisk.Substrate.CliffordWordAlgebra.clifford_completeIndex_commuting_square.{u} {d : ℕ} {ι : Type u} [Fintype ι]
  [DecidableEq ι] [Nonempty ι] (F : Obelisk.Substrate.CliffordCarrier.BalancedData d ι)
  (hF : Obelisk.Substrate.CliffordSign.WordTraceless F) (S T : Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d) :
  Obelisk.Substrate.CliffordWordAlgebra.completeIndex (Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra F S)
      (Obelisk.Substrate.CliffordWordAlgebra.condExp F (S ⊓ T)) =
    Obelisk.Substrate.CliffordWordAlgebra.completeIndex (Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra F (S ⊔ T))
      (Obelisk.Substrate.CliffordWordAlgebra.condExp F T)
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.clifford_completeIndex_commuting_square

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.clifford_log_completeIndex' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.clifford_log_completeIndex

/--
info: Obelisk.Substrate.CliffordWordAlgebra.clifford_log_completeIndex.{u} {d : ℕ} {ι : Type u} [Fintype ι] [DecidableEq ι]
  [Nonempty ι] (F : Obelisk.Substrate.CliffordCarrier.BalancedData d ι)
  (hF : Obelisk.Substrate.CliffordSign.WordTraceless F) {S T : Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d}
  (hST : S ≤ T) :
  Real.log
      (Obelisk.Substrate.CliffordWordAlgebra.completeIndex (Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra F T)
        (Obelisk.Substrate.CliffordWordAlgebra.condExp F S)) =
    (↑(Module.finrank (ZMod 2) ↥T - Module.finrank (ZMod 2) ↥S) : ℝ) * Real.log 2
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.clifford_log_completeIndex

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.clifford_tree_capacity' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.clifford_tree_capacity

/--
info: Obelisk.Substrate.CliffordWordAlgebra.clifford_tree_capacity.{u} {d : ℕ} {ι : Type u} [Fintype ι] [DecidableEq ι]
  [Nonempty ι] (F : Obelisk.Substrate.CliffordCarrier.BalancedData d ι)
  (hF : Obelisk.Substrate.CliffordSign.WordTraceless F) (n : ℕ)
  (S : Fin (n + 1) → Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d)
  (I : Fin n → Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d)
  (hI : ∀ (i : Fin n), {j : Fin (n + 1) | (↑j : ℕ) ≤ (↑i : ℕ)}.sup S ⊓ S i.succ = I i)
  (hIle : ∀ (i : Fin n), I i ≤ S i.succ) :
  Obelisk.Substrate.CliffordWordAlgebra.completeIndex
      (Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra F (Finset.univ.sup S))
      (Obelisk.Substrate.CliffordWordAlgebra.condExp F ⊥) =
    Obelisk.Substrate.CliffordWordAlgebra.completeIndex (Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra F (S 0))
        (Obelisk.Substrate.CliffordWordAlgebra.condExp F ⊥) *
      ∏ i : Fin n,
        Obelisk.Substrate.CliffordWordAlgebra.completeIndex
          (Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra F (S i.succ))
          (Obelisk.Substrate.CliffordWordAlgebra.condExp F (I i))
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.clifford_tree_capacity
