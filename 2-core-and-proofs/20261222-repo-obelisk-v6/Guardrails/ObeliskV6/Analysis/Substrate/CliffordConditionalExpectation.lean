import ObeliskV6.Analysis.Substrate.CliffordConditionalExpectation

/-! # Guard entries for `ObeliskV6.Analysis.Substrate.CliffordConditionalExpectation`. See `Guardrails.lean` for the rules. -/

set_option pp.funBinderTypes true
set_option pp.coercions.types true

/-! ## ObeliskV6.Analysis.Substrate.CliffordConditionalExpectation — `ObeliskV6/Analysis/Substrate/CliffordConditionalExpectation.lean` -/

/--
info: def Obelisk.Substrate.CliffordWordAlgebra.dot2 : {d : ℕ} →
  Obelisk.Substrate.CliffordWordAlgebra.WordSpace d → Obelisk.Substrate.CliffordWordAlgebra.WordSpace d → ZMod 2 :=
fun {d : ℕ} (u v : Obelisk.Substrate.CliffordWordAlgebra.WordSpace d) => ∑ i : Fin d, u i * v i
-/
#guard_msgs in
#print Obelisk.Substrate.CliffordWordAlgebra.dot2

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.dot2_comm' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.dot2_comm

/--
info: Obelisk.Substrate.CliffordWordAlgebra.dot2_comm {d : ℕ} (u v : Obelisk.Substrate.CliffordWordAlgebra.WordSpace d) :
  Obelisk.Substrate.CliffordWordAlgebra.dot2 u v = Obelisk.Substrate.CliffordWordAlgebra.dot2 v u
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.dot2_comm

/--
info: def Obelisk.Substrate.CliffordWordAlgebra.dot2Map : {d : ℕ} →
  (S : Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d) →
    Obelisk.Substrate.CliffordWordAlgebra.WordSpace d →ₗ[ZMod 2] Module.Dual (ZMod 2) ↥S :=
fun {d : ℕ} (S : Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d) =>
  {
    toFun := fun (v : Obelisk.Substrate.CliffordWordAlgebra.WordSpace d) =>
      {
        toFun := fun (u : ↥S) =>
          Obelisk.Substrate.CliffordWordAlgebra.dot2 (↑u : Obelisk.Substrate.CliffordWordAlgebra.WordSpace d) v,
        map_add' := ⋯, map_smul' := ⋯ },
    map_add' := ⋯, map_smul' := ⋯ }
-/
#guard_msgs in
#print Obelisk.Substrate.CliffordWordAlgebra.dot2Map

/--
info: def Obelisk.Substrate.CliffordWordAlgebra.wordAnn : {d : ℕ} →
  Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d → Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d :=
