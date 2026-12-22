import ObeliskV6.Analysis.Substrate.CliffordWordAlgebra

/-! # Guard entries for `ObeliskV6.Analysis.Substrate.CliffordWordAlgebra`. See `Guardrails.lean` for the rules. -/

set_option pp.funBinderTypes true
set_option pp.coercions.types true

/-! ## ObeliskV6.Analysis.Substrate.CliffordWordAlgebra — `ObeliskV6/Analysis/Substrate/CliffordWordAlgebra.lean` -/

/--
info: @[reducible] def Obelisk.Substrate.CliffordWordAlgebra.WordSpace : ℕ → Type :=
fun (d : ℕ) => Fin d → ZMod 2
-/
#guard_msgs in
#print Obelisk.Substrate.CliffordWordAlgebra.WordSpace

/--
info: @[reducible] def Obelisk.Substrate.CliffordWordAlgebra.WordSubspace : ℕ → Type :=
fun (d : ℕ) => Submodule (ZMod 2) (Obelisk.Substrate.CliffordWordAlgebra.WordSpace d)
-/
#guard_msgs in
#print Obelisk.Substrate.CliffordWordAlgebra.WordSubspace

/--
info: def Obelisk.Substrate.CliffordWordAlgebra.maskToVec : {d : ℕ} →
  Obelisk.Substrate.CliffordSign.Mask d ≃ Obelisk.Substrate.CliffordWordAlgebra.WordSpace d :=
fun {d : ℕ} =>
  { toFun := fun (a : Obelisk.Substrate.CliffordSign.Mask d) (i : Fin d) => if a i = true then 1 else 0,
    invFun := fun (v : Obelisk.Substrate.CliffordWordAlgebra.WordSpace d) (i : Fin d) => decide (v i = 1),
    left_inv := ⋯, right_inv := ⋯ }
-/
#guard_msgs in
#print Obelisk.Substrate.CliffordWordAlgebra.maskToVec

/--
info: @[reducible] def Obelisk.Substrate.CliffordWordAlgebra.vecToMask : {d : ℕ} →
  Obelisk.Substrate.CliffordWordAlgebra.WordSpace d ≃ Obelisk.Substrate.CliffordSign.Mask d :=
fun {d : ℕ} => Obelisk.Substrate.CliffordWordAlgebra.maskToVec.symm
-/
#guard_msgs in
#print Obelisk.Substrate.CliffordWordAlgebra.vecToMask

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.maskToVec_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.maskToVec_zero

/--
info: Obelisk.Substrate.CliffordWordAlgebra.maskToVec_zero (d : ℕ) :
  (Obelisk.Substrate.CliffordWordAlgebra.maskToVec :
        Obelisk.Substrate.CliffordSign.Mask d → Obelisk.Substrate.CliffordWordAlgebra.WordSpace d)
      (Obelisk.Substrate.CliffordSign.zeroMask d) =
    0
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.maskToVec_zero

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.maskToVec_xor' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.maskToVec_xor

/--
info: Obelisk.Substrate.CliffordWordAlgebra.maskToVec_xor {d : ℕ} (a b : Obelisk.Substrate.CliffordSign.Mask d) :
  (Obelisk.Substrate.CliffordWordAlgebra.maskToVec :
        Obelisk.Substrate.CliffordSign.Mask d → Obelisk.Substrate.CliffordWordAlgebra.WordSpace d)
      (Obelisk.Substrate.CliffordSign.xorMask a b) =
    (Obelisk.Substrate.CliffordWordAlgebra.maskToVec :
          Obelisk.Substrate.CliffordSign.Mask d → Obelisk.Substrate.CliffordWordAlgebra.WordSpace d)
        a +
      (Obelisk.Substrate.CliffordWordAlgebra.maskToVec :
          Obelisk.Substrate.CliffordSign.Mask d → Obelisk.Substrate.CliffordWordAlgebra.WordSpace d)
        b
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.maskToVec_xor

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.vecToMask_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.vecToMask_zero

/--
info: Obelisk.Substrate.CliffordWordAlgebra.vecToMask_zero (d : ℕ) :
  (Obelisk.Substrate.CliffordWordAlgebra.vecToMask :
        Obelisk.Substrate.CliffordWordAlgebra.WordSpace d → Obelisk.Substrate.CliffordSign.Mask d)
      0 =
    Obelisk.Substrate.CliffordSign.zeroMask d
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.vecToMask_zero

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.vecToMask_add' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.vecToMask_add

/--
info: Obelisk.Substrate.CliffordWordAlgebra.vecToMask_add {d : ℕ} (u v : Obelisk.Substrate.CliffordWordAlgebra.WordSpace d) :
  (Obelisk.Substrate.CliffordWordAlgebra.vecToMask :
        Obelisk.Substrate.CliffordWordAlgebra.WordSpace d → Obelisk.Substrate.CliffordSign.Mask d)
      (u + v) =
    Obelisk.Substrate.CliffordSign.xorMask
      ((Obelisk.Substrate.CliffordWordAlgebra.vecToMask :
          Obelisk.Substrate.CliffordWordAlgebra.WordSpace d → Obelisk.Substrate.CliffordSign.Mask d)
        u)
      ((Obelisk.Substrate.CliffordWordAlgebra.vecToMask :
          Obelisk.Substrate.CliffordWordAlgebra.WordSpace d → Obelisk.Substrate.CliffordSign.Mask d)
        v)
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.vecToMask_add

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.maskToVec_tail' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.maskToVec_tail

