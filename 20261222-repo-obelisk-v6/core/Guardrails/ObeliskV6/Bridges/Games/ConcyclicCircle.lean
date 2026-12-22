import ObeliskV6.Bridges.Games.ConcyclicCircle

/-! # Guard entries for `ObeliskV6.Bridges.Games.ConcyclicCircle`. See `Guardrails.lean` for the rules. -/

set_option pp.funBinderTypes true
set_option pp.coercions.types true

/-! ## ObeliskV6.Bridges.Games.ConcyclicCircle — `core/ObeliskV6/Bridges/Games/ConcyclicCircle.lean` -/

/--
info: structure ObeliskV6.Bridges.Games.ConcyclicCircle.R4 : Type
number of parameters: 0
fields:
  ObeliskV6.Bridges.Games.ConcyclicCircle.R4.a : Rat
  ObeliskV6.Bridges.Games.ConcyclicCircle.R4.b : Rat
  ObeliskV6.Bridges.Games.ConcyclicCircle.R4.c : Rat
  ObeliskV6.Bridges.Games.ConcyclicCircle.R4.d : Rat
constructor:
  ObeliskV6.Bridges.Games.ConcyclicCircle.R4.mk (a b c d : Rat) : ObeliskV6.Bridges.Games.ConcyclicCircle.R4
-/
#guard_msgs in
#print ObeliskV6.Bridges.Games.ConcyclicCircle.R4

/--
info: def ObeliskV6.Bridges.Games.ConcyclicCircle.dot : ObeliskV6.Bridges.Games.ConcyclicCircle.R4 →
  ObeliskV6.Bridges.Games.ConcyclicCircle.R4 → Rat :=
fun (r h : ObeliskV6.Bridges.Games.ConcyclicCircle.R4) => r.a * h.a + r.b * h.b + r.c * h.c + r.d * h.d
-/
#guard_msgs in
#print ObeliskV6.Bridges.Games.ConcyclicCircle.dot

/--
info: def ObeliskV6.Bridges.Games.ConcyclicCircle.cof : ObeliskV6.Bridges.Games.ConcyclicCircle.R4 →
  ObeliskV6.Bridges.Games.ConcyclicCircle.R4 →
    ObeliskV6.Bridges.Games.ConcyclicCircle.R4 → ObeliskV6.Bridges.Games.ConcyclicCircle.R4 :=
fun (r1 r2 r3 : ObeliskV6.Bridges.Games.ConcyclicCircle.R4) =>
  {
    a :=
      -(r1.b * (r2.c * r3.d - r2.d * r3.c) - r1.c * (r2.b * r3.d - r2.d * r3.b) + r1.d * (r2.b * r3.c - r2.c * r3.b)),
    b := r1.a * (r2.c * r3.d - r2.d * r3.c) - r1.c * (r2.a * r3.d - r2.d * r3.a) + r1.d * (r2.a * r3.c - r2.c * r3.a),
    c :=
      -(r1.a * (r2.b * r3.d - r2.d * r3.b) - r1.b * (r2.a * r3.d - r2.d * r3.a) + r1.d * (r2.a * r3.b - r2.b * r3.a)),
    d := r1.a * (r2.b * r3.c - r2.c * r3.b) - r1.b * (r2.a * r3.c - r2.c * r3.a) + r1.c * (r2.a * r3.b - r2.b * r3.a) }
-/
#guard_msgs in
#print ObeliskV6.Bridges.Games.ConcyclicCircle.cof

/--
info: def ObeliskV6.Bridges.Games.ConcyclicCircle.det4 : ObeliskV6.Bridges.Games.ConcyclicCircle.R4 →
  ObeliskV6.Bridges.Games.ConcyclicCircle.R4 →
    ObeliskV6.Bridges.Games.ConcyclicCircle.R4 → ObeliskV6.Bridges.Games.ConcyclicCircle.R4 → Rat :=
