import ObeliskV6.Forms.InvariantFormC

/-! # Guard entries for `ObeliskV6.Forms.InvariantFormC`. See `Guardrails.lean` for the rules. -/

set_option pp.funBinderTypes true
set_option pp.coercions.types true

/-! ## ObeliskV6.Forms.InvariantFormC — `core/ObeliskV6/Forms/InvariantFormC.lean` -/

/--
info: def ObeliskV6.Forms.InvariantFormC.Zc : ObeliskV6.Forms.HarmonicQuadruple.M2 Rat :=
{ a := 1, b := 0, c := 0, d := -1 }
-/
#guard_msgs in
#print ObeliskV6.Forms.InvariantFormC.Zc

/--
info: def ObeliskV6.Forms.InvariantFormC.Xc : Rat → ObeliskV6.Forms.HarmonicQuadruple.M2 Rat :=
fun (c : Rat) => { a := c, b := 1 - c * c, c := 1, d := -c }
-/
#guard_msgs in
#print ObeliskV6.Forms.InvariantFormC.Xc

/--
info: def ObeliskV6.Forms.InvariantFormC.rho : Rat →
  ObeliskV6.Forms.HarmonicQuadruple.CliffordC → ObeliskV6.Forms.HarmonicQuadruple.M2 Rat :=
fun (c : Rat) (p : ObeliskV6.Forms.HarmonicQuadruple.CliffordC) =>
  have XZ := (ObeliskV6.Forms.InvariantFormC.Xc c).mul ObeliskV6.Forms.InvariantFormC.Zc;
  {
    a :=
      p.e0 + p.e1 * (ObeliskV6.Forms.InvariantFormC.Xc c).a + p.e2 * ObeliskV6.Forms.InvariantFormC.Zc.a + p.e3 * XZ.a,
    b := p.e1 * (ObeliskV6.Forms.InvariantFormC.Xc c).b + p.e2 * ObeliskV6.Forms.InvariantFormC.Zc.b + p.e3 * XZ.b,
    c := p.e1 * (ObeliskV6.Forms.InvariantFormC.Xc c).c + p.e2 * ObeliskV6.Forms.InvariantFormC.Zc.c + p.e3 * XZ.c,
    d :=
      p.e0 + p.e1 * (ObeliskV6.Forms.InvariantFormC.Xc c).d + p.e2 * ObeliskV6.Forms.InvariantFormC.Zc.d + p.e3 * XZ.d }
-/
#guard_msgs in
#print ObeliskV6.Forms.InvariantFormC.rho

/--
info: 'ObeliskV6.Forms.InvariantFormC.rep_relations' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Forms.InvariantFormC.rep_relations

/--
info: ObeliskV6.Forms.InvariantFormC.rep_relations (c : Rat) :
  (ObeliskV6.Forms.InvariantFormC.Xc c).mul (ObeliskV6.Forms.InvariantFormC.Xc c) =
      ObeliskV6.Forms.HarmonicQuadruple.M2.one ∧
    ObeliskV6.Forms.InvariantFormC.Zc.mul ObeliskV6.Forms.InvariantFormC.Zc = ObeliskV6.Forms.HarmonicQuadruple.M2.one ∧
      ((ObeliskV6.Forms.InvariantFormC.Xc c).mul ObeliskV6.Forms.InvariantFormC.Zc).a +
            (ObeliskV6.Forms.InvariantFormC.Zc.mul (ObeliskV6.Forms.InvariantFormC.Xc c)).a =
          2 * c ∧
        ((ObeliskV6.Forms.InvariantFormC.Xc c).mul ObeliskV6.Forms.InvariantFormC.Zc).b +
              (ObeliskV6.Forms.InvariantFormC.Zc.mul (ObeliskV6.Forms.InvariantFormC.Xc c)).b =
            0 ∧
          ((ObeliskV6.Forms.InvariantFormC.Xc c).mul ObeliskV6.Forms.InvariantFormC.Zc).c +
                (ObeliskV6.Forms.InvariantFormC.Zc.mul (ObeliskV6.Forms.InvariantFormC.Xc c)).c =
              0 ∧
            ((ObeliskV6.Forms.InvariantFormC.Xc c).mul ObeliskV6.Forms.InvariantFormC.Zc).d +
                (ObeliskV6.Forms.InvariantFormC.Zc.mul (ObeliskV6.Forms.InvariantFormC.Xc c)).d =
              2 * c
-/
#guard_msgs in
#check ObeliskV6.Forms.InvariantFormC.rep_relations

/--
info: 'ObeliskV6.Forms.InvariantFormC.rep_mul' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Forms.InvariantFormC.rep_mul

