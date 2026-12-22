import ObeliskV6.Analysis.Substrate.CharacterNetGluing

/-! # Guard entries for `ObeliskV6.Analysis.Substrate.CharacterNetGluing`. See `Guardrails.lean` for the rules. -/

set_option pp.funBinderTypes true
set_option pp.coercions.types true

/-! ## ObeliskV6.Analysis.Substrate.CharacterNetGluing — `ObeliskV6/Analysis/Substrate/CharacterNetGluing.lean` -/

/--
info: @[reducible] def Obelisk.Substrate.CharacterNetGluing.CharAssignment : {d : ℕ} →
  Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d → Type :=
fun {d : ℕ} (S : Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d) => ↥S →ₗ[ZMod 2] ZMod 2
-/
#guard_msgs in
#print Obelisk.Substrate.CharacterNetGluing.CharAssignment

/--
info: def Obelisk.Substrate.CharacterNetGluing.restrictChar : {d : ℕ} →
  {S T : Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d} →
    S ≤ T →
      Obelisk.Substrate.CharacterNetGluing.CharAssignment T → Obelisk.Substrate.CharacterNetGluing.CharAssignment S :=
fun {d : ℕ} {S T : Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d} (h : S ≤ T)
    (χ : Obelisk.Substrate.CharacterNetGluing.CharAssignment T) =>
  χ ∘ₗ Submodule.inclusion h
-/
#guard_msgs in
#print Obelisk.Substrate.CharacterNetGluing.restrictChar

/--
info: 'Obelisk.Substrate.CharacterNetGluing.restrictChar_apply' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CharacterNetGluing.restrictChar_apply

/--
info: Obelisk.Substrate.CharacterNetGluing.restrictChar_apply {d : ℕ}
  {S T : Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d} (h : S ≤ T)
  (χ : Obelisk.Substrate.CharacterNetGluing.CharAssignment T) (u : ↥S) :
  (Obelisk.Substrate.CharacterNetGluing.restrictChar h χ : ↥S → ZMod 2) u =
    (χ : ↥T → ZMod 2) ⟨(↑u : Obelisk.Substrate.CliffordWordAlgebra.WordSpace d), ⋯⟩
-/
#guard_msgs in
#check Obelisk.Substrate.CharacterNetGluing.restrictChar_apply

/--
info: 'Obelisk.Substrate.CharacterNetGluing.gluedChar_unique' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CharacterNetGluing.gluedChar_unique

