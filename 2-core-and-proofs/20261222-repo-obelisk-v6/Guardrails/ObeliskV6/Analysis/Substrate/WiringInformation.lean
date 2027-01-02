import ObeliskV6.Analysis.Substrate.WiringInformation

/-! # Guard entries for `ObeliskV6.Analysis.Substrate.WiringInformation`. See `Guardrails.lean` for the rules. -/

set_option pp.funBinderTypes true
set_option pp.coercions.types true

/-! ## ObeliskV6.Analysis.Substrate.WiringInformation — `ObeliskV6/Analysis/Substrate/WiringInformation.lean` -/

/--
info: structure Obelisk.Substrate.WiringInformation.Wiring (d : ℕ) : Type
number of parameters: 1
fields:
  Obelisk.Substrate.WiringInformation.Wiring.ports : Finset (Obelisk.Substrate.CliffordSign.Mask d)
constructor:
  Obelisk.Substrate.WiringInformation.Wiring.mk {d : ℕ} (ports : Finset (Obelisk.Substrate.CliffordSign.Mask d)) :
    Obelisk.Substrate.WiringInformation.Wiring d
-/
#guard_msgs in
#print Obelisk.Substrate.WiringInformation.Wiring

/--
info: def Obelisk.Substrate.WiringInformation.Wiring.union : {d : ℕ} →
  Obelisk.Substrate.WiringInformation.Wiring d →
    Obelisk.Substrate.WiringInformation.Wiring d → Obelisk.Substrate.WiringInformation.Wiring d :=
fun {d : ℕ} (W₁ W₂ : Obelisk.Substrate.WiringInformation.Wiring d) => { ports := W₁.ports ∪ W₂.ports }
-/
#guard_msgs in
#print Obelisk.Substrate.WiringInformation.Wiring.union

/--
info: def Obelisk.Substrate.WiringInformation.wiringSubspace : {d : ℕ} →
  Obelisk.Substrate.WiringInformation.Wiring d → Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d :=
fun {d : ℕ} (W : Obelisk.Substrate.WiringInformation.Wiring d) =>
  Submodule.span (ZMod 2)
    ((⇑Obelisk.Substrate.CliffordWordAlgebra.maskToVec :
        Obelisk.Substrate.CliffordSign.Mask d → Obelisk.Substrate.CliffordWordAlgebra.WordSpace d) ''
      (↑W.ports : Set (Obelisk.Substrate.CliffordSign.Mask d)))
-/
#guard_msgs in
#print Obelisk.Substrate.WiringInformation.wiringSubspace

/--
info: 'Obelisk.Substrate.WiringInformation.wiringSubspace_union' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.WiringInformation.wiringSubspace_union

/--
info: Obelisk.Substrate.WiringInformation.wiringSubspace_union {d : ℕ}
  (W₁ W₂ : Obelisk.Substrate.WiringInformation.Wiring d) :
  Obelisk.Substrate.WiringInformation.wiringSubspace (W₁.union W₂) =
    Obelisk.Substrate.WiringInformation.wiringSubspace W₁ ⊔ Obelisk.Substrate.WiringInformation.wiringSubspace W₂
-/
#guard_msgs in
#check Obelisk.Substrate.WiringInformation.wiringSubspace_union

/--
info: def Obelisk.Substrate.WiringInformation.wiringAlgebra.{u_1} : {d : ℕ} →
  {ι : Type u_1} →
    [inst : Fintype ι] →
      [inst_1 : DecidableEq ι] →
        Obelisk.Substrate.CliffordCarrier.BalancedData d ι →
          Obelisk.Substrate.WiringInformation.Wiring d → StarSubalgebra ℂ (Obelisk.Substrate.CliffordCarrier.Mat ι) :=
fun {d : ℕ} {ι : Type u_1} [Fintype ι] [DecidableEq ι] (F : Obelisk.Substrate.CliffordCarrier.BalancedData d ι)
    (W : Obelisk.Substrate.WiringInformation.Wiring d) =>
  Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra F (Obelisk.Substrate.WiringInformation.wiringSubspace W)
