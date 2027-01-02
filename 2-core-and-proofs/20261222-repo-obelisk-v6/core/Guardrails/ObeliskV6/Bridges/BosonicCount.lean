import ObeliskV6.Bridges.BosonicCount

/-! # Guard entries for `ObeliskV6.Bridges.BosonicCount`. See `Guardrails.lean` for the rules. -/

set_option pp.funBinderTypes true
set_option pp.coercions.types true

/-! ## ObeliskV6.Bridges.BosonicCount — `core/ObeliskV6/Bridges/BosonicCount.lean` -/

/--
info: def ObeliskV6.Bridges.BosonicCount.q1 : Nat → Bool :=
fun (v : Nat) => v.testBit 0 && v.testBit 1
-/
#guard_msgs in
#print ObeliskV6.Bridges.BosonicCount.q1

/--
info: def ObeliskV6.Bridges.BosonicCount.qf : Nat → Nat → Bool :=
fun (x x_1 : Nat) => Nat.brecOn (motive := fun (x : Nat) => Nat → Bool) x ObeliskV6.Bridges.BosonicCount.qf._f x_1
-/
#guard_msgs in
#print ObeliskV6.Bridges.BosonicCount.qf

/--
info: 'ObeliskV6.Bridges.BosonicCount.q1_xor' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.BosonicCount.q1_xor

/--
info: ObeliskV6.Bridges.BosonicCount.q1_xor (v w : Nat) :
  ObeliskV6.Bridges.BosonicCount.q1 (v ^^^ w) =
    (ObeliskV6.Bridges.BosonicCount.q1 v ^^ ObeliskV6.Bridges.BosonicCount.q1 w ^^
      ObeliskV6.Bridges.LagrangianCount.om1 v w)
-/
#guard_msgs in
#check ObeliskV6.Bridges.BosonicCount.q1_xor

/--
info: 'ObeliskV6.Bridges.BosonicCount.qf_xor' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.BosonicCount.qf_xor

/--
info: ObeliskV6.Bridges.BosonicCount.qf_xor (n v w : Nat) :
  ObeliskV6.Bridges.BosonicCount.qf n (v ^^^ w) =
    (ObeliskV6.Bridges.BosonicCount.qf n v ^^ ObeliskV6.Bridges.BosonicCount.qf n w ^^
      ObeliskV6.Bridges.LagrangianCount.om n v w)
-/
#guard_msgs in
#check ObeliskV6.Bridges.BosonicCount.qf_xor

/--
info: 'ObeliskV6.Bridges.BosonicCount.qf_zero' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.BosonicCount.qf_zero

/--
info: ObeliskV6.Bridges.BosonicCount.qf_zero (n : Nat) : ObeliskV6.Bridges.BosonicCount.qf n 0 = false
-/
#guard_msgs in
#check ObeliskV6.Bridges.BosonicCount.qf_zero

/--
info: 'ObeliskV6.Bridges.BosonicCount.qf_four' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.BosonicCount.qf_four

/--
info: ObeliskV6.Bridges.BosonicCount.qf_four (n x p : Nat) (hp : p < 4) :
  ObeliskV6.Bridges.BosonicCount.qf (n + 1) (4 * x + p) =
    (ObeliskV6.Bridges.BosonicCount.q1 p ^^ ObeliskV6.Bridges.BosonicCount.qf n x)
-/
#guard_msgs in
#check ObeliskV6.Bridges.BosonicCount.qf_four

/--
info: def ObeliskV6.Bridges.BosonicCount.IsBos : Nat → List Bool → Prop :=
fun (n : Nat) (l : List Bool) =>
  ObeliskV6.Bridges.LagrangianCount.IsLag n l ∧
    ∀ (v : Nat),
      v < 4 ^ n → ObeliskV6.Bridges.LagrangianCount.mem l v = true → ObeliskV6.Bridges.BosonicCount.qf n v = false
-/
#guard_msgs in
#print ObeliskV6.Bridges.BosonicCount.IsBos

/--
info: structure ObeliskV6.Bridges.BosonicCount.OSymp (n : Nat) : Type
number of parameters: 1
parents:
  ObeliskV6.Bridges.BosonicCount.OSymp.toSymp : ObeliskV6.Bridges.LagrangianCount.Symp n