fun {d : ℕ} (S : Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d) =>
  {
    carrier :=
      {v : Obelisk.Substrate.CliffordWordAlgebra.WordSpace d |
        ∀ u ∈ S, Obelisk.Substrate.CliffordWordAlgebra.dot2 u v = 0},
    add_mem' := ⋯, zero_mem' := ⋯, smul_mem' := ⋯ }
-/
#guard_msgs in
#print Obelisk.Substrate.CliffordWordAlgebra.wordAnn

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.mem_wordAnn_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.mem_wordAnn_iff

/--
info: Obelisk.Substrate.CliffordWordAlgebra.mem_wordAnn_iff {d : ℕ} (S : Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d)
  (v : Obelisk.Substrate.CliffordWordAlgebra.WordSpace d) :
  v ∈ Obelisk.Substrate.CliffordWordAlgebra.wordAnn S ↔ ∀ u ∈ S, Obelisk.Substrate.CliffordWordAlgebra.dot2 u v = 0
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.mem_wordAnn_iff

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.ker_dot2Map' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.ker_dot2Map

/--
info: Obelisk.Substrate.CliffordWordAlgebra.ker_dot2Map {d : ℕ} (S : Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d) :
  (Obelisk.Substrate.CliffordWordAlgebra.dot2Map S).ker = Obelisk.Substrate.CliffordWordAlgebra.wordAnn S
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.ker_dot2Map

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.dot2Map_surjective' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.dot2Map_surjective

/--
info: Obelisk.Substrate.CliffordWordAlgebra.dot2Map_surjective {d : ℕ}
  (S : Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d) :
  Function.Surjective
    (⇑(Obelisk.Substrate.CliffordWordAlgebra.dot2Map S) :
      Obelisk.Substrate.CliffordWordAlgebra.WordSpace d → Module.Dual (ZMod 2) ↥S)
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.dot2Map_surjective

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.finrank_wordAnn' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.finrank_wordAnn

/--
info: Obelisk.Substrate.CliffordWordAlgebra.finrank_wordAnn {d : ℕ}
  (S : Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d) :
  Module.finrank (ZMod 2) ↥(Obelisk.Substrate.CliffordWordAlgebra.wordAnn S) + Module.finrank (ZMod 2) ↥S = d
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.finrank_wordAnn

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.card_wordAnn' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.card_wordAnn

/--
info: Obelisk.Substrate.CliffordWordAlgebra.card_wordAnn {d : ℕ} (S : Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d)
  [Fintype ↥(Obelisk.Substrate.CliffordWordAlgebra.wordAnn S)] :
  Fintype.card ↥(Obelisk.Substrate.CliffordWordAlgebra.wordAnn S) = 2 ^ (d - Module.finrank (ZMod 2) ↥S)
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.card_wordAnn

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.wordAnn_wordAnn' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.wordAnn_wordAnn

/--
info: Obelisk.Substrate.CliffordWordAlgebra.wordAnn_wordAnn {d : ℕ}
  (S : Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d) :
  Obelisk.Substrate.CliffordWordAlgebra.wordAnn (Obelisk.Substrate.CliffordWordAlgebra.wordAnn S) = S
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.wordAnn_wordAnn

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.chi_eq_neg_one_pow_dot2' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.chi_eq_neg_one_pow_dot2

/--
info: Obelisk.Substrate.CliffordWordAlgebra.chi_eq_neg_one_pow_dot2 {d : ℕ} (a s : Obelisk.Substrate.CliffordSign.Mask d) :
  Obelisk.Substrate.CliffordSign.chi a s =
    (-1) ^
      (Obelisk.Substrate.CliffordWordAlgebra.dot2
          ((Obelisk.Substrate.CliffordWordAlgebra.maskToVec :
              Obelisk.Substrate.CliffordSign.Mask d → Obelisk.Substrate.CliffordWordAlgebra.WordSpace d)
            a)
          ((Obelisk.Substrate.CliffordWordAlgebra.maskToVec :
              Obelisk.Substrate.CliffordSign.Mask d → Obelisk.Substrate.CliffordWordAlgebra.WordSpace d)
            s)).val
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.chi_eq_neg_one_pow_dot2

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.chi_eq_one_of_mem_wordAnn' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.chi_eq_one_of_mem_wordAnn

/--
info: Obelisk.Substrate.CliffordWordAlgebra.chi_eq_one_of_mem_wordAnn {d : ℕ}
  {S : Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d} {a s : Obelisk.Substrate.CliffordSign.Mask d}
  (ha :
    (Obelisk.Substrate.CliffordWordAlgebra.maskToVec :
          Obelisk.Substrate.CliffordSign.Mask d → Obelisk.Substrate.CliffordWordAlgebra.WordSpace d)
        a ∈
      S)
  (hs :
    (Obelisk.Substrate.CliffordWordAlgebra.maskToVec :
          Obelisk.Substrate.CliffordSign.Mask d → Obelisk.Substrate.CliffordWordAlgebra.WordSpace d)
        s ∈
      Obelisk.Substrate.CliffordWordAlgebra.wordAnn S) :
  Obelisk.Substrate.CliffordSign.chi a s = 1
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.chi_eq_one_of_mem_wordAnn

/--
info: def Obelisk.Substrate.CliffordWordAlgebra.annihilatorLaw : {d : ℕ} →
  Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d → Obelisk.Substrate.CliffordSign.Law d :=
fun {d : ℕ} (S : Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d) =>
  {
    mass := fun (s : Obelisk.Substrate.CliffordSign.Mask d) =>
      if
          (Obelisk.Substrate.CliffordWordAlgebra.maskToVec :
                Obelisk.Substrate.CliffordSign.Mask d → Obelisk.Substrate.CliffordWordAlgebra.WordSpace d)
              s ∈
            Obelisk.Substrate.CliffordWordAlgebra.wordAnn S then
        (↑(2 ^ (d - Module.finrank (ZMod 2) ↥S)) : ℝ)⁻¹
      else 0,
    nonneg := ⋯, total := ⋯ }
-/
#guard_msgs in
#print Obelisk.Substrate.CliffordWordAlgebra.annihilatorLaw

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.moment_annihilatorLaw' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.moment_annihilatorLaw

/--
info: Obelisk.Substrate.CliffordWordAlgebra.moment_annihilatorLaw {d : ℕ}
  (S : Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d) (a : Obelisk.Substrate.CliffordSign.Mask d) :
  Obelisk.Substrate.CliffordSign.moment (Obelisk.Substrate.CliffordWordAlgebra.annihilatorLaw S).mass a =
    if
        (Obelisk.Substrate.CliffordWordAlgebra.maskToVec :
              Obelisk.Substrate.CliffordSign.Mask d → Obelisk.Substrate.CliffordWordAlgebra.WordSpace d)
            a ∈
          S then
      1
    else 0
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.moment_annihilatorLaw

/--
info: def Obelisk.Substrate.CliffordWordAlgebra.condExp.{u} : {d : ℕ} →
  {ι : Type u} →
    [inst : Fintype ι] →
      [inst_1 : DecidableEq ι] →
        Obelisk.Substrate.CliffordCarrier.BalancedData d ι →
          Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d → Obelisk.Substrate.CliffordSign.ChannelMap ι :=
fun {d : ℕ} {ι : Type u} [Fintype ι] [DecidableEq ι] (F : Obelisk.Substrate.CliffordCarrier.BalancedData d ι)
    (S : Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d) =>
  Obelisk.Substrate.CliffordSign.multiplier F F (Obelisk.Substrate.CliffordWordAlgebra.annihilatorLaw S)
-/
#guard_msgs in
#print Obelisk.Substrate.CliffordWordAlgebra.condExp

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.condExp_cptp' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.condExp_cptp

/--
info: Obelisk.Substrate.CliffordWordAlgebra.condExp_cptp.{u} {d : ℕ} {ι : Type u} [Fintype ι] [DecidableEq ι] [Nonempty ι]
  (F : Obelisk.Substrate.CliffordCarrier.BalancedData d ι) (hF : Obelisk.Substrate.CliffordSign.WordTraceless F)
  (S : Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d) :
  Obelisk.Substrate.CliffordSign.CPTP (Obelisk.Substrate.CliffordWordAlgebra.condExp F S)
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.condExp_cptp

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.condExp_word' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.condExp_word

/--
info: Obelisk.Substrate.CliffordWordAlgebra.condExp_word.{u} {d : ℕ} {ι : Type u} [Fintype ι] [DecidableEq ι] [Nonempty ι]
  (F : Obelisk.Substrate.CliffordCarrier.BalancedData d ι) (hF : Obelisk.Substrate.CliffordSign.WordTraceless F)
  (S : Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d) (a : Obelisk.Substrate.CliffordSign.Mask d) :
  (Obelisk.Substrate.CliffordWordAlgebra.condExp F S :
        Obelisk.Substrate.CliffordCarrier.Mat ι → Obelisk.Substrate.CliffordCarrier.Mat ι)
      (Obelisk.Substrate.CliffordSign.word (Obelisk.Substrate.CliffordSign.gen F) a) =
    if
        (Obelisk.Substrate.CliffordWordAlgebra.maskToVec :
              Obelisk.Substrate.CliffordSign.Mask d → Obelisk.Substrate.CliffordWordAlgebra.WordSpace d)
            a ∈
          S then
      Obelisk.Substrate.CliffordSign.word (Obelisk.Substrate.CliffordSign.gen F) a
    else 0
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.condExp_word

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.condExp_one' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.condExp_one

/--
info: Obelisk.Substrate.CliffordWordAlgebra.condExp_one.{u} {d : ℕ} {ι : Type u} [Fintype ι] [DecidableEq ι] [Nonempty ι]
  (F : Obelisk.Substrate.CliffordCarrier.BalancedData d ι) (hF : Obelisk.Substrate.CliffordSign.WordTraceless F)
  (S : Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d) :
  (Obelisk.Substrate.CliffordWordAlgebra.condExp F S :
        Obelisk.Substrate.CliffordCarrier.Mat ι → Obelisk.Substrate.CliffordCarrier.Mat ι)
      1 =
    1
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.condExp_one

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.condExp_mem' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.condExp_mem

/--
info: Obelisk.Substrate.CliffordWordAlgebra.condExp_mem.{u} {d : ℕ} {ι : Type u} [Fintype ι] [DecidableEq ι] [Nonempty ι]
  (F : Obelisk.Substrate.CliffordCarrier.BalancedData d ι) (S : Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d)
  (A : Obelisk.Substrate.CliffordCarrier.Mat ι) :
  (Obelisk.Substrate.CliffordWordAlgebra.condExp F S :
        Obelisk.Substrate.CliffordCarrier.Mat ι → Obelisk.Substrate.CliffordCarrier.Mat ι)
      A ∈
    Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra F S
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.condExp_mem

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.condExp_eq_self_of_mem' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.condExp_eq_self_of_mem

/--
info: Obelisk.Substrate.CliffordWordAlgebra.condExp_eq_self_of_mem.{u} {d : ℕ} {ι : Type u} [Fintype ι] [DecidableEq ι]
  [Nonempty ι] (F : Obelisk.Substrate.CliffordCarrier.BalancedData d ι)
  (hF : Obelisk.Substrate.CliffordSign.WordTraceless F) {S : Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d}
  {A : Obelisk.Substrate.CliffordCarrier.Mat ι} (hA : A ∈ Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra F S) :
  (Obelisk.Substrate.CliffordWordAlgebra.condExp F S :
        Obelisk.Substrate.CliffordCarrier.Mat ι → Obelisk.Substrate.CliffordCarrier.Mat ι)
      A =
    A
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.condExp_eq_self_of_mem

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.condExp_eq_self_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.condExp_eq_self_iff

/--
info: Obelisk.Substrate.CliffordWordAlgebra.condExp_eq_self_iff.{u} {d : ℕ} {ι : Type u} [Fintype ι] [DecidableEq ι]
  [Nonempty ι] (F : Obelisk.Substrate.CliffordCarrier.BalancedData d ι)
  (hF : Obelisk.Substrate.CliffordSign.WordTraceless F) (S : Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d)
  (A : Obelisk.Substrate.CliffordCarrier.Mat ι) :
  (Obelisk.Substrate.CliffordWordAlgebra.condExp F S :
          Obelisk.Substrate.CliffordCarrier.Mat ι → Obelisk.Substrate.CliffordCarrier.Mat ι)
        A =
      A ↔
    A ∈ Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra F S
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.condExp_eq_self_iff

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.condExp_comp' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.condExp_comp

/--
info: Obelisk.Substrate.CliffordWordAlgebra.condExp_comp.{u} {d : ℕ} {ι : Type u} [Fintype ι] [DecidableEq ι] [Nonempty ι]
  (F : Obelisk.Substrate.CliffordCarrier.BalancedData d ι) (hF : Obelisk.Substrate.CliffordSign.WordTraceless F)
  (S T : Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d) :
  Obelisk.Substrate.CliffordWordAlgebra.condExp F S ∘ₗ Obelisk.Substrate.CliffordWordAlgebra.condExp F T =
    Obelisk.Substrate.CliffordWordAlgebra.condExp F (S ⊓ T)
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.condExp_comp

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.condExp_comm' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.condExp_comm

/--
info: Obelisk.Substrate.CliffordWordAlgebra.condExp_comm.{u} {d : ℕ} {ι : Type u} [Fintype ι] [DecidableEq ι] [Nonempty ι]
  (F : Obelisk.Substrate.CliffordCarrier.BalancedData d ι) (hF : Obelisk.Substrate.CliffordSign.WordTraceless F)
  (S T : Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d) :
  Obelisk.Substrate.CliffordWordAlgebra.condExp F S ∘ₗ Obelisk.Substrate.CliffordWordAlgebra.condExp F T =
    Obelisk.Substrate.CliffordWordAlgebra.condExp F T ∘ₗ Obelisk.Substrate.CliffordWordAlgebra.condExp F S
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.condExp_comm

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.condExp_idem' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.condExp_idem

/--
info: Obelisk.Substrate.CliffordWordAlgebra.condExp_idem.{u} {d : ℕ} {ι : Type u} [Fintype ι] [DecidableEq ι] [Nonempty ι]
  (F : Obelisk.Substrate.CliffordCarrier.BalancedData d ι) (hF : Obelisk.Substrate.CliffordSign.WordTraceless F)
  (S : Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d) :
  Obelisk.Substrate.CliffordWordAlgebra.condExp F S ∘ₗ Obelisk.Substrate.CliffordWordAlgebra.condExp F S =
    Obelisk.Substrate.CliffordWordAlgebra.condExp F S
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.condExp_idem

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.condExp_tower_left' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.condExp_tower_left

/--
info: Obelisk.Substrate.CliffordWordAlgebra.condExp_tower_left.{u} {d : ℕ} {ι : Type u} [Fintype ι] [DecidableEq ι]
  [Nonempty ι] (F : Obelisk.Substrate.CliffordCarrier.BalancedData d ι)
  (hF : Obelisk.Substrate.CliffordSign.WordTraceless F) {S T : Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d}
  (hST : S ≤ T) :
  Obelisk.Substrate.CliffordWordAlgebra.condExp F S ∘ₗ Obelisk.Substrate.CliffordWordAlgebra.condExp F T =
    Obelisk.Substrate.CliffordWordAlgebra.condExp F S
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.condExp_tower_left

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.condExp_tower_right' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.condExp_tower_right

/--
info: Obelisk.Substrate.CliffordWordAlgebra.condExp_tower_right.{u} {d : ℕ} {ι : Type u} [Fintype ι] [DecidableEq ι]
  [Nonempty ι] (F : Obelisk.Substrate.CliffordCarrier.BalancedData d ι)
  (hF : Obelisk.Substrate.CliffordSign.WordTraceless F) {S T : Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d}
  (hST : S ≤ T) :
  Obelisk.Substrate.CliffordWordAlgebra.condExp F T ∘ₗ Obelisk.Substrate.CliffordWordAlgebra.condExp F S =
    Obelisk.Substrate.CliffordWordAlgebra.condExp F S
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.condExp_tower_right

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.condExp_selfAdjoint_trace' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.condExp_selfAdjoint_trace

/--
info: Obelisk.Substrate.CliffordWordAlgebra.condExp_selfAdjoint_trace.{u} {d : ℕ} {ι : Type u} [Fintype ι] [DecidableEq ι]
  [Nonempty ι] (F : Obelisk.Substrate.CliffordCarrier.BalancedData d ι)
  (S : Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d) (A B : Obelisk.Substrate.CliffordCarrier.Mat ι) :
  ((Obelisk.Substrate.CliffordWordAlgebra.condExp F S :
            Obelisk.Substrate.CliffordCarrier.Mat ι → Obelisk.Substrate.CliffordCarrier.Mat ι)
          A *
        B).trace =
    (A *
        (Obelisk.Substrate.CliffordWordAlgebra.condExp F S :
            Obelisk.Substrate.CliffordCarrier.Mat ι → Obelisk.Substrate.CliffordCarrier.Mat ι)
          B).trace
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.condExp_selfAdjoint_trace

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.condExp_trace_mul' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.condExp_trace_mul

/--
info: Obelisk.Substrate.CliffordWordAlgebra.condExp_trace_mul.{u} {d : ℕ} {ι : Type u} [Fintype ι] [DecidableEq ι]
  [Nonempty ι] (F : Obelisk.Substrate.CliffordCarrier.BalancedData d ι)
  (hF : Obelisk.Substrate.CliffordSign.WordTraceless F) (S : Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d)
  (A : Obelisk.Substrate.CliffordCarrier.Mat ι) {X : Obelisk.Substrate.CliffordCarrier.Mat ι}
  (hX : X ∈ Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra F S) :
  (X *
        (Obelisk.Substrate.CliffordWordAlgebra.condExp F S :
            Obelisk.Substrate.CliffordCarrier.Mat ι → Obelisk.Substrate.CliffordCarrier.Mat ι)
          A).trace =
    (X * A).trace
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.condExp_trace_mul

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.condExp_conjTranspose' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.condExp_conjTranspose

/--
info: Obelisk.Substrate.CliffordWordAlgebra.condExp_conjTranspose.{u} {d : ℕ} {ι : Type u} [Fintype ι] [DecidableEq ι]
  [Nonempty ι] (F : Obelisk.Substrate.CliffordCarrier.BalancedData d ι)
  (S : Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d) (A : Obelisk.Substrate.CliffordCarrier.Mat ι) :
  (Obelisk.Substrate.CliffordWordAlgebra.condExp F S :
        Obelisk.Substrate.CliffordCarrier.Mat ι → Obelisk.Substrate.CliffordCarrier.Mat ι)
      (Matrix.conjTranspose A) =
    Matrix.conjTranspose
      ((Obelisk.Substrate.CliffordWordAlgebra.condExp F S :
          Obelisk.Substrate.CliffordCarrier.Mat ι → Obelisk.Substrate.CliffordCarrier.Mat ι)
        A)
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.condExp_conjTranspose

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.condExp_mul_word_left' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.condExp_mul_word_left

/--
info: Obelisk.Substrate.CliffordWordAlgebra.condExp_mul_word_left.{u} {d : ℕ} {ι : Type u} [Fintype ι] [DecidableEq ι]
  [Nonempty ι] (F : Obelisk.Substrate.CliffordCarrier.BalancedData d ι)
  {S : Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d} {a : Obelisk.Substrate.CliffordSign.Mask d}
  (ha :
    (Obelisk.Substrate.CliffordWordAlgebra.maskToVec :
          Obelisk.Substrate.CliffordSign.Mask d → Obelisk.Substrate.CliffordWordAlgebra.WordSpace d)
        a ∈
      S)
  (A : Obelisk.Substrate.CliffordCarrier.Mat ι) :
  (Obelisk.Substrate.CliffordWordAlgebra.condExp F S :
        Obelisk.Substrate.CliffordCarrier.Mat ι → Obelisk.Substrate.CliffordCarrier.Mat ι)
      (Obelisk.Substrate.CliffordSign.word (Obelisk.Substrate.CliffordSign.gen F) a * A) =
    Obelisk.Substrate.CliffordSign.word (Obelisk.Substrate.CliffordSign.gen F) a *
      (Obelisk.Substrate.CliffordWordAlgebra.condExp F S :
          Obelisk.Substrate.CliffordCarrier.Mat ι → Obelisk.Substrate.CliffordCarrier.Mat ι)
        A
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.condExp_mul_word_left

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.condExp_mul_word_right' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.condExp_mul_word_right

/--
info: Obelisk.Substrate.CliffordWordAlgebra.condExp_mul_word_right.{u} {d : ℕ} {ι : Type u} [Fintype ι] [DecidableEq ι]
  [Nonempty ι] (F : Obelisk.Substrate.CliffordCarrier.BalancedData d ι)
  {S : Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d} {a : Obelisk.Substrate.CliffordSign.Mask d}
  (ha :
    (Obelisk.Substrate.CliffordWordAlgebra.maskToVec :
          Obelisk.Substrate.CliffordSign.Mask d → Obelisk.Substrate.CliffordWordAlgebra.WordSpace d)
        a ∈
      S)
  (A : Obelisk.Substrate.CliffordCarrier.Mat ι) :
  (Obelisk.Substrate.CliffordWordAlgebra.condExp F S :
        Obelisk.Substrate.CliffordCarrier.Mat ι → Obelisk.Substrate.CliffordCarrier.Mat ι)
      (A * Obelisk.Substrate.CliffordSign.word (Obelisk.Substrate.CliffordSign.gen F) a) =
    (Obelisk.Substrate.CliffordWordAlgebra.condExp F S :
          Obelisk.Substrate.CliffordCarrier.Mat ι → Obelisk.Substrate.CliffordCarrier.Mat ι)
        A *
      Obelisk.Substrate.CliffordSign.word (Obelisk.Substrate.CliffordSign.gen F) a
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.condExp_mul_word_right

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.condExp_bimodule' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.condExp_bimodule

/--
info: Obelisk.Substrate.CliffordWordAlgebra.condExp_bimodule.{u} {d : ℕ} {ι : Type u} [Fintype ι] [DecidableEq ι] [Nonempty ι]
  (F : Obelisk.Substrate.CliffordCarrier.BalancedData d ι) {S : Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d}
  {X Y : Obelisk.Substrate.CliffordCarrier.Mat ι} (hX : X ∈ Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra F S)
  (hY : Y ∈ Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra F S) (A : Obelisk.Substrate.CliffordCarrier.Mat ι) :
  (Obelisk.Substrate.CliffordWordAlgebra.condExp F S :
        Obelisk.Substrate.CliffordCarrier.Mat ι → Obelisk.Substrate.CliffordCarrier.Mat ι)
      (X * A * Y) =
    X *
        (Obelisk.Substrate.CliffordWordAlgebra.condExp F S :
            Obelisk.Substrate.CliffordCarrier.Mat ι → Obelisk.Substrate.CliffordCarrier.Mat ι)
          A *
      Y
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.condExp_bimodule