/--
info: Obelisk.Substrate.CliffordWordAlgebra.maskToVec_tail {d : ℕ} (a : Obelisk.Substrate.CliffordSign.Mask (d + 1)) :
  (Obelisk.Substrate.CliffordWordAlgebra.maskToVec :
        Obelisk.Substrate.CliffordSign.Mask d → Obelisk.Substrate.CliffordWordAlgebra.WordSpace d)
      (Fin.tail a) =
    Fin.tail
      ((Obelisk.Substrate.CliffordWordAlgebra.maskToVec :
          Obelisk.Substrate.CliffordSign.Mask (d + 1) → Obelisk.Substrate.CliffordWordAlgebra.WordSpace (d + 1))
        a)
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.maskToVec_tail

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.xorMask_comm' depends on axioms: [Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.xorMask_comm

/--
info: Obelisk.Substrate.CliffordWordAlgebra.xorMask_comm {d : ℕ} (a b : Obelisk.Substrate.CliffordSign.Mask d) :
  Obelisk.Substrate.CliffordSign.xorMask a b = Obelisk.Substrate.CliffordSign.xorMask b a
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.xorMask_comm

/--
info: def Obelisk.Substrate.CliffordWordAlgebra.popcount : {d : ℕ} → Obelisk.Substrate.CliffordSign.Mask d → ℕ :=
fun (x : ℕ) (x_1 : Obelisk.Substrate.CliffordSign.Mask x) =>
  Nat.brecOn (motive := fun (x : ℕ) => Obelisk.Substrate.CliffordSign.Mask x → ℕ) x
    Obelisk.Substrate.CliffordWordAlgebra.popcount._f x_1
-/
#guard_msgs in
#print Obelisk.Substrate.CliffordWordAlgebra.popcount

/--
info: def Obelisk.Substrate.CliffordWordAlgebra.crossCount : {d : ℕ} →
  Obelisk.Substrate.CliffordSign.Mask d → Obelisk.Substrate.CliffordSign.Mask d → ℕ :=
fun (x : ℕ) (x_1 x_2 : Obelisk.Substrate.CliffordSign.Mask x) =>
  Nat.brecOn (motive := fun (x : ℕ) =>
    Obelisk.Substrate.CliffordSign.Mask x → Obelisk.Substrate.CliffordSign.Mask x → ℕ) x
    Obelisk.Substrate.CliffordWordAlgebra.crossCount._f x_1 x_2
-/
#guard_msgs in
#print Obelisk.Substrate.CliffordWordAlgebra.crossCount

/--
info: def Obelisk.Substrate.CliffordWordAlgebra.revCount : {d : ℕ} → Obelisk.Substrate.CliffordSign.Mask d → ℕ :=
fun (x : ℕ) (x_1 : Obelisk.Substrate.CliffordSign.Mask x) =>
  Nat.brecOn (motive := fun (x : ℕ) => Obelisk.Substrate.CliffordSign.Mask x → ℕ) x
    Obelisk.Substrate.CliffordWordAlgebra.revCount._f x_1
-/
#guard_msgs in
#print Obelisk.Substrate.CliffordWordAlgebra.revCount

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.popcount_zero' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.popcount_zero

/--
info: Obelisk.Substrate.CliffordWordAlgebra.popcount_zero (d : ℕ) :
  Obelisk.Substrate.CliffordWordAlgebra.popcount (Obelisk.Substrate.CliffordSign.zeroMask d) = 0
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.popcount_zero

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.crossCount_zero_left' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.crossCount_zero_left

/--
info: Obelisk.Substrate.CliffordWordAlgebra.crossCount_zero_left {d : ℕ} (b : Obelisk.Substrate.CliffordSign.Mask d) :
  Obelisk.Substrate.CliffordWordAlgebra.crossCount (Obelisk.Substrate.CliffordSign.zeroMask d) b = 0
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.crossCount_zero_left

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.crossCount_zero_right' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.crossCount_zero_right

/--
info: Obelisk.Substrate.CliffordWordAlgebra.crossCount_zero_right {d : ℕ} (a : Obelisk.Substrate.CliffordSign.Mask d) :
  Obelisk.Substrate.CliffordWordAlgebra.crossCount a (Obelisk.Substrate.CliffordSign.zeroMask d) = 0
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.crossCount_zero_right

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.gen_anticomm_pair' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.gen_anticomm_pair

/--
info: Obelisk.Substrate.CliffordWordAlgebra.gen_anticomm_pair.{u} {d : ℕ} {ι : Type u} [Fintype ι] [DecidableEq ι]
  (F : Obelisk.Substrate.CliffordCarrier.BalancedData d ι) {i j : Fin d} (hij : i ≠ j) :
  Obelisk.Substrate.CliffordSign.gen F i * Obelisk.Substrate.CliffordSign.gen F j =
    -(Obelisk.Substrate.CliffordSign.gen F j * Obelisk.Substrate.CliffordSign.gen F i)
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.gen_anticomm_pair

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.word_mul_word' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.word_mul_word