fields:
  ObeliskV6.Bridges.LagrangianCount.Symp.f : Nat → Nat
  ObeliskV6.Bridges.LagrangianCount.Symp.g : Nat → Nat
  ObeliskV6.Bridges.LagrangianCount.Symp.f_lt : ∀ (v : Nat), v < 4 ^ n → self.f v < 4 ^ n
  ObeliskV6.Bridges.LagrangianCount.Symp.g_lt : ∀ (v : Nat), v < 4 ^ n → self.g v < 4 ^ n
  ObeliskV6.Bridges.LagrangianCount.Symp.gf : ∀ (v : Nat), v < 4 ^ n → self.g (self.f v) = v
  ObeliskV6.Bridges.LagrangianCount.Symp.fg : ∀ (v : Nat), v < 4 ^ n → self.f (self.g v) = v
  ObeliskV6.Bridges.LagrangianCount.Symp.om_f : ∀ (v w : Nat),
      v < 4 ^ n →
        w < 4 ^ n →
          ObeliskV6.Bridges.LagrangianCount.om n (self.f v) (self.f w) = ObeliskV6.Bridges.LagrangianCount.om n v w
  ObeliskV6.Bridges.BosonicCount.OSymp.qf_f : ∀ (v : Nat),
      v < 4 ^ n → ObeliskV6.Bridges.BosonicCount.qf n (self.f v) = ObeliskV6.Bridges.BosonicCount.qf n v
constructor:
  ObeliskV6.Bridges.BosonicCount.OSymp.mk {n : Nat} (toSymp : ObeliskV6.Bridges.LagrangianCount.Symp n)
    (qf_f :
      ∀ (v : Nat),
        v < 4 ^ n → ObeliskV6.Bridges.BosonicCount.qf n (toSymp.f v) = ObeliskV6.Bridges.BosonicCount.qf n v) :
    ObeliskV6.Bridges.BosonicCount.OSymp n
field notation resolution order:
  ObeliskV6.Bridges.BosonicCount.OSymp, ObeliskV6.Bridges.LagrangianCount.Symp
-/
#guard_msgs in
#print ObeliskV6.Bridges.BosonicCount.OSymp

/--
info: 'ObeliskV6.Bridges.BosonicCount.OSymp.qf_g' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.BosonicCount.OSymp.qf_g

/--
info: ObeliskV6.Bridges.BosonicCount.OSymp.qf_g {n : Nat} (σ : ObeliskV6.Bridges.BosonicCount.OSymp n) (v : Nat)
  (hv : v < 4 ^ n) : ObeliskV6.Bridges.BosonicCount.qf n (σ.g v) = ObeliskV6.Bridges.BosonicCount.qf n v
-/
#guard_msgs in
#check ObeliskV6.Bridges.BosonicCount.OSymp.qf_g

/--
info: def ObeliskV6.Bridges.BosonicCount.OSymp.comp : {n : Nat} →
  ObeliskV6.Bridges.BosonicCount.OSymp n →
    ObeliskV6.Bridges.BosonicCount.OSymp n → ObeliskV6.Bridges.BosonicCount.OSymp n :=
fun {n : Nat} (σ τ : ObeliskV6.Bridges.BosonicCount.OSymp n) =>
  let __Symp := σ.comp τ.toSymp;
  { toSymp := __Symp, qf_f := ⋯ }
-/
#guard_msgs in
#print ObeliskV6.Bridges.BosonicCount.OSymp.comp

/--
info: def ObeliskV6.Bridges.BosonicCount.OSymp.id : (n : Nat) → ObeliskV6.Bridges.BosonicCount.OSymp n :=
fun (n : Nat) =>
  let __Symp := ObeliskV6.Bridges.LagrangianCount.Symp.id n;
  { toSymp := __Symp, qf_f := ⋯ }
-/
#guard_msgs in
#print ObeliskV6.Bridges.BosonicCount.OSymp.id

/--
info: def ObeliskV6.Bridges.BosonicCount.OSymp.inv : {n : Nat} →
  ObeliskV6.Bridges.BosonicCount.OSymp n → ObeliskV6.Bridges.BosonicCount.OSymp n :=