fun (r1 r2 r3 r4 : ObeliskV6.Bridges.Games.ConcyclicCircle.R4) =>
  ObeliskV6.Bridges.Games.ConcyclicCircle.dot r4 (ObeliskV6.Bridges.Games.ConcyclicCircle.cof r1 r2 r3)
-/
#guard_msgs in
#print ObeliskV6.Bridges.Games.ConcyclicCircle.det4

/--
info: 'ObeliskV6.Bridges.Games.ConcyclicCircle.cof_dot' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.Games.ConcyclicCircle.cof_dot

/--
info: ObeliskV6.Bridges.Games.ConcyclicCircle.cof_dot (r1 r2 r3 : ObeliskV6.Bridges.Games.ConcyclicCircle.R4) :
  ObeliskV6.Bridges.Games.ConcyclicCircle.dot r1 (ObeliskV6.Bridges.Games.ConcyclicCircle.cof r1 r2 r3) = 0 ∧
    ObeliskV6.Bridges.Games.ConcyclicCircle.dot r2 (ObeliskV6.Bridges.Games.ConcyclicCircle.cof r1 r2 r3) = 0 ∧
      ObeliskV6.Bridges.Games.ConcyclicCircle.dot r3 (ObeliskV6.Bridges.Games.ConcyclicCircle.cof r1 r2 r3) = 0
-/
#guard_msgs in
#check ObeliskV6.Bridges.Games.ConcyclicCircle.cof_dot

/--
info: 'ObeliskV6.Bridges.Games.ConcyclicCircle.kernel_det' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.Games.ConcyclicCircle.kernel_det

/--
info: ObeliskV6.Bridges.Games.ConcyclicCircle.kernel_det (r1 r2 r3 r4 h : ObeliskV6.Bridges.Games.ConcyclicCircle.R4)
  (h1 : ObeliskV6.Bridges.Games.ConcyclicCircle.dot r1 h = 0)
  (h2 : ObeliskV6.Bridges.Games.ConcyclicCircle.dot r2 h = 0)
  (h3 : ObeliskV6.Bridges.Games.ConcyclicCircle.dot r3 h = 0)
  (h4 : ObeliskV6.Bridges.Games.ConcyclicCircle.dot r4 h = 0) :
  h.a * ObeliskV6.Bridges.Games.ConcyclicCircle.det4 r1 r2 r3 r4 = 0 ∧
    h.b * ObeliskV6.Bridges.Games.ConcyclicCircle.det4 r1 r2 r3 r4 = 0 ∧
      h.c * ObeliskV6.Bridges.Games.ConcyclicCircle.det4 r1 r2 r3 r4 = 0 ∧
        h.d * ObeliskV6.Bridges.Games.ConcyclicCircle.det4 r1 r2 r3 r4 = 0
-/
#guard_msgs in
#check ObeliskV6.Bridges.Games.ConcyclicCircle.kernel_det

/--
info: 'ObeliskV6.Bridges.Games.ConcyclicCircle.det_zero_of_kernel' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.Games.ConcyclicCircle.det_zero_of_kernel

/--
info: ObeliskV6.Bridges.Games.ConcyclicCircle.det_zero_of_kernel (r1 r2 r3 r4 h : ObeliskV6.Bridges.Games.ConcyclicCircle.R4)
  (hne : h ≠ { a := 0, b := 0, c := 0, d := 0 }) (h1 : ObeliskV6.Bridges.Games.ConcyclicCircle.dot r1 h = 0)
  (h2 : ObeliskV6.Bridges.Games.ConcyclicCircle.dot r2 h = 0)
  (h3 : ObeliskV6.Bridges.Games.ConcyclicCircle.dot r3 h = 0)
  (h4 : ObeliskV6.Bridges.Games.ConcyclicCircle.dot r4 h = 0) :
  ObeliskV6.Bridges.Games.ConcyclicCircle.det4 r1 r2 r3 r4 = 0
-/
#guard_msgs in
#check ObeliskV6.Bridges.Games.ConcyclicCircle.det_zero_of_kernel

/--
info: def ObeliskV6.Bridges.Games.ConcyclicCircle.row : ObeliskV6.Bridges.Games.ComplexPorts.PC →
  ObeliskV6.Bridges.Games.ConcyclicCircle.R4 :=
