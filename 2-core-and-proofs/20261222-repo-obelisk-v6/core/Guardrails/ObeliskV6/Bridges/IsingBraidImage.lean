import ObeliskV6.Bridges.IsingBraidImage

/-! # Guard entries for `ObeliskV6.Bridges.IsingBraidImage`. See `Guardrails.lean` for the rules. -/

set_option pp.funBinderTypes true
set_option pp.coercions.types true

/-! ## ObeliskV6.Bridges.IsingBraidImage — `core/ObeliskV6/Bridges/IsingBraidImage.lean` -/

/--
info: structure ObeliskV6.Bridges.IsingBraidImage.BraidM3 : Type
number of parameters: 0
fields:
  ObeliskV6.Bridges.IsingBraidImage.BraidM3.a : Int
  ObeliskV6.Bridges.IsingBraidImage.BraidM3.b : Int
  ObeliskV6.Bridges.IsingBraidImage.BraidM3.c : Int
  ObeliskV6.Bridges.IsingBraidImage.BraidM3.d : Int
  ObeliskV6.Bridges.IsingBraidImage.BraidM3.e : Int
  ObeliskV6.Bridges.IsingBraidImage.BraidM3.f : Int
  ObeliskV6.Bridges.IsingBraidImage.BraidM3.g : Int
  ObeliskV6.Bridges.IsingBraidImage.BraidM3.h : Int
  ObeliskV6.Bridges.IsingBraidImage.BraidM3.i : Int
constructor:
  ObeliskV6.Bridges.IsingBraidImage.BraidM3.mk (a b c d e f g h i : Int) : ObeliskV6.Bridges.IsingBraidImage.BraidM3
-/
#guard_msgs in
#print ObeliskV6.Bridges.IsingBraidImage.BraidM3

/--
info: def ObeliskV6.Bridges.IsingBraidImage.BraidM3.mul : ObeliskV6.Bridges.IsingBraidImage.BraidM3 →
  ObeliskV6.Bridges.IsingBraidImage.BraidM3 → ObeliskV6.Bridges.IsingBraidImage.BraidM3 :=
fun (M N : ObeliskV6.Bridges.IsingBraidImage.BraidM3) =>
  { a := M.a * N.a + M.b * N.d + M.c * N.g, b := M.a * N.b + M.b * N.e + M.c * N.h,
    c := M.a * N.c + M.b * N.f + M.c * N.i, d := M.d * N.a + M.e * N.d + M.f * N.g,
    e := M.d * N.b + M.e * N.e + M.f * N.h, f := M.d * N.c + M.e * N.f + M.f * N.i,
    g := M.g * N.a + M.h * N.d + M.i * N.g, h := M.g * N.b + M.h * N.e + M.i * N.h,
    i := M.g * N.c + M.h * N.f + M.i * N.i }
-/
#guard_msgs in
#print ObeliskV6.Bridges.IsingBraidImage.BraidM3.mul

/--
info: def ObeliskV6.Bridges.IsingBraidImage.BraidM3.one : ObeliskV6.Bridges.IsingBraidImage.BraidM3 :=
{ a := 1, b := 0, c := 0, d := 0, e := 1, f := 0, g := 0, h := 0, i := 1 }
-/
#guard_msgs in
#print ObeliskV6.Bridges.IsingBraidImage.BraidM3.one

/--
info: def ObeliskV6.Bridges.IsingBraidImage.BraidM3.det : ObeliskV6.Bridges.IsingBraidImage.BraidM3 → Int :=
fun (M : ObeliskV6.Bridges.IsingBraidImage.BraidM3) =>
  M.a * (M.e * M.i - M.f * M.h) - M.b * (M.d * M.i - M.f * M.g) + M.c * (M.d * M.h - M.e * M.g)
-/
#guard_msgs in
#print ObeliskV6.Bridges.IsingBraidImage.BraidM3.det

/--
info: def ObeliskV6.Bridges.IsingBraidImage.R1 : ObeliskV6.Bridges.IsingBraidImage.BraidM3 :=
{ a := 1, b := 0, c := 0, d := 0, e := 0, f := -1, g := 0, h := 1, i := 0 }
-/
#guard_msgs in
#print ObeliskV6.Bridges.IsingBraidImage.R1