fun {n : Nat} (σ : ObeliskV6.Bridges.BosonicCount.OSymp n) =>
  let __Symp := σ.inv;
  { toSymp := __Symp, qf_f := ⋯ }
-/
#guard_msgs in
#print ObeliskV6.Bridges.BosonicCount.OSymp.inv

/--
info: 'ObeliskV6.Bridges.BosonicCount.tv_qf' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.BosonicCount.tv_qf

/--
info: ObeliskV6.Bridges.BosonicCount.tv_qf (n u x : Nat) (hu : ObeliskV6.Bridges.BosonicCount.qf n u = true) :
  ObeliskV6.Bridges.BosonicCount.qf n (ObeliskV6.Bridges.LagrangianCount.tv n u x) =
    ObeliskV6.Bridges.BosonicCount.qf n x
-/
#guard_msgs in
#check ObeliskV6.Bridges.BosonicCount.tv_qf

/--
info: def ObeliskV6.Bridges.BosonicCount.tvO : (n u : Nat) →
  u < 4 ^ n → ObeliskV6.Bridges.BosonicCount.qf n u = true → ObeliskV6.Bridges.BosonicCount.OSymp n :=
fun (n u : Nat) (hu : u < 4 ^ n) (hq : ObeliskV6.Bridges.BosonicCount.qf n u = true) =>
  let __Symp := ObeliskV6.Bridges.LagrangianCount.tvS n u hu;
  { toSymp := __Symp, qf_f := ⋯ }
-/
#guard_msgs in
#print ObeliskV6.Bridges.BosonicCount.tvO

/--
info: 'ObeliskV6.Bridges.BosonicCount.act_bos' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.BosonicCount.act_bos

/--
info: ObeliskV6.Bridges.BosonicCount.act_bos {n : Nat} (σ : ObeliskV6.Bridges.BosonicCount.OSymp n) (l : List Bool)
  (h : ObeliskV6.Bridges.BosonicCount.IsBos n l) :
  ObeliskV6.Bridges.BosonicCount.IsBos n (ObeliskV6.Bridges.LagrangianCount.act σ.toSymp l)
-/
#guard_msgs in
#check ObeliskV6.Bridges.BosonicCount.act_bos

/--
info: 'ObeliskV6.Bridges.BosonicCount.transitive_bos' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.BosonicCount.transitive_bos

/--
info: ObeliskV6.Bridges.BosonicCount.transitive_bos (n v : Nat) (hv : v < 4 ^ (n + 1)) (h0 : v ≠ 0)
  (hq : ObeliskV6.Bridges.BosonicCount.qf (n + 1) v = false) :
  ∃ (σ : ObeliskV6.Bridges.BosonicCount.OSymp (n + 1)), σ.f v = 1
-/
#guard_msgs in
#check ObeliskV6.Bridges.BosonicCount.transitive_bos

/--
info: 'ObeliskV6.Bridges.BosonicCount.lift_bos' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.BosonicCount.lift_bos

/--
info: ObeliskV6.Bridges.BosonicCount.lift_bos (n : Nat) (l : List Bool) (h : ObeliskV6.Bridges.BosonicCount.IsBos n l) :
  ObeliskV6.Bridges.BosonicCount.IsBos (n + 1) (ObeliskV6.Bridges.LagrangianCount.lift n l) ∧
    ObeliskV6.Bridges.LagrangianCount.mem (ObeliskV6.Bridges.LagrangianCount.lift n l) 1 = true
-/
#guard_msgs in
#check ObeliskV6.Bridges.BosonicCount.lift_bos

/--
info: 'ObeliskV6.Bridges.BosonicCount.down_bos' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.BosonicCount.down_bos

/--
info: ObeliskV6.Bridges.BosonicCount.down_bos (n : Nat) (l : List Bool) (h : ObeliskV6.Bridges.BosonicCount.IsBos (n + 1) l)
  (h1 : ObeliskV6.Bridges.LagrangianCount.mem l 1 = true) :
  ObeliskV6.Bridges.BosonicCount.IsBos n (ObeliskV6.Bridges.LagrangianCount.down n l)
-/
#guard_msgs in
#check ObeliskV6.Bridges.BosonicCount.down_bos

