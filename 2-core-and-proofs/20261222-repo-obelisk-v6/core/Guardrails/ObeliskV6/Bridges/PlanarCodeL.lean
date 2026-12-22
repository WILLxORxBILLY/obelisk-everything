import ObeliskV6.Bridges.PlanarCodeL

/-! # Guard entries for `ObeliskV6.Bridges.PlanarCodeL`. See `Guardrails.lean` for the rules. -/

set_option pp.funBinderTypes true
set_option pp.coercions.types true

/-! ## ObeliskV6.Bridges.PlanarCodeL — `core/ObeliskV6/Bridges/PlanarCodeL.lean` -/

/--
info: def ObeliskV6.Bridges.PlanarCodeL.xCheck : Nat → Nat → Nat → List ObeliskV6.Bridges.PlanarCode.Edge :=
fun (L r c : Nat) =>
  ([ObeliskV6.Bridges.PlanarCode.hE r c, ObeliskV6.Bridges.PlanarCode.hE r (c + 1)] ++
      if r > 0 then [ObeliskV6.Bridges.PlanarCode.vE (r - 1) c] else []) ++
    if r < L - 1 then [ObeliskV6.Bridges.PlanarCode.vE r c] else []
-/
#guard_msgs in
#print ObeliskV6.Bridges.PlanarCodeL.xCheck

/--
info: def ObeliskV6.Bridges.PlanarCodeL.zCheck : Nat → Nat → Nat → List ObeliskV6.Bridges.PlanarCode.Edge :=
fun (L r c : Nat) =>
  ([ObeliskV6.Bridges.PlanarCode.hE r c, ObeliskV6.Bridges.PlanarCode.hE (r + 1) c] ++
      if c > 0 then [ObeliskV6.Bridges.PlanarCode.vE r (c - 1)] else []) ++
    if c < L - 1 then [ObeliskV6.Bridges.PlanarCode.vE r c] else []
-/
#guard_msgs in
#print ObeliskV6.Bridges.PlanarCodeL.zCheck

/--
info: def ObeliskV6.Bridges.PlanarCodeL.zBar : Nat → List ObeliskV6.Bridges.PlanarCode.Edge :=
fun (L : Nat) => List.map (fun (c : Nat) => ObeliskV6.Bridges.PlanarCode.hE 0 c) (List.range L)
-/
#guard_msgs in
#print ObeliskV6.Bridges.PlanarCodeL.zBar

/--
info: def ObeliskV6.Bridges.PlanarCodeL.xBar : Nat → List ObeliskV6.Bridges.PlanarCode.Edge :=
fun (L : Nat) => List.map (fun (r : Nat) => ObeliskV6.Bridges.PlanarCode.hE r 0) (List.range L)
-/
#guard_msgs in
#print ObeliskV6.Bridges.PlanarCodeL.xBar

/--
info: 'ObeliskV6.Bridges.PlanarCodeL.phi_hE' does not depend on any axioms
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.PlanarCodeL.phi_hE

/--
info: ObeliskV6.Bridges.PlanarCodeL.phi_hE (r c : Nat) :
  ObeliskV6.Bridges.PlanarCode.phi (ObeliskV6.Bridges.PlanarCode.hE r c) = ObeliskV6.Bridges.PlanarCode.hE c r
-/
#guard_msgs in
#check ObeliskV6.Bridges.PlanarCodeL.phi_hE

/--
info: 'ObeliskV6.Bridges.PlanarCodeL.phi_vE' does not depend on any axioms
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.PlanarCodeL.phi_vE

/--
info: ObeliskV6.Bridges.PlanarCodeL.phi_vE (r c : Nat) :
  ObeliskV6.Bridges.PlanarCode.phi (ObeliskV6.Bridges.PlanarCode.vE r c) = ObeliskV6.Bridges.PlanarCode.vE c r
-/
#guard_msgs in
#check ObeliskV6.Bridges.PlanarCodeL.phi_vE

