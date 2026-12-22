import ObeliskV6.Bridges.EvenYPath

/-! # Guard entries for `ObeliskV6.Bridges.EvenYPath`. See `Guardrails.lean` for the rules. -/

set_option pp.funBinderTypes true
set_option pp.coercions.types true

/-! ## ObeliskV6.Bridges.EvenYPath — `core/ObeliskV6/Bridges/EvenYPath.lean` -/

/--
info: def ObeliskV6.Bridges.EvenYPath.lI : Bool × Bool :=
(false, false)
-/
#guard_msgs in
#print ObeliskV6.Bridges.EvenYPath.lI

/--
info: def ObeliskV6.Bridges.EvenYPath.lX : Bool × Bool :=
(true, false)
-/
#guard_msgs in
#print ObeliskV6.Bridges.EvenYPath.lX

/--
info: def ObeliskV6.Bridges.EvenYPath.lZ : Bool × Bool :=
(false, true)
-/
#guard_msgs in
#print ObeliskV6.Bridges.EvenYPath.lZ

/--
info: def ObeliskV6.Bridges.EvenYPath.lY : Bool × Bool :=
(true, true)
-/
#guard_msgs in
#print ObeliskV6.Bridges.EvenYPath.lY

/--
info: def ObeliskV6.Bridges.EvenYPath.noY : ObeliskV6.Bridges.EvenYCount.Str → Prop :=
fun (u : ObeliskV6.Bridges.EvenYCount.Str) => (List.all u fun (p : Bool × Bool) => !(p.fst && p.snd)) = true
-/
#guard_msgs in
#print ObeliskV6.Bridges.EvenYPath.noY

/--
info: def ObeliskV6.Bridges.EvenYPath.pathG : Nat → List ObeliskV6.Bridges.EvenYCount.Str :=
fun (x : Nat) => Nat.brecOn x ObeliskV6.Bridges.EvenYPath.pathG._f
-/
#guard_msgs in
#print ObeliskV6.Bridges.EvenYPath.pathG

/--
info: 'ObeliskV6.Bridges.EvenYPath.ypar_rep' does not depend on any axioms
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.EvenYPath.ypar_rep

/--
info: ObeliskV6.Bridges.EvenYPath.ypar_rep (n : Nat) :
  ObeliskV6.Bridges.EvenYCount.ypar (List.replicate n ObeliskV6.Bridges.EvenYPath.lI) = false
-/
#guard_msgs in
#check ObeliskV6.Bridges.EvenYPath.ypar_rep

/--
info: 'ObeliskV6.Bridges.EvenYPath.pathG_odd' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.EvenYPath.pathG_odd

/--
info: ObeliskV6.Bridges.EvenYPath.pathG_odd (n : Nat) (g : ObeliskV6.Bridges.EvenYCount.Str) :
  g ∈ ObeliskV6.Bridges.EvenYPath.pathG n → ObeliskV6.Bridges.EvenYCount.ypar g = true
-/
#guard_msgs in
#check ObeliskV6.Bridges.EvenYPath.pathG_odd

/--
info: 'ObeliskV6.Bridges.EvenYPath.pathG_length' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.EvenYPath.pathG_length

/--
info: ObeliskV6.Bridges.EvenYPath.pathG_length (n : Nat) (g : ObeliskV6.Bridges.EvenYCount.Str) :
  g ∈ ObeliskV6.Bridges.EvenYPath.pathG n → List.length g = n
-/
#guard_msgs in
#check ObeliskV6.Bridges.EvenYPath.pathG_length

/--
info: 'ObeliskV6.Bridges.EvenYPath.xorS_rep' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.EvenYPath.xorS_rep

/--
info: ObeliskV6.Bridges.EvenYPath.xorS_rep (w : ObeliskV6.Bridges.EvenYCount.Str) :
  ObeliskV6.Bridges.EvenYCount.xorS w (List.replicate (List.length w) ObeliskV6.Bridges.EvenYPath.lI) = w
-/
#guard_msgs in
#check ObeliskV6.Bridges.EvenYPath.xorS_rep

/--
info: 'ObeliskV6.Bridges.EvenYPath.sympl_rep' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.EvenYPath.sympl_rep

