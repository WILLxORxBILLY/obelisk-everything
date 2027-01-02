import ObeliskV6.Bridges.PortQuartic

/-! # Guard entries for `ObeliskV6.Bridges.PortQuartic`. See `Guardrails.lean` for the rules. -/

set_option pp.funBinderTypes true
set_option pp.coercions.types true

/-! ## ObeliskV6.Bridges.PortQuartic — `core/ObeliskV6/Bridges/PortQuartic.lean` -/

/--
info: structure ObeliskV6.Bridges.PortQuartic.Quartic : Type
number of parameters: 0
fields:
  ObeliskV6.Bridges.PortQuartic.Quartic.a0 : Rat
  ObeliskV6.Bridges.PortQuartic.Quartic.a1 : Rat
  ObeliskV6.Bridges.PortQuartic.Quartic.a2 : Rat
  ObeliskV6.Bridges.PortQuartic.Quartic.a3 : Rat
  ObeliskV6.Bridges.PortQuartic.Quartic.a4 : Rat
constructor:
  ObeliskV6.Bridges.PortQuartic.Quartic.mk (a0 a1 a2 a3 a4 : Rat) : ObeliskV6.Bridges.PortQuartic.Quartic
-/
#guard_msgs in
#print ObeliskV6.Bridges.PortQuartic.Quartic

/--
info: def ObeliskV6.Bridges.PortQuartic.Quartic.val : ObeliskV6.Bridges.PortQuartic.Quartic → Rat → Rat → Rat :=
fun (Q : ObeliskV6.Bridges.PortQuartic.Quartic) (x y : Rat) =>
  Q.a0 * x ^ 4 + 4 * Q.a1 * x ^ 3 * y + 6 * Q.a2 * x ^ 2 * y ^ 2 + 4 * Q.a3 * x * y ^ 3 + Q.a4 * y ^ 4
-/
#guard_msgs in
#print ObeliskV6.Bridges.PortQuartic.Quartic.val

/--
info: def ObeliskV6.Bridges.PortQuartic.Quartic.I : ObeliskV6.Bridges.PortQuartic.Quartic → Rat :=
fun (Q : ObeliskV6.Bridges.PortQuartic.Quartic) => Q.a0 * Q.a4 - 4 * Q.a1 * Q.a3 + 3 * Q.a2 ^ 2
-/
#guard_msgs in
#print ObeliskV6.Bridges.PortQuartic.Quartic.I

/--
info: def ObeliskV6.Bridges.PortQuartic.Quartic.J : ObeliskV6.Bridges.PortQuartic.Quartic → Rat :=
fun (Q : ObeliskV6.Bridges.PortQuartic.Quartic) =>
  Q.a0 * (Q.a2 * Q.a4 - Q.a3 ^ 2) - Q.a1 * (Q.a1 * Q.a4 - Q.a3 * Q.a2) + Q.a2 * (Q.a1 * Q.a3 - Q.a2 ^ 2)
-/
#guard_msgs in
#print ObeliskV6.Bridges.PortQuartic.Quartic.J

/--
info: def ObeliskV6.Bridges.PortQuartic.Quartic.disc : ObeliskV6.Bridges.PortQuartic.Quartic → Rat :=
fun (Q : ObeliskV6.Bridges.PortQuartic.Quartic) => Q.I ^ 3 - 27 * Q.J ^ 2
-/
#guard_msgs in
#print ObeliskV6.Bridges.PortQuartic.Quartic.disc

/--
info: def ObeliskV6.Bridges.PortQuartic.prod : ObeliskV6.Forms.Traceless.Traceless →
  ObeliskV6.Forms.Traceless.Traceless → ObeliskV6.Bridges.PortQuartic.Quartic :=
fun (A B : ObeliskV6.Forms.Traceless.Traceless) =>
  { a0 := A.c * B.c, a1 := -(A.c * B.a + A.a * B.c) / 2, a2 := (4 * A.a * B.a - A.c * B.b - A.b * B.c) / 6,
    a3 := (A.a * B.b + A.b * B.a) / 2, a4 := A.b * B.b }
-/
#guard_msgs in
#print ObeliskV6.Bridges.PortQuartic.prod

/--
info: 'ObeliskV6.Bridges.PortQuartic.prod_val' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.PortQuartic.prod_val

/--
info: ObeliskV6.Bridges.PortQuartic.prod_val (A B : ObeliskV6.Forms.Traceless.Traceless) (x y : Rat) :
  (ObeliskV6.Bridges.PortQuartic.prod A B).val x y = A.fixPoly x y * B.fixPoly x y
