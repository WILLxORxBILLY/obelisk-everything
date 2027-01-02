import ObeliskV6.Bridges.YetterDrinfeldR4

/-! # Guard entries for `ObeliskV6.Bridges.YetterDrinfeldR4`. See `Guardrails.lean` for the rules. -/

set_option pp.funBinderTypes true
set_option pp.coercions.types true

/-! ## ObeliskV6.Bridges.YetterDrinfeldR4 — `core/ObeliskV6/Bridges/YetterDrinfeldR4.lean` -/

/--
info: @[reducible] def ObeliskV6.Bridges.YetterDrinfeldR4.K : Type :=
Bool × Bool
-/
#guard_msgs in
#print ObeliskV6.Bridges.YetterDrinfeldR4.K

/--
info: def ObeliskV6.Bridges.YetterDrinfeldR4.kmul : ObeliskV6.Bridges.YetterDrinfeldR4.K →
  ObeliskV6.Bridges.YetterDrinfeldR4.K → ObeliskV6.Bridges.YetterDrinfeldR4.K :=
fun (g h : ObeliskV6.Bridges.YetterDrinfeldR4.K) => (g.fst ^^ h.fst, g.snd ^^ h.snd)
-/
#guard_msgs in
#print ObeliskV6.Bridges.YetterDrinfeldR4.kmul

/--
info: def ObeliskV6.Bridges.YetterDrinfeldR4.kone : ObeliskV6.Bridges.YetterDrinfeldR4.K :=
(false, false)
-/
#guard_msgs in
#print ObeliskV6.Bridges.YetterDrinfeldR4.kone

/--
info: def ObeliskV6.Bridges.YetterDrinfeldR4.act : ObeliskV6.Bridges.YetterDrinfeldR4.K → Nat → Nat :=
fun (g : ObeliskV6.Bridges.YetterDrinfeldR4.K) (y : Nat) =>
  (if g.fst = true then ObeliskV6.Bridges.FourStates.q1 else id)
    ((if g.snd = true then ObeliskV6.Bridges.FourStates.q2 else id) y)
-/
#guard_msgs in
#print ObeliskV6.Bridges.YetterDrinfeldR4.act

/--
info: def ObeliskV6.Bridges.YetterDrinfeldR4.deg : Nat → ObeliskV6.Bridges.YetterDrinfeldR4.K :=
fun (x : Nat) => if (x % 2 == 0) = true then (false, true) else (true, false)
-/
#guard_msgs in
#print ObeliskV6.Bridges.YetterDrinfeldR4.deg

/--
info: def ObeliskV6.Bridges.YetterDrinfeldR4.allK : List ObeliskV6.Bridges.YetterDrinfeldR4.K :=
[(false, false), (false, true), (true, false), (true, true)]
-/
#guard_msgs in
#print ObeliskV6.Bridges.YetterDrinfeldR4.allK

/--
info: 'ObeliskV6.Bridges.YetterDrinfeldR4.act_one' does not depend on any axioms
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.YetterDrinfeldR4.act_one

/--
info: ObeliskV6.Bridges.YetterDrinfeldR4.act_one (y : Nat) :
  y < 4 → ObeliskV6.Bridges.YetterDrinfeldR4.act ObeliskV6.Bridges.YetterDrinfeldR4.kone y = y
-/
#guard_msgs in
#check ObeliskV6.Bridges.YetterDrinfeldR4.act_one

/--
info: 'ObeliskV6.Bridges.YetterDrinfeldR4.act_mul' does not depend on any axioms
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.YetterDrinfeldR4.act_mul

/--
info: ObeliskV6.Bridges.YetterDrinfeldR4.act_mul :
  (ObeliskV6.Bridges.YetterDrinfeldR4.allK.all fun (g : ObeliskV6.Bridges.YetterDrinfeldR4.K) =>
      ObeliskV6.Bridges.YetterDrinfeldR4.allK.all fun (h : ObeliskV6.Bridges.YetterDrinfeldR4.K) =>
        ObeliskV6.Bridges.FourStates.L4.all fun (y : Nat) =>
          ObeliskV6.Bridges.YetterDrinfeldR4.act (ObeliskV6.Bridges.YetterDrinfeldR4.kmul g h) y ==
            ObeliskV6.Bridges.YetterDrinfeldR4.act g (ObeliskV6.Bridges.YetterDrinfeldR4.act h y)) =
    true