/--
info: Obelisk.Substrate.CliffordWordAlgebra.word_mul_word.{u} {d : ℕ} {ι : Type u} [Fintype ι] [DecidableEq ι]
  (F : Obelisk.Substrate.CliffordCarrier.BalancedData d ι) (a b : Obelisk.Substrate.CliffordSign.Mask d) :
  Obelisk.Substrate.CliffordSign.word (Obelisk.Substrate.CliffordSign.gen F) a *
      Obelisk.Substrate.CliffordSign.word (Obelisk.Substrate.CliffordSign.gen F) b =
    (-1) ^ Obelisk.Substrate.CliffordWordAlgebra.crossCount a b •
      Obelisk.Substrate.CliffordSign.word (Obelisk.Substrate.CliffordSign.gen F)
        (Obelisk.Substrate.CliffordSign.xorMask a b)
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.word_mul_word

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.word_conjTranspose_eq' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.word_conjTranspose_eq

/--
info: Obelisk.Substrate.CliffordWordAlgebra.word_conjTranspose_eq.{u} {d : ℕ} {ι : Type u} [Fintype ι] [DecidableEq ι]
  (F : Obelisk.Substrate.CliffordCarrier.BalancedData d ι) (a : Obelisk.Substrate.CliffordSign.Mask d) :
  Matrix.conjTranspose (Obelisk.Substrate.CliffordSign.word (Obelisk.Substrate.CliffordSign.gen F) a) =
    (-1) ^ Obelisk.Substrate.CliffordWordAlgebra.revCount a •
      Obelisk.Substrate.CliffordSign.word (Obelisk.Substrate.CliffordSign.gen F) a
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.word_conjTranspose_eq

/--
info: def Obelisk.Substrate.CliffordWordAlgebra.commForm : (d : ℕ) →
  Obelisk.Substrate.CliffordWordAlgebra.WordSpace d →ₗ[ZMod 2]
    Obelisk.Substrate.CliffordWordAlgebra.WordSpace d →ₗ[ZMod 2] ZMod 2 :=
fun (d : ℕ) =>
  {
    toFun := fun (u : Obelisk.Substrate.CliffordWordAlgebra.WordSpace d) =>
      {
        toFun := fun (v : Obelisk.Substrate.CliffordWordAlgebra.WordSpace d) =>
          (∑ i : Fin d, u i) * ∑ j : Fin d, v j - ∑ i : Fin d, u i * v i,
        map_add' := ⋯, map_smul' := ⋯ },
    map_add' := ⋯, map_smul' := ⋯ }
-/
#guard_msgs in
#print Obelisk.Substrate.CliffordWordAlgebra.commForm

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.commForm_apply' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.commForm_apply

/--
info: Obelisk.Substrate.CliffordWordAlgebra.commForm_apply {d : ℕ} (u v : Obelisk.Substrate.CliffordWordAlgebra.WordSpace d) :
  ((Obelisk.Substrate.CliffordWordAlgebra.commForm d :
            Obelisk.Substrate.CliffordWordAlgebra.WordSpace d →
              Obelisk.Substrate.CliffordWordAlgebra.WordSpace d →ₗ[ZMod 2] ZMod 2)
          u :
        Obelisk.Substrate.CliffordWordAlgebra.WordSpace d → ZMod 2)
      v =
    (∑ i : Fin d, u i) * ∑ j : Fin d, v j - ∑ i : Fin d, u i * v i
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.commForm_apply

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.commForm_symm' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.commForm_symm

/--
info: Obelisk.Substrate.CliffordWordAlgebra.commForm_symm {d : ℕ} (u v : Obelisk.Substrate.CliffordWordAlgebra.WordSpace d) :
  ((Obelisk.Substrate.CliffordWordAlgebra.commForm d :
            Obelisk.Substrate.CliffordWordAlgebra.WordSpace d →
              Obelisk.Substrate.CliffordWordAlgebra.WordSpace d →ₗ[ZMod 2] ZMod 2)
          u :
        Obelisk.Substrate.CliffordWordAlgebra.WordSpace d → ZMod 2)
      v =
    ((Obelisk.Substrate.CliffordWordAlgebra.commForm d :
            Obelisk.Substrate.CliffordWordAlgebra.WordSpace d →
              Obelisk.Substrate.CliffordWordAlgebra.WordSpace d →ₗ[ZMod 2] ZMod 2)
          v :
        Obelisk.Substrate.CliffordWordAlgebra.WordSpace d → ZMod 2)
      u
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.commForm_symm

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.commForm_self' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.commForm_self

/--
info: Obelisk.Substrate.CliffordWordAlgebra.commForm_self {d : ℕ} (u : Obelisk.Substrate.CliffordWordAlgebra.WordSpace d) :
  ((Obelisk.Substrate.CliffordWordAlgebra.commForm d :
            Obelisk.Substrate.CliffordWordAlgebra.WordSpace d →
              Obelisk.Substrate.CliffordWordAlgebra.WordSpace d →ₗ[ZMod 2] ZMod 2)
          u :
        Obelisk.Substrate.CliffordWordAlgebra.WordSpace d → ZMod 2)
      u =
    0
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.commForm_self

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.crossCount_add_symm_mod2' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.crossCount_add_symm_mod2