/--
info: ObeliskV6.Forms.InvariantFormC.rep_mul (c : Rat) (p q : ObeliskV6.Forms.HarmonicQuadruple.CliffordC) :
  ObeliskV6.Forms.InvariantFormC.rho c (ObeliskV6.Forms.HarmonicQuadruple.mulC c p q) =
    (ObeliskV6.Forms.InvariantFormC.rho c p).mul (ObeliskV6.Forms.InvariantFormC.rho c q)
-/
#guard_msgs in
#check ObeliskV6.Forms.InvariantFormC.rep_mul

/--
info: 'ObeliskV6.Forms.InvariantFormC.invariant_form_iff_c' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Forms.InvariantFormC.invariant_form_iff_c

/--
info: ObeliskV6.Forms.InvariantFormC.invariant_form_iff_c (c a b d : Rat) :
  (ObeliskV6.Forms.InvariantFormC.Xc c).tr.mul
          ({ a := a, b := b, c := b, d := d }.mul (ObeliskV6.Forms.InvariantFormC.Xc c)) =
        { a := a, b := b, c := b, d := d } ∧
      ObeliskV6.Forms.InvariantFormC.Zc.tr.mul
          ({ a := a, b := b, c := b, d := d }.mul ObeliskV6.Forms.InvariantFormC.Zc) =
        { a := a, b := b, c := b, d := d } ↔
    b = 0 ∧ d = (1 - c * c) * a
-/
#guard_msgs in
#check ObeliskV6.Forms.InvariantFormC.invariant_form_iff_c

/--
info: 'ObeliskV6.Forms.InvariantFormC.invariant_form_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Forms.InvariantFormC.invariant_form_zero

/--
info: ObeliskV6.Forms.InvariantFormC.invariant_form_zero (a b d : Rat) :
  (ObeliskV6.Forms.InvariantFormC.Xc 0).tr.mul
          ({ a := a, b := b, c := b, d := d }.mul (ObeliskV6.Forms.InvariantFormC.Xc 0)) =
        { a := a, b := b, c := b, d := d } ∧
      ObeliskV6.Forms.InvariantFormC.Zc.tr.mul
          ({ a := a, b := b, c := b, d := d }.mul ObeliskV6.Forms.InvariantFormC.Zc) =
        { a := a, b := b, c := b, d := d } ↔
    b = 0 ∧ d = a
-/
#guard_msgs in
#check ObeliskV6.Forms.InvariantFormC.invariant_form_zero

/--
info: def ObeliskV6.Forms.InvariantFormC.Bc : Rat → Rat → Rat → Rat :=
fun (c x y : Rat) => x * x + (1 - c * c) * (y * y)
-/
#guard_msgs in
#print ObeliskV6.Forms.InvariantFormC.Bc

/--
info: 'ObeliskV6.Forms.InvariantFormC.sq_nn' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Forms.InvariantFormC.sq_nn

/--
info: ObeliskV6.Forms.InvariantFormC.sq_nn (x : Rat) : 0 ≤ x * x
-/
#guard_msgs in
#check ObeliskV6.Forms.InvariantFormC.sq_nn

/--
info: 'ObeliskV6.Forms.InvariantFormC.sq_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Forms.InvariantFormC.sq_zero

/--
info: ObeliskV6.Forms.InvariantFormC.sq_zero {x : Rat} (h : x * x = 0) : x = 0
-/
#guard_msgs in
#check ObeliskV6.Forms.InvariantFormC.sq_zero

/--
info: 'ObeliskV6.Forms.InvariantFormC.definite_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Forms.InvariantFormC.definite_iff

/--
info: ObeliskV6.Forms.InvariantFormC.definite_iff (c : Rat) (hc : c * c < 1) (x y : Rat) :
  ObeliskV6.Forms.InvariantFormC.Bc c x y = 0 ↔ x = 0 ∧ y = 0
-/
#guard_msgs in
#check ObeliskV6.Forms.InvariantFormC.definite_iff

/--
info: 'ObeliskV6.Forms.InvariantFormC.degenerate_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Forms.InvariantFormC.degenerate_iff

/--
info: ObeliskV6.Forms.InvariantFormC.degenerate_iff (c : Rat) (hc : c * c = 1) (x y : Rat) :
  ObeliskV6.Forms.InvariantFormC.Bc c x y = 0 ↔ x = 0
-/
#guard_msgs in
#check ObeliskV6.Forms.InvariantFormC.degenerate_iff

/--
info: 'ObeliskV6.Forms.InvariantFormC.ports_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Forms.InvariantFormC.ports_iff