-/
#guard_msgs in
#check ObeliskV6.Bridges.PortQuartic.prod_val

/--
info: 'ObeliskV6.Bridges.PortQuartic.port_is_root' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.PortQuartic.port_is_root

/--
info: ObeliskV6.Bridges.PortQuartic.port_is_root (A B : ObeliskV6.Forms.Traceless.Traceless) (x y : Rat)
  (h : A.fixPoly x y = 0) : (ObeliskV6.Bridges.PortQuartic.prod A B).val x y = 0
-/
#guard_msgs in
#check ObeliskV6.Bridges.PortQuartic.port_is_root

/--
info: 'ObeliskV6.Bridges.PortQuartic.square_invariants' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.PortQuartic.square_invariants

/--
info: ObeliskV6.Bridges.PortQuartic.square_invariants (A : ObeliskV6.Forms.Traceless.Traceless) :
  (ObeliskV6.Bridges.PortQuartic.prod A A).I = 4 * A.sq ^ 2 / 3 ∧
    (ObeliskV6.Bridges.PortQuartic.prod A A).J = -8 * A.sq ^ 3 / 27
-/
#guard_msgs in
#check ObeliskV6.Bridges.PortQuartic.square_invariants

/--
info: 'ObeliskV6.Bridges.PortQuartic.square_type_D' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.PortQuartic.square_type_D

/--
info: ObeliskV6.Bridges.PortQuartic.square_type_D (A : ObeliskV6.Forms.Traceless.Traceless) :
  (ObeliskV6.Bridges.PortQuartic.prod A A).disc = 0
-/
#guard_msgs in
#check ObeliskV6.Bridges.PortQuartic.square_type_D

/--
info: 'ObeliskV6.Bridges.PortQuartic.square_I_ne_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.PortQuartic.square_I_ne_zero

/--
info: ObeliskV6.Bridges.PortQuartic.square_I_ne_zero (A : ObeliskV6.Forms.Traceless.Traceless) (h : A.sq ≠ 0) :
  (ObeliskV6.Bridges.PortQuartic.prod A A).I ≠ 0
-/
#guard_msgs in
#check ObeliskV6.Bridges.PortQuartic.square_I_ne_zero

/--
info: def ObeliskV6.Bridges.PortQuartic.res : ObeliskV6.Forms.Traceless.Traceless →
  ObeliskV6.Forms.Traceless.Traceless → Rat :=
fun (A B : ObeliskV6.Forms.Traceless.Traceless) => A.trMul B ^ 2 - 4 * A.sq * B.sq
-/
#guard_msgs in
#print ObeliskV6.Bridges.PortQuartic.res

/--
info: 'ObeliskV6.Bridges.PortQuartic.res_eq_comm_sq' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.PortQuartic.res_eq_comm_sq

/--
info: ObeliskV6.Bridges.PortQuartic.res_eq_comm_sq (A B : ObeliskV6.Forms.Traceless.Traceless) :
  ObeliskV6.Bridges.PortQuartic.res A B = (A.comm B).sq
-/
#guard_msgs in
#check ObeliskV6.Bridges.PortQuartic.res_eq_comm_sq

/--
info: 'ObeliskV6.Bridges.PortQuartic.disc_prod' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.PortQuartic.disc_prod

/--
info: ObeliskV6.Bridges.PortQuartic.disc_prod (A B : ObeliskV6.Forms.Traceless.Traceless) :
  16 * (ObeliskV6.Bridges.PortQuartic.prod A B).disc = A.sq * B.sq * ObeliskV6.Bridges.PortQuartic.res A B ^ 2
-/
#guard_msgs in
#check ObeliskV6.Bridges.PortQuartic.disc_prod

/--
info: 'ObeliskV6.Bridges.PortQuartic.type_I_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.PortQuartic.type_I_iff

/--
info: ObeliskV6.Bridges.PortQuartic.type_I_iff (A B : ObeliskV6.Forms.Traceless.Traceless) :
  (ObeliskV6.Bridges.PortQuartic.prod A B).disc ≠ 0 ↔ A.sq ≠ 0 ∧ B.sq ≠ 0 ∧ (A.comm B).sq ≠ 0
-/
#guard_msgs in
#check ObeliskV6.Bridges.PortQuartic.type_I_iff