/--
info: 'ObeliskV6.Bridges.PlanarCodeL.phi_X_to_Z' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.PlanarCodeL.phi_X_to_Z

/--
info: ObeliskV6.Bridges.PlanarCodeL.phi_X_to_Z (L r c : Nat) :
  List.map ObeliskV6.Bridges.PlanarCode.phi (ObeliskV6.Bridges.PlanarCodeL.xCheck L r c) =
    ObeliskV6.Bridges.PlanarCodeL.zCheck L c r
-/
#guard_msgs in
#check ObeliskV6.Bridges.PlanarCodeL.phi_X_to_Z

/--
info: 'ObeliskV6.Bridges.PlanarCodeL.phi_Z_to_X' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.PlanarCodeL.phi_Z_to_X

/--
info: ObeliskV6.Bridges.PlanarCodeL.phi_Z_to_X (L r c : Nat) :
  List.map ObeliskV6.Bridges.PlanarCode.phi (ObeliskV6.Bridges.PlanarCodeL.zCheck L r c) =
    ObeliskV6.Bridges.PlanarCodeL.xCheck L c r
-/
#guard_msgs in
#check ObeliskV6.Bridges.PlanarCodeL.phi_Z_to_X

/--
info: 'ObeliskV6.Bridges.PlanarCodeL.phi_logicals' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.PlanarCodeL.phi_logicals

/--
info: ObeliskV6.Bridges.PlanarCodeL.phi_logicals (L : Nat) :
  List.map ObeliskV6.Bridges.PlanarCode.phi (ObeliskV6.Bridges.PlanarCodeL.zBar L) =
      ObeliskV6.Bridges.PlanarCodeL.xBar L ∧
    List.map ObeliskV6.Bridges.PlanarCode.phi (ObeliskV6.Bridges.PlanarCodeL.xBar L) =
      ObeliskV6.Bridges.PlanarCodeL.zBar L
-/
#guard_msgs in
#check ObeliskV6.Bridges.PlanarCodeL.phi_logicals

/--
info: 'ObeliskV6.Bridges.PlanarCodeL.overlap_eq' does not depend on any axioms
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.PlanarCodeL.overlap_eq

/--
info: ObeliskV6.Bridges.PlanarCodeL.overlap_eq (s t : List ObeliskV6.Bridges.PlanarCode.Edge) :
  ObeliskV6.Bridges.PlanarCode.overlap s t =
    (List.filter (fun (e : ObeliskV6.Bridges.PlanarCode.Edge) => t.contains e) s).length
-/
#guard_msgs in
#check ObeliskV6.Bridges.PlanarCodeL.overlap_eq

/--
info: 'ObeliskV6.Bridges.PlanarCodeL.z_contains_h' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.PlanarCodeL.z_contains_h

/--
info: ObeliskV6.Bridges.PlanarCodeL.z_contains_h (L r c a b : Nat) :
  (ObeliskV6.Bridges.PlanarCodeL.zCheck L r c).contains (ObeliskV6.Bridges.PlanarCode.hE a b) = true ↔
    (a = r ∨ a = r + 1) ∧ b = c
-/
#guard_msgs in
#check ObeliskV6.Bridges.PlanarCodeL.z_contains_h

/--
info: 'ObeliskV6.Bridges.PlanarCodeL.z_contains_v' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.PlanarCodeL.z_contains_v

/--
info: ObeliskV6.Bridges.PlanarCodeL.z_contains_v (L r c a b : Nat) :
  (ObeliskV6.Bridges.PlanarCodeL.zCheck L r c).contains (ObeliskV6.Bridges.PlanarCode.vE a b) = true ↔
    a = r ∧ (c > 0 ∧ b = c - 1 ∨ c < L - 1 ∧ b = c)
-/
#guard_msgs in
#check ObeliskV6.Bridges.PlanarCodeL.z_contains_v