/--
info: Obelisk.Substrate.CliffordWordAlgebra.crossCount_add_symm_mod2 {d : ℕ} (a b : Obelisk.Substrate.CliffordSign.Mask d) :
  (↑(Obelisk.Substrate.CliffordWordAlgebra.crossCount a b + Obelisk.Substrate.CliffordWordAlgebra.crossCount b a) :
      ZMod 2) =
    ((Obelisk.Substrate.CliffordWordAlgebra.commForm d :
            Obelisk.Substrate.CliffordWordAlgebra.WordSpace d →
              Obelisk.Substrate.CliffordWordAlgebra.WordSpace d →ₗ[ZMod 2] ZMod 2)
          ((Obelisk.Substrate.CliffordWordAlgebra.maskToVec :
              Obelisk.Substrate.CliffordSign.Mask d → Obelisk.Substrate.CliffordWordAlgebra.WordSpace d)
            a) :
        Obelisk.Substrate.CliffordWordAlgebra.WordSpace d → ZMod 2)
      ((Obelisk.Substrate.CliffordWordAlgebra.maskToVec :
          Obelisk.Substrate.CliffordSign.Mask d → Obelisk.Substrate.CliffordWordAlgebra.WordSpace d)
        b)
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.crossCount_add_symm_mod2

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.word_mul_comm_sign' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.word_mul_comm_sign

/--
info: Obelisk.Substrate.CliffordWordAlgebra.word_mul_comm_sign.{u} {d : ℕ} {ι : Type u} [Fintype ι] [DecidableEq ι]
  (F : Obelisk.Substrate.CliffordCarrier.BalancedData d ι) (a b : Obelisk.Substrate.CliffordSign.Mask d) :
  Obelisk.Substrate.CliffordSign.word (Obelisk.Substrate.CliffordSign.gen F) a *
      Obelisk.Substrate.CliffordSign.word (Obelisk.Substrate.CliffordSign.gen F) b =
    (-1) ^
        (((Obelisk.Substrate.CliffordWordAlgebra.commForm d :
                  Obelisk.Substrate.CliffordWordAlgebra.WordSpace d →
                    Obelisk.Substrate.CliffordWordAlgebra.WordSpace d →ₗ[ZMod 2] ZMod 2)
                ((Obelisk.Substrate.CliffordWordAlgebra.maskToVec :
                    Obelisk.Substrate.CliffordSign.Mask d → Obelisk.Substrate.CliffordWordAlgebra.WordSpace d)
                  a) :
              Obelisk.Substrate.CliffordWordAlgebra.WordSpace d → ZMod 2)
            ((Obelisk.Substrate.CliffordWordAlgebra.maskToVec :
                Obelisk.Substrate.CliffordSign.Mask d → Obelisk.Substrate.CliffordWordAlgebra.WordSpace d)
              b)).val •
      (Obelisk.Substrate.CliffordSign.word (Obelisk.Substrate.CliffordSign.gen F) b *
        Obelisk.Substrate.CliffordSign.word (Obelisk.Substrate.CliffordSign.gen F) a)
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.word_mul_comm_sign

/--
info: def Obelisk.Substrate.CliffordWordAlgebra.wordCoord.{u} : {d : ℕ} →
  {ι : Type u} →
    [inst : Fintype ι] →
      [inst_1 : DecidableEq ι] →
        Obelisk.Substrate.CliffordCarrier.BalancedData d ι →
          Obelisk.Substrate.CliffordCarrier.Mat ι → Obelisk.Substrate.CliffordSign.Mask d → ℂ :=
fun {d : ℕ} {ι : Type u} [Fintype ι] [DecidableEq ι] (F : Obelisk.Substrate.CliffordCarrier.BalancedData d ι)
    (A : Obelisk.Substrate.CliffordCarrier.Mat ι) (a : Obelisk.Substrate.CliffordSign.Mask d) =>
  (↑(Fintype.card ι) : ℂ)⁻¹ *
    (A * Matrix.conjTranspose (Obelisk.Substrate.CliffordSign.word (Obelisk.Substrate.CliffordSign.gen F) a)).trace
-/
#guard_msgs in
#print Obelisk.Substrate.CliffordWordAlgebra.wordCoord

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.wordCoord_word' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.wordCoord_word

/--
info: Obelisk.Substrate.CliffordWordAlgebra.wordCoord_word.{u} {d : ℕ} {ι : Type u} [Fintype ι] [DecidableEq ι] [Nonempty ι]
  (F : Obelisk.Substrate.CliffordCarrier.BalancedData d ι) (hF : Obelisk.Substrate.CliffordSign.WordTraceless F)
  (a b : Obelisk.Substrate.CliffordSign.Mask d) :
  Obelisk.Substrate.CliffordWordAlgebra.wordCoord F
      (Obelisk.Substrate.CliffordSign.word (Obelisk.Substrate.CliffordSign.gen F) a) b =
    if a = b then 1 else 0
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.wordCoord_word

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.word_linearIndependent' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.word_linearIndependent