/--
info: def ObeliskV6.Bridges.BosonicCount.bosCount : Nat → Nat :=
fun (n : Nat) =>
  List.countP (fun (l : List Bool) => decide (ObeliskV6.Bridges.BosonicCount.IsBos n l))
    (ObeliskV6.Bridges.LagrangianCount.allBits (4 ^ n))
-/
#guard_msgs in
#print ObeliskV6.Bridges.BosonicCount.bosCount

/--
info: 'ObeliskV6.Bridges.BosonicCount.count_one_bos' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.BosonicCount.count_one_bos

/--
info: ObeliskV6.Bridges.BosonicCount.count_one_bos (n : Nat) :
  List.countP
      (fun (l : List Bool) =>
        decide (ObeliskV6.Bridges.BosonicCount.IsBos (n + 1) l) && ObeliskV6.Bridges.LagrangianCount.mem l 1)
      (ObeliskV6.Bridges.LagrangianCount.allBits (4 ^ (n + 1))) =
    ObeliskV6.Bridges.BosonicCount.bosCount n
-/
#guard_msgs in
#check ObeliskV6.Bridges.BosonicCount.count_one_bos

/--
info: 'ObeliskV6.Bridges.BosonicCount.count_word_bos' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.BosonicCount.count_word_bos

/--
info: ObeliskV6.Bridges.BosonicCount.count_word_bos (n v : Nat) (hv : v < 4 ^ (n + 1)) (hv0 : v ≠ 0)
  (hq : ObeliskV6.Bridges.BosonicCount.qf (n + 1) v = false) :
  List.countP
      (fun (l : List Bool) =>
        decide (ObeliskV6.Bridges.BosonicCount.IsBos (n + 1) l) && ObeliskV6.Bridges.LagrangianCount.mem l v)
      (ObeliskV6.Bridges.LagrangianCount.allBits (4 ^ (n + 1))) =
    ObeliskV6.Bridges.BosonicCount.bosCount n
-/
#guard_msgs in
#check ObeliskV6.Bridges.BosonicCount.count_word_bos

/--
info: 'ObeliskV6.Bridges.BosonicCount.count_word_nonsingular' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.BosonicCount.count_word_nonsingular

/--
info: ObeliskV6.Bridges.BosonicCount.count_word_nonsingular (n v : Nat) (hv : v < 4 ^ n)
  (hq : ObeliskV6.Bridges.BosonicCount.qf n v = true) :
  List.countP
      (fun (l : List Bool) =>
        decide (ObeliskV6.Bridges.BosonicCount.IsBos n l) && ObeliskV6.Bridges.LagrangianCount.mem l v)
      (ObeliskV6.Bridges.LagrangianCount.allBits (4 ^ n)) =
    0
-/
#guard_msgs in
#check ObeliskV6.Bridges.BosonicCount.count_word_nonsingular

/--
info: def ObeliskV6.Bridges.BosonicCount.singCount : Nat → Nat :=
fun (n : Nat) => ObeliskV6.Bridges.LagrangianCount.cntR (4 ^ n) fun (v : Nat) => !ObeliskV6.Bridges.BosonicCount.qf n v
-/
#guard_msgs in
#print ObeliskV6.Bridges.BosonicCount.singCount

/--
info: 'ObeliskV6.Bridges.BosonicCount.cntR_not' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.BosonicCount.cntR_not

/--
info: ObeliskV6.Bridges.BosonicCount.cntR_not (M : Nat) (p : Nat → Bool) :
  (ObeliskV6.Bridges.LagrangianCount.cntR M p + ObeliskV6.Bridges.LagrangianCount.cntR M fun (v : Nat) => !p v) = M
-/
#guard_msgs in
#check ObeliskV6.Bridges.BosonicCount.cntR_not

/--
info: 'ObeliskV6.Bridges.BosonicCount.singular_succ' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.BosonicCount.singular_succ

/--
info: ObeliskV6.Bridges.BosonicCount.singular_succ (n : Nat) :
  ObeliskV6.Bridges.BosonicCount.singCount (n + 1) = 2 * ObeliskV6.Bridges.BosonicCount.singCount n + 4 ^ n
-/
#guard_msgs in
#check ObeliskV6.Bridges.BosonicCount.singular_succ

/--
info: 'ObeliskV6.Bridges.BosonicCount.singular_count' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.BosonicCount.singular_count