-/
#guard_msgs in
#print Obelisk.Substrate.WiringInformation.wiringAlgebra

/--
info: def Obelisk.Substrate.WiringInformation.centerBits : {d : ℕ} → Obelisk.Substrate.WiringInformation.Wiring d → ℕ :=
fun {d : ℕ} (W : Obelisk.Substrate.WiringInformation.Wiring d) =>
  Module.finrank (ZMod 2)
    ↥(Obelisk.Substrate.CliffordWordAlgebra.wordRadical (Obelisk.Substrate.WiringInformation.wiringSubspace W))
-/
#guard_msgs in
#print Obelisk.Substrate.WiringInformation.centerBits

/--
info: def Obelisk.Substrate.WiringInformation.coherenceRank : {d : ℕ} → Obelisk.Substrate.WiringInformation.Wiring d → ℕ :=
fun {d : ℕ} (W : Obelisk.Substrate.WiringInformation.Wiring d) =>
  Obelisk.Substrate.CliffordWordAlgebra.quantumDim (Obelisk.Substrate.WiringInformation.wiringSubspace W)
-/
#guard_msgs in
#print Obelisk.Substrate.WiringInformation.coherenceRank

/--
info: 'Obelisk.Substrate.WiringInformation.wiring_dim_split' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.WiringInformation.wiring_dim_split

/--
info: Obelisk.Substrate.WiringInformation.wiring_dim_split {d : ℕ} (W : Obelisk.Substrate.WiringInformation.Wiring d) :
  Module.finrank (ZMod 2) ↥(Obelisk.Substrate.WiringInformation.wiringSubspace W) =
    Obelisk.Substrate.WiringInformation.centerBits W + Obelisk.Substrate.WiringInformation.coherenceRank W
-/
#guard_msgs in
#check Obelisk.Substrate.WiringInformation.wiring_dim_split

/--
info: 'Obelisk.Substrate.WiringInformation.wiring_dim_change_int' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.WiringInformation.wiring_dim_change_int

/--
info: Obelisk.Substrate.WiringInformation.wiring_dim_change_int {d : ℕ} {W₁ W₂ : Obelisk.Substrate.WiringInformation.Wiring d}
  (_h : Obelisk.Substrate.WiringInformation.wiringSubspace W₁ ≤ Obelisk.Substrate.WiringInformation.wiringSubspace W₂) :
  (↑(Module.finrank (ZMod 2) ↥(Obelisk.Substrate.WiringInformation.wiringSubspace W₂)) : ℤ) -
      (↑(Module.finrank (ZMod 2) ↥(Obelisk.Substrate.WiringInformation.wiringSubspace W₁)) : ℤ) =
    (↑(Obelisk.Substrate.WiringInformation.centerBits W₂) : ℤ) -
        (↑(Obelisk.Substrate.WiringInformation.centerBits W₁) : ℤ) +
      ((↑(Obelisk.Substrate.WiringInformation.coherenceRank W₂) : ℤ) -
        (↑(Obelisk.Substrate.WiringInformation.coherenceRank W₁) : ℤ))
-/
#guard_msgs in
#check Obelisk.Substrate.WiringInformation.wiring_dim_change_int

/--
info: inductive Obelisk.Substrate.WiringInformation.WiringEffect : Type
number of parameters: 0
constructors:
Obelisk.Substrate.WiringInformation.WiringEffect.noNewInfo : Obelisk.Substrate.WiringInformation.WiringEffect
Obelisk.Substrate.WiringInformation.WiringEffect.purelyClassical : Obelisk.Substrate.WiringInformation.WiringEffect
Obelisk.Substrate.WiringInformation.WiringEffect.createsCoherence : Obelisk.Substrate.WiringInformation.WiringEffect
-/
#guard_msgs in
#print Obelisk.Substrate.WiringInformation.WiringEffect