/--
info: Obelisk.Substrate.CliffordWordAlgebra.word_linearIndependent.{u} {d : ℕ} {ι : Type u} [Fintype ι] [DecidableEq ι]
  [Nonempty ι] (F : Obelisk.Substrate.CliffordCarrier.BalancedData d ι)
  (hF : Obelisk.Substrate.CliffordSign.WordTraceless F) :
  LinearIndependent ℂ fun (a : Obelisk.Substrate.CliffordSign.Mask d) =>
    Obelisk.Substrate.CliffordSign.word (Obelisk.Substrate.CliffordSign.gen F) a
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.word_linearIndependent

/--
info: def Obelisk.Substrate.CliffordWordAlgebra.wordSet.{u} : {d : ℕ} →
  {ι : Type u} →
    [inst : Fintype ι] →
      [inst_1 : DecidableEq ι] →
        Obelisk.Substrate.CliffordCarrier.BalancedData d ι →
          Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d → Set (Obelisk.Substrate.CliffordCarrier.Mat ι) :=
fun {d : ℕ} {ι : Type u} [Fintype ι] [DecidableEq ι] (F : Obelisk.Substrate.CliffordCarrier.BalancedData d ι)
    (S : Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d) =>
  {A : Obelisk.Substrate.CliffordCarrier.Mat ι |
    ∃ (c : Obelisk.Substrate.CliffordSign.Mask d → ℂ),
      (∀ (a : Obelisk.Substrate.CliffordSign.Mask d),
          (Obelisk.Substrate.CliffordWordAlgebra.maskToVec :
                  Obelisk.Substrate.CliffordSign.Mask d → Obelisk.Substrate.CliffordWordAlgebra.WordSpace d)
                a ∉
              S →
            c a = 0) ∧
        A =
          ∑ a : Obelisk.Substrate.CliffordSign.Mask d,
            c a • Obelisk.Substrate.CliffordSign.word (Obelisk.Substrate.CliffordSign.gen F) a}
-/
#guard_msgs in
#print Obelisk.Substrate.CliffordWordAlgebra.wordSet

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.mem_wordSet_of_mem' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.mem_wordSet_of_mem

/--
info: Obelisk.Substrate.CliffordWordAlgebra.mem_wordSet_of_mem.{u} {d : ℕ} {ι : Type u} [Fintype ι] [DecidableEq ι]
  (F : Obelisk.Substrate.CliffordCarrier.BalancedData d ι) {S : Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d}
  {a : Obelisk.Substrate.CliffordSign.Mask d}
  (ha :
    (Obelisk.Substrate.CliffordWordAlgebra.maskToVec :
          Obelisk.Substrate.CliffordSign.Mask d → Obelisk.Substrate.CliffordWordAlgebra.WordSpace d)
        a ∈
      S) :
  Obelisk.Substrate.CliffordSign.word (Obelisk.Substrate.CliffordSign.gen F) a ∈
    Obelisk.Substrate.CliffordWordAlgebra.wordSet F S
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.mem_wordSet_of_mem

/--
info: def Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra.{u} : {d : ℕ} →
  {ι : Type u} →
    [inst : Fintype ι] →
      [inst_1 : DecidableEq ι] →
        Obelisk.Substrate.CliffordCarrier.BalancedData d ι →
          Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d →
            StarSubalgebra ℂ (Obelisk.Substrate.CliffordCarrier.Mat ι) :=