/--
info: Obelisk.Substrate.CharacterNetGluing.gluedChar_unique {d : ℕ}
  {S₁ S₂ : Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d}
  {χ χ' : Obelisk.Substrate.CharacterNetGluing.CharAssignment (S₁ ⊔ S₂)}
  (h₁ : Obelisk.Substrate.CharacterNetGluing.restrictChar ⋯ χ = Obelisk.Substrate.CharacterNetGluing.restrictChar ⋯ χ')
  (h₂ :
    Obelisk.Substrate.CharacterNetGluing.restrictChar ⋯ χ = Obelisk.Substrate.CharacterNetGluing.restrictChar ⋯ χ') :
  χ = χ'
-/
#guard_msgs in
#check Obelisk.Substrate.CharacterNetGluing.gluedChar_unique

/--
info: 'Obelisk.Substrate.CharacterNetGluing.char_gluing_iff_agree_on_inf' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CharacterNetGluing.char_gluing_iff_agree_on_inf

/--
info: Obelisk.Substrate.CharacterNetGluing.char_gluing_iff_agree_on_inf {d : ℕ}
  (S₁ S₂ : Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d)
  (χ₁ : Obelisk.Substrate.CharacterNetGluing.CharAssignment S₁)
  (χ₂ : Obelisk.Substrate.CharacterNetGluing.CharAssignment S₂) :
  (∃ (χ : Obelisk.Substrate.CharacterNetGluing.CharAssignment (S₁ ⊔ S₂)),
      Obelisk.Substrate.CharacterNetGluing.restrictChar ⋯ χ = χ₁ ∧
        Obelisk.Substrate.CharacterNetGluing.restrictChar ⋯ χ = χ₂) ↔
    Obelisk.Substrate.CharacterNetGluing.restrictChar ⋯ χ₁ = Obelisk.Substrate.CharacterNetGluing.restrictChar ⋯ χ₂
-/
#guard_msgs in
#check Obelisk.Substrate.CharacterNetGluing.char_gluing_iff_agree_on_inf

/--
info: 'Obelisk.Substrate.CharacterNetGluing.restrictChar_surjective' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CharacterNetGluing.restrictChar_surjective

/--
info: Obelisk.Substrate.CharacterNetGluing.restrictChar_surjective {d : ℕ}
  {S T : Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d} (hST : S ≤ T) :
  Function.Surjective (Obelisk.Substrate.CharacterNetGluing.restrictChar hST)
-/
#guard_msgs in
#check Obelisk.Substrate.CharacterNetGluing.restrictChar_surjective

/--
info: 'Obelisk.Substrate.CharacterNetGluing.char_extension_fiber_card_eq_completeIndex' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CharacterNetGluing.char_extension_fiber_card_eq_completeIndex

/--
info: Obelisk.Substrate.CharacterNetGluing.char_extension_fiber_card_eq_completeIndex.{u} {d : ℕ} {ι : Type u} [Fintype ι]
  [DecidableEq ι] [Nonempty ι] (F : Obelisk.Substrate.CliffordCarrier.BalancedData d ι)
  (hF : Obelisk.Substrate.CliffordSign.WordTraceless F) {S T : Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d}
  (hST : S ≤ T) (χ₀ : Obelisk.Substrate.CharacterNetGluing.CharAssignment S)
  [Fintype
      { χ : Obelisk.Substrate.CharacterNetGluing.CharAssignment T //
        Obelisk.Substrate.CharacterNetGluing.restrictChar hST χ = χ₀ }] :
  Fintype.card
        { χ : Obelisk.Substrate.CharacterNetGluing.CharAssignment T //
          Obelisk.Substrate.CharacterNetGluing.restrictChar hST χ = χ₀ } =
      2 ^ (Module.finrank (ZMod 2) ↥T - Module.finrank (ZMod 2) ↥S) ∧
    (↑(Fintype.card
            { χ : Obelisk.Substrate.CharacterNetGluing.CharAssignment T //
              Obelisk.Substrate.CharacterNetGluing.restrictChar hST χ = χ₀ }) :
        ℝ) =
      Obelisk.Substrate.CliffordWordAlgebra.completeIndex (Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra F T)
        (Obelisk.Substrate.CliffordWordAlgebra.condExp F S)
-/
#guard_msgs in
#check Obelisk.Substrate.CharacterNetGluing.char_extension_fiber_card_eq_completeIndex

/--
info: def Obelisk.Substrate.CharacterNetGluing.modeSubspace : {d : ℕ} →
  Finset (Fin d) → Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d :=
fun {d : ℕ} (R : Finset (Fin d)) =>
  { carrier := {v : Obelisk.Substrate.CliffordWordAlgebra.WordSpace d | ∀ i ∉ R, v i = 0}, add_mem' := ⋯,
    zero_mem' := ⋯, smul_mem' := ⋯ }
-/
#guard_msgs in
#print Obelisk.Substrate.CharacterNetGluing.modeSubspace

/--
info: 'Obelisk.Substrate.CharacterNetGluing.mem_modeSubspace_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CharacterNetGluing.mem_modeSubspace_iff

/--
info: Obelisk.Substrate.CharacterNetGluing.mem_modeSubspace_iff {d : ℕ} (R : Finset (Fin d))
  (v : Obelisk.Substrate.CliffordWordAlgebra.WordSpace d) :
  v ∈ Obelisk.Substrate.CharacterNetGluing.modeSubspace R ↔ ∀ i ∉ R, v i = 0
-/
#guard_msgs in
#check Obelisk.Substrate.CharacterNetGluing.mem_modeSubspace_iff

/--
info: 'Obelisk.Substrate.CharacterNetGluing.modeSubspace_empty' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CharacterNetGluing.modeSubspace_empty

/--
info: Obelisk.Substrate.CharacterNetGluing.modeSubspace_empty (d : ℕ) :
  Obelisk.Substrate.CharacterNetGluing.modeSubspace ∅ = ⊥
-/
#guard_msgs in
#check Obelisk.Substrate.CharacterNetGluing.modeSubspace_empty

/--
info: 'Obelisk.Substrate.CharacterNetGluing.modeSubspace_univ' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CharacterNetGluing.modeSubspace_univ

/--
info: Obelisk.Substrate.CharacterNetGluing.modeSubspace_univ (d : ℕ) :
  Obelisk.Substrate.CharacterNetGluing.modeSubspace Finset.univ = ⊤
-/
#guard_msgs in
#check Obelisk.Substrate.CharacterNetGluing.modeSubspace_univ

/--
info: 'Obelisk.Substrate.CharacterNetGluing.modeSubspace_mono' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CharacterNetGluing.modeSubspace_mono

/--
info: Obelisk.Substrate.CharacterNetGluing.modeSubspace_mono {d : ℕ} {R₁ R₂ : Finset (Fin d)} (h : R₁ ⊆ R₂) :
  Obelisk.Substrate.CharacterNetGluing.modeSubspace R₁ ≤ Obelisk.Substrate.CharacterNetGluing.modeSubspace R₂
-/
#guard_msgs in
#check Obelisk.Substrate.CharacterNetGluing.modeSubspace_mono

/--
info: 'Obelisk.Substrate.CharacterNetGluing.modeSubspace_inter' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CharacterNetGluing.modeSubspace_inter

/--
info: Obelisk.Substrate.CharacterNetGluing.modeSubspace_inter {d : ℕ} (R₁ R₂ : Finset (Fin d)) :
  Obelisk.Substrate.CharacterNetGluing.modeSubspace (R₁ ∩ R₂) =
    Obelisk.Substrate.CharacterNetGluing.modeSubspace R₁ ⊓ Obelisk.Substrate.CharacterNetGluing.modeSubspace R₂
-/
#guard_msgs in
#check Obelisk.Substrate.CharacterNetGluing.modeSubspace_inter

/--
info: 'Obelisk.Substrate.CharacterNetGluing.modeSubspace_union' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CharacterNetGluing.modeSubspace_union

/--
info: Obelisk.Substrate.CharacterNetGluing.modeSubspace_union {d : ℕ} (R₁ R₂ : Finset (Fin d)) :
  Obelisk.Substrate.CharacterNetGluing.modeSubspace (R₁ ∪ R₂) =
    Obelisk.Substrate.CharacterNetGluing.modeSubspace R₁ ⊔ Obelisk.Substrate.CharacterNetGluing.modeSubspace R₂
-/
#guard_msgs in
#check Obelisk.Substrate.CharacterNetGluing.modeSubspace_union

/--
info: 'Obelisk.Substrate.CharacterNetGluing.finrank_modeSubspace' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CharacterNetGluing.finrank_modeSubspace

/--
info: Obelisk.Substrate.CharacterNetGluing.finrank_modeSubspace {d : ℕ} (R : Finset (Fin d)) :
  Module.finrank (ZMod 2) ↥(Obelisk.Substrate.CharacterNetGluing.modeSubspace R) = R.card
-/
#guard_msgs in
#check Obelisk.Substrate.CharacterNetGluing.finrank_modeSubspace

/--
info: def Obelisk.Substrate.CharacterNetGluing.gluingDefect : {d : ℕ} →
  Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d →
    Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d → Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d → ℕ :=
fun {d : ℕ} (T S₁ S₂ : Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d) =>
  Module.finrank (ZMod 2) ↥T - Module.finrank (ZMod 2) ↥(S₁ ⊔ S₂)
-/
#guard_msgs in
#print Obelisk.Substrate.CharacterNetGluing.gluingDefect

/--
info: 'Obelisk.Substrate.CharacterNetGluing.gluingDefect_eq_zero_iff' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CharacterNetGluing.gluingDefect_eq_zero_iff

/--
info: Obelisk.Substrate.CharacterNetGluing.gluingDefect_eq_zero_iff.{u} {d : ℕ} {ι : Type u} [Fintype ι] [DecidableEq ι]
  [Nonempty ι] (F : Obelisk.Substrate.CliffordCarrier.BalancedData d ι)
  (hF : Obelisk.Substrate.CliffordSign.WordTraceless F) {T S₁ S₂ : Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d}
  (hT : S₁ ⊔ S₂ ≤ T) :
  Obelisk.Substrate.CharacterNetGluing.gluingDefect T S₁ S₂ = 0 ↔
    T = S₁ ⊔ S₂ ∧
      Obelisk.Substrate.CliffordWordAlgebra.completeIndex (Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra F T)
          (Obelisk.Substrate.CliffordWordAlgebra.condExp F (S₁ ⊔ S₂)) =
        1
-/
#guard_msgs in
#check Obelisk.Substrate.CharacterNetGluing.gluingDefect_eq_zero_iff

/--
info: 'Obelisk.Substrate.CharacterNetGluing.gluingDefect_modeSubspace' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CharacterNetGluing.gluingDefect_modeSubspace

/--
info: Obelisk.Substrate.CharacterNetGluing.gluingDefect_modeSubspace {d : ℕ} (R₁ R₂ : Finset (Fin d)) :
  Obelisk.Substrate.CharacterNetGluing.gluingDefect (Obelisk.Substrate.CharacterNetGluing.modeSubspace (R₁ ∪ R₂))
      (Obelisk.Substrate.CharacterNetGluing.modeSubspace R₁) (Obelisk.Substrate.CharacterNetGluing.modeSubspace R₂) =
    0
-/
#guard_msgs in
#check Obelisk.Substrate.CharacterNetGluing.gluingDefect_modeSubspace

/--
info: 'Obelisk.Substrate.CharacterNetGluing.gluing_tower_factorization' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CharacterNetGluing.gluing_tower_factorization

/--
info: Obelisk.Substrate.CharacterNetGluing.gluing_tower_factorization.{u} {d : ℕ} {ι : Type u} [Fintype ι] [DecidableEq ι]
  [Nonempty ι] (F : Obelisk.Substrate.CliffordCarrier.BalancedData d ι)
  (hF : Obelisk.Substrate.CliffordSign.WordTraceless F) {T S₁ S₂ : Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d}
  (hT : S₁ ⊔ S₂ ≤ T) :
  Obelisk.Substrate.CliffordWordAlgebra.completeIndex (Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra F T)
      (Obelisk.Substrate.CliffordWordAlgebra.condExp F (S₁ ⊓ S₂)) =
    2 ^ Obelisk.Substrate.CharacterNetGluing.gluingDefect T S₁ S₂ *
        Obelisk.Substrate.CliffordWordAlgebra.completeIndex (Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra F S₁)
          (Obelisk.Substrate.CliffordWordAlgebra.condExp F (S₁ ⊓ S₂)) *
      Obelisk.Substrate.CliffordWordAlgebra.completeIndex (Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra F S₂)
        (Obelisk.Substrate.CliffordWordAlgebra.condExp F (S₁ ⊓ S₂))
-/
#guard_msgs in
#check Obelisk.Substrate.CharacterNetGluing.gluing_tower_factorization

/--
info: def Obelisk.Substrate.CharacterNetGluing.twoModeParitySubspace : Obelisk.Substrate.CliffordWordAlgebra.WordSubspace 2 :=
ZMod 2 ∙ fun (x : Fin 2) => 1
-/
#guard_msgs in
#print Obelisk.Substrate.CharacterNetGluing.twoModeParitySubspace

/--
info: 'Obelisk.Substrate.CharacterNetGluing.nonlocal_parity_gluing_defect' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CharacterNetGluing.nonlocal_parity_gluing_defect

/--
info: Obelisk.Substrate.CharacterNetGluing.nonlocal_parity_gluing_defect.{u} {ι : Type u} [Fintype ι] [DecidableEq ι]
  [Nonempty ι] (F : Obelisk.Substrate.CliffordCarrier.BalancedData 2 ι)
  (hF : Obelisk.Substrate.CliffordSign.WordTraceless F) :
  have T := Obelisk.Substrate.CharacterNetGluing.twoModeParitySubspace;
  have L₀ := T ⊓ Obelisk.Substrate.CharacterNetGluing.modeSubspace {0};
  have L₁ := T ⊓ Obelisk.Substrate.CharacterNetGluing.modeSubspace {1};
  L₀ = ⊥ ∧
    L₁ = ⊥ ∧
      Obelisk.Substrate.CharacterNetGluing.gluingDefect T L₀ L₁ = 1 ∧
        Obelisk.Substrate.CliffordWordAlgebra.completeIndex (Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra F T)
            (Obelisk.Substrate.CliffordWordAlgebra.condExp F (L₀ ⊔ L₁)) =
          2
-/
#guard_msgs in
#check Obelisk.Substrate.CharacterNetGluing.nonlocal_parity_gluing_defect
