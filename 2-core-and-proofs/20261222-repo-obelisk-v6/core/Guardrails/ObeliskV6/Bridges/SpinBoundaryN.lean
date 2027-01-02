import ObeliskV6.Bridges.SpinBoundaryN

/-! # Guard entries for `ObeliskV6.Bridges.SpinBoundaryN`. See `Guardrails.lean` for the rules. -/

set_option pp.funBinderTypes true
set_option pp.coercions.types true

/-! ## ObeliskV6.Bridges.SpinBoundaryN — `core/ObeliskV6/Bridges/SpinBoundaryN.lean` -/

/--
info: def ObeliskV6.Bridges.SpinBoundaryN.sgn : Bool → Int :=
fun (b : Bool) => if b = true then -1 else 1
-/
#guard_msgs in
#print ObeliskV6.Bridges.SpinBoundaryN.sgn

/--
info: 'ObeliskV6.Bridges.SpinBoundaryN.sgn_xor' does not depend on any axioms
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.SpinBoundaryN.sgn_xor

/--
info: ObeliskV6.Bridges.SpinBoundaryN.sgn_xor (a b : Bool) :
  ObeliskV6.Bridges.SpinBoundaryN.sgn (a ^^ b) =
    ObeliskV6.Bridges.SpinBoundaryN.sgn a * ObeliskV6.Bridges.SpinBoundaryN.sgn b
-/
#guard_msgs in
#check ObeliskV6.Bridges.SpinBoundaryN.sgn_xor

/--
info: 'ObeliskV6.Bridges.SpinBoundaryN.sgn_sq' does not depend on any axioms
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.SpinBoundaryN.sgn_sq

/--
info: ObeliskV6.Bridges.SpinBoundaryN.sgn_sq (a : Bool) :
  ObeliskV6.Bridges.SpinBoundaryN.sgn a * ObeliskV6.Bridges.SpinBoundaryN.sgn a = 1
-/
#guard_msgs in
#check ObeliskV6.Bridges.SpinBoundaryN.sgn_sq

/--
info: def ObeliskV6.Bridges.SpinBoundaryN.dot : Nat → Nat → Nat → Bool :=
fun (x x_1 x_2 : Nat) =>
  Nat.brecOn (motive := fun (x : Nat) => Nat → Nat → Bool) x ObeliskV6.Bridges.SpinBoundaryN.dot._f x_1 x_2
-/
#guard_msgs in
#print ObeliskV6.Bridges.SpinBoundaryN.dot

/--
info: 'ObeliskV6.Bridges.SpinBoundaryN.div2_xor' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.SpinBoundaryN.div2_xor

/--
info: ObeliskV6.Bridges.SpinBoundaryN.div2_xor (s t : Nat) : (s ^^^ t) / 2 = s / 2 ^^^ t / 2
-/
#guard_msgs in
#check ObeliskV6.Bridges.SpinBoundaryN.div2_xor

/--
info: 'ObeliskV6.Bridges.SpinBoundaryN.dot_xor' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.SpinBoundaryN.dot_xor

/--
info: ObeliskV6.Bridges.SpinBoundaryN.dot_xor (n z s t : Nat) :
  ObeliskV6.Bridges.SpinBoundaryN.dot n z (s ^^^ t) =
    (ObeliskV6.Bridges.SpinBoundaryN.dot n z s ^^ ObeliskV6.Bridges.SpinBoundaryN.dot n z t)
-/
#guard_msgs in
#check ObeliskV6.Bridges.SpinBoundaryN.dot_xor

/--
info: def ObeliskV6.Bridges.SpinBoundaryN.xpart : Nat → Nat → Nat :=
fun (x x_1 : Nat) => Nat.brecOn (motive := fun (x : Nat) => Nat → Nat) x ObeliskV6.Bridges.SpinBoundaryN.xpart._f x_1
-/
#guard_msgs in
#print ObeliskV6.Bridges.SpinBoundaryN.xpart

/--
info: def ObeliskV6.Bridges.SpinBoundaryN.zpart : Nat → Nat → Nat :=
fun (x x_1 : Nat) => Nat.brecOn (motive := fun (x : Nat) => Nat → Nat) x ObeliskV6.Bridges.SpinBoundaryN.zpart._f x_1
-/
#guard_msgs in
#print ObeliskV6.Bridges.SpinBoundaryN.zpart