/--
info: def ObeliskV6.Bridges.IsingBraidImage.R2 : ObeliskV6.Bridges.IsingBraidImage.BraidM3 :=
{ a := 0, b := 0, c := 1, d := 0, e := 1, f := 0, g := -1, h := 0, i := 0 }
-/
#guard_msgs in
#print ObeliskV6.Bridges.IsingBraidImage.R2

/--
info: 'ObeliskV6.Bridges.IsingBraidImage.quarter_turns' does not depend on any axioms
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.IsingBraidImage.quarter_turns

/--
info: ObeliskV6.Bridges.IsingBraidImage.quarter_turns :
  ((ObeliskV6.Bridges.IsingBraidImage.R1.mul ObeliskV6.Bridges.IsingBraidImage.R1).mul
            ObeliskV6.Bridges.IsingBraidImage.R1).mul
        ObeliskV6.Bridges.IsingBraidImage.R1 =
      ObeliskV6.Bridges.IsingBraidImage.BraidM3.one ∧
    ((ObeliskV6.Bridges.IsingBraidImage.R2.mul ObeliskV6.Bridges.IsingBraidImage.R2).mul
              ObeliskV6.Bridges.IsingBraidImage.R2).mul
          ObeliskV6.Bridges.IsingBraidImage.R2 =
        ObeliskV6.Bridges.IsingBraidImage.BraidM3.one ∧
      ObeliskV6.Bridges.IsingBraidImage.R1.mul ObeliskV6.Bridges.IsingBraidImage.R1 ≠
          ObeliskV6.Bridges.IsingBraidImage.BraidM3.one ∧
        ObeliskV6.Bridges.IsingBraidImage.R2.mul ObeliskV6.Bridges.IsingBraidImage.R2 ≠
            ObeliskV6.Bridges.IsingBraidImage.BraidM3.one ∧
          (ObeliskV6.Bridges.IsingBraidImage.R1.mul ObeliskV6.Bridges.IsingBraidImage.R2).mul
              ObeliskV6.Bridges.IsingBraidImage.R1 =
            (ObeliskV6.Bridges.IsingBraidImage.R2.mul ObeliskV6.Bridges.IsingBraidImage.R1).mul
              ObeliskV6.Bridges.IsingBraidImage.R2
-/
#guard_msgs in
#check ObeliskV6.Bridges.IsingBraidImage.quarter_turns

/--
info: def ObeliskV6.Bridges.IsingBraidImage.step : List ObeliskV6.Bridges.IsingBraidImage.BraidM3 →
  List ObeliskV6.Bridges.IsingBraidImage.BraidM3 :=
fun (L : List ObeliskV6.Bridges.IsingBraidImage.BraidM3) =>
  (L ++
        List.map (fun (M : ObeliskV6.Bridges.IsingBraidImage.BraidM3) => M.mul ObeliskV6.Bridges.IsingBraidImage.R1)
          L ++
      List.map (fun (M : ObeliskV6.Bridges.IsingBraidImage.BraidM3) => M.mul ObeliskV6.Bridges.IsingBraidImage.R2)
        L).eraseDups
-/
#guard_msgs in
#print ObeliskV6.Bridges.IsingBraidImage.step

/--
info: def ObeliskV6.Bridges.IsingBraidImage.closureN : Nat → List ObeliskV6.Bridges.IsingBraidImage.BraidM3 :=
fun (x : Nat) => Nat.brecOn x ObeliskV6.Bridges.IsingBraidImage.closureN._f
-/
#guard_msgs in
#print ObeliskV6.Bridges.IsingBraidImage.closureN

/--
info: def ObeliskV6.Bridges.IsingBraidImage.grp : List ObeliskV6.Bridges.IsingBraidImage.BraidM3 :=
ObeliskV6.Bridges.IsingBraidImage.closureN 8
-/
#guard_msgs in
#print ObeliskV6.Bridges.IsingBraidImage.grp