/--
info: def ObeliskV6.Bridges.PortQuartic.Zt : ObeliskV6.Forms.Traceless.Traceless :=
{ a := 1, b := 0, c := 0 }
-/
#guard_msgs in
#print ObeliskV6.Bridges.PortQuartic.Zt

/--
info: def ObeliskV6.Bridges.PortQuartic.Xt : ObeliskV6.Forms.Traceless.Traceless :=
{ a := 0, b := 1, c := 1 }
-/
#guard_msgs in
#print ObeliskV6.Bridges.PortQuartic.Xt

/--
info: def ObeliskV6.Bridges.PortQuartic.zx : ObeliskV6.Bridges.PortQuartic.Quartic :=
{ a0 := 0, a1 := 1 / 4, a2 := 0, a3 := -1 / 4, a4 := 0 }
-/
#guard_msgs in
#print ObeliskV6.Bridges.PortQuartic.zx

/--
info: 'ObeliskV6.Bridges.PortQuartic.ZX_quartic' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.PortQuartic.ZX_quartic

/--
info: ObeliskV6.Bridges.PortQuartic.ZX_quartic :
  (∀ (x y : Rat),
      ObeliskV6.Bridges.PortQuartic.zx.val x y =
        -(1 / 2) *
          (ObeliskV6.Bridges.PortQuartic.prod ObeliskV6.Bridges.PortQuartic.Zt ObeliskV6.Bridges.PortQuartic.Xt).val x
            y) ∧
    (∀ (x y : Rat), ObeliskV6.Bridges.PortQuartic.zx.val x y = x * y * (x ^ 2 - y ^ 2)) ∧
      ObeliskV6.Bridges.PortQuartic.zx.I = 1 / 4 ∧ ObeliskV6.Bridges.PortQuartic.zx.J = 0
-/
#guard_msgs in
#check ObeliskV6.Bridges.PortQuartic.ZX_quartic

/--
info: def ObeliskV6.Bridges.PortQuartic.crossQ : Rat → ObeliskV6.Bridges.PortQuartic.Quartic :=
fun (l : Rat) => { a0 := 0, a1 := 1 / 4, a2 := -(1 + l) / 6, a3 := l / 4, a4 := 0 }
-/
#guard_msgs in
#print ObeliskV6.Bridges.PortQuartic.crossQ

/--
info: 'ObeliskV6.Bridges.PortQuartic.crossQ_val' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.PortQuartic.crossQ_val

/--
info: ObeliskV6.Bridges.PortQuartic.crossQ_val (l x y : Rat) :
  (ObeliskV6.Bridges.PortQuartic.crossQ l).val x y = x * y * (x - y) * (x - l * y)
-/
#guard_msgs in
#check ObeliskV6.Bridges.PortQuartic.crossQ_val

/--
info: 'ObeliskV6.Bridges.PortQuartic.cross_ratio_invariants' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.PortQuartic.cross_ratio_invariants

/--
info: ObeliskV6.Bridges.PortQuartic.cross_ratio_invariants (l : Rat) :
  (ObeliskV6.Bridges.PortQuartic.crossQ l).I = (l ^ 2 - l + 1) / 12 ∧
    (ObeliskV6.Bridges.PortQuartic.crossQ l).J = (l - 2) * (l + 1) * (2 * l - 1) / 432 ∧
      (ObeliskV6.Bridges.PortQuartic.crossQ l).disc = l ^ 2 * (l - 1) ^ 2 / 256
-/
#guard_msgs in
#check ObeliskV6.Bridges.PortQuartic.cross_ratio_invariants

/--
info: 'ObeliskV6.Bridges.PortQuartic.cross_type_I_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.PortQuartic.cross_type_I_iff

/--
info: ObeliskV6.Bridges.PortQuartic.cross_type_I_iff (l : Rat) :
  (ObeliskV6.Bridges.PortQuartic.crossQ l).disc ≠ 0 ↔ l ≠ 0 ∧ l ≠ 1
-/
#guard_msgs in
#check ObeliskV6.Bridges.PortQuartic.cross_type_I_iff

/--
info: 'ObeliskV6.Bridges.PortQuartic.harmonic_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.PortQuartic.harmonic_iff

/--
info: ObeliskV6.Bridges.PortQuartic.harmonic_iff (l : Rat) :
  (ObeliskV6.Bridges.PortQuartic.crossQ l).J = 0 ↔ l = -1 ∨ l = 2 ∨ l = 1 / 2
-/
#guard_msgs in
#check ObeliskV6.Bridges.PortQuartic.harmonic_iff