/--
info: ObeliskV6.Bridges.BosonicCount.singular_count (n : Nat) : 2 * ObeliskV6.Bridges.BosonicCount.singCount n = 4 ^ n + 2 ^ n
-/
#guard_msgs in
#check ObeliskV6.Bridges.BosonicCount.singular_count

/--
info: 'ObeliskV6.Bridges.BosonicCount.bos_count_succ' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.BosonicCount.bos_count_succ

/--
info: ObeliskV6.Bridges.BosonicCount.bos_count_succ (n : Nat) :
  ObeliskV6.Bridges.BosonicCount.bosCount (n + 1) = (2 ^ n + 1) * ObeliskV6.Bridges.BosonicCount.bosCount n
-/
#guard_msgs in
#check ObeliskV6.Bridges.BosonicCount.bos_count_succ

/--
info: 'ObeliskV6.Bridges.BosonicCount.bos_count_zero' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.BosonicCount.bos_count_zero

/--
info: ObeliskV6.Bridges.BosonicCount.bos_count_zero : ObeliskV6.Bridges.BosonicCount.bosCount 0 = 1
-/
#guard_msgs in
#check ObeliskV6.Bridges.BosonicCount.bos_count_zero

/--
info: def ObeliskV6.Bridges.BosonicCount.bosTerm : Nat → Nat :=
fun (x : Nat) => Nat.brecOn x ObeliskV6.Bridges.BosonicCount.bosTerm._f
-/
#guard_msgs in
#print ObeliskV6.Bridges.BosonicCount.bosTerm

/--
info: 'ObeliskV6.Bridges.BosonicCount.bos_count' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.BosonicCount.bos_count

/--
info: ObeliskV6.Bridges.BosonicCount.bos_count (n : Nat) :
  ObeliskV6.Bridges.BosonicCount.bosCount n = ObeliskV6.Bridges.BosonicCount.bosTerm n
-/
#guard_msgs in
#check ObeliskV6.Bridges.BosonicCount.bos_count

/--
info: 'ObeliskV6.Bridges.BosonicCount.fermionic_count' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.BosonicCount.fermionic_count

/--
info: ObeliskV6.Bridges.BosonicCount.fermionic_count (n : Nat) :
  List.countP
      (fun (l : List Bool) =>
        decide (ObeliskV6.Bridges.LagrangianCount.IsLag n l) && !decide (ObeliskV6.Bridges.BosonicCount.IsBos n l))
      (ObeliskV6.Bridges.LagrangianCount.allBits (4 ^ n)) =
    ObeliskV6.Bridges.LagrangianCount.prodTerm n - ObeliskV6.Bridges.BosonicCount.bosTerm n
-/
#guard_msgs in
#check ObeliskV6.Bridges.BosonicCount.fermionic_count

/--
info: 'ObeliskV6.Bridges.BosonicCount.small_bos' does not depend on any axioms
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.BosonicCount.small_bos

/--
info: ObeliskV6.Bridges.BosonicCount.small_bos :
  ObeliskV6.Bridges.BosonicCount.bosTerm 1 = 2 ∧
    ObeliskV6.Bridges.BosonicCount.bosTerm 2 = 6 ∧
      ObeliskV6.Bridges.BosonicCount.bosTerm 3 = 30 ∧
        ObeliskV6.Bridges.LagrangianCount.prodTerm 1 - ObeliskV6.Bridges.BosonicCount.bosTerm 1 = 1 ∧
          ObeliskV6.Bridges.LagrangianCount.prodTerm 2 - ObeliskV6.Bridges.BosonicCount.bosTerm 2 = 9 ∧
            ObeliskV6.Bridges.LagrangianCount.prodTerm 3 - ObeliskV6.Bridges.BosonicCount.bosTerm 3 = 105
-/
#guard_msgs in
#check ObeliskV6.Bridges.BosonicCount.small_bos

/--
info: 'ObeliskV6.Bridges.BosonicCount.bosonic_count_witness' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.BosonicCount.bosonic_count_witness

/--
info: ObeliskV6.Bridges.BosonicCount.bosonic_count_witness : ObeliskV6.Bridges.BosonicCount.bosCount 1 = 2
-/
#guard_msgs in
#check ObeliskV6.Bridges.BosonicCount.bosonic_count_witness