fun (P : ObeliskV6.Bridges.Games.ComplexPorts.PC) =>
  { a := P.fst.normSq, b := (P.fst * P.snd.conj).re, c := (P.fst * P.snd.conj).im, d := P.snd.normSq }
-/
#guard_msgs in
#print ObeliskV6.Bridges.Games.ConcyclicCircle.row

/--
info: @[reducible] def ObeliskV6.Bridges.Games.ConcyclicCircle.Herm : Type :=
ObeliskV6.Bridges.Games.ConcyclicCircle.R4
-/
#guard_msgs in
#print ObeliskV6.Bridges.Games.ConcyclicCircle.Herm

/--
info: def ObeliskV6.Bridges.Games.ConcyclicCircle.hval : ObeliskV6.Bridges.Games.ConcyclicCircle.Herm →
  ObeliskV6.Bridges.Games.ComplexPorts.PC → Rat :=
fun (h : ObeliskV6.Bridges.Games.ConcyclicCircle.Herm) (P : ObeliskV6.Bridges.Games.ComplexPorts.PC) =>
  ObeliskV6.Bridges.Games.ConcyclicCircle.dot (ObeliskV6.Bridges.Games.ConcyclicCircle.row P) h
-/
#guard_msgs in
#print ObeliskV6.Bridges.Games.ConcyclicCircle.hval

/--
info: def ObeliskV6.Bridges.Games.ConcyclicCircle.hdet : ObeliskV6.Bridges.Games.ConcyclicCircle.Herm → Rat :=
fun (h : ObeliskV6.Bridges.Games.ConcyclicCircle.Herm) => h.a * h.d - (h.b * h.b + h.c * h.c) / 4
-/
#guard_msgs in
#print ObeliskV6.Bridges.Games.ConcyclicCircle.hdet

/--
info: def ObeliskV6.Bridges.Games.ConcyclicCircle.circ : ObeliskV6.Bridges.Games.ComplexPorts.PC →
  ObeliskV6.Bridges.Games.ComplexPorts.PC →
    ObeliskV6.Bridges.Games.ComplexPorts.PC → ObeliskV6.Bridges.Games.ConcyclicCircle.Herm :=
fun (a b c : ObeliskV6.Bridges.Games.ComplexPorts.PC) =>
  ObeliskV6.Bridges.Games.ConcyclicCircle.cof (ObeliskV6.Bridges.Games.ConcyclicCircle.row a)
    (ObeliskV6.Bridges.Games.ConcyclicCircle.row b) (ObeliskV6.Bridges.Games.ConcyclicCircle.row c)
-/
#guard_msgs in
#print ObeliskV6.Bridges.Games.ConcyclicCircle.circ

/--
info: 'ObeliskV6.Bridges.Games.ConcyclicCircle.circ_through' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.Games.ConcyclicCircle.circ_through

/--
info: ObeliskV6.Bridges.Games.ConcyclicCircle.circ_through (a b c : ObeliskV6.Bridges.Games.ComplexPorts.PC) :
  ObeliskV6.Bridges.Games.ConcyclicCircle.hval (ObeliskV6.Bridges.Games.ConcyclicCircle.circ a b c) a = 0 ∧
    ObeliskV6.Bridges.Games.ConcyclicCircle.hval (ObeliskV6.Bridges.Games.ConcyclicCircle.circ a b c) b = 0 ∧
      ObeliskV6.Bridges.Games.ConcyclicCircle.hval (ObeliskV6.Bridges.Games.ConcyclicCircle.circ a b c) c = 0
-/
#guard_msgs in
#check ObeliskV6.Bridges.Games.ConcyclicCircle.circ_through

/--
info: 'ObeliskV6.Bridges.Games.ConcyclicCircle.circ_at' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.Games.ConcyclicCircle.circ_at