-/
#guard_msgs in
#check ObeliskV6.Bridges.YetterDrinfeldR4.act_mul

/--
info: 'ObeliskV6.Bridges.YetterDrinfeldR4.act_lt' does not depend on any axioms
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.YetterDrinfeldR4.act_lt

/--
info: ObeliskV6.Bridges.YetterDrinfeldR4.act_lt :
  (ObeliskV6.Bridges.YetterDrinfeldR4.allK.all fun (g : ObeliskV6.Bridges.YetterDrinfeldR4.K) =>
      ObeliskV6.Bridges.FourStates.L4.all fun (y : Nat) => decide (ObeliskV6.Bridges.YetterDrinfeldR4.act g y < 4)) =
    true
-/
#guard_msgs in
#check ObeliskV6.Bridges.YetterDrinfeldR4.act_lt

/--
info: 'ObeliskV6.Bridges.YetterDrinfeldR4.deg_invariant' does not depend on any axioms
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.YetterDrinfeldR4.deg_invariant

/--
info: ObeliskV6.Bridges.YetterDrinfeldR4.deg_invariant :
  (ObeliskV6.Bridges.YetterDrinfeldR4.allK.all fun (g : ObeliskV6.Bridges.YetterDrinfeldR4.K) =>
      ObeliskV6.Bridges.FourStates.L4.all fun (x : Nat) =>
        ObeliskV6.Bridges.YetterDrinfeldR4.deg (ObeliskV6.Bridges.YetterDrinfeldR4.act g x) ==
          ObeliskV6.Bridges.YetterDrinfeldR4.deg x) =
    true
-/
#guard_msgs in
#check ObeliskV6.Bridges.YetterDrinfeldR4.deg_invariant

/--
info: 'ObeliskV6.Bridges.YetterDrinfeldR4.braiding_is_B' does not depend on any axioms
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.YetterDrinfeldR4.braiding_is_B

/--
info: ObeliskV6.Bridges.YetterDrinfeldR4.braiding_is_B (x : Nat) :
  x < 4 →
    ∀ (y : Nat),
      y < 4 →
        ObeliskV6.Bridges.FourStates.Bq (x, y) =
          (ObeliskV6.Bridges.YetterDrinfeldR4.act (ObeliskV6.Bridges.YetterDrinfeldR4.deg x) y, x)
-/
#guard_msgs in
#check ObeliskV6.Bridges.YetterDrinfeldR4.braiding_is_B

/--
info: def ObeliskV6.Bridges.YetterDrinfeldR4.C : (Nat × Nat → Rat) → Nat × Nat → Rat :=
fun (f : Nat × Nat → Rat) (p : Nat × Nat) => f (ObeliskV6.Bridges.FourStates.Bqinv p)
-/
#guard_msgs in
#print ObeliskV6.Bridges.YetterDrinfeldR4.C

/--
info: def ObeliskV6.Bridges.YetterDrinfeldR4.Cinv : (Nat × Nat → Rat) → Nat × Nat → Rat :=
fun (f : Nat × Nat → Rat) (p : Nat × Nat) => f (ObeliskV6.Bridges.FourStates.Bq p)
-/
#guard_msgs in
#print ObeliskV6.Bridges.YetterDrinfeldR4.Cinv

/--
info: def ObeliskV6.Bridges.YetterDrinfeldR4.e2 : Nat → Nat → Nat × Nat → Rat :=
fun (x y : Nat) (p : Nat × Nat) => if p = (x, y) then 1 else 0
-/
#guard_msgs in
#print ObeliskV6.Bridges.YetterDrinfeldR4.e2

/--
info: 'ObeliskV6.Bridges.YetterDrinfeldR4.Bq_inv' does not depend on any axioms
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.YetterDrinfeldR4.Bq_inv