/--
info: 'ObeliskV6.Bridges.SpinBoundaryN.bit_low' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.SpinBoundaryN.bit_low

/--
info: ObeliskV6.Bridges.SpinBoundaryN.bit_low (c : Bool) (y : Nat) : ((if c = true then 1 else 0) + 2 * y).testBit 0 = c
-/
#guard_msgs in
#check ObeliskV6.Bridges.SpinBoundaryN.bit_low

/--
info: 'ObeliskV6.Bridges.SpinBoundaryN.half_low' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.SpinBoundaryN.half_low

/--
info: ObeliskV6.Bridges.SpinBoundaryN.half_low (c : Bool) (y : Nat) : ((if c = true then 1 else 0) + 2 * y) / 2 = y
-/
#guard_msgs in
#check ObeliskV6.Bridges.SpinBoundaryN.half_low

/--
info: 'ObeliskV6.Bridges.SpinBoundaryN.om_dot' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.SpinBoundaryN.om_dot

/--
info: ObeliskV6.Bridges.SpinBoundaryN.om_dot (n v w : Nat) :
  ObeliskV6.Bridges.LagrangianCount.om n v w =
    (ObeliskV6.Bridges.SpinBoundaryN.dot n (ObeliskV6.Bridges.SpinBoundaryN.zpart n w)
        (ObeliskV6.Bridges.SpinBoundaryN.xpart n v) ^^
      ObeliskV6.Bridges.SpinBoundaryN.dot n (ObeliskV6.Bridges.SpinBoundaryN.zpart n v)
        (ObeliskV6.Bridges.SpinBoundaryN.xpart n w))
-/
#guard_msgs in
#check ObeliskV6.Bridges.SpinBoundaryN.om_dot

/--
info: 'ObeliskV6.Bridges.SpinBoundaryN.qf_dot' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.SpinBoundaryN.qf_dot

/--
info: ObeliskV6.Bridges.SpinBoundaryN.qf_dot (n v : Nat) :
  ObeliskV6.Bridges.BosonicCount.qf n v =
    ObeliskV6.Bridges.SpinBoundaryN.dot n (ObeliskV6.Bridges.SpinBoundaryN.zpart n v)
      (ObeliskV6.Bridges.SpinBoundaryN.xpart n v)
-/
#guard_msgs in
#check ObeliskV6.Bridges.SpinBoundaryN.qf_dot

/--
info: @[reducible] def ObeliskV6.Bridges.SpinBoundaryN.State : Type :=
Nat → Int
-/
#guard_msgs in
#print ObeliskV6.Bridges.SpinBoundaryN.State

/--
info: def ObeliskV6.Bridges.SpinBoundaryN.W : Nat →
  Nat → ObeliskV6.Bridges.SpinBoundaryN.State → ObeliskV6.Bridges.SpinBoundaryN.State :=
fun (n v : Nat) (f : ObeliskV6.Bridges.SpinBoundaryN.State) (s : Nat) =>
  ObeliskV6.Bridges.SpinBoundaryN.sgn
      (ObeliskV6.Bridges.SpinBoundaryN.dot n (ObeliskV6.Bridges.SpinBoundaryN.zpart n v)
        (s ^^^ ObeliskV6.Bridges.SpinBoundaryN.xpart n v)) *
    f (s ^^^ ObeliskV6.Bridges.SpinBoundaryN.xpart n v)
-/
#guard_msgs in
#print ObeliskV6.Bridges.SpinBoundaryN.W

/--
info: 'ObeliskV6.Bridges.SpinBoundaryN.W_square' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.SpinBoundaryN.W_square

/--
info: ObeliskV6.Bridges.SpinBoundaryN.W_square (n v : Nat) (f : ObeliskV6.Bridges.SpinBoundaryN.State) (s : Nat) :
  ObeliskV6.Bridges.SpinBoundaryN.W n v (ObeliskV6.Bridges.SpinBoundaryN.W n v f) s =
    ObeliskV6.Bridges.SpinBoundaryN.sgn (ObeliskV6.Bridges.BosonicCount.qf n v) * f s
-/
#guard_msgs in
#check ObeliskV6.Bridges.SpinBoundaryN.W_square