/--
info: ObeliskV6.Bridges.Games.ConcyclicCircle.circ_at (a b c d : ObeliskV6.Bridges.Games.ComplexPorts.PC) :
  ObeliskV6.Bridges.Games.ConcyclicCircle.hval (ObeliskV6.Bridges.Games.ConcyclicCircle.circ a b c) d =
    ObeliskV6.Bridges.Games.ConcyclicCircle.det4 (ObeliskV6.Bridges.Games.ConcyclicCircle.row a)
      (ObeliskV6.Bridges.Games.ConcyclicCircle.row b) (ObeliskV6.Bridges.Games.ConcyclicCircle.row c)
      (ObeliskV6.Bridges.Games.ConcyclicCircle.row d)
-/
#guard_msgs in
#check ObeliskV6.Bridges.Games.ConcyclicCircle.circ_at

/--
info: 'ObeliskV6.Bridges.Games.ConcyclicCircle.im_ratio_eq_det' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.Games.ConcyclicCircle.im_ratio_eq_det

/--
info: ObeliskV6.Bridges.Games.ConcyclicCircle.im_ratio_eq_det (a b c d : ObeliskV6.Bridges.Games.ComplexPorts.PC) :
  (ObeliskV6.Bridges.Games.ComplexPorts.ratio a b c d).im =
    ObeliskV6.Bridges.Games.ConcyclicCircle.det4 (ObeliskV6.Bridges.Games.ConcyclicCircle.row a)
      (ObeliskV6.Bridges.Games.ConcyclicCircle.row b) (ObeliskV6.Bridges.Games.ConcyclicCircle.row c)
      (ObeliskV6.Bridges.Games.ConcyclicCircle.row d)
-/
#guard_msgs in
#check ObeliskV6.Bridges.Games.ConcyclicCircle.im_ratio_eq_det

/--
info: def ObeliskV6.Bridges.Games.ConcyclicCircle.bs : ObeliskV6.Bridges.Games.ConcyclicCircle.R4 →
  ObeliskV6.Bridges.Games.ConcyclicCircle.R4 → Rat :=
fun (r s : ObeliskV6.Bridges.Games.ConcyclicCircle.R4) => (r.a * s.d + r.d * s.a) / 2 - r.b * s.b - r.c * s.c
-/
#guard_msgs in
#print ObeliskV6.Bridges.Games.ConcyclicCircle.bs

/--
info: def ObeliskV6.Bridges.Games.ConcyclicCircle.det3s : Rat → Rat → Rat → Rat → Rat → Rat → Rat :=
fun (x y z p q r : Rat) => x * (y * z - r * r) - p * (p * z - r * q) + q * (p * r - y * q)
-/
#guard_msgs in
#print ObeliskV6.Bridges.Games.ConcyclicCircle.det3s

/--
info: 'ObeliskV6.Bridges.Games.ConcyclicCircle.hdet_cof' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.Games.ConcyclicCircle.hdet_cof

/--
info: ObeliskV6.Bridges.Games.ConcyclicCircle.hdet_cof (r1 r2 r3 : ObeliskV6.Bridges.Games.ConcyclicCircle.R4) :
  ObeliskV6.Bridges.Games.ConcyclicCircle.hdet (ObeliskV6.Bridges.Games.ConcyclicCircle.cof r1 r2 r3) =
    -ObeliskV6.Bridges.Games.ConcyclicCircle.det3s (ObeliskV6.Bridges.Games.ConcyclicCircle.bs r1 r1)
        (ObeliskV6.Bridges.Games.ConcyclicCircle.bs r2 r2) (ObeliskV6.Bridges.Games.ConcyclicCircle.bs r3 r3)
        (ObeliskV6.Bridges.Games.ConcyclicCircle.bs r1 r2) (ObeliskV6.Bridges.Games.ConcyclicCircle.bs r1 r3)
        (ObeliskV6.Bridges.Games.ConcyclicCircle.bs r2 r3)
-/
#guard_msgs in
#check ObeliskV6.Bridges.Games.ConcyclicCircle.hdet_cof

/--
info: 'ObeliskV6.Bridges.Games.ConcyclicCircle.bs_row_self' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.Games.ConcyclicCircle.bs_row_self