/--
info: ObeliskV6.Forms.InvariantFormC.ports_iff (c x : Rat) : ObeliskV6.Forms.InvariantFormC.Bc c x 1 = 0 ↔ x * x = c * c - 1
-/
#guard_msgs in
#check ObeliskV6.Forms.InvariantFormC.ports_iff

/--
info: 'ObeliskV6.Forms.InvariantFormC.ports_pm' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Forms.InvariantFormC.ports_pm

/--
info: ObeliskV6.Forms.InvariantFormC.ports_pm (c r : Rat) (hr : r * r = c * c - 1) :
  ObeliskV6.Forms.InvariantFormC.Bc c r 1 = 0 ∧ ObeliskV6.Forms.InvariantFormC.Bc c (-r) 1 = 0
-/
#guard_msgs in
#check ObeliskV6.Forms.InvariantFormC.ports_pm

/--
info: def ObeliskV6.Forms.InvariantFormC.normC : Rat → ObeliskV6.Forms.HarmonicQuadruple.CliffordC → Rat :=
fun (c : Rat) (p : ObeliskV6.Forms.HarmonicQuadruple.CliffordC) =>
  p.e0 * p.e0 + 2 * c * p.e0 * p.e3 + p.e3 * p.e3 - (p.e1 * p.e1 + 2 * c * p.e1 * p.e2 + p.e2 * p.e2)
-/
#guard_msgs in
#print ObeliskV6.Forms.InvariantFormC.normC

/--
info: 'ObeliskV6.Forms.InvariantFormC.norm_det' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Forms.InvariantFormC.norm_det

/--
info: ObeliskV6.Forms.InvariantFormC.norm_det (c : Rat) (p : ObeliskV6.Forms.HarmonicQuadruple.CliffordC) :
  ObeliskV6.Forms.HarmonicQuadruple.det (ObeliskV6.Forms.InvariantFormC.rho c p) =
    ObeliskV6.Forms.InvariantFormC.normC c p
-/
#guard_msgs in
#check ObeliskV6.Forms.InvariantFormC.norm_det

/--
info: 'ObeliskV6.Forms.InvariantFormC.det_mul' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Forms.InvariantFormC.det_mul

/--
info: ObeliskV6.Forms.InvariantFormC.det_mul (M N : ObeliskV6.Forms.HarmonicQuadruple.M2 Rat) :
  ObeliskV6.Forms.HarmonicQuadruple.det (M.mul N) =
    ObeliskV6.Forms.HarmonicQuadruple.det M * ObeliskV6.Forms.HarmonicQuadruple.det N
-/
#guard_msgs in
#check ObeliskV6.Forms.InvariantFormC.det_mul

/--
info: 'ObeliskV6.Forms.InvariantFormC.norm_mul' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Forms.InvariantFormC.norm_mul

/--
info: ObeliskV6.Forms.InvariantFormC.norm_mul (c : Rat) (p q : ObeliskV6.Forms.HarmonicQuadruple.CliffordC) :
  ObeliskV6.Forms.InvariantFormC.normC c (ObeliskV6.Forms.HarmonicQuadruple.mulC c p q) =
    ObeliskV6.Forms.InvariantFormC.normC c p * ObeliskV6.Forms.InvariantFormC.normC c q
-/
#guard_msgs in
#check ObeliskV6.Forms.InvariantFormC.norm_mul

/--
info: 'ObeliskV6.Forms.InvariantFormC.norm_probe' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Forms.InvariantFormC.norm_probe

/--
info: ObeliskV6.Forms.InvariantFormC.norm_probe (c a b : Rat) :
  ObeliskV6.Forms.InvariantFormC.normC c { e0 := 0, e1 := a, e2 := b, e3 := 0 } =
    -ObeliskV6.Forms.HarmonicQuadruple.qc c a b
-/
#guard_msgs in
#check ObeliskV6.Forms.InvariantFormC.norm_probe

/--
info: 'ObeliskV6.Forms.InvariantFormC.faithful_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Forms.InvariantFormC.faithful_iff

/--
info: ObeliskV6.Forms.InvariantFormC.faithful_iff (c : Rat) :
  (∀ (p : ObeliskV6.Forms.HarmonicQuadruple.CliffordC),
      ObeliskV6.Forms.InvariantFormC.rho c p = { a := 0, b := 0, c := 0, d := 0 } →
        p = { e0 := 0, e1 := 0, e2 := 0, e3 := 0 }) ↔
    c * c ≠ 1
-/
#guard_msgs in
#check ObeliskV6.Forms.InvariantFormC.faithful_iff