/--
info: 'ObeliskV6.Bridges.PortQuartic.I_ne_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.PortQuartic.I_ne_zero

/--
info: ObeliskV6.Bridges.PortQuartic.I_ne_zero (l : Rat) : (ObeliskV6.Bridges.PortQuartic.crossQ l).I ≠ 0
-/
#guard_msgs in
#check ObeliskV6.Bridges.PortQuartic.I_ne_zero

/--
info: def ObeliskV6.Bridges.PortQuartic.typeI : ObeliskV6.Bridges.PortQuartic.Quartic :=
ObeliskV6.Bridges.PortQuartic.crossQ (-1)
-/
#guard_msgs in
#print ObeliskV6.Bridges.PortQuartic.typeI

/--
info: def ObeliskV6.Bridges.PortQuartic.typeII : ObeliskV6.Bridges.PortQuartic.Quartic :=
{ a0 := 0, a1 := 1 / 4, a2 := -1 / 6, a3 := 0, a4 := 0 }
-/
#guard_msgs in
#print ObeliskV6.Bridges.PortQuartic.typeII

/--
info: def ObeliskV6.Bridges.PortQuartic.typeD : ObeliskV6.Bridges.PortQuartic.Quartic :=
{ a0 := 0, a1 := 0, a2 := 1 / 6, a3 := 0, a4 := 0 }
-/
#guard_msgs in
#print ObeliskV6.Bridges.PortQuartic.typeD

/--
info: def ObeliskV6.Bridges.PortQuartic.typeIII : ObeliskV6.Bridges.PortQuartic.Quartic :=
{ a0 := 0, a1 := 1 / 4, a2 := 0, a3 := 0, a4 := 0 }
-/
#guard_msgs in
#print ObeliskV6.Bridges.PortQuartic.typeIII

/--
info: def ObeliskV6.Bridges.PortQuartic.typeN : ObeliskV6.Bridges.PortQuartic.Quartic :=
{ a0 := 1, a1 := 0, a2 := 0, a3 := 0, a4 := 0 }
-/
#guard_msgs in
#print ObeliskV6.Bridges.PortQuartic.typeN

/--
info: 'ObeliskV6.Bridges.PortQuartic.multiplicity_table' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.PortQuartic.multiplicity_table

/--
info: ObeliskV6.Bridges.PortQuartic.multiplicity_table :
  (∀ (x y : Rat), ObeliskV6.Bridges.PortQuartic.typeII.val x y = x ^ 2 * y * (x - y)) ∧
    (∀ (x y : Rat), ObeliskV6.Bridges.PortQuartic.typeD.val x y = x ^ 2 * y ^ 2) ∧
      (∀ (x y : Rat), ObeliskV6.Bridges.PortQuartic.typeIII.val x y = x ^ 3 * y) ∧
        (∀ (x y : Rat), ObeliskV6.Bridges.PortQuartic.typeN.val x y = x ^ 4) ∧
          ObeliskV6.Bridges.PortQuartic.typeI.disc ≠ 0 ∧
            ObeliskV6.Bridges.PortQuartic.typeII.disc = 0 ∧
              (ObeliskV6.Bridges.PortQuartic.typeII.I ≠ 0 ∨ ObeliskV6.Bridges.PortQuartic.typeII.J ≠ 0) ∧
                ObeliskV6.Bridges.PortQuartic.typeD.disc = 0 ∧
                  (ObeliskV6.Bridges.PortQuartic.typeD.I ≠ 0 ∨ ObeliskV6.Bridges.PortQuartic.typeD.J ≠ 0) ∧
                    ObeliskV6.Bridges.PortQuartic.typeIII.I = 0 ∧
                      ObeliskV6.Bridges.PortQuartic.typeIII.J = 0 ∧
                        ObeliskV6.Bridges.PortQuartic.typeN.I = 0 ∧ ObeliskV6.Bridges.PortQuartic.typeN.J = 0
-/
#guard_msgs in
#check ObeliskV6.Bridges.PortQuartic.multiplicity_table

/--
info: 'ObeliskV6.Bridges.PortQuartic.port_quartic_witness' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.PortQuartic.port_quartic_witness

/--
info: ObeliskV6.Bridges.PortQuartic.port_quartic_witness :
  ObeliskV6.Bridges.PortQuartic.typeI.disc ≠ 0 ∧ ObeliskV6.Bridges.PortQuartic.typeII.disc = 0
-/
#guard_msgs in
#check ObeliskV6.Bridges.PortQuartic.port_quartic_witness