/--
info: ObeliskV6.Bridges.Games.ConcyclicCircle.bs_row_self (a : ObeliskV6.Bridges.Games.ComplexPorts.PC) :
  ObeliskV6.Bridges.Games.ConcyclicCircle.bs (ObeliskV6.Bridges.Games.ConcyclicCircle.row a)
      (ObeliskV6.Bridges.Games.ConcyclicCircle.row a) =
    0
-/
#guard_msgs in
#check ObeliskV6.Bridges.Games.ConcyclicCircle.bs_row_self

/--
info: 'ObeliskV6.Bridges.Games.ConcyclicCircle.bs_row' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.Games.ConcyclicCircle.bs_row

/--
info: ObeliskV6.Bridges.Games.ConcyclicCircle.bs_row (a b : ObeliskV6.Bridges.Games.ComplexPorts.PC) :
  ObeliskV6.Bridges.Games.ConcyclicCircle.bs (ObeliskV6.Bridges.Games.ConcyclicCircle.row a)
      (ObeliskV6.Bridges.Games.ConcyclicCircle.row b) =
    (ObeliskV6.Forms.ComplexChange.br a b).normSq / 2
-/
#guard_msgs in
#check ObeliskV6.Bridges.Games.ConcyclicCircle.bs_row

/--
info: 'ObeliskV6.Bridges.Games.ConcyclicCircle.normSq_br_symm' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.Games.ConcyclicCircle.normSq_br_symm

/--
info: ObeliskV6.Bridges.Games.ConcyclicCircle.normSq_br_symm (a b : ObeliskV6.Bridges.Games.ComplexPorts.PC) :
  (ObeliskV6.Forms.ComplexChange.br b a).normSq = (ObeliskV6.Forms.ComplexChange.br a b).normSq
-/
#guard_msgs in
#check ObeliskV6.Bridges.Games.ConcyclicCircle.normSq_br_symm

/--
info: 'ObeliskV6.Bridges.Games.ConcyclicCircle.circ_det' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.Games.ConcyclicCircle.circ_det

/--
info: ObeliskV6.Bridges.Games.ConcyclicCircle.circ_det (a b c : ObeliskV6.Bridges.Games.ComplexPorts.PC) :
  ObeliskV6.Bridges.Games.ConcyclicCircle.hdet (ObeliskV6.Bridges.Games.ConcyclicCircle.circ a b c) =
    -(1 / 4) * (ObeliskV6.Forms.ComplexChange.br a b).normSq * (ObeliskV6.Forms.ComplexChange.br b c).normSq *
      (ObeliskV6.Forms.ComplexChange.br c a).normSq
-/
#guard_msgs in
#check ObeliskV6.Bridges.Games.ConcyclicCircle.circ_det

/--
info: 'ObeliskV6.Bridges.Games.ConcyclicCircle.normSq_pos' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.Games.ConcyclicCircle.normSq_pos

/--
info: ObeliskV6.Bridges.Games.ConcyclicCircle.normSq_pos (z : ObeliskV6.Forms.Gauss.GQ) (h : z ≠ 0) : 0 < z.normSq
-/
#guard_msgs in
#check ObeliskV6.Bridges.Games.ConcyclicCircle.normSq_pos

/--
info: 'ObeliskV6.Bridges.Games.ConcyclicCircle.circ_exterior' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.Games.ConcyclicCircle.circ_exterior

/--
info: ObeliskV6.Bridges.Games.ConcyclicCircle.circ_exterior (a b c : ObeliskV6.Bridges.Games.ComplexPorts.PC)
  (hab : ObeliskV6.Forms.ComplexChange.br a b ≠ 0) (hbc : ObeliskV6.Forms.ComplexChange.br b c ≠ 0)
  (hca : ObeliskV6.Forms.ComplexChange.br c a ≠ 0) :
  ObeliskV6.Bridges.Games.ConcyclicCircle.hdet (ObeliskV6.Bridges.Games.ConcyclicCircle.circ a b c) < 0
