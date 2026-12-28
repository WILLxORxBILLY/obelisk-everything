import ObeliskV6.Bridges.FareyRigidity

/-! # Guard entries for `ObeliskV6.Bridges.FareyRigidity`. See `Guardrails.lean` for the rules. -/

set_option pp.funBinderTypes true
set_option pp.coercions.types true

/-! ## ObeliskV6.Bridges.FareyRigidity — `core/ObeliskV6/Bridges/FareyRigidity.lean` -/

/--
info: @[reducible] def ObeliskV6.Bridges.FareyRigidity.V : Type :=
Int × Int
-/
#guard_msgs in
#print ObeliskV6.Bridges.FareyRigidity.V

/--
info: def ObeliskV6.Bridges.FareyRigidity.fareyDet : ObeliskV6.Bridges.FareyRigidity.V →
  ObeliskV6.Bridges.FareyRigidity.V → Int :=
fun (u w : ObeliskV6.Bridges.FareyRigidity.V) => u.fst * w.snd - u.snd * w.fst
-/
#guard_msgs in
#print ObeliskV6.Bridges.FareyRigidity.fareyDet

/--
info: def ObeliskV6.Bridges.FareyRigidity.add : ObeliskV6.Bridges.FareyRigidity.V →
  ObeliskV6.Bridges.FareyRigidity.V → ObeliskV6.Bridges.FareyRigidity.V :=
fun (u w : ObeliskV6.Bridges.FareyRigidity.V) => (u.fst + w.fst, u.snd + w.snd)
-/
#guard_msgs in
#print ObeliskV6.Bridges.FareyRigidity.add

/--
info: def ObeliskV6.Bridges.FareyRigidity.sub : ObeliskV6.Bridges.FareyRigidity.V →
  ObeliskV6.Bridges.FareyRigidity.V → ObeliskV6.Bridges.FareyRigidity.V :=
fun (u w : ObeliskV6.Bridges.FareyRigidity.V) => (u.fst - w.fst, u.snd - w.snd)
-/
#guard_msgs in
#print ObeliskV6.Bridges.FareyRigidity.sub

/--
info: def ObeliskV6.Bridges.FareyRigidity.Same : ObeliskV6.Bridges.FareyRigidity.V →
  ObeliskV6.Bridges.FareyRigidity.V → Prop :=
fun (u w : ObeliskV6.Bridges.FareyRigidity.V) => u = w ∨ u = (-w.fst, -w.snd)
-/
#guard_msgs in
#print ObeliskV6.Bridges.FareyRigidity.Same

/--
info: def ObeliskV6.Bridges.FareyRigidity.Adj : ObeliskV6.Bridges.FareyRigidity.V →
  ObeliskV6.Bridges.FareyRigidity.V → Prop :=
fun (u w : ObeliskV6.Bridges.FareyRigidity.V) =>
  ObeliskV6.Bridges.FareyRigidity.fareyDet u w = 1 ∨ ObeliskV6.Bridges.FareyRigidity.fareyDet u w = -1
-/
#guard_msgs in
#print ObeliskV6.Bridges.FareyRigidity.Adj

/--
info: 'ObeliskV6.Bridges.FareyRigidity.same_refl' does not depend on any axioms
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.FareyRigidity.same_refl

/--
info: ObeliskV6.Bridges.FareyRigidity.same_refl (u : ObeliskV6.Bridges.FareyRigidity.V) :
  ObeliskV6.Bridges.FareyRigidity.Same u u
-/
#guard_msgs in
#check ObeliskV6.Bridges.FareyRigidity.same_refl

/--
info: 'ObeliskV6.Bridges.FareyRigidity.same_symm' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.FareyRigidity.same_symm

/--
info: ObeliskV6.Bridges.FareyRigidity.same_symm {u w : ObeliskV6.Bridges.FareyRigidity.V}
  (h : ObeliskV6.Bridges.FareyRigidity.Same u w) : ObeliskV6.Bridges.FareyRigidity.Same w u
-/
#guard_msgs in
#check ObeliskV6.Bridges.FareyRigidity.same_symm

/--
info: 'ObeliskV6.Bridges.FareyRigidity.same_trans' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.FareyRigidity.same_trans