fun {d : ℕ} {ι : Type u} [Fintype ι] [DecidableEq ι] (F : Obelisk.Substrate.CliffordCarrier.BalancedData d ι)
    (S : Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d) =>
  { carrier := Obelisk.Substrate.CliffordWordAlgebra.wordSet F S, mul_mem' := ⋯, one_mem' := ⋯, add_mem' := ⋯,
    zero_mem' := ⋯, algebraMap_mem' := ⋯, star_mem' := ⋯ }
-/
#guard_msgs in
#print Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.word_mem_wordAlgebra' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.word_mem_wordAlgebra

/--
info: Obelisk.Substrate.CliffordWordAlgebra.word_mem_wordAlgebra.{u} {d : ℕ} {ι : Type u} [Fintype ι] [DecidableEq ι]
  (F : Obelisk.Substrate.CliffordCarrier.BalancedData d ι) {S : Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d}
  {a : Obelisk.Substrate.CliffordSign.Mask d}
  (ha :
    (Obelisk.Substrate.CliffordWordAlgebra.maskToVec :
          Obelisk.Substrate.CliffordSign.Mask d → Obelisk.Substrate.CliffordWordAlgebra.WordSpace d)
        a ∈
      S) :
  Obelisk.Substrate.CliffordSign.word (Obelisk.Substrate.CliffordSign.gen F) a ∈
    Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra F S
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.word_mem_wordAlgebra

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.mem_wordAlgebra_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.mem_wordAlgebra_iff

/--
info: Obelisk.Substrate.CliffordWordAlgebra.mem_wordAlgebra_iff.{u} {d : ℕ} {ι : Type u} [Fintype ι] [DecidableEq ι]
  (F : Obelisk.Substrate.CliffordCarrier.BalancedData d ι) (S : Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d)
  (A : Obelisk.Substrate.CliffordCarrier.Mat ι) :
  A ∈ Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra F S ↔
    ∃ (c : Obelisk.Substrate.CliffordSign.Mask d → ℂ),
      (∀ (a : Obelisk.Substrate.CliffordSign.Mask d),
          (Obelisk.Substrate.CliffordWordAlgebra.maskToVec :
                  Obelisk.Substrate.CliffordSign.Mask d → Obelisk.Substrate.CliffordWordAlgebra.WordSpace d)
                a ∉
              S →
            c a = 0) ∧
        A =
          ∑ a : Obelisk.Substrate.CliffordSign.Mask d,
            c a • Obelisk.Substrate.CliffordSign.word (Obelisk.Substrate.CliffordSign.gen F) a
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.mem_wordAlgebra_iff

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.wordCoord_eq_zero_of_mem_wordAlgebra' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.wordCoord_eq_zero_of_mem_wordAlgebra

/--
info: Obelisk.Substrate.CliffordWordAlgebra.wordCoord_eq_zero_of_mem_wordAlgebra.{u} {d : ℕ} {ι : Type u} [Fintype ι]
  [DecidableEq ι] [Nonempty ι] (F : Obelisk.Substrate.CliffordCarrier.BalancedData d ι)
  (hF : Obelisk.Substrate.CliffordSign.WordTraceless F) (S : Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d)
  {A : Obelisk.Substrate.CliffordCarrier.Mat ι} (hA : A ∈ Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra F S)
  {a : Obelisk.Substrate.CliffordSign.Mask d}
  (ha :
    (Obelisk.Substrate.CliffordWordAlgebra.maskToVec :
          Obelisk.Substrate.CliffordSign.Mask d → Obelisk.Substrate.CliffordWordAlgebra.WordSpace d)
        a ∉
      S) :
  Obelisk.Substrate.CliffordWordAlgebra.wordCoord F A a = 0
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.wordCoord_eq_zero_of_mem_wordAlgebra

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.sum_wordCoord_eq_of_mem' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.sum_wordCoord_eq_of_mem

/--
info: Obelisk.Substrate.CliffordWordAlgebra.sum_wordCoord_eq_of_mem.{u} {d : ℕ} {ι : Type u} [Fintype ι] [DecidableEq ι]
  [Nonempty ι] (F : Obelisk.Substrate.CliffordCarrier.BalancedData d ι)
  (hF : Obelisk.Substrate.CliffordSign.WordTraceless F) (S : Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d)
  {A : Obelisk.Substrate.CliffordCarrier.Mat ι} (hA : A ∈ Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra F S) :
  A =
    ∑ a : Obelisk.Substrate.CliffordSign.Mask d,
      Obelisk.Substrate.CliffordWordAlgebra.wordCoord F A a •
        Obelisk.Substrate.CliffordSign.word (Obelisk.Substrate.CliffordSign.gen F) a
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.sum_wordCoord_eq_of_mem

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.mem_wordAlgebra_iff_coords' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.mem_wordAlgebra_iff_coords

/--
info: Obelisk.Substrate.CliffordWordAlgebra.mem_wordAlgebra_iff_coords.{u} {d : ℕ} {ι : Type u} [Fintype ι] [DecidableEq ι]
  [Nonempty ι] (F : Obelisk.Substrate.CliffordCarrier.BalancedData d ι)
  (hF : Obelisk.Substrate.CliffordSign.WordTraceless F) (S : Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d)
  (A : Obelisk.Substrate.CliffordCarrier.Mat ι) :
  A ∈ Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra F S ↔
    (∀ (a : Obelisk.Substrate.CliffordSign.Mask d),
        (Obelisk.Substrate.CliffordWordAlgebra.maskToVec :
                Obelisk.Substrate.CliffordSign.Mask d → Obelisk.Substrate.CliffordWordAlgebra.WordSpace d)
              a ∉
            S →
          Obelisk.Substrate.CliffordWordAlgebra.wordCoord F A a = 0) ∧
      A =
        ∑ a : Obelisk.Substrate.CliffordSign.Mask d,
          Obelisk.Substrate.CliffordWordAlgebra.wordCoord F A a •
            Obelisk.Substrate.CliffordSign.word (Obelisk.Substrate.CliffordSign.gen F) a
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.mem_wordAlgebra_iff_coords

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra_toSubmodule_eq_span' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra_toSubmodule_eq_span

/--
info: Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra_toSubmodule_eq_span.{u} {d : ℕ} {ι : Type u} [Fintype ι]
  [DecidableEq ι] (F : Obelisk.Substrate.CliffordCarrier.BalancedData d ι)
  (S : Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d) :
  Submodule.restrictScalars ℂ
      ((Subalgebra.toSubmodule :
          Subalgebra ℂ (Obelisk.Substrate.CliffordCarrier.Mat ι) →
            Submodule ℂ (Obelisk.Substrate.CliffordCarrier.Mat ι))
        (Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra F S).toSubalgebra) =
    Submodule.span ℂ
      ((fun
            (a :
              { a : Obelisk.Substrate.CliffordSign.Mask d //
                (Obelisk.Substrate.CliffordWordAlgebra.maskToVec :
                      Obelisk.Substrate.CliffordSign.Mask d → Obelisk.Substrate.CliffordWordAlgebra.WordSpace d)
                    a ∈
                  S }) =>
          Obelisk.Substrate.CliffordSign.word (Obelisk.Substrate.CliffordSign.gen F)
            (↑a : Obelisk.Substrate.CliffordSign.Mask d)) ''
        Set.univ)
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra_toSubmodule_eq_span

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.card_wordSubspace' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.card_wordSubspace

/--
info: Obelisk.Substrate.CliffordWordAlgebra.card_wordSubspace {d : ℕ}
  (S : Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d) [Fintype ↥S] :
  Fintype.card ↥S = 2 ^ Module.finrank (ZMod 2) ↥S
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.card_wordSubspace

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.finrank_wordAlgebra' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.finrank_wordAlgebra

/--
info: Obelisk.Substrate.CliffordWordAlgebra.finrank_wordAlgebra.{u} {d : ℕ} {ι : Type u} [Fintype ι] [DecidableEq ι]
  [Nonempty ι] (F : Obelisk.Substrate.CliffordCarrier.BalancedData d ι)
  (hF : Obelisk.Substrate.CliffordSign.WordTraceless F) (S : Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d) :
  Module.finrank ℂ ↥(Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra F S) = 2 ^ Module.finrank (ZMod 2) ↥S
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.finrank_wordAlgebra

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra_mono' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra_mono

/--
info: Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra_mono.{u} {d : ℕ} {ι : Type u} [Fintype ι] [DecidableEq ι]
  (F : Obelisk.Substrate.CliffordCarrier.BalancedData d ι) {S T : Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d}
  (hST : S ≤ T) :
  Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra F S ≤ Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra F T
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra_mono

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra_le_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra_le_iff

/--
info: Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra_le_iff.{u} {d : ℕ} {ι : Type u} [Fintype ι] [DecidableEq ι]
  [Nonempty ι] (F : Obelisk.Substrate.CliffordCarrier.BalancedData d ι)
  (hF : Obelisk.Substrate.CliffordSign.WordTraceless F) {S T : Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d} :
  Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra F S ≤ Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra F T ↔ S ≤ T
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra_le_iff

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra_inf' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra_inf

/--
info: Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra_inf.{u} {d : ℕ} {ι : Type u} [Fintype ι] [DecidableEq ι] [Nonempty ι]
  (F : Obelisk.Substrate.CliffordCarrier.BalancedData d ι) (hF : Obelisk.Substrate.CliffordSign.WordTraceless F)
  (S T : Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d) :
  Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra F (S ⊓ T) =
    Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra F S ⊓ Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra F T
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra_inf

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra_sup' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra_sup

/--
info: Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra_sup.{u} {d : ℕ} {ι : Type u} [Fintype ι] [DecidableEq ι]
  (F : Obelisk.Substrate.CliffordCarrier.BalancedData d ι)
  (S T : Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d) :
  Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra F (S ⊔ T) =
    Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra F S ⊔ Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra F T
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra_sup

/--
info: def Obelisk.Substrate.CliffordWordAlgebra.wordRadical : {d : ℕ} →
  Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d → Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d :=
fun {d : ℕ} (S : Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d) =>
  {
    carrier :=
      {u : Obelisk.Substrate.CliffordWordAlgebra.WordSpace d |
        u ∈ S ∧
          ∀ v ∈ S,
            ((Obelisk.Substrate.CliffordWordAlgebra.commForm d :
                      Obelisk.Substrate.CliffordWordAlgebra.WordSpace d →
                        Obelisk.Substrate.CliffordWordAlgebra.WordSpace d →ₗ[ZMod 2] ZMod 2)
                    u :
                  Obelisk.Substrate.CliffordWordAlgebra.WordSpace d → ZMod 2)
                v =
              0},
    add_mem' := ⋯, zero_mem' := ⋯, smul_mem' := ⋯ }
-/
#guard_msgs in
#print Obelisk.Substrate.CliffordWordAlgebra.wordRadical

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.mem_wordRadical_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.mem_wordRadical_iff

/--
info: Obelisk.Substrate.CliffordWordAlgebra.mem_wordRadical_iff {d : ℕ}
  (S : Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d) (u : Obelisk.Substrate.CliffordWordAlgebra.WordSpace d) :
  u ∈ Obelisk.Substrate.CliffordWordAlgebra.wordRadical S ↔
    u ∈ S ∧
      ∀ v ∈ S,
        ((Obelisk.Substrate.CliffordWordAlgebra.commForm d :
                  Obelisk.Substrate.CliffordWordAlgebra.WordSpace d →
                    Obelisk.Substrate.CliffordWordAlgebra.WordSpace d →ₗ[ZMod 2] ZMod 2)
                u :
              Obelisk.Substrate.CliffordWordAlgebra.WordSpace d → ZMod 2)
            v =
          0
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.mem_wordRadical_iff

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.wordRadical_le' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.wordRadical_le

/--
info: Obelisk.Substrate.CliffordWordAlgebra.wordRadical_le {d : ℕ}
  (S : Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d) : Obelisk.Substrate.CliffordWordAlgebra.wordRadical S ≤ S
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.wordRadical_le

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.wordCoord_mul_word_right' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.wordCoord_mul_word_right

/--
info: Obelisk.Substrate.CliffordWordAlgebra.wordCoord_mul_word_right.{u} {d : ℕ} {ι : Type u} [Fintype ι] [DecidableEq ι]
  [Nonempty ι] (F : Obelisk.Substrate.CliffordCarrier.BalancedData d ι)
  (hF : Obelisk.Substrate.CliffordSign.WordTraceless F) (A : Obelisk.Substrate.CliffordCarrier.Mat ι)
  (hA : A ∈ Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra F ⊤) (a b : Obelisk.Substrate.CliffordSign.Mask d) :
  Obelisk.Substrate.CliffordWordAlgebra.wordCoord F
      (A * Obelisk.Substrate.CliffordSign.word (Obelisk.Substrate.CliffordSign.gen F) b)
      (Obelisk.Substrate.CliffordSign.xorMask a b) =
    (-1) ^ Obelisk.Substrate.CliffordWordAlgebra.crossCount a b * Obelisk.Substrate.CliffordWordAlgebra.wordCoord F A a
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.wordCoord_mul_word_right

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.wordCoord_word_mul_left' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.wordCoord_word_mul_left

/--
info: Obelisk.Substrate.CliffordWordAlgebra.wordCoord_word_mul_left.{u} {d : ℕ} {ι : Type u} [Fintype ι] [DecidableEq ι]
  [Nonempty ι] (F : Obelisk.Substrate.CliffordCarrier.BalancedData d ι)
  (hF : Obelisk.Substrate.CliffordSign.WordTraceless F) (A : Obelisk.Substrate.CliffordCarrier.Mat ι)
  (hA : A ∈ Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra F ⊤) (a b : Obelisk.Substrate.CliffordSign.Mask d) :
  Obelisk.Substrate.CliffordWordAlgebra.wordCoord F
      (Obelisk.Substrate.CliffordSign.word (Obelisk.Substrate.CliffordSign.gen F) b * A)
      (Obelisk.Substrate.CliffordSign.xorMask a b) =
    (-1) ^ Obelisk.Substrate.CliffordWordAlgebra.crossCount b a * Obelisk.Substrate.CliffordWordAlgebra.wordCoord F A a
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.wordCoord_word_mul_left

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.center_wordAlgebra' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.center_wordAlgebra

/--
info: Obelisk.Substrate.CliffordWordAlgebra.center_wordAlgebra.{u} {d : ℕ} {ι : Type u} [Fintype ι] [DecidableEq ι]
  [Nonempty ι] (F : Obelisk.Substrate.CliffordCarrier.BalancedData d ι)
  (hF : Obelisk.Substrate.CliffordSign.WordTraceless F) (S : Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d)
  {A : Obelisk.Substrate.CliffordCarrier.Mat ι} (hA : A ∈ Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra F S) :
  (∀ B ∈ Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra F S, A * B = B * A) ↔
    A ∈ Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra F (Obelisk.Substrate.CliffordWordAlgebra.wordRadical S)
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.center_wordAlgebra

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra_commutative_iff' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra_commutative_iff

/--
info: Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra_commutative_iff.{u} {d : ℕ} {ι : Type u} [Fintype ι] [DecidableEq ι]
  [Nonempty ι] (F : Obelisk.Substrate.CliffordCarrier.BalancedData d ι)
  (hF : Obelisk.Substrate.CliffordSign.WordTraceless F) (S : Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d) :
  (∀ A ∈ Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra F S,
      ∀ B ∈ Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra F S, A * B = B * A) ↔
    Obelisk.Substrate.CliffordWordAlgebra.wordRadical S = S
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra_commutative_iff

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra_factor_iff' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra_factor_iff

/--
info: Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra_factor_iff.{u} {d : ℕ} {ι : Type u} [Fintype ι] [DecidableEq ι]
  [Nonempty ι] (F : Obelisk.Substrate.CliffordCarrier.BalancedData d ι)
  (hF : Obelisk.Substrate.CliffordSign.WordTraceless F) (S : Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d) :
  (∀ A ∈ Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra F S,
      (∀ B ∈ Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra F S, A * B = B * A) →
        A ∈ Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra F ⊥) ↔
    Obelisk.Substrate.CliffordWordAlgebra.wordRadical S = ⊥
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra_factor_iff

/--
info: def Obelisk.Substrate.CliffordWordAlgebra.quantumDim : {d : ℕ} →
  Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d → ℕ :=
fun {d : ℕ} (S : Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d) =>
  Module.finrank (ZMod 2) ↥S - Module.finrank (ZMod 2) ↥(Obelisk.Substrate.CliffordWordAlgebra.wordRadical S)
-/
#guard_msgs in
#print Obelisk.Substrate.CliffordWordAlgebra.quantumDim

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.even_quantumDim' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.even_quantumDim

/--
info: Obelisk.Substrate.CliffordWordAlgebra.even_quantumDim {d : ℕ}
  (S : Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d) : Even (Obelisk.Substrate.CliffordWordAlgebra.quantumDim S)
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.even_quantumDim

/--
info: 'Obelisk.Substrate.CliffordWordAlgebra.quantumDim_mono' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.CliffordWordAlgebra.quantumDim_mono

/--
info: Obelisk.Substrate.CliffordWordAlgebra.quantumDim_mono {d : ℕ}
  {S T : Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d} (hST : S ≤ T) :
  Obelisk.Substrate.CliffordWordAlgebra.quantumDim S ≤ Obelisk.Substrate.CliffordWordAlgebra.quantumDim T
-/
#guard_msgs in
#check Obelisk.Substrate.CliffordWordAlgebra.quantumDim_mono