/--
info: ObeliskV6.Bridges.YetterDrinfeldR4.Bq_inv (x : Nat) :
  x < 4 →
    ∀ (y : Nat),
      y < 4 →
        ObeliskV6.Bridges.FourStates.Bqinv (ObeliskV6.Bridges.FourStates.Bq (x, y)) = (x, y) ∧
          ObeliskV6.Bridges.FourStates.Bq (ObeliskV6.Bridges.FourStates.Bqinv (x, y)) = (x, y)
-/
#guard_msgs in
#check ObeliskV6.Bridges.YetterDrinfeldR4.Bq_inv

/--
info: 'ObeliskV6.Bridges.YetterDrinfeldR4.C_basis' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.YetterDrinfeldR4.C_basis

/--
info: ObeliskV6.Bridges.YetterDrinfeldR4.C_basis (x : Nat) :
  x < 4 →
    ∀ (y : Nat),
      y < 4 →
        ∀ (a : Nat),
          a < 4 →
            ∀ (b : Nat),
              b < 4 →
                ObeliskV6.Bridges.YetterDrinfeldR4.C (ObeliskV6.Bridges.YetterDrinfeldR4.e2 x y) (a, b) =
                  ObeliskV6.Bridges.YetterDrinfeldR4.e2 (ObeliskV6.Bridges.FourStates.Bq (x, y)).fst
                    (ObeliskV6.Bridges.FourStates.Bq (x, y)).snd (a, b)
-/
#guard_msgs in
#check ObeliskV6.Bridges.YetterDrinfeldR4.C_basis

/--
info: 'ObeliskV6.Bridges.YetterDrinfeldR4.C_inv' does not depend on any axioms
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.YetterDrinfeldR4.C_inv

/--
info: ObeliskV6.Bridges.YetterDrinfeldR4.C_inv (f : Nat × Nat → Rat) (x : Nat) :
  x < 4 →
    ∀ (y : Nat),
      y < 4 →
        ObeliskV6.Bridges.YetterDrinfeldR4.Cinv (ObeliskV6.Bridges.YetterDrinfeldR4.C f) (x, y) = f (x, y) ∧
          ObeliskV6.Bridges.YetterDrinfeldR4.C (ObeliskV6.Bridges.YetterDrinfeldR4.Cinv f) (x, y) = f (x, y)
-/
#guard_msgs in
#check ObeliskV6.Bridges.YetterDrinfeldR4.C_inv

/--
info: def ObeliskV6.Bridges.YetterDrinfeldR4.B12inv : Nat × Nat × Nat → Nat × Nat × Nat :=
fun (t : Nat × Nat × Nat) =>
  have r := ObeliskV6.Bridges.FourStates.Bqinv (t.fst, t.snd.fst);
  (r.fst, r.snd, t.snd.snd)
-/
#guard_msgs in
#print ObeliskV6.Bridges.YetterDrinfeldR4.B12inv

/--
info: def ObeliskV6.Bridges.YetterDrinfeldR4.B23inv : Nat × Nat × Nat → Nat × Nat × Nat :=
fun (t : Nat × Nat × Nat) =>
  have r := ObeliskV6.Bridges.FourStates.Bqinv (t.snd.fst, t.snd.snd);
  (t.fst, r.fst, r.snd)
-/
#guard_msgs in
#print ObeliskV6.Bridges.YetterDrinfeldR4.B23inv

/--
info: def ObeliskV6.Bridges.YetterDrinfeldR4.C12 : (Nat × Nat × Nat → Rat) → Nat × Nat × Nat → Rat :=
fun (f : Nat × Nat × Nat → Rat) (t : Nat × Nat × Nat) => f (ObeliskV6.Bridges.YetterDrinfeldR4.B12inv t)
-/
#guard_msgs in
#print ObeliskV6.Bridges.YetterDrinfeldR4.C12

/--
info: def ObeliskV6.Bridges.YetterDrinfeldR4.C23 : (Nat × Nat × Nat → Rat) → Nat × Nat × Nat → Rat :=
fun (f : Nat × Nat × Nat → Rat) (t : Nat × Nat × Nat) => f (ObeliskV6.Bridges.YetterDrinfeldR4.B23inv t)
-/
#guard_msgs in
#print ObeliskV6.Bridges.YetterDrinfeldR4.C23