-/
#guard_msgs in
#check ObeliskV6.Bridges.Games.ConcyclicCircle.circ_exterior

/--
info: 'ObeliskV6.Bridges.Games.ConcyclicCircle.circ_ne_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.Games.ConcyclicCircle.circ_ne_zero

/--
info: ObeliskV6.Bridges.Games.ConcyclicCircle.circ_ne_zero (a b c : ObeliskV6.Bridges.Games.ComplexPorts.PC)
  (hab : ObeliskV6.Forms.ComplexChange.br a b ≠ 0) (hbc : ObeliskV6.Forms.ComplexChange.br b c ≠ 0)
  (hca : ObeliskV6.Forms.ComplexChange.br c a ≠ 0) :
  ObeliskV6.Bridges.Games.ConcyclicCircle.circ a b c ≠ { a := 0, b := 0, c := 0, d := 0 }
-/
#guard_msgs in
#check ObeliskV6.Bridges.Games.ConcyclicCircle.circ_ne_zero

/--
info: 'ObeliskV6.Bridges.Games.ConcyclicCircle.concyclic_iff_on_circ' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.Games.ConcyclicCircle.concyclic_iff_on_circ

/--
info: ObeliskV6.Bridges.Games.ConcyclicCircle.concyclic_iff_on_circ (a b c d : ObeliskV6.Bridges.Games.ComplexPorts.PC) :
  ObeliskV6.Bridges.Games.ComplexPorts.Concyclic a b c d ↔
    ObeliskV6.Bridges.Games.ConcyclicCircle.hval (ObeliskV6.Bridges.Games.ConcyclicCircle.circ a b c) d = 0
-/
#guard_msgs in
#check ObeliskV6.Bridges.Games.ConcyclicCircle.concyclic_iff_on_circ

/--
info: 'ObeliskV6.Bridges.Games.ConcyclicCircle.concyclic_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.Games.ConcyclicCircle.concyclic_iff

/--
info: ObeliskV6.Bridges.Games.ConcyclicCircle.concyclic_iff (a b c d : ObeliskV6.Bridges.Games.ComplexPorts.PC)
  (hab : ObeliskV6.Forms.ComplexChange.br a b ≠ 0) (hbc : ObeliskV6.Forms.ComplexChange.br b c ≠ 0)
  (hca : ObeliskV6.Forms.ComplexChange.br c a ≠ 0) :
  ObeliskV6.Bridges.Games.ComplexPorts.Concyclic a b c d ↔
    ∃ (h : ObeliskV6.Bridges.Games.ConcyclicCircle.Herm),
      h ≠ { a := 0, b := 0, c := 0, d := 0 } ∧
        ObeliskV6.Bridges.Games.ConcyclicCircle.hval h a = 0 ∧
          ObeliskV6.Bridges.Games.ConcyclicCircle.hval h b = 0 ∧
            ObeliskV6.Bridges.Games.ConcyclicCircle.hval h c = 0 ∧ ObeliskV6.Bridges.Games.ConcyclicCircle.hval h d = 0
-/
#guard_msgs in
#check ObeliskV6.Bridges.Games.ConcyclicCircle.concyclic_iff

/--
info: 'ObeliskV6.Bridges.Games.ConcyclicCircle.concyclic_circle_witness' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.Games.ConcyclicCircle.concyclic_circle_witness

/--
info: ObeliskV6.Bridges.Games.ConcyclicCircle.concyclic_circle_witness :
  ObeliskV6.Bridges.Games.ConcyclicCircle.hval
      (ObeliskV6.Bridges.Games.ConcyclicCircle.circ ({ re := 1, im := 0 }, { re := 0, im := 0 })
        ({ re := 0, im := 0 }, { re := 1, im := 0 }) ({ re := 1, im := 0 }, { re := 1, im := 0 }))
      ({ re := 1, im := 0 }, { re := 0, im := 0 }) =
    0
-/
#guard_msgs in
#check ObeliskV6.Bridges.Games.ConcyclicCircle.concyclic_circle_witness