/--
info: def Obelisk.Substrate.WiringInformation.classifyWiringChange : {d : ℕ} →
  Obelisk.Substrate.WiringInformation.Wiring d →
    Obelisk.Substrate.WiringInformation.Wiring d → Obelisk.Substrate.WiringInformation.WiringEffect :=
fun {d : ℕ} (W₁ W₂ : Obelisk.Substrate.WiringInformation.Wiring d) =>
  let S := Obelisk.Substrate.WiringInformation.wiringSubspace W₁;
  let T :=
    Obelisk.Substrate.WiringInformation.wiringSubspace W₁ ⊔ Obelisk.Substrate.WiringInformation.wiringSubspace W₂;
  if Module.finrank (ZMod 2) ↥T = Module.finrank (ZMod 2) ↥S then
    Obelisk.Substrate.WiringInformation.WiringEffect.noNewInfo
  else
    if Obelisk.Substrate.CliffordWordAlgebra.quantumDim T = Obelisk.Substrate.CliffordWordAlgebra.quantumDim S then
      Obelisk.Substrate.WiringInformation.WiringEffect.purelyClassical
    else Obelisk.Substrate.WiringInformation.WiringEffect.createsCoherence
-/
#guard_msgs in
#print Obelisk.Substrate.WiringInformation.classifyWiringChange

/--
info: 'Obelisk.Substrate.WiringInformation.wiring_information_cost' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.WiringInformation.wiring_information_cost

/--
info: Obelisk.Substrate.WiringInformation.wiring_information_cost.{u_1} {d : ℕ} {ι : Type u_1} [Fintype ι] [DecidableEq ι]
  [Nonempty ι] (F : Obelisk.Substrate.CliffordCarrier.BalancedData d ι)
  (hF : Obelisk.Substrate.CliffordSign.WordTraceless F) {W₁ W₂ : Obelisk.Substrate.WiringInformation.Wiring d}
  (h : Obelisk.Substrate.WiringInformation.wiringSubspace W₁ ≤ Obelisk.Substrate.WiringInformation.wiringSubspace W₂) :
  Obelisk.Substrate.CliffordWordAlgebra.completeIndex (Obelisk.Substrate.WiringInformation.wiringAlgebra F W₂)
      (Obelisk.Substrate.CliffordWordAlgebra.condExp F (Obelisk.Substrate.WiringInformation.wiringSubspace W₁)) =
    2 ^
      (Module.finrank (ZMod 2) ↥(Obelisk.Substrate.WiringInformation.wiringSubspace W₂) -
        Module.finrank (ZMod 2) ↥(Obelisk.Substrate.WiringInformation.wiringSubspace W₁))
-/
#guard_msgs in
#check Obelisk.Substrate.WiringInformation.wiring_information_cost

/--
info: 'Obelisk.Substrate.WiringInformation.wiring_log_information_cost' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.WiringInformation.wiring_log_information_cost

/--
info: Obelisk.Substrate.WiringInformation.wiring_log_information_cost.{u_1} {d : ℕ} {ι : Type u_1} [Fintype ι] [DecidableEq ι]
  [Nonempty ι] (F : Obelisk.Substrate.CliffordCarrier.BalancedData d ι)
  (hF : Obelisk.Substrate.CliffordSign.WordTraceless F) {W₁ W₂ : Obelisk.Substrate.WiringInformation.Wiring d}
  (h : Obelisk.Substrate.WiringInformation.wiringSubspace W₁ ≤ Obelisk.Substrate.WiringInformation.wiringSubspace W₂) :
  Real.log
        (Obelisk.Substrate.CliffordWordAlgebra.completeIndex (Obelisk.Substrate.WiringInformation.wiringAlgebra F W₂)
          (Obelisk.Substrate.CliffordWordAlgebra.condExp F (Obelisk.Substrate.WiringInformation.wiringSubspace W₁))) /
      Real.log 2 =
    (↑(Module.finrank (ZMod 2) ↥(Obelisk.Substrate.WiringInformation.wiringSubspace W₂) -
          Module.finrank (ZMod 2) ↥(Obelisk.Substrate.WiringInformation.wiringSubspace W₁)) :
      ℝ)