/--
info: def ObeliskV6.Bridges.PlanarCodeL.ind : List ObeliskV6.Bridges.PlanarCode.Edge →
  ObeliskV6.Bridges.PlanarCode.Edge → Nat :=
fun (t : List ObeliskV6.Bridges.PlanarCode.Edge) (e : ObeliskV6.Bridges.PlanarCode.Edge) =>
  if t.contains e = true then 1 else 0
-/
#guard_msgs in
#print ObeliskV6.Bridges.PlanarCodeL.ind

/--
info: 'ObeliskV6.Bridges.PlanarCodeL.filter_length_eq' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.PlanarCodeL.filter_length_eq

/--
info: ObeliskV6.Bridges.PlanarCodeL.filter_length_eq (t l : List ObeliskV6.Bridges.PlanarCode.Edge) :
  (List.filter (fun (e : ObeliskV6.Bridges.PlanarCode.Edge) => t.contains e) l).length =
    (List.map (ObeliskV6.Bridges.PlanarCodeL.ind t) l).sum
-/
#guard_msgs in
#check ObeliskV6.Bridges.PlanarCodeL.filter_length_eq

/--
info: 'ObeliskV6.Bridges.PlanarCodeL.css' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.PlanarCodeL.css

/--
info: ObeliskV6.Bridges.PlanarCodeL.css (L r c r' c' : Nat) (hc : c < L - 1) (hr' : r' < L - 1) :
  ObeliskV6.Bridges.PlanarCode.overlap (ObeliskV6.Bridges.PlanarCodeL.xCheck L r c)
        (ObeliskV6.Bridges.PlanarCodeL.zCheck L r' c') %
      2 =
    0
-/
#guard_msgs in
#check ObeliskV6.Bridges.PlanarCodeL.css

/--
info: 'ObeliskV6.Bridges.PlanarCodeL.phi_alone_not_symmetry' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.PlanarCodeL.phi_alone_not_symmetry

/--
info: ObeliskV6.Bridges.PlanarCodeL.phi_alone_not_symmetry (L : Nat) (hL : 2 ≤ L) :
  ObeliskV6.Bridges.PlanarCode.overlap
        (List.map ObeliskV6.Bridges.PlanarCode.phi (ObeliskV6.Bridges.PlanarCodeL.xCheck L 0 0))
        (ObeliskV6.Bridges.PlanarCodeL.zCheck L 0 1) %
      2 =
    1
-/
#guard_msgs in
#check ObeliskV6.Bridges.PlanarCodeL.phi_alone_not_symmetry

/--
info: 'ObeliskV6.Bridges.PlanarCodeL.three_recovered' does not depend on any axioms
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.PlanarCodeL.three_recovered

/--
info: ObeliskV6.Bridges.PlanarCodeL.three_recovered (r c : Nat) :
  ObeliskV6.Bridges.PlanarCodeL.xCheck 3 r c = ObeliskV6.Bridges.PlanarCode.xCheck r c ∧
    ObeliskV6.Bridges.PlanarCodeL.zCheck 3 r c = ObeliskV6.Bridges.PlanarCode.zCheck r c
-/
#guard_msgs in
#check ObeliskV6.Bridges.PlanarCodeL.three_recovered

/--
info: 'ObeliskV6.Bridges.PlanarCodeL.planar_code_l_witness' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.PlanarCodeL.planar_code_l_witness

/--
info: ObeliskV6.Bridges.PlanarCodeL.planar_code_l_witness :
  ObeliskV6.Bridges.PlanarCode.overlap
        (List.map ObeliskV6.Bridges.PlanarCode.phi (ObeliskV6.Bridges.PlanarCodeL.xCheck 3 0 0))
        (ObeliskV6.Bridges.PlanarCodeL.zCheck 3 0 1) %
      2 =
    1
-/
#guard_msgs in
#check ObeliskV6.Bridges.PlanarCodeL.planar_code_l_witness