/--
info: 'ObeliskV6.Bridges.YetterDrinfeldR4.inv_braid' does not depend on any axioms
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.YetterDrinfeldR4.inv_braid

/--
info: ObeliskV6.Bridges.YetterDrinfeldR4.inv_braid (a : Nat) :
  a < 4 →
    ∀ (b : Nat),
      b < 4 →
        ∀ (c : Nat),
          c < 4 →
            ObeliskV6.Bridges.YetterDrinfeldR4.B12inv
                (ObeliskV6.Bridges.YetterDrinfeldR4.B23inv (ObeliskV6.Bridges.YetterDrinfeldR4.B12inv (a, b, c))) =
              ObeliskV6.Bridges.YetterDrinfeldR4.B23inv
                (ObeliskV6.Bridges.YetterDrinfeldR4.B12inv (ObeliskV6.Bridges.YetterDrinfeldR4.B23inv (a, b, c)))
-/
#guard_msgs in
#check ObeliskV6.Bridges.YetterDrinfeldR4.inv_braid

/--
info: 'ObeliskV6.Bridges.YetterDrinfeldR4.C_braid' does not depend on any axioms
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.YetterDrinfeldR4.C_braid

/--
info: ObeliskV6.Bridges.YetterDrinfeldR4.C_braid (f : Nat × Nat × Nat → Rat) (a : Nat) :
  a < 4 →
    ∀ (b : Nat),
      b < 4 →
        ∀ (c : Nat),
          c < 4 →
            ObeliskV6.Bridges.YetterDrinfeldR4.C12
                (ObeliskV6.Bridges.YetterDrinfeldR4.C23 (ObeliskV6.Bridges.YetterDrinfeldR4.C12 f)) (a, b, c) =
              ObeliskV6.Bridges.YetterDrinfeldR4.C23
                (ObeliskV6.Bridges.YetterDrinfeldR4.C12 (ObeliskV6.Bridges.YetterDrinfeldR4.C23 f)) (a, b, c)
-/
#guard_msgs in
#check ObeliskV6.Bridges.YetterDrinfeldR4.C_braid

/--
info: 'ObeliskV6.Bridges.YetterDrinfeldR4.C_equivariant' does not depend on any axioms
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.YetterDrinfeldR4.C_equivariant

/--
info: ObeliskV6.Bridges.YetterDrinfeldR4.C_equivariant :
  (ObeliskV6.Bridges.YetterDrinfeldR4.allK.all fun (g : ObeliskV6.Bridges.YetterDrinfeldR4.K) =>
      ObeliskV6.Bridges.FourStates.pairs4.all fun (p : Nat × Nat) =>
        ObeliskV6.Bridges.FourStates.Bq
            (ObeliskV6.Bridges.YetterDrinfeldR4.act g p.fst, ObeliskV6.Bridges.YetterDrinfeldR4.act g p.snd) ==
          (ObeliskV6.Bridges.YetterDrinfeldR4.act g (ObeliskV6.Bridges.FourStates.Bq p).fst,
            ObeliskV6.Bridges.YetterDrinfeldR4.act g (ObeliskV6.Bridges.FourStates.Bq p).snd)) =
    true
-/
#guard_msgs in
#check ObeliskV6.Bridges.YetterDrinfeldR4.C_equivariant

/--
info: 'ObeliskV6.Bridges.YetterDrinfeldR4.C_degree' does not depend on any axioms
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.YetterDrinfeldR4.C_degree

/--
info: ObeliskV6.Bridges.YetterDrinfeldR4.C_degree :
  (ObeliskV6.Bridges.FourStates.pairs4.all fun (p : Nat × Nat) =>
      (ObeliskV6.Bridges.YetterDrinfeldR4.deg (ObeliskV6.Bridges.FourStates.Bq p).fst,
          ObeliskV6.Bridges.YetterDrinfeldR4.deg (ObeliskV6.Bridges.FourStates.Bq p).snd) ==
        (ObeliskV6.Bridges.YetterDrinfeldR4.deg p.snd, ObeliskV6.Bridges.YetterDrinfeldR4.deg p.fst)) =
    true