/--
info: def ObeliskV6.Bridges.IsingBraidImage.signedPerms : List ObeliskV6.Bridges.IsingBraidImage.BraidM3 :=
have perms := [(0, 1, 2), (0, 2, 1), (1, 0, 2), (1, 2, 0), (2, 0, 1), (2, 1, 0)];
have signs := [1, -1];
have row := fun (k : Nat) (s : Int) => if k = 0 then (s, 0, 0) else if k = 1 then (0, s, 0) else (0, 0, s);
List.flatMap
  (fun (p : Nat × Nat × Nat) =>
    List.flatMap
      (fun (s1 : Int) =>
        List.flatMap
          (fun (s2 : Int) =>
            List.map
              (fun (s3 : Int) =>
                have r1 := row p.fst s1;
                have r2 := row p.snd.fst s2;
                have r3 := row p.snd.snd s3;
                { a := r1.fst, b := r1.snd.fst, c := r1.snd.snd, d := r2.fst, e := r2.snd.fst, f := r2.snd.snd,
                  g := r3.fst, h := r3.snd.fst, i := r3.snd.snd })
              signs)
          signs)
      signs)
  perms
-/
#guard_msgs in
#print ObeliskV6.Bridges.IsingBraidImage.signedPerms

/--
info: def ObeliskV6.Bridges.IsingBraidImage.rotations : List ObeliskV6.Bridges.IsingBraidImage.BraidM3 :=
List.filter (fun (M : ObeliskV6.Bridges.IsingBraidImage.BraidM3) => M.det == 1)
  ObeliskV6.Bridges.IsingBraidImage.signedPerms
-/
#guard_msgs in
#print ObeliskV6.Bridges.IsingBraidImage.rotations

/--
info: 'ObeliskV6.Bridges.IsingBraidImage.generated' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.IsingBraidImage.generated

/--
info: ObeliskV6.Bridges.IsingBraidImage.generated :
  ObeliskV6.Bridges.IsingBraidImage.grp.length = 24 ∧
    ObeliskV6.Bridges.IsingBraidImage.step ObeliskV6.Bridges.IsingBraidImage.grp =
        ObeliskV6.Bridges.IsingBraidImage.grp ∧
      (ObeliskV6.Bridges.IsingBraidImage.grp.all fun (M : ObeliskV6.Bridges.IsingBraidImage.BraidM3) =>
            ObeliskV6.Bridges.IsingBraidImage.grp.all fun (N : ObeliskV6.Bridges.IsingBraidImage.BraidM3) =>
              ObeliskV6.Bridges.IsingBraidImage.grp.contains (M.mul N)) =
          true ∧
        (ObeliskV6.Bridges.IsingBraidImage.grp.all fun (M : ObeliskV6.Bridges.IsingBraidImage.BraidM3) =>
            ObeliskV6.Bridges.IsingBraidImage.rotations.contains M) =
          true
-/
#guard_msgs in
#check ObeliskV6.Bridges.IsingBraidImage.generated

/--
info: 'ObeliskV6.Bridges.IsingBraidImage.cube_group' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.IsingBraidImage.cube_group

/--
info: ObeliskV6.Bridges.IsingBraidImage.cube_group :
  ObeliskV6.Bridges.IsingBraidImage.rotations.length = 24 ∧
    (ObeliskV6.Bridges.IsingBraidImage.rotations.all fun (M : ObeliskV6.Bridges.IsingBraidImage.BraidM3) =>
          ObeliskV6.Bridges.IsingBraidImage.grp.contains M) =
        true ∧
      ObeliskV6.Bridges.IsingBraidImage.R1.mul ObeliskV6.Bridges.IsingBraidImage.R2 ≠
          ObeliskV6.Bridges.IsingBraidImage.BraidM3.one ∧
        (ObeliskV6.Bridges.IsingBraidImage.R1.mul ObeliskV6.Bridges.IsingBraidImage.R2).mul
              (ObeliskV6.Bridges.IsingBraidImage.R1.mul ObeliskV6.Bridges.IsingBraidImage.R2) ≠
            ObeliskV6.Bridges.IsingBraidImage.BraidM3.one ∧
          ((ObeliskV6.Bridges.IsingBraidImage.R1.mul ObeliskV6.Bridges.IsingBraidImage.R2).mul
                  (ObeliskV6.Bridges.IsingBraidImage.R1.mul ObeliskV6.Bridges.IsingBraidImage.R2)).mul
              (ObeliskV6.Bridges.IsingBraidImage.R1.mul ObeliskV6.Bridges.IsingBraidImage.R2) =
            ObeliskV6.Bridges.IsingBraidImage.BraidM3.one
-/
#guard_msgs in
#check ObeliskV6.Bridges.IsingBraidImage.cube_group