-/
#guard_msgs in
#check Obelisk.Substrate.WiringInformation.wiring_log_information_cost

/--
info: 'Obelisk.Substrate.WiringInformation.wiring_change_trichotomy' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.WiringInformation.wiring_change_trichotomy

/--
info: Obelisk.Substrate.WiringInformation.wiring_change_trichotomy.{u_1} {d : ℕ} {ι : Type u_1} [Fintype ι] [DecidableEq ι]
  [Nonempty ι] (F : Obelisk.Substrate.CliffordCarrier.BalancedData d ι)
  (hF : Obelisk.Substrate.CliffordSign.WordTraceless F) {W₁ W₂ : Obelisk.Substrate.WiringInformation.Wiring d}
  (h : Obelisk.Substrate.WiringInformation.wiringSubspace W₁ ≤ Obelisk.Substrate.WiringInformation.wiringSubspace W₂) :
  (Obelisk.Substrate.WiringInformation.classifyWiringChange W₁ W₂ =
        Obelisk.Substrate.WiringInformation.WiringEffect.noNewInfo ↔
      Obelisk.Substrate.WiringInformation.wiringSubspace W₁ = Obelisk.Substrate.WiringInformation.wiringSubspace W₂ ∧
        Obelisk.Substrate.CliffordWordAlgebra.completeIndex (Obelisk.Substrate.WiringInformation.wiringAlgebra F W₂)
            (Obelisk.Substrate.CliffordWordAlgebra.condExp F (Obelisk.Substrate.WiringInformation.wiringSubspace W₁)) =
          1) ∧
    (Obelisk.Substrate.WiringInformation.classifyWiringChange W₁ W₂ =
          Obelisk.Substrate.WiringInformation.WiringEffect.purelyClassical ↔
        Obelisk.Substrate.WiringInformation.coherenceRank W₂ = Obelisk.Substrate.WiringInformation.coherenceRank W₁ ∧
          Obelisk.Substrate.WiringInformation.centerBits W₁ < Obelisk.Substrate.WiringInformation.centerBits W₂ ∧
            Obelisk.Substrate.CliffordWordAlgebra.completeIndex (Obelisk.Substrate.WiringInformation.wiringAlgebra F W₂)
                (Obelisk.Substrate.CliffordWordAlgebra.condExp F
                  (Obelisk.Substrate.WiringInformation.wiringSubspace W₁)) =
              2 ^
                (Obelisk.Substrate.WiringInformation.centerBits W₂ -
                  Obelisk.Substrate.WiringInformation.centerBits W₁)) ∧
      (Obelisk.Substrate.WiringInformation.classifyWiringChange W₁ W₂ =
          Obelisk.Substrate.WiringInformation.WiringEffect.createsCoherence ↔
        Obelisk.Substrate.WiringInformation.coherenceRank W₁ < Obelisk.Substrate.WiringInformation.coherenceRank W₂ ∧
          2 ≤
              Obelisk.Substrate.WiringInformation.coherenceRank W₂ -
                Obelisk.Substrate.WiringInformation.coherenceRank W₁ ∧
            1 <
              Obelisk.Substrate.CliffordWordAlgebra.completeIndex
                (Obelisk.Substrate.WiringInformation.wiringAlgebra F W₂)
                (Obelisk.Substrate.CliffordWordAlgebra.condExp F
                  (Obelisk.Substrate.WiringInformation.wiringSubspace W₁)))
-/
#guard_msgs in
#check Obelisk.Substrate.WiringInformation.wiring_change_trichotomy

/--
info: 'Obelisk.Substrate.WiringInformation.wiring_add_cost_eq_relative' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.WiringInformation.wiring_add_cost_eq_relative