/--
info: ObeliskV6.Bridges.FareyRigidity.same_trans {u w x : ObeliskV6.Bridges.FareyRigidity.V}
  (h : ObeliskV6.Bridges.FareyRigidity.Same u w) (h' : ObeliskV6.Bridges.FareyRigidity.Same w x) :
  ObeliskV6.Bridges.FareyRigidity.Same u x
-/
#guard_msgs in
#check ObeliskV6.Bridges.FareyRigidity.same_trans

/--
info: 'ObeliskV6.Bridges.FareyRigidity.same_iff' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.FareyRigidity.same_iff

/--
info: ObeliskV6.Bridges.FareyRigidity.same_iff (u w : ObeliskV6.Bridges.FareyRigidity.V) :
  ObeliskV6.Bridges.FareyRigidity.Same u w ↔ u.fst = w.fst ∧ u.snd = w.snd ∨ u.fst = -w.fst ∧ u.snd = -w.snd
-/
#guard_msgs in
#check ObeliskV6.Bridges.FareyRigidity.same_iff

/--
info: 'ObeliskV6.Bridges.FareyRigidity.adj_same' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.FareyRigidity.adj_same

/--
info: ObeliskV6.Bridges.FareyRigidity.adj_same {u u' w w' : ObeliskV6.Bridges.FareyRigidity.V}
  (hu : ObeliskV6.Bridges.FareyRigidity.Same u u') (hw : ObeliskV6.Bridges.FareyRigidity.Same w w')
  (h : ObeliskV6.Bridges.FareyRigidity.Adj u w) : ObeliskV6.Bridges.FareyRigidity.Adj u' w'
-/
#guard_msgs in
#check ObeliskV6.Bridges.FareyRigidity.adj_same

/--
info: 'ObeliskV6.Bridges.FareyRigidity.common_neighbours' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.FareyRigidity.common_neighbours

/--
info: ObeliskV6.Bridges.FareyRigidity.common_neighbours (a b x : ObeliskV6.Bridges.FareyRigidity.V)
  (hab : ObeliskV6.Bridges.FareyRigidity.fareyDet a b = 1) (ha : ObeliskV6.Bridges.FareyRigidity.Adj a x)
  (hb : ObeliskV6.Bridges.FareyRigidity.Adj x b) :
  ObeliskV6.Bridges.FareyRigidity.Same x (ObeliskV6.Bridges.FareyRigidity.add a b) ∨
    ObeliskV6.Bridges.FareyRigidity.Same x (ObeliskV6.Bridges.FareyRigidity.sub a b)
-/
#guard_msgs in
#check ObeliskV6.Bridges.FareyRigidity.common_neighbours

/--
info: 'ObeliskV6.Bridges.FareyRigidity.add_ne_sub' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.FareyRigidity.add_ne_sub

/--
info: ObeliskV6.Bridges.FareyRigidity.add_ne_sub (a b : ObeliskV6.Bridges.FareyRigidity.V)
  (hab : ObeliskV6.Bridges.FareyRigidity.fareyDet a b = 1) :
  ¬ObeliskV6.Bridges.FareyRigidity.Same (ObeliskV6.Bridges.FareyRigidity.add a b)
      (ObeliskV6.Bridges.FareyRigidity.sub a b)
-/
#guard_msgs in
#check ObeliskV6.Bridges.FareyRigidity.add_ne_sub

/--
info: 'ObeliskV6.Bridges.FareyRigidity.adj_add' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.FareyRigidity.adj_add

/--
info: ObeliskV6.Bridges.FareyRigidity.adj_add (a b : ObeliskV6.Bridges.FareyRigidity.V)
  (hab : ObeliskV6.Bridges.FareyRigidity.fareyDet a b = 1) :
  ObeliskV6.Bridges.FareyRigidity.Adj a (ObeliskV6.Bridges.FareyRigidity.add a b) ∧
    ObeliskV6.Bridges.FareyRigidity.Adj (ObeliskV6.Bridges.FareyRigidity.add a b) b
-/
#guard_msgs in
#check ObeliskV6.Bridges.FareyRigidity.adj_add

/--
info: 'ObeliskV6.Bridges.FareyRigidity.adj_sub' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.FareyRigidity.adj_sub

/--
info: ObeliskV6.Bridges.FareyRigidity.adj_sub (a b : ObeliskV6.Bridges.FareyRigidity.V)
  (hab : ObeliskV6.Bridges.FareyRigidity.fareyDet a b = 1) :
  ObeliskV6.Bridges.FareyRigidity.Adj a (ObeliskV6.Bridges.FareyRigidity.sub a b) ∧
    ObeliskV6.Bridges.FareyRigidity.Adj (ObeliskV6.Bridges.FareyRigidity.sub a b) b
-/
#guard_msgs in
#check ObeliskV6.Bridges.FareyRigidity.adj_sub

/--
info: def ObeliskV6.Bridges.FareyRigidity.act : ObeliskV6.Forms.HarmonicQuadruple.M2 Int →
  ObeliskV6.Bridges.FareyRigidity.V → ObeliskV6.Bridges.FareyRigidity.V :=
fun (M : ObeliskV6.Forms.HarmonicQuadruple.M2 Int) (u : ObeliskV6.Bridges.FareyRigidity.V) =>
  (M.a * u.fst + M.b * u.snd, M.c * u.fst + M.d * u.snd)
-/
#guard_msgs in
#print ObeliskV6.Bridges.FareyRigidity.act

/--
info: 'ObeliskV6.Bridges.FareyRigidity.det_act' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.FareyRigidity.det_act

/--
info: ObeliskV6.Bridges.FareyRigidity.det_act (M : ObeliskV6.Forms.HarmonicQuadruple.M2 Int)
  (u w : ObeliskV6.Bridges.FareyRigidity.V) :
  ObeliskV6.Bridges.FareyRigidity.fareyDet (ObeliskV6.Bridges.FareyRigidity.act M u)
      (ObeliskV6.Bridges.FareyRigidity.act M w) =
    ObeliskV6.Bridges.ModularCover.detI M * ObeliskV6.Bridges.FareyRigidity.fareyDet u w
-/
#guard_msgs in
#check ObeliskV6.Bridges.FareyRigidity.det_act

/--
info: 'ObeliskV6.Bridges.FareyRigidity.sl2_preserves' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.FareyRigidity.sl2_preserves

/--
info: ObeliskV6.Bridges.FareyRigidity.sl2_preserves (M : ObeliskV6.Forms.HarmonicQuadruple.M2 Int)
  (hM : ObeliskV6.Bridges.ModularCover.detI M = 1) (u w : ObeliskV6.Bridges.FareyRigidity.V) :
  ObeliskV6.Bridges.FareyRigidity.Adj u w ↔
    ObeliskV6.Bridges.FareyRigidity.Adj (ObeliskV6.Bridges.FareyRigidity.act M u)
      (ObeliskV6.Bridges.FareyRigidity.act M w)
-/
#guard_msgs in
#check ObeliskV6.Bridges.FareyRigidity.sl2_preserves

/--
info: inductive ObeliskV6.Bridges.FareyRigidity.GenR : ObeliskV6.Forms.HarmonicQuadruple.M2 Int → Prop
number of parameters: 0
constructors:
ObeliskV6.Bridges.FareyRigidity.GenR.one : ObeliskV6.Bridges.FareyRigidity.GenR ObeliskV6.Forms.HarmonicQuadruple.M2.one
ObeliskV6.Bridges.FareyRigidity.GenR.t : ∀ (M : ObeliskV6.Forms.HarmonicQuadruple.M2 Int),
  ObeliskV6.Bridges.FareyRigidity.GenR M → ObeliskV6.Bridges.FareyRigidity.GenR (M.mul ObeliskV6.Bridges.ModularCover.T)
ObeliskV6.Bridges.FareyRigidity.GenR.ti : ∀ (M : ObeliskV6.Forms.HarmonicQuadruple.M2 Int),
  ObeliskV6.Bridges.FareyRigidity.GenR M →
    ObeliskV6.Bridges.FareyRigidity.GenR (M.mul ObeliskV6.Bridges.ModularCover.Ti)
ObeliskV6.Bridges.FareyRigidity.GenR.u : ∀ (M : ObeliskV6.Forms.HarmonicQuadruple.M2 Int),
  ObeliskV6.Bridges.FareyRigidity.GenR M → ObeliskV6.Bridges.FareyRigidity.GenR (M.mul ObeliskV6.Bridges.ModularCover.U)
ObeliskV6.Bridges.FareyRigidity.GenR.ui : ∀ (M : ObeliskV6.Forms.HarmonicQuadruple.M2 Int),
  ObeliskV6.Bridges.FareyRigidity.GenR M →
    ObeliskV6.Bridges.FareyRigidity.GenR (M.mul ObeliskV6.Bridges.ModularCover.Ui)
-/
#guard_msgs in
#print ObeliskV6.Bridges.FareyRigidity.GenR

/--
info: 'ObeliskV6.Bridges.FareyRigidity.genR_of_gen' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.FareyRigidity.genR_of_gen

/--
info: ObeliskV6.Bridges.FareyRigidity.genR_of_gen (M : ObeliskV6.Forms.HarmonicQuadruple.M2 Int)
  (h : ObeliskV6.Bridges.ModularCover.Gen M) : ObeliskV6.Bridges.FareyRigidity.GenR M.tr
-/
#guard_msgs in
#check ObeliskV6.Bridges.FareyRigidity.genR_of_gen

/--
info: 'ObeliskV6.Bridges.FareyRigidity.genR_all' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.FareyRigidity.genR_all

/--
info: ObeliskV6.Bridges.FareyRigidity.genR_all (M : ObeliskV6.Forms.HarmonicQuadruple.M2 Int)
  (hM : ObeliskV6.Bridges.ModularCover.detI M = 1) : ObeliskV6.Bridges.FareyRigidity.GenR M
-/
#guard_msgs in
#check ObeliskV6.Bridges.FareyRigidity.genR_all

/--
info: 'ObeliskV6.Bridges.FareyRigidity.genR_det' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.FareyRigidity.genR_det

/--
info: ObeliskV6.Bridges.FareyRigidity.genR_det (M : ObeliskV6.Forms.HarmonicQuadruple.M2 Int)
  (h : ObeliskV6.Bridges.FareyRigidity.GenR M) : ObeliskV6.Bridges.ModularCover.detI M = 1
-/
#guard_msgs in
#check ObeliskV6.Bridges.FareyRigidity.genR_det

/--
info: 'ObeliskV6.Bridges.FareyRigidity.fix_same' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.FareyRigidity.fix_same

/--
info: ObeliskV6.Bridges.FareyRigidity.fix_same (φ : ObeliskV6.Bridges.FareyRigidity.V → ObeliskV6.Bridges.FareyRigidity.V)
  (hwd :
    ∀ (u w : ObeliskV6.Bridges.FareyRigidity.V),
      ObeliskV6.Bridges.FareyRigidity.Same u w → ObeliskV6.Bridges.FareyRigidity.Same (φ u) (φ w))
  (u w : ObeliskV6.Bridges.FareyRigidity.V) (h : ObeliskV6.Bridges.FareyRigidity.Same u w)
  (hw : ObeliskV6.Bridges.FareyRigidity.Same (φ w) w) : ObeliskV6.Bridges.FareyRigidity.Same (φ u) u
-/
#guard_msgs in
#check ObeliskV6.Bridges.FareyRigidity.fix_same

/--
info: 'ObeliskV6.Bridges.FareyRigidity.fix_other' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.FareyRigidity.fix_other

/--
info: ObeliskV6.Bridges.FareyRigidity.fix_other (φ : ObeliskV6.Bridges.FareyRigidity.V → ObeliskV6.Bridges.FareyRigidity.V)
  (hadj :
    ∀ (u w : ObeliskV6.Bridges.FareyRigidity.V),
      ObeliskV6.Bridges.FareyRigidity.Adj u w → ObeliskV6.Bridges.FareyRigidity.Adj (φ u) (φ w))
  (hinj :
    ∀ (u w : ObeliskV6.Bridges.FareyRigidity.V),
      ObeliskV6.Bridges.FareyRigidity.Same (φ u) (φ w) → ObeliskV6.Bridges.FareyRigidity.Same u w)
  (a b : ObeliskV6.Bridges.FareyRigidity.V) (hab : ObeliskV6.Bridges.FareyRigidity.fareyDet a b = 1)
  (ha : ObeliskV6.Bridges.FareyRigidity.Same (φ a) a) (hb : ObeliskV6.Bridges.FareyRigidity.Same (φ b) b)
  (x y : ObeliskV6.Bridges.FareyRigidity.V)
  (hxy :
    x = ObeliskV6.Bridges.FareyRigidity.add a b ∧ y = ObeliskV6.Bridges.FareyRigidity.sub a b ∨
      x = ObeliskV6.Bridges.FareyRigidity.sub a b ∧ y = ObeliskV6.Bridges.FareyRigidity.add a b)
  (hy : ObeliskV6.Bridges.FareyRigidity.Same (φ y) y) : ObeliskV6.Bridges.FareyRigidity.Same (φ x) x
-/
#guard_msgs in
#check ObeliskV6.Bridges.FareyRigidity.fix_other

/--
info: def ObeliskV6.Bridges.FareyRigidity.Fixed : (ObeliskV6.Bridges.FareyRigidity.V → ObeliskV6.Bridges.FareyRigidity.V) →
  ObeliskV6.Forms.HarmonicQuadruple.M2 Int → Prop :=
fun (φ : ObeliskV6.Bridges.FareyRigidity.V → ObeliskV6.Bridges.FareyRigidity.V)
    (M : ObeliskV6.Forms.HarmonicQuadruple.M2 Int) =>
  ObeliskV6.Bridges.FareyRigidity.Same (φ (M.a, M.c)) (M.a, M.c) ∧
    ObeliskV6.Bridges.FareyRigidity.Same (φ (M.b, M.d)) (M.b, M.d) ∧
      ObeliskV6.Bridges.FareyRigidity.Same (φ (M.a + M.b, M.c + M.d)) (M.a + M.b, M.c + M.d)
-/
#guard_msgs in
#print ObeliskV6.Bridges.FareyRigidity.Fixed

/--
info: 'ObeliskV6.Bridges.FareyRigidity.fixed_step' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.FareyRigidity.fixed_step

/--
info: ObeliskV6.Bridges.FareyRigidity.fixed_step (φ : ObeliskV6.Bridges.FareyRigidity.V → ObeliskV6.Bridges.FareyRigidity.V)
  (hwd :
    ∀ (u w : ObeliskV6.Bridges.FareyRigidity.V),
      ObeliskV6.Bridges.FareyRigidity.Same u w → ObeliskV6.Bridges.FareyRigidity.Same (φ u) (φ w))
  (hadj :
    ∀ (u w : ObeliskV6.Bridges.FareyRigidity.V),
      ObeliskV6.Bridges.FareyRigidity.Adj u w → ObeliskV6.Bridges.FareyRigidity.Adj (φ u) (φ w))
  (hinj :
    ∀ (u w : ObeliskV6.Bridges.FareyRigidity.V),
      ObeliskV6.Bridges.FareyRigidity.Same (φ u) (φ w) → ObeliskV6.Bridges.FareyRigidity.Same u w)
  (M : ObeliskV6.Forms.HarmonicQuadruple.M2 Int) (hM : ObeliskV6.Bridges.FareyRigidity.GenR M)
  (hf : ObeliskV6.Bridges.FareyRigidity.Fixed φ M) :
  ObeliskV6.Bridges.FareyRigidity.Fixed φ (M.mul ObeliskV6.Bridges.ModularCover.T) ∧
    ObeliskV6.Bridges.FareyRigidity.Fixed φ (M.mul ObeliskV6.Bridges.ModularCover.Ti) ∧
      ObeliskV6.Bridges.FareyRigidity.Fixed φ (M.mul ObeliskV6.Bridges.ModularCover.U) ∧
        ObeliskV6.Bridges.FareyRigidity.Fixed φ (M.mul ObeliskV6.Bridges.ModularCover.Ui)
-/
#guard_msgs in
#check ObeliskV6.Bridges.FareyRigidity.fixed_step

/--
info: 'ObeliskV6.Bridges.FareyRigidity.rigidity' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.FareyRigidity.rigidity

/--
info: ObeliskV6.Bridges.FareyRigidity.rigidity (φ : ObeliskV6.Bridges.FareyRigidity.V → ObeliskV6.Bridges.FareyRigidity.V)
  (hwd :
    ∀ (u w : ObeliskV6.Bridges.FareyRigidity.V),
      ObeliskV6.Bridges.FareyRigidity.Same u w → ObeliskV6.Bridges.FareyRigidity.Same (φ u) (φ w))
  (hadj :
    ∀ (u w : ObeliskV6.Bridges.FareyRigidity.V),
      ObeliskV6.Bridges.FareyRigidity.Adj u w → ObeliskV6.Bridges.FareyRigidity.Adj (φ u) (φ w))
  (hinj :
    ∀ (u w : ObeliskV6.Bridges.FareyRigidity.V),
      ObeliskV6.Bridges.FareyRigidity.Same (φ u) (φ w) → ObeliskV6.Bridges.FareyRigidity.Same u w)
  (h0 : ObeliskV6.Bridges.FareyRigidity.Same (φ (1, 0)) (1, 0))
  (h1 : ObeliskV6.Bridges.FareyRigidity.Same (φ (0, 1)) (0, 1))
  (h2 : ObeliskV6.Bridges.FareyRigidity.Same (φ (1, 1)) (1, 1)) (u v : ObeliskV6.Bridges.FareyRigidity.V)
  (huv : ObeliskV6.Bridges.FareyRigidity.fareyDet u v = 1) : ObeliskV6.Bridges.FareyRigidity.Same (φ u) u
-/
#guard_msgs in
#check ObeliskV6.Bridges.FareyRigidity.rigidity

/--
info: 'ObeliskV6.Bridges.FareyRigidity.farey_rigidity_witness' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.FareyRigidity.farey_rigidity_witness

/--
info: ObeliskV6.Bridges.FareyRigidity.farey_rigidity_witness :
  ObeliskV6.Bridges.FareyRigidity.Adj (1, 0) (ObeliskV6.Bridges.FareyRigidity.add (1, 0) (0, 1))
-/
#guard_msgs in
#check ObeliskV6.Bridges.FareyRigidity.farey_rigidity_witness