/--
info: 'ObeliskV6.Bridges.SpinBoundaryN.xor_swap' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.SpinBoundaryN.xor_swap

/--
info: ObeliskV6.Bridges.SpinBoundaryN.xor_swap (s x y : Nat) : s ^^^ x ^^^ y = s ^^^ y ^^^ x
-/
#guard_msgs in
#check ObeliskV6.Bridges.SpinBoundaryN.xor_swap

/--
info: 'ObeliskV6.Bridges.SpinBoundaryN.W_comm' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.SpinBoundaryN.W_comm

/--
info: ObeliskV6.Bridges.SpinBoundaryN.W_comm (n v w : Nat) (f : ObeliskV6.Bridges.SpinBoundaryN.State) (s : Nat) :
  ObeliskV6.Bridges.SpinBoundaryN.W n v (ObeliskV6.Bridges.SpinBoundaryN.W n w f) s =
    ObeliskV6.Bridges.SpinBoundaryN.sgn (ObeliskV6.Bridges.LagrangianCount.om n v w) *
      ObeliskV6.Bridges.SpinBoundaryN.W n w (ObeliskV6.Bridges.SpinBoundaryN.W n v f) s
-/
#guard_msgs in
#check ObeliskV6.Bridges.SpinBoundaryN.W_comm

/--
info: 'ObeliskV6.Bridges.SpinBoundaryN.exterior_iff' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.SpinBoundaryN.exterior_iff

/--
info: ObeliskV6.Bridges.SpinBoundaryN.exterior_iff (n v : Nat) :
  (∀ (f : ObeliskV6.Bridges.SpinBoundaryN.State),
      ObeliskV6.Bridges.SpinBoundaryN.W n v (ObeliskV6.Bridges.SpinBoundaryN.W n v f) = f) ↔
    ObeliskV6.Bridges.BosonicCount.qf n v = false
-/
#guard_msgs in
#check ObeliskV6.Bridges.SpinBoundaryN.exterior_iff

/--
info: 'ObeliskV6.Bridges.SpinBoundaryN.interior_iff' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.SpinBoundaryN.interior_iff

/--
info: ObeliskV6.Bridges.SpinBoundaryN.interior_iff (n v : Nat) :
  (∀ (f : ObeliskV6.Bridges.SpinBoundaryN.State) (s : Nat),
      ObeliskV6.Bridges.SpinBoundaryN.W n v (ObeliskV6.Bridges.SpinBoundaryN.W n v f) s = -f s) ↔
    ObeliskV6.Bridges.BosonicCount.qf n v = true
-/
#guard_msgs in
#check ObeliskV6.Bridges.SpinBoundaryN.interior_iff

/--
info: 'ObeliskV6.Bridges.SpinBoundaryN.bosonic_iff_exterior' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.SpinBoundaryN.bosonic_iff_exterior

/--
info: ObeliskV6.Bridges.SpinBoundaryN.bosonic_iff_exterior (n : Nat) (l : List Bool) :
  ObeliskV6.Bridges.BosonicCount.IsBos n l ↔
    ObeliskV6.Bridges.LagrangianCount.IsLag n l ∧
      ∀ (v : Nat),
        v < 4 ^ n →
          ObeliskV6.Bridges.LagrangianCount.mem l v = true →
            ∀ (f : ObeliskV6.Bridges.SpinBoundaryN.State),
              ObeliskV6.Bridges.SpinBoundaryN.W n v (ObeliskV6.Bridges.SpinBoundaryN.W n v f) = f
-/
#guard_msgs in
#check ObeliskV6.Bridges.SpinBoundaryN.bosonic_iff_exterior

/--
info: 'ObeliskV6.Bridges.SpinBoundaryN.one_cell' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.SpinBoundaryN.one_cell

/--
info: ObeliskV6.Bridges.SpinBoundaryN.one_cell :
  ObeliskV6.Bridges.BosonicCount.qf 1 1 = false ∧
    ObeliskV6.Bridges.BosonicCount.qf 1 2 = false ∧ ObeliskV6.Bridges.BosonicCount.qf 1 3 = true
-/
#guard_msgs in
#check ObeliskV6.Bridges.SpinBoundaryN.one_cell