/--
info: Obelisk.Substrate.WiringInformation.wiring_add_cost_eq_relative.{u_1} {d : ℕ} {ι : Type u_1} [Fintype ι] [DecidableEq ι]
  [Nonempty ι] (F : Obelisk.Substrate.CliffordCarrier.BalancedData d ι)
  (hF : Obelisk.Substrate.CliffordSign.WordTraceless F) (W₁ W₂ : Obelisk.Substrate.WiringInformation.Wiring d) :
  Obelisk.Substrate.CliffordWordAlgebra.completeIndex
      (Obelisk.Substrate.WiringInformation.wiringAlgebra F (W₁.union W₂))
      (Obelisk.Substrate.CliffordWordAlgebra.condExp F (Obelisk.Substrate.WiringInformation.wiringSubspace W₁)) =
    Obelisk.Substrate.CliffordWordAlgebra.completeIndex (Obelisk.Substrate.WiringInformation.wiringAlgebra F W₂)
      (Obelisk.Substrate.CliffordWordAlgebra.condExp F
        (Obelisk.Substrate.WiringInformation.wiringSubspace W₁ ⊓ Obelisk.Substrate.WiringInformation.wiringSubspace W₂))
-/
#guard_msgs in
#check Obelisk.Substrate.WiringInformation.wiring_add_cost_eq_relative

/--
info: 'Obelisk.Substrate.WiringInformation.wiring_add_cost_le' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.WiringInformation.wiring_add_cost_le

/--
info: Obelisk.Substrate.WiringInformation.wiring_add_cost_le.{u_1} {d : ℕ} {ι : Type u_1} [Fintype ι] [DecidableEq ι]
  [Nonempty ι] (F : Obelisk.Substrate.CliffordCarrier.BalancedData d ι)
  (hF : Obelisk.Substrate.CliffordSign.WordTraceless F) (W₁ W₂ : Obelisk.Substrate.WiringInformation.Wiring d) :
  Obelisk.Substrate.CliffordWordAlgebra.completeIndex
      (Obelisk.Substrate.WiringInformation.wiringAlgebra F (W₁.union W₂))
      (Obelisk.Substrate.CliffordWordAlgebra.condExp F (Obelisk.Substrate.WiringInformation.wiringSubspace W₁)) ≤
    Obelisk.Substrate.CliffordWordAlgebra.completeIndex (Obelisk.Substrate.WiringInformation.wiringAlgebra F W₂)
      (Obelisk.Substrate.CliffordWordAlgebra.condExp F ⊥)
-/
#guard_msgs in
#check Obelisk.Substrate.WiringInformation.wiring_add_cost_le

/--
info: 'Obelisk.Substrate.WiringInformation.example_create_coherence' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.WiringInformation.example_create_coherence

/--
info: Obelisk.Substrate.WiringInformation.example_create_coherence.{u_1} {ι : Type u_1} [Fintype ι] [DecidableEq ι]
  [Nonempty ι] (F : Obelisk.Substrate.CliffordCarrier.BalancedData 2 ι)
  (hF : Obelisk.Substrate.CliffordSign.WordTraceless F) :
  Obelisk.Substrate.WiringInformation.centerBits Obelisk.Substrate.WiringInformation.wE0✝ = 1 ∧
    Obelisk.Substrate.WiringInformation.centerBits Obelisk.Substrate.WiringInformation.wE0E1✝ = 0 ∧
      Obelisk.Substrate.WiringInformation.coherenceRank Obelisk.Substrate.WiringInformation.wE0✝ = 0 ∧
        Obelisk.Substrate.WiringInformation.coherenceRank Obelisk.Substrate.WiringInformation.wE0E1✝ = 2 ∧
          Obelisk.Substrate.WiringInformation.classifyWiringChange Obelisk.Substrate.WiringInformation.wE0✝
                Obelisk.Substrate.WiringInformation.wE0E1✝ =
              Obelisk.Substrate.WiringInformation.WiringEffect.createsCoherence ∧
            Obelisk.Substrate.CliffordWordAlgebra.completeIndex
                (Obelisk.Substrate.WiringInformation.wiringAlgebra F Obelisk.Substrate.WiringInformation.wE0E1✝)
                (Obelisk.Substrate.CliffordWordAlgebra.condExp F
                  (Obelisk.Substrate.WiringInformation.wiringSubspace Obelisk.Substrate.WiringInformation.wE0✝)) =
              2
