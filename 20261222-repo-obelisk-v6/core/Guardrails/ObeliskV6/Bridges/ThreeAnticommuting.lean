import ObeliskV6.Bridges.ThreeAnticommuting

/-! # Guard entries for `ObeliskV6.Bridges.ThreeAnticommuting`. See `Guardrails.lean` for the rules. -/

set_option pp.funBinderTypes true
set_option pp.coercions.types true

/-! ## ObeliskV6.Bridges.ThreeAnticommuting — `core/ObeliskV6/Bridges/ThreeAnticommuting.lean` -/

/--
info: def ObeliskV6.Bridges.ThreeAnticommuting.add2 : ObeliskV6.Forms.HarmonicQuadruple.M2 Rat →
  ObeliskV6.Forms.HarmonicQuadruple.M2 Rat → ObeliskV6.Forms.HarmonicQuadruple.M2 Rat :=
fun (M N : ObeliskV6.Forms.HarmonicQuadruple.M2 Rat) =>
  { a := M.a + N.a, b := M.b + N.b, c := M.c + N.c, d := M.d + N.d }
-/
#guard_msgs in
#print ObeliskV6.Bridges.ThreeAnticommuting.add2

/--
info: def ObeliskV6.Bridges.ThreeAnticommuting.Anti : ObeliskV6.Forms.HarmonicQuadruple.M2 Rat →
  ObeliskV6.Forms.HarmonicQuadruple.M2 Rat → Prop :=
fun (A B : ObeliskV6.Forms.HarmonicQuadruple.M2 Rat) =>
  ObeliskV6.Bridges.ThreeAnticommuting.add2 (A.mul B) (B.mul A) = { a := 0, b := 0, c := 0, d := 0 }
-/
#guard_msgs in
#print ObeliskV6.Bridges.ThreeAnticommuting.Anti

/--
info: def ObeliskV6.Bridges.ThreeAnticommuting.Inv : ObeliskV6.Forms.HarmonicQuadruple.M2 Rat → Prop :=
fun (A : ObeliskV6.Forms.HarmonicQuadruple.M2 Rat) => A.mul A = ObeliskV6.Forms.HarmonicQuadruple.M2.one
-/
#guard_msgs in
#print ObeliskV6.Bridges.ThreeAnticommuting.Inv

/--
info: 'ObeliskV6.Bridges.ThreeAnticommuting.traceless_of_anticommute' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.ThreeAnticommuting.traceless_of_anticommute

/--
info: ObeliskV6.Bridges.ThreeAnticommuting.traceless_of_anticommute (A B : ObeliskV6.Forms.HarmonicQuadruple.M2 Rat)
  (hB : ObeliskV6.Bridges.ThreeAnticommuting.Inv B) (h : ObeliskV6.Bridges.ThreeAnticommuting.Anti A B) : A.a + A.d = 0
-/
#guard_msgs in
#check ObeliskV6.Bridges.ThreeAnticommuting.traceless_of_anticommute