-/
#guard_msgs in
#check ObeliskV6.Bridges.YetterDrinfeldR4.C_degree

/--
info: 'ObeliskV6.Bridges.YetterDrinfeldR4.double_braiding' does not depend on any axioms
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.YetterDrinfeldR4.double_braiding

/--
info: ObeliskV6.Bridges.YetterDrinfeldR4.double_braiding (x : Nat) :
  x < 4 →
    ∀ (y : Nat),
      y < 4 →
        ObeliskV6.Bridges.FourStates.Bq (ObeliskV6.Bridges.FourStates.Bq (x, y)) =
          (ObeliskV6.Bridges.YetterDrinfeldR4.act (ObeliskV6.Bridges.YetterDrinfeldR4.deg y) x,
            ObeliskV6.Bridges.YetterDrinfeldR4.act (ObeliskV6.Bridges.YetterDrinfeldR4.deg x) y)
-/
#guard_msgs in
#check ObeliskV6.Bridges.YetterDrinfeldR4.double_braiding

/--
info: 'ObeliskV6.Bridges.YetterDrinfeldR4.deg_eq_iff_over' does not depend on any axioms
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.YetterDrinfeldR4.deg_eq_iff_over

/--
info: ObeliskV6.Bridges.YetterDrinfeldR4.deg_eq_iff_over (x : Nat) :
  x < 4 →
    ∀ (y : Nat),
      y < 4 →
        (ObeliskV6.Bridges.YetterDrinfeldR4.deg x = ObeliskV6.Bridges.YetterDrinfeldR4.deg y ↔
          ObeliskV6.Bridges.ToricDatum.over x = ObeliskV6.Bridges.ToricDatum.over y)
-/
#guard_msgs in
#check ObeliskV6.Bridges.YetterDrinfeldR4.deg_eq_iff_over

/--
info: 'ObeliskV6.Bridges.YetterDrinfeldR4.double_braiding_trivial_iff' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.YetterDrinfeldR4.double_braiding_trivial_iff

/--
info: ObeliskV6.Bridges.YetterDrinfeldR4.double_braiding_trivial_iff (x : Nat) :
  x < 4 →
    ∀ (y : Nat),
      y < 4 →
        ((∀ (a : Nat),
            a < 4 →
              ∀ (b : Nat),
                b < 4 →
                  ObeliskV6.Bridges.YetterDrinfeldR4.C
                      (ObeliskV6.Bridges.YetterDrinfeldR4.C (ObeliskV6.Bridges.YetterDrinfeldR4.e2 x y)) (a, b) =
                    ObeliskV6.Bridges.YetterDrinfeldR4.e2 x y (a, b)) ↔
          ObeliskV6.Bridges.LadderSurface.chi (ObeliskV6.Bridges.ToricDatum.over x)
              (ObeliskV6.Bridges.ToricDatum.over y) =
            0)
-/
#guard_msgs in
#check ObeliskV6.Bridges.YetterDrinfeldR4.double_braiding_trivial_iff

/--
info: 'ObeliskV6.Bridges.YetterDrinfeldR4.yetter_drinfeld_r4_witness' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.YetterDrinfeldR4.yetter_drinfeld_r4_witness

/--
info: ObeliskV6.Bridges.YetterDrinfeldR4.yetter_drinfeld_r4_witness :
  ObeliskV6.Bridges.FourStates.Bq (ObeliskV6.Bridges.FourStates.Bq (1, 2)) =
    (ObeliskV6.Bridges.YetterDrinfeldR4.act (ObeliskV6.Bridges.YetterDrinfeldR4.deg 2) 1,
      ObeliskV6.Bridges.YetterDrinfeldR4.act (ObeliskV6.Bridges.YetterDrinfeldR4.deg 1) 2)
-/
#guard_msgs in
#check ObeliskV6.Bridges.YetterDrinfeldR4.yetter_drinfeld_r4_witness