-/
#guard_msgs in
#check Obelisk.Substrate.WiringInformation.example_create_coherence

/--
info: 'Obelisk.Substrate.WiringInformation.example_purely_classical' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.WiringInformation.example_purely_classical

/--
info: Obelisk.Substrate.WiringInformation.example_purely_classical.{u_1} {ι : Type u_1} [Fintype ι] [DecidableEq ι]
  [Nonempty ι] (F : Obelisk.Substrate.CliffordCarrier.BalancedData 4 ι)
  (hF : Obelisk.Substrate.CliffordSign.WordTraceless F) :
  Obelisk.Substrate.WiringInformation.centerBits Obelisk.Substrate.WiringInformation.wB01✝ = 1 ∧
    Obelisk.Substrate.WiringInformation.centerBits Obelisk.Substrate.WiringInformation.wB01B23✝ = 2 ∧
      Obelisk.Substrate.WiringInformation.coherenceRank Obelisk.Substrate.WiringInformation.wB01✝ = 0 ∧
        Obelisk.Substrate.WiringInformation.coherenceRank Obelisk.Substrate.WiringInformation.wB01B23✝ = 0 ∧
          Obelisk.Substrate.WiringInformation.classifyWiringChange Obelisk.Substrate.WiringInformation.wB01✝
                Obelisk.Substrate.WiringInformation.wB01B23✝ =
              Obelisk.Substrate.WiringInformation.WiringEffect.purelyClassical ∧
            Obelisk.Substrate.CliffordWordAlgebra.completeIndex
                (Obelisk.Substrate.WiringInformation.wiringAlgebra F Obelisk.Substrate.WiringInformation.wB01B23✝)
                (Obelisk.Substrate.CliffordWordAlgebra.condExp F
                  (Obelisk.Substrate.WiringInformation.wiringSubspace Obelisk.Substrate.WiringInformation.wB01✝)) =
              2
-/
#guard_msgs in
#check Obelisk.Substrate.WiringInformation.example_purely_classical

/--
info: 'Obelisk.Substrate.WiringInformation.example_no_new_info' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.WiringInformation.example_no_new_info

/--
info: Obelisk.Substrate.WiringInformation.example_no_new_info.{u_1} {ι : Type u_1} [Fintype ι] [DecidableEq ι] [Nonempty ι]
  (F : Obelisk.Substrate.CliffordCarrier.BalancedData 2 ι) (hF : Obelisk.Substrate.CliffordSign.WordTraceless F) :
  Obelisk.Substrate.WiringInformation.centerBits Obelisk.Substrate.WiringInformation.wE0E1✝ = 0 ∧
    Obelisk.Substrate.WiringInformation.centerBits Obelisk.Substrate.WiringInformation.wE0E1E01✝ = 0 ∧
      Obelisk.Substrate.WiringInformation.coherenceRank Obelisk.Substrate.WiringInformation.wE0E1✝ = 2 ∧
        Obelisk.Substrate.WiringInformation.coherenceRank Obelisk.Substrate.WiringInformation.wE0E1E01✝ = 2 ∧
          Obelisk.Substrate.WiringInformation.classifyWiringChange Obelisk.Substrate.WiringInformation.wE0E1✝
                Obelisk.Substrate.WiringInformation.wE0E1E01✝ =
              Obelisk.Substrate.WiringInformation.WiringEffect.noNewInfo ∧
            Obelisk.Substrate.CliffordWordAlgebra.completeIndex
                (Obelisk.Substrate.WiringInformation.wiringAlgebra F Obelisk.Substrate.WiringInformation.wE0E1E01✝)
                (Obelisk.Substrate.CliffordWordAlgebra.condExp F
                  (Obelisk.Substrate.WiringInformation.wiringSubspace Obelisk.Substrate.WiringInformation.wE0E1✝)) =
              1
-/
#guard_msgs in
#check Obelisk.Substrate.WiringInformation.example_no_new_info