/--
info: def ObeliskV6.Bridges.ThreeAnticommuting.form : Rat → Rat → Rat → Rat → Rat → Rat → Rat :=
fun (a b c a' b' c' : Rat) => a * a' + (b * c' + c * b') / 2
-/
#guard_msgs in
#print ObeliskV6.Bridges.ThreeAnticommuting.form

/--
info: def ObeliskV6.Bridges.ThreeAnticommuting.det3 : Rat → Rat → Rat → Rat → Rat → Rat → Rat → Rat → Rat → Rat :=
fun (a b c a' b' c' a'' b'' c'' : Rat) =>
  a * (b' * c'' - c' * b'') - b * (a' * c'' - c' * a'') + c * (a' * b'' - b' * a'')
-/
#guard_msgs in
#print ObeliskV6.Bridges.ThreeAnticommuting.det3

/--
info: 'ObeliskV6.Bridges.ThreeAnticommuting.gram_det' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.ThreeAnticommuting.gram_det

/--
info: ObeliskV6.Bridges.ThreeAnticommuting.gram_det (a b c a' b' c' a'' b'' c'' : Rat) :
  ObeliskV6.Bridges.ThreeAnticommuting.det3 (ObeliskV6.Bridges.ThreeAnticommuting.form a b c a b c)
      (ObeliskV6.Bridges.ThreeAnticommuting.form a b c a' b' c')
      (ObeliskV6.Bridges.ThreeAnticommuting.form a b c a'' b'' c'')
      (ObeliskV6.Bridges.ThreeAnticommuting.form a' b' c' a b c)
      (ObeliskV6.Bridges.ThreeAnticommuting.form a' b' c' a' b' c')
      (ObeliskV6.Bridges.ThreeAnticommuting.form a' b' c' a'' b'' c'')
      (ObeliskV6.Bridges.ThreeAnticommuting.form a'' b'' c'' a b c)
      (ObeliskV6.Bridges.ThreeAnticommuting.form a'' b'' c'' a' b' c')
      (ObeliskV6.Bridges.ThreeAnticommuting.form a'' b'' c'' a'' b'' c'') =
    -(ObeliskV6.Bridges.ThreeAnticommuting.det3 a b c a' b' c' a'' b'' c'' *
          ObeliskV6.Bridges.ThreeAnticommuting.det3 a b c a' b' c' a'' b'' c'') /
      4
-/
#guard_msgs in
#check ObeliskV6.Bridges.ThreeAnticommuting.gram_det

/--
info: 'ObeliskV6.Bridges.ThreeAnticommuting.sq_nn' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.ThreeAnticommuting.sq_nn

/--
info: ObeliskV6.Bridges.ThreeAnticommuting.sq_nn (x : Rat) : 0 ≤ x * x
-/
#guard_msgs in
#check ObeliskV6.Bridges.ThreeAnticommuting.sq_nn

/--
info: 'ObeliskV6.Bridges.ThreeAnticommuting.anti_form' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.ThreeAnticommuting.anti_form

/--
info: ObeliskV6.Bridges.ThreeAnticommuting.anti_form (a b c a' b' c' : Rat) :
  ObeliskV6.Bridges.ThreeAnticommuting.Anti { a := a, b := b, c := c, d := -a }
      { a := a', b := b', c := c', d := -a' } ↔
    ObeliskV6.Bridges.ThreeAnticommuting.form a b c a' b' c' = 0
-/
#guard_msgs in
#check ObeliskV6.Bridges.ThreeAnticommuting.anti_form

/--
info: 'ObeliskV6.Bridges.ThreeAnticommuting.inv_form' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.ThreeAnticommuting.inv_form

/--
info: ObeliskV6.Bridges.ThreeAnticommuting.inv_form (a b c : Rat) :
  ObeliskV6.Bridges.ThreeAnticommuting.Inv { a := a, b := b, c := c, d := -a } ↔
    ObeliskV6.Bridges.ThreeAnticommuting.form a b c a b c = 1
-/
#guard_msgs in
#check ObeliskV6.Bridges.ThreeAnticommuting.inv_form

/--
info: 'ObeliskV6.Bridges.ThreeAnticommuting.no_three_in_two' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.ThreeAnticommuting.no_three_in_two

/--
info: ObeliskV6.Bridges.ThreeAnticommuting.no_three_in_two (A B C : ObeliskV6.Forms.HarmonicQuadruple.M2 Rat)
  (hA : ObeliskV6.Bridges.ThreeAnticommuting.Inv A) (hB : ObeliskV6.Bridges.ThreeAnticommuting.Inv B)
  (hC : ObeliskV6.Bridges.ThreeAnticommuting.Inv C) (hAB : ObeliskV6.Bridges.ThreeAnticommuting.Anti A B)
  (hAC : ObeliskV6.Bridges.ThreeAnticommuting.Anti A C) (hBC : ObeliskV6.Bridges.ThreeAnticommuting.Anti B C) : False
-/
#guard_msgs in
#check ObeliskV6.Bridges.ThreeAnticommuting.no_three_in_two

/--
info: @[reducible] def ObeliskV6.Bridges.ThreeAnticommuting.M4 : Type :=
Fin 4 → Fin 4 → Int
-/
#guard_msgs in
#print ObeliskV6.Bridges.ThreeAnticommuting.M4

/--
info: def ObeliskV6.Bridges.ThreeAnticommuting.mul4 : ObeliskV6.Bridges.ThreeAnticommuting.M4 →
  ObeliskV6.Bridges.ThreeAnticommuting.M4 → ObeliskV6.Bridges.ThreeAnticommuting.M4 :=
fun (M N : ObeliskV6.Bridges.ThreeAnticommuting.M4) (i j : Fin 4) =>
  M i 0 * N 0 j + M i 1 * N 1 j + M i 2 * N 2 j + M i 3 * N 3 j
-/
#guard_msgs in
#print ObeliskV6.Bridges.ThreeAnticommuting.mul4

/--
info: def ObeliskV6.Bridges.ThreeAnticommuting.one4 : ObeliskV6.Bridges.ThreeAnticommuting.M4 :=
fun (i j : Fin 4) => if i = j then 1 else 0
-/
#guard_msgs in
#print ObeliskV6.Bridges.ThreeAnticommuting.one4

/--
info: def ObeliskV6.Bridges.ThreeAnticommuting.neg4 : ObeliskV6.Bridges.ThreeAnticommuting.M4 →
  ObeliskV6.Bridges.ThreeAnticommuting.M4 :=
fun (M : ObeliskV6.Bridges.ThreeAnticommuting.M4) (i j : Fin 4) => -M i j
-/
#guard_msgs in
#print ObeliskV6.Bridges.ThreeAnticommuting.neg4

/--
info: def ObeliskV6.Bridges.ThreeAnticommuting.kron : ObeliskV6.Forms.HarmonicQuadruple.M2 Int →
  ObeliskV6.Forms.HarmonicQuadruple.M2 Int → ObeliskV6.Bridges.ThreeAnticommuting.M4 :=
fun (P Q : ObeliskV6.Forms.HarmonicQuadruple.M2 Int) (r s : Fin 4) =>
  have e := fun (M : ObeliskV6.Forms.HarmonicQuadruple.M2 Int) (i j : Nat) =>
    if i = 0 then if j = 0 then M.a else M.b else if j = 0 then M.c else M.d;
  e P ((↑r : Nat) / 2) ((↑s : Nat) / 2) * e Q ((↑r : Nat) % 2) ((↑s : Nat) % 2)
-/
#guard_msgs in
#print ObeliskV6.Bridges.ThreeAnticommuting.kron

/--
info: def ObeliskV6.Bridges.ThreeAnticommuting.A4 : ObeliskV6.Bridges.ThreeAnticommuting.M4 :=
ObeliskV6.Bridges.ThreeAnticommuting.kron ObeliskV6.Forms.HarmonicQuadruple.Z ObeliskV6.Forms.HarmonicQuadruple.M2.one
-/
#guard_msgs in
#print ObeliskV6.Bridges.ThreeAnticommuting.A4

/--
info: def ObeliskV6.Bridges.ThreeAnticommuting.B4 : ObeliskV6.Bridges.ThreeAnticommuting.M4 :=
ObeliskV6.Bridges.ThreeAnticommuting.kron ObeliskV6.Forms.HarmonicQuadruple.X ObeliskV6.Forms.HarmonicQuadruple.M2.one
-/
#guard_msgs in
#print ObeliskV6.Bridges.ThreeAnticommuting.B4

/--
info: def ObeliskV6.Bridges.ThreeAnticommuting.C4 : ObeliskV6.Bridges.ThreeAnticommuting.M4 :=
ObeliskV6.Bridges.ThreeAnticommuting.kron (ObeliskV6.Forms.HarmonicQuadruple.X.mul ObeliskV6.Forms.HarmonicQuadruple.Z)
  (ObeliskV6.Forms.HarmonicQuadruple.X.mul ObeliskV6.Forms.HarmonicQuadruple.Z)
-/
#guard_msgs in
#print ObeliskV6.Bridges.ThreeAnticommuting.C4

/--
info: def ObeliskV6.Bridges.ThreeAnticommuting.eq4 : ObeliskV6.Bridges.ThreeAnticommuting.M4 →
  ObeliskV6.Bridges.ThreeAnticommuting.M4 → Bool :=
fun (M N : ObeliskV6.Bridges.ThreeAnticommuting.M4) => decide (∀ (i j : Fin 4), M i j = N i j)
-/
#guard_msgs in
#print ObeliskV6.Bridges.ThreeAnticommuting.eq4

/--
info: 'ObeliskV6.Bridges.ThreeAnticommuting.three_in_four' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.ThreeAnticommuting.three_in_four

/--
info: ObeliskV6.Bridges.ThreeAnticommuting.three_in_four :
  ObeliskV6.Bridges.ThreeAnticommuting.eq4
        (ObeliskV6.Bridges.ThreeAnticommuting.mul4 ObeliskV6.Bridges.ThreeAnticommuting.A4
          ObeliskV6.Bridges.ThreeAnticommuting.A4)
        ObeliskV6.Bridges.ThreeAnticommuting.one4 =
      true ∧
    ObeliskV6.Bridges.ThreeAnticommuting.eq4
          (ObeliskV6.Bridges.ThreeAnticommuting.mul4 ObeliskV6.Bridges.ThreeAnticommuting.B4
            ObeliskV6.Bridges.ThreeAnticommuting.B4)
          ObeliskV6.Bridges.ThreeAnticommuting.one4 =
        true ∧
      ObeliskV6.Bridges.ThreeAnticommuting.eq4
            (ObeliskV6.Bridges.ThreeAnticommuting.mul4 ObeliskV6.Bridges.ThreeAnticommuting.C4
              ObeliskV6.Bridges.ThreeAnticommuting.C4)
            ObeliskV6.Bridges.ThreeAnticommuting.one4 =
          true ∧
        ObeliskV6.Bridges.ThreeAnticommuting.eq4
              (ObeliskV6.Bridges.ThreeAnticommuting.mul4 ObeliskV6.Bridges.ThreeAnticommuting.A4
                ObeliskV6.Bridges.ThreeAnticommuting.B4)
              (ObeliskV6.Bridges.ThreeAnticommuting.neg4
                (ObeliskV6.Bridges.ThreeAnticommuting.mul4 ObeliskV6.Bridges.ThreeAnticommuting.B4
                  ObeliskV6.Bridges.ThreeAnticommuting.A4)) =
            true ∧
          ObeliskV6.Bridges.ThreeAnticommuting.eq4
                (ObeliskV6.Bridges.ThreeAnticommuting.mul4 ObeliskV6.Bridges.ThreeAnticommuting.A4
                  ObeliskV6.Bridges.ThreeAnticommuting.C4)
                (ObeliskV6.Bridges.ThreeAnticommuting.neg4
                  (ObeliskV6.Bridges.ThreeAnticommuting.mul4 ObeliskV6.Bridges.ThreeAnticommuting.C4
                    ObeliskV6.Bridges.ThreeAnticommuting.A4)) =
              true ∧
            ObeliskV6.Bridges.ThreeAnticommuting.eq4
                (ObeliskV6.Bridges.ThreeAnticommuting.mul4 ObeliskV6.Bridges.ThreeAnticommuting.B4
                  ObeliskV6.Bridges.ThreeAnticommuting.C4)
                (ObeliskV6.Bridges.ThreeAnticommuting.neg4
                  (ObeliskV6.Bridges.ThreeAnticommuting.mul4 ObeliskV6.Bridges.ThreeAnticommuting.C4
                    ObeliskV6.Bridges.ThreeAnticommuting.B4)) =
              true
-/
#guard_msgs in
#check ObeliskV6.Bridges.ThreeAnticommuting.three_in_four

/--
info: def ObeliskV6.Bridges.ThreeAnticommuting.word : Bool → Bool → Bool → Bool → ObeliskV6.Bridges.ThreeAnticommuting.M4 :=
fun (s a b c : Bool) =>
  have m :=
    ObeliskV6.Bridges.ThreeAnticommuting.mul4
      (ObeliskV6.Bridges.ThreeAnticommuting.mul4
        (if a = true then ObeliskV6.Bridges.ThreeAnticommuting.A4 else ObeliskV6.Bridges.ThreeAnticommuting.one4)
        (if b = true then ObeliskV6.Bridges.ThreeAnticommuting.B4 else ObeliskV6.Bridges.ThreeAnticommuting.one4))
      (if c = true then ObeliskV6.Bridges.ThreeAnticommuting.C4 else ObeliskV6.Bridges.ThreeAnticommuting.one4);
  if s = true then ObeliskV6.Bridges.ThreeAnticommuting.neg4 m else m
-/
#guard_msgs in
#print ObeliskV6.Bridges.ThreeAnticommuting.word

/--
info: def ObeliskV6.Bridges.ThreeAnticommuting.bools : List Bool :=
[false, true]
-/
#guard_msgs in
#print ObeliskV6.Bridges.ThreeAnticommuting.bools

/--
info: def ObeliskV6.Bridges.ThreeAnticommuting.allWords4 : List (Bool × Bool × Bool × Bool) :=
List.flatMap
  (fun (s : Bool) =>
    List.flatMap
      (fun (a : Bool) =>
        List.flatMap
          (fun (b : Bool) => List.map (fun (c : Bool) => (s, a, b, c)) ObeliskV6.Bridges.ThreeAnticommuting.bools)
          ObeliskV6.Bridges.ThreeAnticommuting.bools)
      ObeliskV6.Bridges.ThreeAnticommuting.bools)
  ObeliskV6.Bridges.ThreeAnticommuting.bools
-/
#guard_msgs in
#print ObeliskV6.Bridges.ThreeAnticommuting.allWords4

/--
info: def ObeliskV6.Bridges.ThreeAnticommuting.W : Bool × Bool × Bool × Bool → ObeliskV6.Bridges.ThreeAnticommuting.M4 :=
fun (t : Bool × Bool × Bool × Bool) =>
  ObeliskV6.Bridges.ThreeAnticommuting.word t.fst t.snd.fst t.snd.snd.fst t.snd.snd.snd
-/
#guard_msgs in
#print ObeliskV6.Bridges.ThreeAnticommuting.W

/--
info: 'ObeliskV6.Bridges.ThreeAnticommuting.signed_words' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.ThreeAnticommuting.signed_words

/--
info: ObeliskV6.Bridges.ThreeAnticommuting.signed_words :
  ObeliskV6.Bridges.ThreeAnticommuting.allWords4.length = 16 ∧
    (ObeliskV6.Bridges.ThreeAnticommuting.allWords4.all fun (t : Bool × Bool × Bool × Bool) =>
          ObeliskV6.Bridges.ThreeAnticommuting.allWords4.all fun (t' : Bool × Bool × Bool × Bool) =>
            ObeliskV6.Bridges.ThreeAnticommuting.eq4 (ObeliskV6.Bridges.ThreeAnticommuting.W t)
                (ObeliskV6.Bridges.ThreeAnticommuting.W t') ==
              (t == t')) =
        true ∧
      (ObeliskV6.Bridges.ThreeAnticommuting.allWords4.all fun (t : Bool × Bool × Bool × Bool) =>
          ObeliskV6.Bridges.ThreeAnticommuting.allWords4.all fun (t' : Bool × Bool × Bool × Bool) =>
            ObeliskV6.Bridges.ThreeAnticommuting.allWords4.any fun (u : Bool × Bool × Bool × Bool) =>
              ObeliskV6.Bridges.ThreeAnticommuting.eq4
                (ObeliskV6.Bridges.ThreeAnticommuting.mul4 (ObeliskV6.Bridges.ThreeAnticommuting.W t)
                  (ObeliskV6.Bridges.ThreeAnticommuting.W t'))
                (ObeliskV6.Bridges.ThreeAnticommuting.W u)) =
        true
-/
#guard_msgs in
#check ObeliskV6.Bridges.ThreeAnticommuting.signed_words

/--
info: def ObeliskV6.Bridges.ThreeAnticommuting.ABC : ObeliskV6.Bridges.ThreeAnticommuting.M4 :=
ObeliskV6.Bridges.ThreeAnticommuting.mul4
  (ObeliskV6.Bridges.ThreeAnticommuting.mul4 ObeliskV6.Bridges.ThreeAnticommuting.A4
    ObeliskV6.Bridges.ThreeAnticommuting.B4)
  ObeliskV6.Bridges.ThreeAnticommuting.C4
-/
#guard_msgs in
#print ObeliskV6.Bridges.ThreeAnticommuting.ABC

/--
info: 'ObeliskV6.Bridges.ThreeAnticommuting.abc_central' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.ThreeAnticommuting.abc_central

/--
info: ObeliskV6.Bridges.ThreeAnticommuting.abc_central :
  ObeliskV6.Bridges.ThreeAnticommuting.eq4
        (ObeliskV6.Bridges.ThreeAnticommuting.mul4 ObeliskV6.Bridges.ThreeAnticommuting.ABC
          ObeliskV6.Bridges.ThreeAnticommuting.ABC)
        (ObeliskV6.Bridges.ThreeAnticommuting.neg4 ObeliskV6.Bridges.ThreeAnticommuting.one4) =
      true ∧
    ObeliskV6.Bridges.ThreeAnticommuting.eq4
          (ObeliskV6.Bridges.ThreeAnticommuting.mul4 ObeliskV6.Bridges.ThreeAnticommuting.ABC
            ObeliskV6.Bridges.ThreeAnticommuting.A4)
          (ObeliskV6.Bridges.ThreeAnticommuting.mul4 ObeliskV6.Bridges.ThreeAnticommuting.A4
            ObeliskV6.Bridges.ThreeAnticommuting.ABC) =
        true ∧
      ObeliskV6.Bridges.ThreeAnticommuting.eq4
            (ObeliskV6.Bridges.ThreeAnticommuting.mul4 ObeliskV6.Bridges.ThreeAnticommuting.ABC
              ObeliskV6.Bridges.ThreeAnticommuting.B4)
            (ObeliskV6.Bridges.ThreeAnticommuting.mul4 ObeliskV6.Bridges.ThreeAnticommuting.B4
              ObeliskV6.Bridges.ThreeAnticommuting.ABC) =
          true ∧
        ObeliskV6.Bridges.ThreeAnticommuting.eq4
            (ObeliskV6.Bridges.ThreeAnticommuting.mul4 ObeliskV6.Bridges.ThreeAnticommuting.ABC
              ObeliskV6.Bridges.ThreeAnticommuting.C4)
            (ObeliskV6.Bridges.ThreeAnticommuting.mul4 ObeliskV6.Bridges.ThreeAnticommuting.C4
              ObeliskV6.Bridges.ThreeAnticommuting.ABC) =
          true
-/
#guard_msgs in
#check ObeliskV6.Bridges.ThreeAnticommuting.abc_central

/--
info: 'ObeliskV6.Bridges.ThreeAnticommuting.three_anticommuting_witness' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.ThreeAnticommuting.three_anticommuting_witness

/--
info: ObeliskV6.Bridges.ThreeAnticommuting.three_anticommuting_witness :
  ObeliskV6.Bridges.ThreeAnticommuting.allWords4.length = 16
-/
#guard_msgs in
#check ObeliskV6.Bridges.ThreeAnticommuting.three_anticommuting_witness