/--
info: ObeliskV6.Bridges.EvenYPath.sympl_rep (w : ObeliskV6.Bridges.EvenYCount.Str) :
  ObeliskV6.Bridges.EvenYCount.sympl w (List.replicate (List.length w) ObeliskV6.Bridges.EvenYPath.lI) = false
-/
#guard_msgs in
#check ObeliskV6.Bridges.EvenYPath.sympl_rep

/--
info: 'ObeliskV6.Bridges.EvenYPath.xorS_rep'' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.EvenYPath.xorS_rep'

/--
info: ObeliskV6.Bridges.EvenYPath.xorS_rep' (w : ObeliskV6.Bridges.EvenYCount.Str) :
  ObeliskV6.Bridges.EvenYCount.xorS w (List.replicate (List.length w) (false, false)) = w
-/
#guard_msgs in
#check ObeliskV6.Bridges.EvenYPath.xorS_rep'

/--
info: 'ObeliskV6.Bridges.EvenYPath.sympl_rep'' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.EvenYPath.sympl_rep'

/--
info: ObeliskV6.Bridges.EvenYPath.sympl_rep' (w : ObeliskV6.Bridges.EvenYCount.Str) :
  ObeliskV6.Bridges.EvenYCount.sympl w (List.replicate (List.length w) (false, false)) = false
-/
#guard_msgs in
#check ObeliskV6.Bridges.EvenYPath.sympl_rep'

/--
info: 'ObeliskV6.Bridges.EvenYPath.lift' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.EvenYPath.lift

/--
info: ObeliskV6.Bridges.EvenYPath.lift {n : Nat} (a : Bool × Bool) (ha : (a.fst && a.snd) = false)
  {w : ObeliskV6.Bridges.EvenYCount.Str}
  (h :
    ObeliskV6.Bridges.EvenYCount.Reached (n + 1) ObeliskV6.Bridges.EvenYPath.noY
      (ObeliskV6.Bridges.EvenYPath.pathG (n + 1)) w) :
  ObeliskV6.Bridges.EvenYCount.Reached (n + 2) ObeliskV6.Bridges.EvenYPath.noY
    (ObeliskV6.Bridges.EvenYPath.pathG (n + 2)) (a :: w)
-/
#guard_msgs in
#check ObeliskV6.Bridges.EvenYPath.lift

/--
info: 'ObeliskV6.Bridges.EvenYPath.path_reaches' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.EvenYPath.path_reaches

/--
info: ObeliskV6.Bridges.EvenYPath.path_reaches (n : Nat) (v : ObeliskV6.Bridges.EvenYCount.Str) :
  List.length v = n →
    ObeliskV6.Bridges.EvenYCount.ypar v = false →
      ObeliskV6.Bridges.EvenYCount.Reached n ObeliskV6.Bridges.EvenYPath.noY (ObeliskV6.Bridges.EvenYPath.pathG n) v
-/
#guard_msgs in
#check ObeliskV6.Bridges.EvenYPath.path_reaches

/--
info: 'ObeliskV6.Bridges.EvenYPath.path_exact' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.EvenYPath.path_exact

/--
info: ObeliskV6.Bridges.EvenYPath.path_exact (n : Nat) (v : ObeliskV6.Bridges.EvenYCount.Str) (hl : List.length v = n) :
  ObeliskV6.Bridges.EvenYCount.Reached n ObeliskV6.Bridges.EvenYPath.noY (ObeliskV6.Bridges.EvenYPath.pathG n) v ↔
    ObeliskV6.Bridges.EvenYCount.ypar v = false
-/
#guard_msgs in
#check ObeliskV6.Bridges.EvenYPath.path_exact

/--
info: 'ObeliskV6.Bridges.EvenYPath.even_y_path_witness' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.EvenYPath.even_y_path_witness

/--
info: ObeliskV6.Bridges.EvenYPath.even_y_path_witness :
  ObeliskV6.Bridges.EvenYCount.Reached 2 ObeliskV6.Bridges.EvenYPath.noY (ObeliskV6.Bridges.EvenYPath.pathG 2)
    [(true, true), (true, true)]
-/
#guard_msgs in
#check ObeliskV6.Bridges.EvenYPath.even_y_path_witness
